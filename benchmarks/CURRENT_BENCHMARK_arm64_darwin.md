# nvarray full benchmark (arm64, darwin)

**2026-12-16 05:21 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1988/1997**
Median nvarray vs NumPy: **3.23× faster** · Average nvarray vs NumPy: **4.88× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| exp **NumPy wins** | 1,024 elements | 2,752.1 | 2,799.4 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 60.2 | 60.8 | 1.01× slower |
| Output reuse: exp **NumPy wins** | 512 × 3, float64 | 3,975.0 | 3,989.6 | 1.00× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 38.0 | 38.1 | 1.00× slower |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 500.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 38.0 | 38.0 | same speed |
| Output reuse: exp | 8 × 3, float64 | 304.2 | 304.2 | same speed |
| asarray | 3 elements | 58.5 | 58.5 | same speed |
| asarray | 1,024 elements | 58.3 | 58.3 | same speed |
| ascontiguousarray | 3 elements | 61.0 | 60.8 | 1.00× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 10,012.5 | 9,925.0 | 1.01× faster |
| Output reuse: power | 512 × 3, float64 | 12,095.9 | 11,841.7 | 1.02× faster |
| Array method: reshape | 1,024 elements | 143.1 | 136.1 | 1.05× faster |
| Array method: tobytes | 1,024 elements | 217.9 | 207.2 | 1.05× faster |
| Array method: tolist | 3 elements | 110.6 | 101.4 | 1.09× faster |
| Array protocol: reversed | 3 int64 elements | 210.4 | 191.6 | 1.10× faster |
| Array method: tobytes | 3 elements | 83.6 | 76.0 | 1.10× faster |
| Array method: tolist | 1,024 elements | 12,014.6 | 10,854.2 | 1.11× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 51,906.5 | 46,107.9 | 1.13× faster |
| Arguments: asarray copy | 512 × 3, float64 | 104.2 | 91.6 | 1.14× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 66,113.3 | 57,879.8 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 58,002.7 | 50,693.7 | 1.14× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,250.1 | 1,076.1 | 1.16× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 44,247.1 | 37,892.3 | 1.17× faster |
| Arguments: array copy | 8 × 3, float64 | 108.3 | 91.7 | 1.18× faster |
| Arguments: array copy | 512 × 3, float64 | 108.3 | 91.7 | 1.18× faster |
| Array method: ravel | 3 elements | 97.2 | 81.9 | 1.19× faster |
| Array method: ravel | 1,024 elements | 97.2 | 81.9 | 1.19× faster |
| Array method: transpose | 1,024 elements | 154.0 | 127.3 | 1.21× faster |
| Arguments: asarray copy | 8 × 3, float64 | 106.2 | 87.5 | 1.21× faster |
| Array method: transpose | 3 elements | 155.2 | 127.5 | 1.22× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,266.7 | 5,137.5 | 1.22× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 917.0 | 750.0 | 1.22× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 412.5 | 333.4 | 1.24× faster |
| Array method: reshape | 3 elements | 143.4 | 114.9 | 1.25× faster |
| Array method: tolist.rows | 3 × 3 float64 | 165.0 | 132.1 | 1.25× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,737.5 | 5,366.6 | 1.26× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,583.0 | 7,541.5 | 1.27× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,670.8 | 8,308.3 | 1.28× faster |
| Arguments: astype copy | 512 × 3, float64 | 112.5 | 87.5 | 1.29× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 133.3 | 102.9 | 1.30× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 22,125.0 | 17,000.0 | 1.30× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 542.0 | 416.0 | 1.30× faster |
| arcsinh | 1,024 elements | 7,271.9 | 5,578.5 | 1.30× faster |
| Output reuse: sqrt | 512 × 3, float64 | 758.3 | 579.1 | 1.31× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,333.5 | 16,792.0 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 116.6 | 87.5 | 1.33× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,139.6 | 11,293.8 | 1.34× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,177.1 | 11,320.8 | 1.34× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,452.1 | 11,364.6 | 1.36× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 709.0 | 520.5 | 1.36× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,476.1 | 1,080.3 | 1.37× faster |
| zeros | 1,024 elements | 243.2 | 176.8 | 1.38× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 459.0 | 333.0 | 1.38× faster |
| float64 | scalar 1,024 | 86.5 | 62.1 | 1.39× faster |
| float64 | scalar 3 | 86.7 | 61.9 | 1.40× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 7,416.5 | 5,250.0 | 1.41× faster |
| Output reuse: log | 8 × 3, float64 | 314.6 | 220.8 | 1.42× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,031.8 | 1,417.3 | 1.43× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 541.0 | 375.0 | 1.44× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 542.0 | 375.0 | 1.45× faster |
| divide | 1,024 elements | 484.3 | 331.7 | 1.46× faster |
| Output reuse: log10 | 8 × 3, float64 | 322.9 | 220.8 | 1.46× faster |
| Output reuse: log | 512 × 3, float64 | 4,704.2 | 3,216.6 | 1.46× faster |
| true divide | 1,024 elements | 485.4 | 331.8 | 1.46× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 458.0 | 312.5 | 1.47× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,416.0 | 6,375.0 | 1.48× faster |
| nvarray | 1,024 elements | 242.6 | 163.5 | 1.48× faster |
| log | 1,024 elements | 3,249.2 | 2,184.6 | 1.49× faster |
| frombuffer.writable | 1,024 elements | 139.2 | 93.1 | 1.50× faster |
| frombuffer.writable | 3 elements | 139.2 | 92.9 | 1.50× faster |
| Output reuse: divmod | 8 × 3, float64 | 818.8 | 545.9 | 1.50× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 7,625.0 | 5,083.0 | 1.50× faster |
| Output reuse: log2 | 8 × 3, float64 | 325.0 | 216.6 | 1.50× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 333.0 | 1.50× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 7,542.0 | 5,020.5 | 1.50× faster |
| sqrt | 1,024 elements | 591.8 | 393.1 | 1.51× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,731.3 | 2,470.8 | 1.51× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,709.0 | 1,125.0 | 1.52× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,750.0 | 3,120.8 | 1.52× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,366.7 | 893.8 | 1.53× faster |
| Output reuse: cos | 8 × 3, float64 | 312.5 | 204.1 | 1.53× faster |
| Output reuse: expm1 | 8 × 3, float64 | 314.6 | 204.2 | 1.54× faster |
| flip | 1,024 elements | 273.5 | 177.1 | 1.54× faster |
| Arguments: transpose axes | 8 × 3, float64 | 329.2 | 212.5 | 1.55× faster |
| Arguments: transpose axes | 512 × 3, float64 | 329.2 | 212.5 | 1.55× faster |
| Output reuse: sinh | 8 × 3, float64 | 322.9 | 208.4 | 1.55× faster |
| flip | 3 elements | 274.8 | 176.9 | 1.55× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,167.0 | 750.0 | 1.56× faster |
| log2 | 1,024 elements | 3,301.7 | 2,120.6 | 1.56× faster |
| Output reuse: arccos | 8 × 3, float64 | 337.5 | 216.7 | 1.56× faster |
| Output reuse: sin | 8 × 3, float64 | 312.5 | 200.0 | 1.56× faster |
| iterable | 1,024 elements | 92.9 | 59.4 | 1.56× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,042.0 | 666.0 | 1.56× faster |
| Output reuse: log1p | 8 × 3, float64 | 345.8 | 220.9 | 1.57× faster |
| Output reuse: arctan | 8 × 3, float64 | 345.8 | 220.8 | 1.57× faster |
| repeat | 1,024 elements | 1,292.3 | 820.4 | 1.58× faster |
| iterable | 3 elements | 93.3 | 59.0 | 1.58× faster |
| Output reuse: tan | 8 × 3, float64 | 320.9 | 202.1 | 1.59× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,729.5 | 1,083.0 | 1.60× faster |
| Output reuse: cos | 512 × 3, float64 | 3,766.7 | 2,354.2 | 1.60× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.0 | 312.5 | 1.60× faster |
| Array protocol: unpickle | 3 int64 elements | 1,893.2 | 1,182.2 | 1.60× faster |
| maximum | 1,024 elements | 497.6 | 310.5 | 1.60× faster |
| Output reuse: sign | 512 × 3, float64 | 1,035.4 | 645.9 | 1.60× faster |
| Output reuse: trunc | 512 × 3, float64 | 441.6 | 275.0 | 1.61× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 604.5 | 375.0 | 1.61× faster |
| Output reuse: log10 | 512 × 3, float64 | 5,195.9 | 3,218.7 | 1.61× faster |
| empty | 1,024 elements | 146.5 | 90.5 | 1.62× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 541.0 | 333.0 | 1.62× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 10,375.0 | 6,375.0 | 1.63× faster |
| sqrt out | 512 elements | 420.9 | 258.4 | 1.63× faster |
| minimum | 1,024 elements | 498.0 | 304.9 | 1.63× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,198.0 | 733.3 | 1.63× faster |
| log10 | 1,024 elements | 3,573.8 | 2,184.8 | 1.64× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 7,750.0 | 4,729.5 | 1.64× faster |
| Output reuse: square | 512 × 3, float64 | 437.5 | 266.7 | 1.64× faster |
| var | 1,024 elements | 5,160.4 | 3,130.8 | 1.65× faster |
| Output reuse: invert | 512 × 3, int64 | 427.1 | 258.4 | 1.65× faster |
| isnan | 1,024 elements | 385.4 | 233.1 | 1.65× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 916.6 | 554.2 | 1.65× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,085.4 | 1,256.3 | 1.66× faster |
| Output reuse: arcsin | 8 × 3, float64 | 345.8 | 208.3 | 1.66× faster |
| isinf | 1,024 elements | 386.9 | 232.9 | 1.66× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 625.0 | 375.0 | 1.67× faster |
| Array method: flatten | 1,024 elements | 337.6 | 201.5 | 1.68× faster |
| array | 3 elements | 224.1 | 133.6 | 1.68× faster |
| Output reuse: abs | 512 × 3, float64 | 441.7 | 262.5 | 1.68× faster |
| Array method: copy | 1,024 elements | 338.0 | 200.7 | 1.68× faster |
| empty | 3 elements | 119.7 | 70.9 | 1.69× faster |
| Output reuse: sin | 512 × 3, float64 | 3,783.3 | 2,233.4 | 1.69× faster |
| zeros | 3 elements | 129.0 | 76.0 | 1.70× faster |
| Output reuse: negative | 512 × 3, float64 | 441.6 | 258.3 | 1.71× faster |
| ndim | 1,024 elements | 120.4 | 70.4 | 1.71× faster |
| var | 3 elements | 4,376.5 | 2,548.1 | 1.72× faster |
| ndim | 3 elements | 120.6 | 70.2 | 1.72× faster |
| nvarray | 3 elements | 129.2 | 74.7 | 1.73× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,125.0 | 5,250.0 | 1.74× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,052.8 | 1,755.3 | 1.74× faster |
| logical not | 1,024 elements | 632.3 | 361.4 | 1.75× faster |
| trunc | 1,024 elements | 405.6 | 231.5 | 1.75× faster |
| Output reuse: degrees | 8 × 3, float64 | 270.8 | 154.2 | 1.76× faster |
| Output reuse: rint | 512 × 3, float64 | 441.7 | 250.0 | 1.77× faster |
| around.decimals | 1,024 elements | 1,927.3 | 1,087.1 | 1.77× faster |
| round.decimals | 1,024 elements | 1,935.8 | 1,090.0 | 1.78× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 666.0 | 375.0 | 1.78× faster |
| Output reuse: radians | 8 × 3, float64 | 266.7 | 150.0 | 1.78× faster |
| trunc | 3 elements | 238.3 | 134.0 | 1.78× faster |
| Arguments: argsort descending | 512 × 3, float64 | 10,037.5 | 5,633.3 | 1.78× faster |
| Output reuse: power | 8 × 3, float64 | 579.1 | 325.0 | 1.78× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,604.5 | 2,583.0 | 1.78× faster |
| Arguments: empty like shape | 8 × 3, float64 | 275.0 | 154.2 | 1.78× faster |
| Array method: copy | 3 elements | 168.9 | 94.7 | 1.78× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 10,125.0 | 5,667.0 | 1.79× faster |
| add | 1,024 elements | 453.5 | 253.6 | 1.79× faster |
| cos | 1,024 elements | 2,848.4 | 1,591.4 | 1.79× faster |
| where(condition): 2d | 8 × 2 | 433.4 | 241.7 | 1.79× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,562.5 | 2,542.0 | 1.79× faster |
| Array method: flatten | 3 elements | 173.4 | 96.6 | 1.80× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| subtract | 1,024 elements | 451.4 | 250.3 | 1.80× faster |
| multiply | 1,024 elements | 452.0 | 250.6 | 1.80× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 729.2 | 404.2 | 1.80× faster |
| integer subtract | 1,024 elements, int64 | 446.7 | 247.2 | 1.81× faster |
| Output reuse: floor | 512 × 3, float64 | 437.5 | 241.6 | 1.81× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 9,395.5 | 5,187.5 | 1.81× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 583.4 | 320.9 | 1.82× faster |
| isfinite | 1,024 elements | 371.9 | 203.7 | 1.83× faster |
| Output reuse: ceil | 512 × 3, float64 | 441.7 | 241.7 | 1.83× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,208.0 | 1,208.0 | 1.83× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 917.0 | 500.0 | 1.83× faster |
| sin | 1,024 elements | 2,773.4 | 1,511.7 | 1.83× faster |
| Output reuse: signbit | 512 × 3, float64 | 375.0 | 204.2 | 1.84× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,145.5 | 1,167.0 | 1.84× faster |
| Output reuse: divide | 512 × 3, float64 | 683.3 | 370.9 | 1.84× faster |
| concatenate | 1,024 elements | 689.4 | 373.5 | 1.85× faster |
| where(condition): 1d | 8 elements | 262.5 | 141.7 | 1.85× faster |
| Arguments: bincount weights | 8 elements | 348.0 | 187.5 | 1.86× faster |
| fmin | 1,024 elements | 506.9 | 273.1 | 1.86× faster |
| fmax | 1,024 elements | 506.9 | 272.5 | 1.86× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 12,292.0 | 6,583.0 | 1.87× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 304.1 | 162.5 | 1.87× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 304.2 | 162.5 | 1.87× faster |
| square | 1,024 elements | 398.3 | 212.5 | 1.87× faster |
| mod | 3 elements | 269.9 | 143.6 | 1.88× faster |
| remainder | 3 elements | 270.3 | 143.7 | 1.88× faster |
| operator.right shift | 1,024 elements | 499.6 | 265.3 | 1.88× faster |
| Output reuse: fmax | 512 × 3, float64 | 816.7 | 433.3 | 1.88× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,125.0 | 1,125.0 | 1.89× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 820.8 | 433.4 | 1.89× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 820.8 | 433.3 | 1.89× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 791.0 | 417.0 | 1.90× faster |
| right shift | 1,024 elements | 490.8 | 258.2 | 1.90× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 10,375.0 | 5,458.0 | 1.90× faster |
| Output reuse: fmin | 512 × 3, float64 | 816.7 | 429.2 | 1.90× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,375.0 | 4,917.0 | 1.91× faster |
| Output reuse: square | 8 × 3, float64 | 254.2 | 133.3 | 1.91× faster |
| integer operator.subtract | 1,024 elements, int64 | 460.3 | 240.8 | 1.91× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,542.0 | 2,375.0 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 958.0 | 500.0 | 1.92× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 958.5 | 500.0 | 1.92× faster |
| fmin.different | 1,024 elements | 481.0 | 250.6 | 1.92× faster |
| bitwise xor | 1,024 elements | 445.2 | 231.7 | 1.92× faster |
| Output reuse: tan | 512 × 3, float64 | 4,525.0 | 2,354.2 | 1.92× faster |
| operator.left shift | 1,024 elements | 472.3 | 245.0 | 1.93× faster |
| bitwise or | 1,024 elements | 447.1 | 231.9 | 1.93× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 566.6 | 293.8 | 1.93× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,542.0 | 2,354.5 | 1.93× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 9,645.5 | 5,000.0 | 1.93× faster |
| sin out | 8 elements | 266.6 | 137.5 | 1.94× faster |
| bitwise and | 1,024 elements | 450.3 | 232.0 | 1.94× faster |
| sinh | 1,024 elements | 3,499.6 | 1,802.7 | 1.94× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,543.8 | 793.8 | 1.94× faster |
| left shift | 1,024 elements | 462.4 | 237.6 | 1.95× faster |
| integer operator.matmul | 1,024 elements, int64 | 843.2 | 433.0 | 1.95× faster |
| rint | 1,024 elements | 407.9 | 209.0 | 1.95× faster |
| integer multiply | 1,024 elements, int64 | 725.8 | 371.8 | 1.95× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 812.5 | 416.0 | 1.95× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,704.1 | 2,408.3 | 1.95× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,041.0 | 1,042.0 | 1.96× faster |
| bincount | 3 elements | 235.0 | 119.8 | 1.96× faster |
| size | 1,024 elements | 144.6 | 73.7 | 1.96× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,208.5 | 1,125.0 | 1.96× faster |
| expm1 | 1,024 elements | 3,233.3 | 1,645.6 | 1.96× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,520.5 | 1,791.5 | 1.97× faster |
| fmin | 3 elements | 269.2 | 136.9 | 1.97× faster |
| size | 3 elements | 144.6 | 73.5 | 1.97× faster |
| Output reuse: trunc | 8 × 3, float64 | 254.2 | 129.2 | 1.97× faster |
| Arguments: empty like shape | 512 × 3, float64 | 304.1 | 154.2 | 1.97× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,875.0 | 6,020.5 | 1.97× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,229.5 | 1,125.0 | 1.98× faster |
| fmax | 3 elements | 267.9 | 134.8 | 1.99× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,562.5 | 1,792.0 | 1.99× faster |
| arccos | 1,024 elements | 4,171.0 | 2,096.7 | 1.99× faster |
| Arguments: fromiter count | 8 Python integers | 447.9 | 225.0 | 1.99× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,750.0 | 6,395.5 | 1.99× faster |
| negative | 1,024 elements | 401.1 | 200.8 | 2.00× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,220.9 | 3,112.5 | 2.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 666.0 | 333.0 | 2.00× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 750.0 | 375.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 750.0 | 375.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 250.0 | 125.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 833.5 | 416.5 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 417.0 | 208.0 | 2.00× faster |
| arcsinh | 3 elements | 250.4 | 124.4 | 2.01× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 537.5 | 266.6 | 2.02× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,020.5 | 1,000.0 | 2.02× faster |
| fabs | 3 elements | 232.1 | 114.8 | 2.02× faster |
| where(condition): 2d | 512 × 2 | 4,441.6 | 2,195.8 | 2.02× faster |
| empty like | 3 elements | 181.7 | 89.8 | 2.02× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,334.0 | 6,583.0 | 2.03× faster |
| fromiter | 3 elements | 363.5 | 179.4 | 2.03× faster |
| absolute | 1,024 elements | 401.8 | 198.3 | 2.03× faster |
| copy | 1,024 elements | 449.0 | 221.5 | 2.03× faster |
| integer operator.multiply | 1,024 elements, int64 | 740.1 | 365.0 | 2.03× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 462.1 | 227.6 | 2.03× faster |
| Output reuse: isfinite | 512 × 3, float64 | 397.9 | 195.9 | 2.03× faster |
| Output reuse: floor divide | 8 × 3, float64 | 525.0 | 258.3 | 2.03× faster |
| operator.xor | 1,024 elements | 464.4 | 228.2 | 2.04× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 331.2 | 162.5 | 2.04× faster |
| Array protocol: pickle | 3 int64 elements | 2,844.8 | 1,394.8 | 2.04× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,041.0 | 1,000.0 | 2.04× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,042.0 | 1,000.0 | 2.04× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 465.1 | 227.2 | 2.05× faster |
| nanmax | 1,024 elements, finite/NaN | 1,621.9 | 791.7 | 2.05× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 854.5 | 417.0 | 2.05× faster |
| nanmin | 1,024 elements, finite/NaN | 1,619.2 | 789.8 | 2.05× faster |
| Output reuse: concatenate | 8 × 3, float64 | 572.9 | 279.2 | 2.05× faster |
| abs | 1,024 elements | 403.0 | 196.4 | 2.05× faster |
| integer equal | 1,024 elements, int64 | 427.9 | 208.5 | 2.05× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 854.5 | 416.0 | 2.05× faster |
| integer less | 1,024 elements, int64 | 427.9 | 208.3 | 2.05× faster |
| integer less equal | 1,024 elements, int64 | 429.0 | 208.0 | 2.06× faster |
| arctan | 1,024 elements | 3,976.9 | 1,928.1 | 2.06× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,847.9 | 2,829.1 | 2.07× faster |
| signbit | 1,024 elements | 355.2 | 171.7 | 2.07× faster |
| divmod | 1,024 elements | 5,248.7 | 2,533.5 | 2.07× faster |
| Output reuse: sinh | 512 × 3, float64 | 5,479.2 | 2,643.8 | 2.07× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,250.0 | 1,084.0 | 2.08× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 12,125.0 | 5,834.0 | 2.08× faster |
| sin out | 512 elements | 1,785.4 | 858.3 | 2.08× faster |
| pow | 1,024 elements | 7,679.9 | 3,691.6 | 2.08× faster |
| power | 1,024 elements | 7,682.3 | 3,692.1 | 2.08× faster |
| reshape | 1,024 elements | 403.7 | 194.0 | 2.08× faster |
| integer greater | 1,024 elements, int64 | 433.6 | 208.2 | 2.08× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,083.0 | 1,000.0 | 2.08× faster |
| Output reuse: isnan | 512 × 3, float64 | 416.7 | 200.0 | 2.08× faster |
| Output reuse: isinf | 512 × 3, float64 | 416.7 | 200.0 | 2.08× faster |
| integer greater equal | 1,024 elements, int64 | 434.4 | 208.4 | 2.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 958.0 | 458.5 | 2.09× faster |
| arange | 1,024 elements | 424.9 | 203.0 | 2.09× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 375.0 | 179.1 | 2.09× faster |
| floor divide | 3 elements | 268.5 | 128.0 | 2.10× faster |
| logical xor | 3 elements | 258.1 | 123.0 | 2.10× faster |
| arctan2 | 1,024 elements | 6,831.1 | 3,255.1 | 2.10× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 416.0 | 2.10× faster |
| square | 3 elements | 233.3 | 110.8 | 2.11× faster |
| radians | 3 elements | 228.5 | 108.5 | 2.11× faster |
| sqrt out | 8 elements | 245.8 | 116.7 | 2.11× faster |
| integer abs | 1,024 elements, int64 | 404.9 | 191.9 | 2.11× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| deg2rad | 3 elements | 229.4 | 108.6 | 2.11× faster |
| integer positive | 1,024 elements, int64 | 407.8 | 193.0 | 2.11× faster |
| integer not equal | 1,024 elements, int64 | 440.6 | 208.5 | 2.11× faster |
| floor | 1,024 elements | 401.6 | 189.6 | 2.12× faster |
| integer add | 1,024 elements, int64 | 447.5 | 211.2 | 2.12× faster |
| frombuffer | 1,024 elements | 157.1 | 74.0 | 2.12× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 230.0 | 108.3 | 2.12× faster |
| Arguments: index range | 512 × 3, float64 | 16,833.4 | 7,920.8 | 2.13× faster |
| frombuffer | 3 elements | 157.3 | 74.0 | 2.13× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 708.0 | 333.0 | 2.13× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 708.0 | 333.0 | 2.13× faster |
| Output reuse: sum | 512 × 3, float64 | 4,197.9 | 1,973.0 | 2.13× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,458.5 | 1,625.0 | 2.13× faster |
| rint | 3 elements | 233.7 | 109.8 | 2.13× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 709.0 | 333.0 | 2.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,041.0 | 958.5 | 2.13× faster |
| bitwise not | 1,024 elements | 400.4 | 187.9 | 2.13× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,708.0 | 2,208.5 | 2.13× faster |
| arcsin | 3 elements | 242.5 | 113.7 | 2.13× faster |
| logical or | 3 elements | 260.0 | 121.8 | 2.13× faster |
| bitwise invert | 1,024 elements | 401.9 | 188.1 | 2.14× faster |
| Array method: astype | 3 elements | 213.1 | 99.7 | 2.14× faster |
| Output reuse: abs | 8 × 3, float64 | 254.2 | 118.8 | 2.14× faster |
| integer operator.add | 1,024 elements, int64 | 464.0 | 216.8 | 2.14× faster |
| ceil | 1,024 elements | 399.0 | 186.4 | 2.14× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,562.5 | 6,334.0 | 2.14× faster |
| integer operator.less | 1,024 elements, int64 | 446.5 | 208.4 | 2.14× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 937.5 | 437.5 | 2.14× faster |
| integer operator.less equal | 1,024 elements, int64 | 446.7 | 208.4 | 2.14× faster |
| integer add | 3 elements, int64 | 253.7 | 118.3 | 2.14× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,802.1 | 839.6 | 2.15× faster |
| integer operator.equal | 1,024 elements, int64 | 448.4 | 208.4 | 2.15× faster |
| Output reuse: remainder | 8 × 3, float64 | 525.0 | 243.8 | 2.15× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,666.5 | 2,167.0 | 2.15× faster |
| integer absolute | 1,024 elements, int64 | 408.1 | 189.5 | 2.15× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,417.0 | 5,292.0 | 2.16× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,417.0 | 1,583.0 | 2.16× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,437.5 | 5,292.0 | 2.16× faster |
| integer operator.greater | 1,024 elements, int64 | 451.6 | 208.9 | 2.16× faster |
| Output reuse: add | 512 × 3, float64 | 604.2 | 279.2 | 2.16× faster |
| Output reuse: subtract | 512 × 3, float64 | 600.0 | 277.1 | 2.17× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 812.5 | 375.0 | 2.17× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 812.5 | 375.0 | 2.17× faster |
| log1p | 3 elements | 242.9 | 112.1 | 2.17× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 754.1 | 348.0 | 2.17× faster |
| integer operator.greater equal | 1,024 elements, int64 | 451.7 | 208.4 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 542.0 | 250.0 | 2.17× faster |
| integer maximum | 1,024 elements, int64 | 504.3 | 232.5 | 2.17× faster |
| integer minimum | 1,024 elements, int64 | 504.5 | 232.5 | 2.17× faster |
| invert | 1,024 elements | 408.8 | 187.8 | 2.18× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 459.0 | 2.18× faster |
| sign | 1,024 elements | 976.9 | 447.9 | 2.18× faster |
| integer operator.not equal | 1,024 elements, int64 | 455.2 | 208.7 | 2.18× faster |
| Output reuse: multiply | 512 × 3, float64 | 600.0 | 275.0 | 2.18× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,729.0 | 4,458.0 | 2.18× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,662.5 | 3,052.0 | 2.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 458.0 | 2.18× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 458.0 | 2.18× faster |
| fmin.different | 3 elements | 243.5 | 111.5 | 2.18× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,458.0 | 1,583.0 | 2.18× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,458.0 | 1,583.0 | 2.18× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,917.0 | 1,333.0 | 2.19× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,917.0 | 1,333.0 | 2.19× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,687.5 | 770.5 | 2.19× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,729.5 | 4,437.5 | 2.19× faster |
| arctan | 3 elements | 242.5 | 110.6 | 2.19× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,333.0 | 4,250.0 | 2.20× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 358.3 | 162.5 | 2.20× faster |
| squeeze | 1 × 16 × 64 | 199.4 | 90.4 | 2.21× faster |
| integer operator.absolute | 1,024 elements, int64 | 420.9 | 190.7 | 2.21× faster |
| log1p | 1,024 elements | 4,584.0 | 2,076.0 | 2.21× faster |
| log2 | 3 elements | 241.7 | 109.4 | 2.21× faster |
| Array method: max | 1,024 elements | 469.1 | 212.0 | 2.21× faster |
| Output reuse: negative | 8 × 3, float64 | 258.3 | 116.7 | 2.21× faster |
| Output reuse: positive | 8 × 3, float64 | 258.4 | 116.7 | 2.21× faster |
| Output reuse: logical not | 8 × 3, float64 | 258.4 | 116.7 | 2.21× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,417.0 | 4,250.0 | 2.22× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 833.0 | 375.0 | 2.22× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,000.0 | 450.0 | 2.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,667.0 | 750.0 | 2.22× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 834.0 | 375.0 | 2.22× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 1,291.0 | 2.23× faster |
| Array method: min | 1,024 elements | 469.3 | 210.5 | 2.23× faster |
| Array method: all | 1,024 elements | 1,057.6 | 474.3 | 2.23× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,708.0 | 5,250.0 | 2.23× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 20,108.3 | 9,016.6 | 2.23× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,708.5 | 5,250.0 | 2.23× faster |
| copysign | 3 elements | 258.3 | 115.8 | 2.23× faster |
| exp | 3 elements | 236.5 | 106.0 | 2.23× faster |
| sinh | 3 elements | 241.7 | 108.3 | 2.23× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 354.5 | 2.23× faster |
| tan | 1,024 elements | 3,557.2 | 1,591.4 | 2.24× faster |
| random.rand | 1,024 elements | 3,762.7 | 1,683.1 | 2.24× faster |
| log10 | 3 elements | 241.0 | 107.7 | 2.24× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,375.0 | 5,083.0 | 2.24× faster |
| integer subtract | 3 elements, int64 | 252.9 | 113.0 | 2.24× faster |
| integer operator.positive | 1,024 elements, int64 | 423.6 | 189.1 | 2.24× faster |
| log | 3 elements | 241.0 | 107.5 | 2.24× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 375.0 | 167.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 375.0 | 167.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 750.0 | 334.0 | 2.25× faster |
| Arguments: reshape copy | 512 × 3, float64 | 908.3 | 404.2 | 2.25× faster |
| integer negative | 1,024 elements, int64 | 433.5 | 192.8 | 2.25× faster |
| true divide | 3 elements | 252.5 | 112.2 | 2.25× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 750.0 | 333.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 750.0 | 333.0 | 2.25× faster |
| divide | 3 elements | 252.5 | 112.1 | 2.25× faster |
| expm1 | 3 elements | 241.7 | 107.3 | 2.25× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,375.0 | 5,042.0 | 2.26× faster |
| integer multiply | 3 elements, int64 | 256.8 | 113.7 | 2.26× faster |
| concatenate | 3 elements | 391.9 | 173.5 | 2.26× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,916.5 | 1,291.0 | 2.26× faster |
| shape | 1,024 elements | 134.6 | 59.4 | 2.27× faster |
| logical and | 1,024 elements | 1,055.8 | 465.9 | 2.27× faster |
| Output reuse: sign | 8 × 3, float64 | 264.6 | 116.7 | 2.27× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 290.0 | 127.3 | 2.28× faster |
| rad2deg | 3 elements | 228.3 | 100.2 | 2.28× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 854.5 | 375.0 | 2.28× faster |
| empty like | 1,024 elements | 207.3 | 90.8 | 2.28× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,770.5 | 5,145.5 | 2.29× faster |
| operator.divmod | 3 elements | 606.0 | 264.9 | 2.29× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 667.0 | 291.5 | 2.29× faster |
| Output reuse: var | 512 × 3, float64 | 12,974.9 | 5,666.7 | 2.29× faster |
| integer operator.negative | 1,024 elements, int64 | 437.5 | 191.0 | 2.29× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,291.5 | 1,000.0 | 2.29× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 667.0 | 291.0 | 2.29× faster |
| degrees | 3 elements | 229.7 | 100.2 | 2.29× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,375.0 | 4,958.5 | 2.29× faster |
| shape | 3 elements | 135.4 | 59.0 | 2.29× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,709.0 | 5,083.5 | 2.30× faster |
| atleast 1d | 1,024 elements | 159.4 | 69.2 | 2.30× faster |
| Output reuse: vecdot | 8 × 3, float64 | 595.8 | 258.3 | 2.31× faster |
| Output reuse: sqrt | 8 × 3, float64 | 250.0 | 108.3 | 2.31× faster |
| operator.divmod | 1,024 elements | 2,236.4 | 968.7 | 2.31× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,375.0 | 4,916.5 | 2.31× faster |
| integer divmod | 1,024 elements, int64 | 2,223.1 | 959.1 | 2.32× faster |
| signbit | 3 elements | 227.5 | 98.1 | 2.32× faster |
| integer power | 3 elements, int64 | 253.6 | 109.2 | 2.32× faster |
| integer pow | 3 elements, int64 | 254.0 | 109.3 | 2.32× faster |
| copy | 3 elements | 280.4 | 120.6 | 2.33× faster |
| integer floor divide | 1,024 elements, int64 | 1,604.0 | 689.8 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 291.0 | 125.0 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 291.0 | 125.0 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 291.0 | 125.0 | 2.33× faster |
| integer operator.invert | 1,024 elements, int64 | 420.3 | 180.4 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 375.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 375.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 375.0 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 375.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 875.0 | 375.0 | 2.33× faster |
| integer divide | 1,024 elements, int64 | 1,589.0 | 680.6 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 584.0 | 250.0 | 2.34× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 584.0 | 250.0 | 2.34× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 292.0 | 125.0 | 2.34× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 292.0 | 125.0 | 2.34× faster |
| integer true divide | 1,024 elements, int64 | 1,594.4 | 680.8 | 2.34× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,045.9 | 5,566.6 | 2.34× faster |
| Output reuse: invert | 8 × 3, int64 | 254.1 | 108.4 | 2.34× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,542.0 | 1,084.0 | 2.35× faster |
| Output reuse: ceil | 8 × 3, float64 | 254.2 | 108.3 | 2.35× faster |
| operator.floordiv | 1,024 elements | 1,610.0 | 685.4 | 2.35× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,208.5 | 1,791.5 | 2.35× faster |
| Output reuse: std | 512 × 3, float64 | 13,433.3 | 5,716.7 | 2.35× faster |
| isfinite | 3 elements | 235.6 | 100.2 | 2.35× faster |
| atleast 1d | 3 elements | 163.5 | 69.4 | 2.36× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,750.0 | 1,167.0 | 2.36× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,750.0 | 1,167.0 | 2.36× faster |
| vstack | 1,024 elements | 1,464.2 | 621.0 | 2.36× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 542.0 | 229.5 | 2.36× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 687.5 | 291.0 | 2.36× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 334.0 | 2.37× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 792.0 | 334.0 | 2.37× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 334.0 | 2.37× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 791.5 | 333.5 | 2.37× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 333.5 | 2.37× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,162.5 | 5,539.5 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 791.5 | 333.0 | 2.38× faster |
| isnan | 3 elements | 235.8 | 99.2 | 2.38× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 333.0 | 2.38× faster |
| Arguments: var correction | 512 × 3, float64 | 13,147.9 | 5,525.0 | 2.38× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,270.5 | 1,791.5 | 2.38× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,833.0 | 1,187.5 | 2.39× faster |
| arctan2 | 3 elements | 268.3 | 112.4 | 2.39× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,605.2 | 671.7 | 2.39× faster |
| integer operator.add | 3 elements, int64 | 269.6 | 112.8 | 2.39× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,750.0 | 4,916.0 | 2.39× faster |
| isinf | 3 elements | 235.6 | 98.5 | 2.39× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,792.0 | 1,167.0 | 2.39× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,875.0 | 3,709.0 | 2.39× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,262.5 | 527.1 | 2.40× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 104.2 | 2.40× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 312.5 | 2.40× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,750.0 | 4,895.5 | 2.40× faster |
| Output reuse: signbit | 8 × 3, float64 | 250.0 | 104.1 | 2.40× faster |
| interp.periodic | 1,024 elements | 21,705.6 | 9,037.9 | 2.40× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,333.5 | 4,708.0 | 2.41× faster |
| reshape | 3 elements | 413.1 | 171.5 | 2.41× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,937.5 | 3,708.0 | 2.41× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,375.0 | 4,709.0 | 2.42× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,037.5 | 429.2 | 2.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 604.5 | 250.0 | 2.42× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,212.5 | 914.6 | 2.42× faster |
| normalize | 1,024 elements | 1,473.4 | 608.9 | 2.42× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 708.0 | 292.0 | 2.42× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,708.0 | 1,937.5 | 2.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 291.0 | 2.43× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 291.0 | 2.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 291.0 | 2.43× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 291.0 | 2.43× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 291.0 | 2.43× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 708.5 | 291.0 | 2.43× faster |
| Output reuse: floor | 8 × 3, float64 | 254.2 | 104.2 | 2.44× faster |
| Output reuse: isinf | 8 × 3, float64 | 254.2 | 104.2 | 2.44× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 812.5 | 333.0 | 2.44× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 812.5 | 333.0 | 2.44× faster |
| Arguments: std correction | 512 × 3, float64 | 13,591.7 | 5,564.6 | 2.44× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,612.5 | 5,570.8 | 2.44× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 13,208.0 | 5,396.0 | 2.45× faster |
| copysign | 1,024 elements | 703.3 | 287.3 | 2.45× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 834.0 | 2.45× faster |
| integer divmod | 3 elements, int64 | 603.6 | 245.8 | 2.46× faster |
| right shift | 3 elements | 255.3 | 103.9 | 2.46× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,604.0 | 3,500.0 | 2.46× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,604.5 | 3,500.0 | 2.46× faster |
| left shift | 3 elements | 254.7 | 103.6 | 2.46× faster |
| Arguments: interp period | 512 elements | 9,304.2 | 3,783.3 | 2.46× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,552.1 | 5,504.1 | 2.46× faster |
| Arguments: tobytes order | 8 × 3, float64 | 266.7 | 108.3 | 2.46× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 354.5 | 2.47× faster |
| transpose | 16 × 64 | 238.5 | 96.5 | 2.47× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,062.5 | 833.0 | 2.48× faster |
| integer operator.subtract | 3 elements, int64 | 266.0 | 107.4 | 2.48× faster |
| Output reuse: isnan | 8 × 3, float64 | 258.3 | 104.2 | 2.48× faster |
| Output reuse: isfinite | 8 × 3, float64 | 258.3 | 104.2 | 2.48× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,385.4 | 558.4 | 2.48× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,709.0 | 687.5 | 2.49× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,667.0 | 1,875.0 | 2.49× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 416.0 | 167.0 | 2.49× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 416.0 | 167.0 | 2.49× faster |
| transpose | 1 × 3 | 239.4 | 96.0 | 2.49× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 416.5 | 167.0 | 2.49× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 834.0 | 334.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 417.0 | 167.0 | 2.50× faster |
| logical and | 3 elements | 259.6 | 103.9 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,541.0 | 1,417.0 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,541.0 | 1,417.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| tan | 3 elements | 234.9 | 93.8 | 2.50× faster |
| nonzero | 3 elements | 335.8 | 134.0 | 2.51× faster |
| sin | 3 elements | 233.6 | 93.2 | 2.51× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,877.1 | 2,739.5 | 2.51× faster |
| arccos | 3 elements | 235.8 | 93.9 | 2.51× faster |
| integer floor divide | 3 elements, int64 | 253.8 | 101.0 | 2.51× faster |
| integer operator.multiply | 3 elements, int64 | 272.6 | 108.1 | 2.52× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,416.5 | 958.0 | 2.52× faster |
| column stack | 1,024 elements | 1,879.8 | 745.2 | 2.52× faster |
| cos | 3 elements | 235.9 | 93.4 | 2.53× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 5,959.0 | 2,354.5 | 2.53× faster |
| logical not | 3 elements | 232.8 | 91.9 | 2.53× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 312.5 | 2.53× faster |
| unique: return counts | 512 elements | 7,547.9 | 2,975.0 | 2.54× faster |
| count nonzero | 3 elements | 166.5 | 65.6 | 2.54× faster |
| squared distance | 1,024 elements | 971.7 | 382.7 | 2.54× faster |
| Output reuse: right shift | 512 × 3, int64 | 645.9 | 254.2 | 2.54× faster |
| integer mod | 3 elements, int64 | 253.5 | 99.7 | 2.54× faster |
| integer maximum | 3 elements, int64 | 253.2 | 99.4 | 2.55× faster |
| Output reuse: clip | 512 × 3, float64 | 2,229.1 | 875.0 | 2.55× faster |
| unravel index | 3 elements | 472.7 | 185.4 | 2.55× faster |
| integer remainder | 3 elements, int64 | 254.0 | 99.5 | 2.55× faster |
| hypot | 3 elements | 260.7 | 102.1 | 2.55× faster |
| integer operator.power | 3 elements, int64 | 266.4 | 104.2 | 2.56× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,460.4 | 570.9 | 2.56× faster |
| 3D vector component-wise division | pre-existing rows | 265.7 | 103.8 | 2.56× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 641.7 | 250.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 875.0 | 2.57× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 875.0 | 2.57× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 875.0 | 2.57× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 875.0 | 2.57× faster |
| atleast 2d | 1,024 elements | 302.3 | 117.3 | 2.58× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 291.0 | 2.58× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 291.0 | 2.58× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 291.0 | 2.58× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 750.0 | 291.0 | 2.58× faster |
| sign | 3 elements | 235.6 | 91.3 | 2.58× faster |
| integer minimum | 3 elements, int64 | 253.8 | 98.3 | 2.58× faster |
| Output reuse: left shift | 512 × 3, int64 | 645.8 | 250.0 | 2.58× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 645.9 | 250.0 | 2.58× faster |
| where(condition): 1d | 512 elements | 1,087.5 | 420.9 | 2.58× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,208.0 | 854.5 | 2.58× faster |
| positive | 3 elements | 232.9 | 90.1 | 2.58× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 542.0 | 209.0 | 2.59× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,542.0 | 1,750.0 | 2.60× faster |
| atleast 2d | 3 elements | 304.0 | 117.1 | 2.60× faster |
| Output reuse: fabs | 8 × 3, float64 | 270.9 | 104.2 | 2.60× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 650.0 | 250.0 | 2.60× faster |
| 2D vector component-wise division | pre-existing rows | 264.0 | 101.4 | 2.60× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,459.0 | 5,167.0 | 2.60× faster |
| invert | 3 elements | 232.0 | 88.9 | 2.61× faster |
| integer positive | 3 elements, int64 | 232.2 | 88.8 | 2.61× faster |
| result type | 3 elements | 134.2 | 51.3 | 2.62× faster |
| bitwise or | 3 elements | 256.5 | 98.0 | 2.62× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 270.5 | 2.62× faster |
| bitwise and | 3 elements | 256.0 | 97.8 | 2.62× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,583.5 | 1,750.0 | 2.62× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.5 | 270.5 | 2.62× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,292.0 | 875.0 | 2.62× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 334.0 | 2.62× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 875.0 | 334.0 | 2.62× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 270.5 | 2.62× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 270.5 | 2.62× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,750.0 | 667.0 | 2.62× faster |
| bitwise xor | 3 elements | 256.9 | 97.8 | 2.63× faster |
| result type | 1,024 elements | 134.3 | 51.1 | 2.63× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,083.0 | 792.0 | 2.63× faster |
| Output reuse: fmax | 8 × 3, float64 | 406.3 | 154.2 | 2.63× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,416.5 | 916.5 | 2.64× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,416.0 | 916.0 | 2.64× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 770.5 | 292.0 | 2.64× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 770.5 | 292.0 | 2.64× faster |
| integer negative | 3 elements, int64 | 232.5 | 88.1 | 2.64× faster |
| isscalar | 1,024 elements | 474.6 | 179.8 | 2.64× faster |
| operator.right shift | 3 elements | 269.3 | 101.8 | 2.65× faster |
| bitwise not | 3 elements | 232.1 | 87.7 | 2.65× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 770.5 | 291.0 | 2.65× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.5 | 291.0 | 2.65× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.5 | 291.0 | 2.65× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 408.3 | 154.2 | 2.65× faster |
| bitwise invert | 3 elements | 232.4 | 87.7 | 2.65× faster |
| linalg.norm | 1,024 elements | 823.0 | 310.5 | 2.65× faster |
| Arguments: reshape copy | 8 × 3, float64 | 695.9 | 262.5 | 2.65× faster |
| isscalar | 3 elements | 472.9 | 177.9 | 2.66× faster |
| integer less | 3 elements, int64 | 254.7 | 95.8 | 2.66× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,416.0 | 3,916.0 | 2.66× faster |
| Output reuse: mean | 512 × 3, float64 | 5,258.3 | 1,975.0 | 2.66× faster |
| integer not equal | 3 elements, int64 | 254.4 | 95.5 | 2.66× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 250.0 | 2.66× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 250.0 | 2.66× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 250.0 | 2.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 666.5 | 250.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 666.5 | 250.0 | 2.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 250.0 | 2.67× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 366.7 | 137.5 | 2.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| in-place power | 1,024 elements | 667.0 | 250.0 | 2.67× faster |
| arcsin | 1,024 elements | 4,505.8 | 1,688.5 | 2.67× faster |
| integer absolute | 3 elements, int64 | 232.9 | 87.2 | 2.67× faster |
| count nonzero | 1,024 elements | 511.5 | 191.5 | 2.67× faster |
| searchsorted | 1,024 elements | 8,111.7 | 3,034.8 | 2.67× faster |
| maximum | 3 elements | 262.3 | 98.1 | 2.67× faster |
| unravel index | 1,024 elements | 1,892.1 | 707.3 | 2.68× faster |
| minimum | 3 elements | 261.9 | 97.8 | 2.68× faster |
| integer abs | 3 elements, int64 | 233.3 | 87.1 | 2.68× faster |
| Arguments: astype dtype | 8 × 3, float64 | 245.8 | 91.7 | 2.68× faster |
| integer equal | 3 elements, int64 | 255.2 | 95.2 | 2.68× faster |
| integer greater equal | 3 elements, int64 | 256.5 | 95.6 | 2.68× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,125.0 | 792.0 | 2.68× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 604.2 | 225.0 | 2.69× faster |
| integer greater | 3 elements, int64 | 255.8 | 95.2 | 2.69× faster |
| integer less equal | 3 elements, int64 | 256.4 | 95.3 | 2.69× faster |
| Output reuse: fmin | 8 × 3, float64 | 404.2 | 150.0 | 2.69× faster |
| sqrt | 3 elements | 226.3 | 83.9 | 2.70× faster |
| Output reuse: maximum | 512 × 3, float64 | 966.7 | 358.3 | 2.70× faster |
| operator.left shift | 3 elements | 271.4 | 100.5 | 2.70× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,916.0 | 3,292.0 | 2.71× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 791.0 | 292.0 | 2.71× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,437.5 | 4,959.0 | 2.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 791.5 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 791.5 | 292.0 | 2.71× faster |
| integer power | 1,024 elements, int64 | 1,816.4 | 669.8 | 2.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,417.0 | 3,834.0 | 2.72× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 791.0 | 291.0 | 2.72× faster |
| integer pow | 1,024 elements, int64 | 1,816.4 | 668.1 | 2.72× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,083.5 | 3,708.5 | 2.72× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 792.0 | 291.0 | 2.72× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 792.0 | 291.0 | 2.72× faster |
| integer mod | 1,024 elements, int64 | 1,835.7 | 674.4 | 2.72× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 408.3 | 150.0 | 2.72× faster |
| integer remainder | 1,024 elements, int64 | 1,835.0 | 673.4 | 2.72× faster |
| integer operator.power | 1,024 elements, int64 | 1,825.1 | 669.6 | 2.73× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,708.5 | 4,291.0 | 2.73× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,417.0 | 4,917.0 | 2.73× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,875.0 | 3,250.0 | 2.73× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,760.4 | 2,475.0 | 2.73× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,041.5 | 4,770.5 | 2.73× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,104.5 | 4,792.0 | 2.73× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,166.0 | 791.5 | 2.74× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,625.0 | 959.0 | 2.74× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,625.0 | 958.5 | 2.74× faster |
| Output reuse: minimum | 512 × 3, float64 | 970.9 | 354.1 | 2.74× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 458.0 | 167.0 | 2.74× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,062.5 | 3,667.0 | 2.74× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 459.0 | 167.0 | 2.75× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,291.0 | 833.0 | 2.75× faster |
| Array method: sum | 1,024 elements | 575.1 | 208.9 | 2.75× faster |
| equal | 3 elements | 264.2 | 95.9 | 2.75× faster |
| arange | 3 elements | 257.1 | 93.3 | 2.76× faster |
| greater | 3 elements | 262.5 | 95.2 | 2.76× faster |
| not equal | 3 elements | 262.8 | 95.3 | 2.76× faster |
| greater equal | 3 elements | 263.4 | 95.5 | 2.76× faster |
| less | 3 elements | 264.4 | 95.8 | 2.76× faster |
| integer operator.remainder | 3 elements, int64 | 262.4 | 95.0 | 2.76× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,704.1 | 616.7 | 2.76× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,521.0 | 3,083.0 | 2.76× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,750.0 | 4,250.0 | 2.76× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,848.2 | 667.3 | 2.77× faster |
| less equal | 3 elements | 264.8 | 95.6 | 2.77× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,708.4 | 616.7 | 2.77× faster |
| operator.floordiv | 3 elements | 271.8 | 97.8 | 2.78× faster |
| pow | 3 elements | 273.5 | 98.4 | 2.78× faster |
| power | 3 elements | 273.6 | 98.4 | 2.78× faster |
| Output reuse: divide | 8 × 3, float64 | 393.8 | 141.6 | 2.78× faster |
| Output reuse: copysign | 8 × 3, float64 | 400.0 | 143.8 | 2.78× faster |
| in-place power | 3 elements | 291.0 | 104.5 | 2.78× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 812.5 | 291.0 | 2.79× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,562.5 | 917.0 | 2.79× faster |
| diag | 32 elements | 910.6 | 325.0 | 2.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 583.0 | 208.0 | 2.80× faster |
| column stack | 3 elements | 1,076.5 | 383.8 | 2.80× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,541.5 | 3,042.0 | 2.81× faster |
| integer operator.less | 3 elements, int64 | 270.3 | 96.1 | 2.81× faster |
| Output reuse: divmod | 512 × 3, float64 | 8,116.7 | 2,881.3 | 2.82× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.5 | 917.0 | 2.82× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.5 | 917.0 | 2.82× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.5 | 917.0 | 2.82× faster |
| Array method: astype | 1,024 elements | 651.7 | 231.3 | 2.82× faster |
| negative | 3 elements | 233.9 | 83.0 | 2.82× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 916.5 | 2.82× faster |
| integer operator.greater | 3 elements, int64 | 271.2 | 96.2 | 2.82× faster |
| integer operator.equal | 3 elements, int64 | 270.3 | 95.8 | 2.82× faster |
| integer operator.not equal | 3 elements, int64 | 270.3 | 95.8 | 2.82× faster |
| integer operator.greater equal | 3 elements, int64 | 271.2 | 96.1 | 2.82× faster |
| Output reuse: add | 8 × 3, float64 | 400.0 | 141.7 | 2.82× faster |
| diagonal | 1 × 3 | 408.5 | 144.6 | 2.83× faster |
| vstack | 3 elements | 1,144.0 | 404.4 | 2.83× faster |
| integer operator.less equal | 3 elements, int64 | 271.1 | 95.8 | 2.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,125.0 | 750.0 | 2.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.5 | 250.0 | 2.83× faster |
| 2D vector absolute value | pre-existing rows | 235.8 | 83.2 | 2.83× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 250.0 | 2.84× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 250.0 | 2.84× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 250.0 | 2.84× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 250.0 | 2.84× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 250.0 | 2.84× faster |
| ix  | 1,024 elements | 1,301.0 | 457.9 | 2.84× faster |
| stack | 1,024 elements | 1,564.2 | 550.1 | 2.84× faster |
| integer operator.bitwise and | 3 elements, int64 | 269.3 | 94.6 | 2.85× faster |
| integer operator.bitwise or | 3 elements, int64 | 269.5 | 94.6 | 2.85× faster |
| Arguments: tobytes order | 512 × 3, float64 | 891.7 | 312.5 | 2.85× faster |
| Arguments: bincount weights | 512 elements | 1,629.2 | 570.9 | 2.85× faster |
| 3D vector absolute value | pre-existing rows | 238.6 | 83.6 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 833.5 | 292.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 834.0 | 292.0 | 2.86× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 834.0 | 292.0 | 2.86× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 291.5 | 2.86× faster |
| bool | scalar 1,024 | 162.1 | 56.7 | 2.86× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,458.0 | 1,208.5 | 2.86× faster |
| bool | scalar 3 | 162.3 | 56.7 | 2.86× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,114.6 | 737.5 | 2.87× faster |
| floor divide | 1,024 elements | 5,143.2 | 1,793.0 | 2.87× faster |
| operator.xor | 3 elements | 273.7 | 95.3 | 2.87× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,333.5 | 812.5 | 2.87× faster |
| Arguments: searchsorted right | 512 elements | 658.3 | 229.2 | 2.87× faster |
| round.decimals | 3 elements | 1,406.5 | 489.4 | 2.87× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,395.5 | 833.0 | 2.88× faster |
| diagonal | 32 × 32 | 409.8 | 142.3 | 2.88× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 959.0 | 333.0 | 2.88× faster |
| matmul | 1,024 elements | 661.7 | 229.7 | 2.88× faster |
| 2D vector unary plus | pre-existing rows | 244.9 | 85.0 | 2.88× faster |
| absolute | 3 elements | 237.7 | 82.5 | 2.88× faster |
| abs | 3 elements | 237.1 | 82.2 | 2.88× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,729.5 | 1,292.0 | 2.89× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,166.0 | 750.0 | 2.89× faster |
| integer operator.positive | 3 elements, int64 | 244.9 | 84.7 | 2.89× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,291.0 | 792.0 | 2.89× faster |
| 3D vector unary plus | pre-existing rows | 246.5 | 85.2 | 2.89× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,416.5 | 833.0 | 2.90× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 666.0 | 229.5 | 2.90× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 237.1 | 81.7 | 2.90× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,004.1 | 345.8 | 2.90× faster |
| take | 1,024 elements | 2,902.3 | 999.4 | 2.90× faster |
| integer operator.invert | 3 elements, int64 | 240.3 | 82.7 | 2.91× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,416.6 | 487.5 | 2.91× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 229.5 | 2.91× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,208.0 | 4,541.5 | 2.91× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 917.0 | 2.91× faster |
| Output reuse: multiply | 8 × 3, float64 | 400.0 | 137.5 | 2.91× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 916.0 | 2.91× faster |
| integer operator.negative | 3 elements, int64 | 242.6 | 83.2 | 2.92× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,187.5 | 750.0 | 2.92× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,917.0 | 1,000.0 | 2.92× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,917.0 | 1,000.0 | 2.92× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,250.0 | 770.5 | 2.92× faster |
| squeeze | 1 × 3 | 193.5 | 66.2 | 2.92× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 270.5 | 2.92× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 791.5 | 270.5 | 2.93× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 270.5 | 2.93× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 270.5 | 2.93× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,687.5 | 917.0 | 2.93× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,687.5 | 917.0 | 2.93× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,208.0 | 4,500.0 | 2.94× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,039.5 | 354.1 | 2.94× faster |
| Output reuse: subtract | 8 × 3, float64 | 404.1 | 137.5 | 2.94× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,500.0 | 1,187.5 | 2.95× faster |
| floor | 3 elements | 233.2 | 79.1 | 2.95× faster |
| random.uniform | 1,024 elements | 5,074.2 | 1,720.4 | 2.95× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,458.0 | 833.0 | 2.95× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,792.0 | 4,333.0 | 2.95× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 917.0 | 2.95× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,458.0 | 4,542.0 | 2.96× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,500.0 | 1,854.5 | 2.97× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,816.7 | 612.5 | 2.97× faster |
| around.decimals | 3 elements | 1,424.8 | 480.0 | 2.97× faster |
| Output reuse: minimum | 8 × 3, float64 | 408.3 | 137.5 | 2.97× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,466.7 | 1,166.7 | 2.97× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,875.0 | 4,333.0 | 2.97× faster |
| fliplr | 1,024 elements | 228.5 | 76.9 | 2.97× faster |
| ceil | 3 elements | 234.1 | 78.7 | 2.97× faster |
| dot | 1,024 elements | 504.1 | 169.4 | 2.98× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,395.5 | 4,500.0 | 2.98× faster |
| Output reuse: maximum | 8 × 3, float64 | 410.4 | 137.5 | 2.98× faster |
| fliplr | 3 elements | 229.0 | 76.7 | 2.99× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 625.0 | 209.0 | 2.99× faster |
| ix  | 3 elements | 1,303.1 | 435.4 | 2.99× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 167.0 | 2.99× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 167.0 | 2.99× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 167.0 | 2.99× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 167.0 | 2.99× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,375.0 | 792.0 | 3.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,167.0 | 3.00× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 950.0 | 316.7 | 3.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,250.0 | 750.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,250.0 | 750.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,625.0 | 875.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,875.0 | 958.0 | 3.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 875.0 | 291.5 | 3.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 625.0 | 208.0 | 3.00× faster |
| in-place bitwise and | 1,024 elements | 625.0 | 208.0 | 3.00× faster |
| array | 1,024 elements | 20,062.7 | 6,662.0 | 3.01× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.0 | 3.01× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.0 | 3.01× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 958.4 | 316.7 | 3.03× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,495.8 | 493.8 | 3.03× faster |
| Arguments: index range | 8 × 3, float64 | 1,262.5 | 416.6 | 3.03× faster |
| integer operator.absolute | 3 elements, int64 | 245.7 | 80.9 | 3.04× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,720.8 | 1,554.2 | 3.04× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,000.0 | 3,291.0 | 3.04× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,625.0 | 3,167.0 | 3.04× faster |
| determinant | 32 × 32 | 4,844.0 | 1,593.1 | 3.04× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,187.0 | 4,333.5 | 3.04× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,125.0 | 4,312.5 | 3.04× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,416.5 | 792.0 | 3.05× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,047.9 | 3,947.9 | 3.05× faster |
| linalg.det | 32 × 32 | 4,862.8 | 1,593.1 | 3.05× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,291.5 | 750.0 | 3.06× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,479.5 | 1,792.0 | 3.06× faster |
| diff | 1,024 elements | 1,318.3 | 430.8 | 3.06× faster |
| Output reuse: round | 512 × 3, float64 | 804.2 | 262.5 | 3.06× faster |
| Output reuse: logical not | 512 × 3, float64 | 791.7 | 258.3 | 3.07× faster |
| Arguments: full like shape | 512 × 3, float64 | 970.8 | 316.7 | 3.07× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,875.0 | 937.5 | 3.07× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 754.2 | 245.8 | 3.07× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,658.3 | 539.6 | 3.07× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,000.0 | 3,250.0 | 3.08× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 270.5 | 3.08× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,625.0 | 3,125.0 | 3.08× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.5 | 250.0 | 3.08× faster |
| Array method: max | 3 elements | 376.8 | 122.2 | 3.08× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,145.9 | 695.9 | 3.08× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 771.0 | 250.0 | 3.08× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,658.3 | 537.5 | 3.09× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,958.0 | 958.0 | 3.09× faster |
| random.rand | 3 elements | 348.3 | 112.7 | 3.09× faster |
| Arguments: ones like shape | 512 × 3, float64 | 966.7 | 312.5 | 3.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,417.0 | 458.0 | 3.09× faster |
| Array method: prod | 3 elements | 433.5 | 139.6 | 3.11× faster |
| add | 3 elements | 260.1 | 83.7 | 3.11× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,542.0 | 1,459.0 | 3.11× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,220.9 | 712.5 | 3.12× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,137.5 | 683.3 | 3.13× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,562.5 | 1,458.0 | 3.13× faster |
| Output reuse: positive | 512 × 3, float64 | 795.9 | 254.2 | 3.13× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 958.0 | 3.13× faster |
| variable-count repeat | 8 elements, float64, reversed | 916.0 | 292.0 | 3.14× faster |
| variable-count repeat | 8 elements, int64, reversed | 916.0 | 292.0 | 3.14× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,195.9 | 1,972.9 | 3.14× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 875.0 | 3.14× faster |
| Array method: min | 3 elements | 377.4 | 120.0 | 3.15× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,625.0 | 833.0 | 3.15× faster |
| diag | 3 elements | 670.0 | 212.1 | 3.16× faster |
| frombuffer.offset | 1,024 elements | 310.6 | 98.3 | 3.16× faster |
| array equiv | 3 elements | 921.7 | 291.7 | 3.16× faster |
| Arguments: take clip | 8 × 3, float64 | 725.0 | 229.2 | 3.16× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| broadcast arrays | 1,024 elements | 755.6 | 238.7 | 3.17× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.5 | 250.0 | 3.17× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.5 | 250.0 | 3.17× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 791.5 | 250.0 | 3.17× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.5 | 250.0 | 3.17× faster |
| hypot | 1,024 elements | 2,278.3 | 719.6 | 3.17× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,770.5 | 875.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,375.0 | 750.0 | 3.17× faster |
| variable-count repeat | 8 elements, float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| Arguments: unique equal nan | 512 elements | 7,500.0 | 2,366.7 | 3.17× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 991.6 | 312.5 | 3.17× faster |
| sort | 3 elements, non-monotonic | 521.7 | 164.4 | 3.17× faster |
| flatnonzero | 3 elements | 585.4 | 184.2 | 3.18× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,112.5 | 350.0 | 3.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,458.0 | 458.5 | 3.18× faster |
| distance | 1,024 elements | 1,313.7 | 412.7 | 3.18× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 209.0 | 3.19× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 209.0 | 3.19× faster |
| not equal | 1,024 elements | 668.8 | 209.6 | 3.19× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 875.0 | 3.19× faster |
| logical xor | 1,024 elements | 968.5 | 303.5 | 3.19× faster |
| greater equal | 1,024 elements | 669.0 | 209.5 | 3.19× faster |
| broadcast arrays | 3 elements | 762.5 | 238.7 | 3.19× faster |
| greater | 1,024 elements | 669.2 | 209.3 | 3.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 666.0 | 208.0 | 3.20× faster |
| in-place bitwise or | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place bitwise xor | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place left shift | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place right shift | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| equal | 1,024 elements | 670.5 | 209.4 | 3.20× faster |
| positive | 1,024 elements | 626.4 | 195.6 | 3.20× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,937.5 | 917.0 | 3.20× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 208.0 | 3.20× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 208.0 | 3.20× faster |
| less | 1,024 elements | 671.0 | 209.3 | 3.21× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 208.0 | 3.21× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 208.0 | 3.21× faster |
| less equal | 1,024 elements | 671.5 | 209.2 | 3.21× faster |
| eye | 32 × 32 | 981.9 | 305.8 | 3.21× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,250.0 | 4,125.0 | 3.21× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,875.0 | 583.0 | 3.22× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,145.5 | 4,083.0 | 3.22× faster |
| 3D vector negation | pre-existing rows | 246.0 | 76.4 | 3.22× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,125.0 | 2,833.0 | 3.22× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,958.0 | 917.0 | 3.23× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,167.0 | 2,834.0 | 3.23× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,750.0 | 541.0 | 3.23× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,304.2 | 1,020.8 | 3.24× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,833.0 | 875.0 | 3.24× faster |
| subtract | 3 elements | 257.4 | 79.4 | 3.24× faster |
| inner | 1,024 elements | 623.5 | 192.3 | 3.24× faster |
| moveaxis | 16 × 64 | 1,542.1 | 475.6 | 3.24× faster |
| hstack | 1,024 elements | 1,161.1 | 358.0 | 3.24× faster |
| frombuffer.offset | 3 elements | 317.7 | 97.7 | 3.25× faster |
| 2D vector negation | pre-existing rows | 246.4 | 75.7 | 3.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 541.5 | 166.0 | 3.26× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 542.0 | 166.0 | 3.27× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 854.5 | 3.27× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,041.5 | 625.0 | 3.27× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 459.0 | 3.27× faster |
| multiply | 3 elements | 259.4 | 79.3 | 3.27× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 916.0 | 3.28× faster |
| squared length | 1,024 elements | 525.0 | 160.1 | 3.28× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,664.6 | 812.5 | 3.28× faster |
| moveaxis | 1 × 3 | 1,555.8 | 474.2 | 3.28× faster |
| Output reuse: clip | 8 × 3, float64 | 1,216.7 | 370.8 | 3.28× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,895.5 | 2,709.0 | 3.28× faster |
| Array protocol: repr | 1,024 int64 elements | 14,070.0 | 4,271.5 | 3.29× faster |
| cumprod | 1,024 elements | 4,498.1 | 1,365.3 | 3.29× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 833.5 | 3.30× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,170.8 | 1,566.6 | 3.30× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,958.5 | 2,708.5 | 3.31× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,979.5 | 2,708.0 | 3.32× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,854.5 | 3,875.0 | 3.32× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,770.5 | 834.0 | 3.32× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,000.0 | 2,708.0 | 3.32× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,895.5 | 3,875.0 | 3.33× faster |
| variable-count repeat | 8 elements, int64, contiguous | 833.0 | 250.0 | 3.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 250.0 | 3.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 250.0 | 3.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,667.0 | 500.0 | 3.33× faster |
| all | 1,024 elements | 1,450.7 | 434.3 | 3.34× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,254.2 | 375.0 | 3.34× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 833.0 | 3.35× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,541.0 | 459.0 | 3.36× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,541.5 | 459.0 | 3.36× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,541.5 | 459.0 | 3.36× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,147.9 | 341.7 | 3.36× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 458.0 | 3.37× faster |
| Arguments: take wrap | 8 × 3, float64 | 743.8 | 220.8 | 3.37× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,227.1 | 658.4 | 3.38× faster |
| rollaxis | 1 × 3 | 387.7 | 114.6 | 3.38× faster |
| rollaxis | 16 × 64 | 387.9 | 114.6 | 3.38× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,170.9 | 345.9 | 3.39× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,250.0 | 959.0 | 3.39× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,250.0 | 958.5 | 3.39× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 709.0 | 209.0 | 3.39× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 708.5 | 208.5 | 3.40× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,125.0 | 625.0 | 3.40× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,735.5 | 1,391.7 | 3.40× faster |
| vecdot | 1,024 elements | 619.2 | 181.9 | 3.40× faster |
| int64 | scalar 1,024 | 188.8 | 55.4 | 3.41× faster |
| int64 | scalar 3 | 189.0 | 55.4 | 3.41× faster |
| intp | scalar 3 | 189.0 | 55.4 | 3.41× faster |
| Output reuse: floor divide | 512 × 3, float64 | 8,750.0 | 2,562.5 | 3.41× faster |
| array equiv | 1,024 elements | 1,397.7 | 408.7 | 3.42× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 292.0 | 3.42× faster |
| Array method: any | 3 elements | 704.0 | 205.4 | 3.43× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 583.0 | 3.43× faster |
| intp | scalar 1,024 | 189.4 | 55.2 | 3.43× faster |
| 3D vector addition | pre-existing rows | 275.1 | 80.1 | 3.43× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,292.0 | 958.0 | 3.44× faster |
| trace | 32 × 32 | 694.0 | 201.9 | 3.44× faster |
| logical or | 1,024 elements | 1,055.7 | 306.3 | 3.45× faster |
| Output reuse: stack | 8 × 3, float64 | 1,508.3 | 437.5 | 3.45× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,041.5 | 1,750.0 | 3.45× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,041.5 | 1,750.0 | 3.45× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,166.0 | 916.5 | 3.45× faster |
| Array method: prod | 1,024 elements | 1,745.6 | 505.0 | 3.46× faster |
| full | 1,024 elements | 634.8 | 183.5 | 3.46× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,875.0 | 541.5 | 3.46× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,875.0 | 541.5 | 3.46× faster |
| array equal | 3 elements | 764.8 | 220.8 | 3.46× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,333.0 | 1,250.0 | 3.47× faster |
| operator.matmul | 1,024 elements | 660.6 | 190.2 | 3.47× faster |
| eye | 2 × 2 | 675.8 | 194.4 | 3.48× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,042.0 | 875.0 | 3.48× faster |
| diff | 3 elements | 1,130.0 | 324.6 | 3.48× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,958.5 | 562.5 | 3.48× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,666.5 | 1,625.0 | 3.49× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,250.0 | 1,792.0 | 3.49× faster |
| 2D vector addition | pre-existing rows | 274.3 | 78.6 | 3.49× faster |
| Arguments: index tuple | 8 × 3, float64 | 945.8 | 270.8 | 3.49× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,042.0 | 1,729.5 | 3.49× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,916.0 | 2,833.5 | 3.50× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,062.5 | 875.0 | 3.50× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 729.5 | 208.0 | 3.51× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,937.5 | 833.0 | 3.53× faster |
| Output reuse: hypot | 8 × 3, float64 | 441.7 | 125.0 | 3.53× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,917.0 | 542.0 | 3.54× faster |
| Array protocol: iter | 3 int64 elements | 424.2 | 119.9 | 3.54× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,750.0 | 1,625.0 | 3.54× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,958.5 | 833.0 | 3.55× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,959.0 | 833.0 | 3.55× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,625.5 | 1,583.0 | 3.55× faster |
| 3D vector subtraction | pre-existing rows | 271.0 | 76.2 | 3.56× faster |
| Output reuse: copysign | 512 × 3, float64 | 995.8 | 279.2 | 3.57× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,084.0 | 583.0 | 3.57× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,937.5 | 542.0 | 3.57× faster |
| Arguments: index tuple | 512 × 3, float64 | 954.1 | 266.6 | 3.58× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,542.0 | 709.0 | 3.59× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 209.0 | 3.59× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 209.0 | 3.59× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 209.0 | 3.59× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 209.0 | 3.59× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 209.0 | 3.59× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,292.0 | 917.0 | 3.59× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 417.0 | 3.60× faster |
| 2D vector subtraction | pre-existing rows | 269.2 | 74.8 | 3.60× faster |
| 3D vector component-wise multiplication | pre-existing rows | 274.6 | 76.3 | 3.60× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 833.0 | 3.60× faster |
| meshgrid | two 32-element vectors | 6,437.7 | 1,785.6 | 3.61× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 208.0 | 3.61× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 208.0 | 3.61× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 208.0 | 3.61× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 208.0 | 3.61× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,708.5 | 1,583.0 | 3.61× faster |
| Arguments: astype dtype | 512 × 3, float64 | 879.2 | 243.7 | 3.61× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,720.8 | 1,308.4 | 3.61× faster |
| divmod | 3 elements | 607.4 | 168.3 | 3.61× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,312.5 | 917.0 | 3.61× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,645.5 | 1,562.5 | 3.61× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,529.2 | 422.9 | 3.62× faster |
| where | 1,024 elements | 1,044.5 | 288.8 | 3.62× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 3,770.5 | 1,042.0 | 3.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,625.0 | 1,000.0 | 3.62× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,750.0 | 1,583.0 | 3.63× faster |
| Output reuse: argmin | 8 × 3, float64 | 620.9 | 170.9 | 3.63× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,958.3 | 6,591.7 | 3.63× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,062.5 | 1,667.0 | 3.64× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,375.0 | 1,750.0 | 3.64× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,185.4 | 1,970.8 | 3.65× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,185.5 | 1,970.8 | 3.65× faster |
| Output reuse: equal | 8 × 3, float64 | 410.4 | 112.5 | 3.65× faster |
| Output reuse: less | 8 × 3, float64 | 410.4 | 112.5 | 3.65× faster |
| Output reuse: less equal | 8 × 3, float64 | 410.5 | 112.5 | 3.65× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 23,970.8 | 6,568.7 | 3.65× faster |
| 2D vector component-wise multiplication | pre-existing rows | 273.7 | 75.0 | 3.65× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 959.0 | 3.65× faster |
| full like | 1,024 elements | 737.9 | 201.9 | 3.65× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,687.5 | 2,375.0 | 3.66× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,816.6 | 495.8 | 3.66× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,833.0 | 500.0 | 3.67× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,833.0 | 500.0 | 3.67× faster |
| Output reuse: not equal | 8 × 3, float64 | 412.5 | 112.5 | 3.67× faster |
| Output reuse: greater equal | 8 × 3, float64 | 412.5 | 112.5 | 3.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,834.0 | 500.0 | 3.67× faster |
| take | 3 elements | 595.0 | 162.1 | 3.67× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,062.5 | 833.0 | 3.68× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,750.0 | 2,375.0 | 3.68× faster |
| array equal | 1,024 elements | 1,224.6 | 332.1 | 3.69× faster |
| Output reuse: amax | 512 × 3, float64 | 6,641.6 | 1,800.0 | 3.69× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 542.0 | 3.69× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,458.0 | 1,750.0 | 3.69× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 10,625.0 | 2,875.0 | 3.70× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,541.0 | 958.0 | 3.70× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,083.5 | 833.0 | 3.70× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,708.0 | 1,542.0 | 3.70× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,709.0 | 1,542.0 | 3.70× faster |
| Output reuse: greater | 8 × 3, float64 | 416.7 | 112.5 | 3.70× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 729.5 | 3.71× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,417.0 | 1,458.0 | 3.72× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 542.0 | 145.5 | 3.73× faster |
| identity | 32 × 32 | 1,221.7 | 327.9 | 3.73× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,422.9 | 6,552.0 | 3.73× faster |
| Output reuse: argmax | 8 × 3, float64 | 637.5 | 170.9 | 3.73× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,708.5 | 458.0 | 3.73× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,417.0 | 916.0 | 3.73× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,417.0 | 916.0 | 3.73× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,875.0 | 770.5 | 3.73× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,679.2 | 450.0 | 3.73× faster |
| trace | 1 × 3 | 690.8 | 185.0 | 3.73× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,583.0 | 958.0 | 3.74× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,312.5 | 1,417.0 | 3.75× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,875.0 | 500.0 | 3.75× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,875.0 | 500.0 | 3.75× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,875.0 | 500.0 | 3.75× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,875.0 | 500.0 | 3.75× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,750.0 | 1,000.0 | 3.75× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,583.3 | 6,554.2 | 3.75× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,437.5 | 1,709.0 | 3.77× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 917.0 | 3.77× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 916.5 | 3.77× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 916.0 | 3.78× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 810.4 | 214.5 | 3.78× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,354.5 | 1,417.0 | 3.78× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,417.0 | 1,167.0 | 3.78× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 209.0 | 3.79× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,583.0 | 417.0 | 3.80× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,583.5 | 417.0 | 3.80× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,091.7 | 6,598.0 | 3.80× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 792.0 | 208.0 | 3.81× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 208.0 | 3.81× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,395.8 | 1,412.5 | 3.82× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 916.0 | 3.82× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 916.0 | 3.82× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,458.0 | 1,687.5 | 3.83× faster |
| stack | 3 elements | 1,234.2 | 322.2 | 3.83× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,917.0 | 500.0 | 3.83× faster |
| ones | 1,024 elements | 703.4 | 183.1 | 3.84× faster |
| round | 1,024 elements | 757.8 | 197.1 | 3.84× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,254.2 | 6,566.7 | 3.85× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,558.4 | 404.2 | 3.86× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,500.0 | 1,167.0 | 3.86× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,450.0 | 1,412.5 | 3.86× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,250.0 | 583.0 | 3.86× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 820.8 | 212.5 | 3.86× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,542.0 | 917.0 | 3.86× faster |
| Output reuse: prod | 512 × 3, float64 | 3,816.7 | 987.5 | 3.87× faster |
| Output reuse: not equal | 512 × 3, float64 | 966.7 | 250.0 | 3.87× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,125.0 | 1,583.0 | 3.87× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 504.7 | 130.4 | 3.87× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,229.0 | 834.0 | 3.87× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 517.9 | 133.7 | 3.87× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,937.5 | 500.0 | 3.88× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,487.5 | 6,575.0 | 3.88× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,291.0 | 333.0 | 3.88× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,416.5 | 1,395.5 | 3.88× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,709.0 | 2,500.0 | 3.88× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 708.0 | 3.88× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,083.5 | 792.0 | 3.89× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,625.0 | 416.0 | 3.91× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,792.0 | 2,500.0 | 3.92× faster |
| isneginf | 1,024 elements | 1,137.5 | 290.4 | 3.92× faster |
| expand dims | 3 elements | 919.2 | 234.6 | 3.92× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 523.9 | 133.7 | 3.92× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,620.8 | 6,537.5 | 3.92× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,084.0 | 1,042.0 | 3.92× faster |
| around | 1,024 elements | 774.4 | 197.3 | 3.92× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 452.1 | 114.9 | 3.93× faster |
| 2D vector addition | indexed row, tuple as left operand | 524.8 | 133.3 | 3.94× faster |
| expand dims | 1,024 elements | 917.1 | 232.5 | 3.94× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 875.0 | 3.95× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 875.0 | 3.95× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 875.0 | 3.95× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.5 | 875.0 | 3.95× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.5 | 875.0 | 3.95× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,145.5 | 542.0 | 3.96× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,125.0 | 1,042.0 | 3.96× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,125.0 | 1,041.5 | 3.96× faster |
| Arguments: fromiter count | 512 Python integers | 6,104.1 | 1,537.5 | 3.97× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,209.0 | 1,562.5 | 3.97× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,125.0 | 1,541.0 | 3.97× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 167.0 | 3.99× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,667.0 | 1,417.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,500.0 | 875.0 | 4.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 750.0 | 4.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 125.0 | 4.00× faster |
| in-place mod | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place mod | 1,024 elements | 2,000.0 | 500.0 | 4.00× faster |
| in-place bitwise and | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place bitwise or | 3 elements | 500.0 | 125.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,333.0 | 333.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,333.5 | 333.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 666.0 | 166.0 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 666.0 | 166.0 | 4.01× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 542.5 | 135.2 | 4.01× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,687.5 | 1,416.5 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 667.0 | 166.0 | 4.02× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,125.0 | 1,520.5 | 4.03× faster |
| ravel multi index | 3 elements | 602.7 | 149.6 | 4.03× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 530.0 | 131.5 | 4.03× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 547.1 | 135.5 | 4.04× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,208.0 | 791.0 | 4.06× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,647.9 | 406.2 | 4.06× faster |
| Output reuse: less | 512 × 3, float64 | 964.6 | 237.5 | 4.06× faster |
| 2D vector addition | indexed row, tuple as right operand | 525.5 | 129.2 | 4.07× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 524.1 | 128.8 | 4.07× faster |
| Output reuse: greater | 512 × 3, float64 | 966.7 | 237.5 | 4.07× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,208.5 | 542.0 | 4.07× faster |
| Arguments: searchsorted right | 8 elements | 645.9 | 158.3 | 4.08× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,875.0 | 459.0 | 4.08× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 519.1 | 127.0 | 4.09× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,670.8 | 408.4 | 4.09× faster |
| 3D vector addition | indexed row, tuple as left operand | 548.4 | 134.0 | 4.09× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 854.5 | 4.10× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,416.0 | 2,541.0 | 4.10× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 787.5 | 191.7 | 4.11× faster |
| broadcast shapes | 3 elements | 773.1 | 188.1 | 4.11× faster |
| integer true divide | 3 elements, int64 | 526.1 | 127.7 | 4.12× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,250.0 | 2,000.0 | 4.12× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,291.0 | 312.5 | 4.13× faster |
| broadcast shapes | 1,024 elements | 777.9 | 187.7 | 4.14× faster |
| Arguments: ones like shape | 8 × 3, float64 | 812.5 | 195.8 | 4.15× faster |
| fromiter | 1,024 elements | 11,786.5 | 2,834.4 | 4.16× faster |
| argmax | 1,024 elements | 1,289.4 | 309.6 | 4.16× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,041.5 | 250.0 | 4.17× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,125.0 | 750.0 | 4.17× faster |
| Output reuse: right shift | 8 × 3, int64 | 468.8 | 112.5 | 4.17× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,129.1 | 270.9 | 4.17× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,042.0 | 250.0 | 4.17× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 470.8 | 112.5 | 4.18× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 470.8 | 112.5 | 4.18× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 470.8 | 112.5 | 4.18× faster |
| Output reuse: left shift | 8 × 3, int64 | 470.9 | 112.5 | 4.19× faster |
| Output reuse: equal | 512 × 3, float64 | 960.5 | 229.2 | 4.19× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,231.2 | 770.9 | 4.19× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,114.6 | 504.2 | 4.19× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 513.4 | 122.3 | 4.20× faster |
| 3D vector addition | indexed row, tuple as right operand | 548.0 | 130.5 | 4.20× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 543.1 | 129.1 | 4.21× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 548.5 | 130.1 | 4.22× faster |
| Output reuse: less equal | 512 × 3, float64 | 966.7 | 229.2 | 4.22× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,437.5 | 2,000.0 | 4.22× faster |
| integer divide | 3 elements, int64 | 539.3 | 127.7 | 4.22× faster |
| Output reuse: hypot | 512 × 3, float64 | 3,381.3 | 800.0 | 4.23× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,838.3 | 4,686.2 | 4.23× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,064.5 | 487.5 | 4.23× faster |
| Output reuse: greater equal | 512 × 3, float64 | 970.8 | 229.2 | 4.24× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,708.0 | 875.0 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 708.0 | 167.0 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 708.5 | 167.0 | 4.24× faster |
| cumsum | 1,024 elements | 4,439.0 | 1,045.2 | 4.25× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,416.0 | 333.0 | 4.25× faster |
| interp.unordered | 3 elements | 495.4 | 116.5 | 4.25× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 333.0 | 4.26× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,417.0 | 333.0 | 4.26× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,408.4 | 329.1 | 4.28× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,250.0 | 292.0 | 4.28× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,250.0 | 1,458.5 | 4.29× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,750.0 | 875.0 | 4.29× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,250.0 | 291.5 | 4.29× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,666.5 | 854.5 | 4.29× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,375.0 | 1,250.0 | 4.30× faster |
| Arguments: full like shape | 8 × 3, float64 | 825.0 | 191.7 | 4.30× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 537.1 | 124.7 | 4.31× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,770.5 | 875.0 | 4.31× faster |
| Array method: mean | 1,024 elements | 1,387.1 | 321.7 | 4.31× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,150.0 | 266.7 | 4.31× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,150.0 | 266.7 | 4.31× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,437.5 | 333.0 | 4.32× faster |
| Array method: sum | 3 elements | 381.3 | 88.3 | 4.32× faster |
| ptp | 1,024 elements | 1,486.7 | 344.2 | 4.32× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,604.5 | 834.0 | 4.32× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,262.5 | 754.2 | 4.33× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,791.5 | 875.0 | 4.33× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,417.0 | 1,250.0 | 4.33× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,708.5 | 625.0 | 4.33× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 542.0 | 125.0 | 4.34× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 542.0 | 125.0 | 4.34× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,083.0 | 479.5 | 4.34× faster |
| bincount | 1,024 elements | 1,549.4 | 356.5 | 4.35× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,029.2 | 466.7 | 4.35× faster |
| interp | 3 elements | 498.5 | 114.6 | 4.35× faster |
| identity | 2 × 2 | 909.2 | 208.8 | 4.35× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,541.0 | 583.0 | 4.36× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,542.0 | 583.0 | 4.36× faster |
| Array protocol: iter | 1,024 int64 elements | 20,095.4 | 4,608.0 | 4.36× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,459.0 | 334.0 | 4.37× faster |
| array split | 1,024 elements | 3,508.1 | 801.7 | 4.38× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,459.0 | 333.0 | 4.38× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,375.0 | 541.0 | 4.39× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,375.0 | 541.0 | 4.39× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,191.7 | 954.2 | 4.39× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 916.0 | 208.5 | 4.39× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 604.2 | 137.5 | 4.39× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 917.0 | 208.5 | 4.40× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,541.0 | 2,167.0 | 4.40× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 916.0 | 208.0 | 4.40× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,042.0 | 917.0 | 4.41× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 917.0 | 208.0 | 4.41× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,041.5 | 916.5 | 4.41× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 11,042.0 | 2,500.0 | 4.42× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,209.0 | 500.0 | 4.42× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,583.0 | 584.0 | 4.42× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,291.5 | 292.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,292.0 | 292.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,291.0 | 291.5 | 4.43× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,583.0 | 583.0 | 4.43× faster |
| meshgrid | two 3-element vectors | 5,831.9 | 1,315.8 | 4.43× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,292.0 | 291.5 | 4.43× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,292.0 | 291.0 | 4.44× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,292.0 | 291.0 | 4.44× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,479.5 | 333.0 | 4.44× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,479.5 | 333.0 | 4.44× faster |
| split | 1,024 elements | 3,822.3 | 853.8 | 4.48× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,708.0 | 604.5 | 4.48× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,520.5 | 562.5 | 4.48× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 750.0 | 167.0 | 4.49× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 750.0 | 167.0 | 4.49× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 333.5 | 4.50× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,250.0 | 500.0 | 4.50× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,625.0 | 583.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| matmul | 3 elements | 516.7 | 114.6 | 4.51× faster |
| integer operator.true divide | 3 elements, int64 | 546.7 | 121.1 | 4.51× faster |
| array split | 3 elements | 3,020.4 | 666.2 | 4.53× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,973.0 | 1,095.9 | 4.54× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,729.5 | 1,042.0 | 4.54× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,333.0 | 292.0 | 4.57× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,667.0 | 584.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,334.0 | 292.0 | 4.57× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,114.5 | 462.5 | 4.57× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,667.0 | 583.0 | 4.57× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,625.0 | 791.0 | 4.58× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,334.0 | 291.0 | 4.58× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 667.0 | 145.5 | 4.58× faster |
| broadcast to | 3 elements | 1,402.5 | 305.4 | 4.59× faster |
| broadcast to | 1,024 elements | 1,405.0 | 304.2 | 4.62× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,541.5 | 333.0 | 4.63× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,125.0 | 458.0 | 4.64× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,520.5 | 542.0 | 4.65× faster |
| ones like | 1,024 elements | 860.8 | 184.6 | 4.66× faster |
| indices | 32 × 32 | 2,067.9 | 443.3 | 4.66× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,333.0 | 500.0 | 4.67× faster |
| 2D vector addition | existing row, tuple as right operand | 450.7 | 96.3 | 4.68× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,541.0 | 542.0 | 4.69× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,541.0 | 542.0 | 4.69× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,541.5 | 542.0 | 4.69× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,541.5 | 542.0 | 4.69× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,562.5 | 333.0 | 4.69× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,562.5 | 545.8 | 4.69× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,500.0 | 958.0 | 4.70× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,233.3 | 475.0 | 4.70× faster |
| split | 3 elements | 3,374.6 | 716.9 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,375.0 | 292.0 | 4.71× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,375.0 | 292.0 | 4.71× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,354.5 | 500.0 | 4.71× faster |
| prod | 1,024 elements | 2,160.4 | 458.3 | 4.71× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 438.1 | 92.9 | 4.72× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,750.0 | 583.0 | 4.72× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,750.0 | 583.0 | 4.72× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 291.5 | 4.72× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,375.0 | 291.0 | 4.73× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,375.0 | 291.0 | 4.73× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,562.5 | 542.0 | 4.73× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,166.5 | 458.0 | 4.73× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,562.5 | 541.5 | 4.73× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,958.0 | 625.0 | 4.73× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,479.5 | 312.5 | 4.73× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,341.7 | 283.3 | 4.74× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,542.0 | 958.5 | 4.74× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,852.1 | 1,445.8 | 4.74× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,583.0 | 334.0 | 4.74× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,560.4 | 329.2 | 4.74× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,375.0 | 500.0 | 4.75× faster |
| full | 3 elements | 473.8 | 99.6 | 4.76× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 448.7 | 94.2 | 4.76× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,583.0 | 542.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,583.0 | 542.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,583.5 | 542.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,583.0 | 541.5 | 4.77× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 792.0 | 166.0 | 4.77× faster |
| 2D vector subtraction | existing row, tuple as right operand | 445.7 | 93.4 | 4.77× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,583.0 | 541.0 | 4.77× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,129.2 | 445.8 | 4.78× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,292.0 | 270.5 | 4.78× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,395.5 | 292.0 | 4.78× faster |
| in-place right shift | 3 elements | 500.0 | 104.5 | 4.78× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,395.5 | 291.5 | 4.79× faster |
| 2D vector subtraction | existing row, tuple as left operand | 449.1 | 93.7 | 4.79× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 312.5 | 4.80× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 312.5 | 4.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 312.5 | 4.80× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 32,691.7 | 6,806.2 | 4.80× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 453.3 | 94.3 | 4.81× faster |
| where | 3 elements | 519.3 | 108.0 | 4.81× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,604.5 | 541.0 | 4.81× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,812.5 | 584.0 | 4.82× faster |
| zeros like | 1,024 elements | 822.6 | 170.5 | 4.82× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,020.5 | 625.0 | 4.83× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,229.5 | 875.0 | 4.83× faster |
| 3D vector addition | existing row, tuple as right operand | 474.2 | 98.1 | 4.83× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,858.4 | 1,004.2 | 4.84× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,416.0 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,416.5 | 292.0 | 4.85× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,042.0 | 833.0 | 4.85× faster |
| full like | 3 elements | 579.4 | 119.4 | 4.85× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,416.0 | 291.5 | 4.86× faster |
| 2D vector addition | existing row, tuple as left operand | 453.3 | 93.3 | 4.86× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 461.1 | 94.9 | 4.86× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,417.0 | 291.5 | 4.86× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,417.0 | 291.5 | 4.86× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,458.5 | 917.0 | 4.86× faster |
| zeros like: dtype=float | 512 elements | 810.4 | 166.6 | 4.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,416.0 | 291.0 | 4.87× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,416.0 | 291.0 | 4.87× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,416.0 | 291.0 | 4.87× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,416.0 | 291.0 | 4.87× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,416.5 | 291.0 | 4.87× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,417.0 | 291.0 | 4.87× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,250.0 | 667.0 | 4.87× faster |
| 2D vector cross product | pre-existing rows | 305.1 | 62.6 | 4.87× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,250.0 | 666.5 | 4.88× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,458.5 | 709.0 | 4.88× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 775.0 | 158.3 | 4.90× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 439.7 | 89.7 | 4.90× faster |
| vecdot | 3 elements | 469.0 | 95.6 | 4.91× faster |
| flatnonzero | 1,024 elements | 2,642.7 | 537.5 | 4.92× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,666.5 | 542.0 | 4.92× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,667.0 | 542.0 | 4.92× faster |
| nonzero | 1,024 elements | 2,387.7 | 485.2 | 4.92× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,437.5 | 292.0 | 4.92× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,437.5 | 292.0 | 4.92× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,437.5 | 292.0 | 4.92× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,437.5 | 292.0 | 4.92× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 473.7 | 96.2 | 4.92× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 10,875.0 | 2,208.0 | 4.93× faster |
| 3D vector subtraction | existing row, tuple as left operand | 472.9 | 96.0 | 4.93× faster |
| zeros like: dtype=int | 512 elements | 820.8 | 166.6 | 4.93× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,667.0 | 541.0 | 4.93× faster |
| 3D vector subtraction | existing row, tuple as right operand | 471.4 | 95.6 | 4.93× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 708.0 | 4.94× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,541.5 | 917.0 | 4.95× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 604.5 | 4.96× faster |
| sum | 1,024 elements | 1,042.4 | 209.9 | 4.97× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,879.2 | 579.2 | 4.97× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 475.6 | 95.5 | 4.98× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,458.5 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.5 | 292.0 | 4.99× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,458.5 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,250.0 | 250.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 291.5 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,458.0 | 291.5 | 5.00× faster |
| 3D vector addition | existing row, tuple as left operand | 475.7 | 95.1 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.5 | 291.5 | 5.00× faster |
| mod | 1,024 elements | 5,191.5 | 1,037.4 | 5.00× faster |
| remainder | 1,024 elements | 5,190.7 | 1,037.1 | 5.01× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,354.5 | 270.5 | 5.01× faster |
| repeat | 3 elements | 566.5 | 113.1 | 5.01× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,902.0 | 579.2 | 5.01× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,459.0 | 291.0 | 5.01× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,459.0 | 291.0 | 5.01× faster |
| std | 1,024 elements | 5,442.7 | 1,085.2 | 5.02× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,750.0 | 1,937.5 | 5.03× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,042.0 | 604.5 | 5.03× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,958.5 | 584.0 | 5.07× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,479.5 | 292.0 | 5.07× faster |
| integer operator.matmul | 3 elements, int64 | 492.7 | 97.2 | 5.07× faster |
| Output reuse: round | 8 × 3, float64 | 612.5 | 120.8 | 5.07× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 464.5 | 91.6 | 5.07× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,479.5 | 291.5 | 5.08× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 270.5 | 5.08× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,818.8 | 554.1 | 5.09× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 29,706.2 | 5,816.7 | 5.11× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,979.0 | 583.0 | 5.11× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,260.5 | 441.6 | 5.12× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,042.0 | 1,959.0 | 5.13× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 584.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 875.0 | 5.14× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 291.5 | 5.15× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 291.5 | 5.15× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 583.0 | 5.15× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,822.9 | 354.2 | 5.15× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 291.0 | 5.15× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 291.0 | 5.15× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 291.0 | 5.15× faster |
| Arguments: take clip | 512 × 3, float64 | 4,468.8 | 866.7 | 5.16× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,395.5 | 270.5 | 5.16× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,291.5 | 250.0 | 5.17× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,937.5 | 375.0 | 5.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,292.0 | 250.0 | 5.17× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,658.3 | 320.8 | 5.17× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,750.0 | 917.0 | 5.18× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,375.0 | 458.0 | 5.19× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,541.5 | 875.0 | 5.19× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,625.0 | 312.5 | 5.20× faster |
| amax | 1,024 elements | 913.3 | 175.5 | 5.20× faster |
| amin | 1,024 elements | 912.9 | 175.4 | 5.20× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,520.5 | 292.0 | 5.21× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,041.5 | 584.0 | 5.21× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,521.0 | 292.0 | 5.21× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,959.0 | 375.0 | 5.22× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,833.0 | 541.0 | 5.24× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,416.5 | 270.5 | 5.24× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,417.0 | 270.5 | 5.24× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 270.5 | 5.24× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 30,295.9 | 5,781.3 | 5.24× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,625.0 | 500.0 | 5.25× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,416.0 | 459.0 | 5.26× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,833.5 | 916.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,541.5 | 292.0 | 5.28× faster |
| clip | 1,024 elements | 1,881.0 | 356.2 | 5.28× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,542.0 | 291.0 | 5.30× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,508.3 | 283.4 | 5.32× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,667.0 | 500.0 | 5.33× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,333.5 | 250.0 | 5.33× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,229.0 | 417.0 | 5.35× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,563.0 | 292.0 | 5.35× faster |
| Output reuse: stack | 512 × 3, float64 | 6,141.7 | 1,143.7 | 5.37× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,625.0 | 1,792.0 | 5.37× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,917.0 | 542.0 | 5.38× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,417.0 | 1,000.0 | 5.42× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,583.0 | 292.0 | 5.42× faster |
| Array method: all | 3 elements | 644.3 | 118.2 | 5.45× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,875.0 | 708.0 | 5.47× faster |
| Array method: any | 1,024 elements | 1,123.5 | 205.0 | 5.48× faster |
| random.randint | 1,024 elements | 8,386.7 | 1,530.0 | 5.48× faster |
| zeros like: dtype=float | 8 elements | 708.4 | 129.2 | 5.48× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,834.0 | 1,792.0 | 5.49× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,979.5 | 542.0 | 5.50× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,354.5 | 792.0 | 5.50× faster |
| zeros like: dtype=bool | 8 elements | 710.4 | 129.2 | 5.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,208.5 | 583.5 | 5.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,375.0 | 250.0 | 5.50× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,437.5 | 625.0 | 5.50× faster |
| zeros like: dtype=int | 8 elements | 712.5 | 129.2 | 5.51× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,875.0 | 520.5 | 5.52× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,375.0 | 792.0 | 5.52× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 270.5 | 5.55× faster |
| zeros like: dtype=bool | 512 elements | 762.5 | 137.5 | 5.55× faster |
| interp.unordered | 1,024 elements | 51,963.3 | 9,363.5 | 5.55× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,408.3 | 433.4 | 5.56× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,529.1 | 275.0 | 5.56× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,508.4 | 270.9 | 5.57× faster |
| linspace: dtype=float64 | 512 samples | 3,016.6 | 541.6 | 5.57× faster |
| ravel multi index | 1,024 elements | 3,612.7 | 648.5 | 5.57× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,789.6 | 500.0 | 5.58× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,959.0 | 708.0 | 5.59× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,333.0 | 417.0 | 5.59× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,333.5 | 416.0 | 5.61× faster |
| radians | 1,024 elements | 1,270.1 | 226.0 | 5.62× faster |
| rad2deg | 1,024 elements | 1,265.8 | 224.0 | 5.65× faster |
| deg2rad | 1,024 elements | 1,270.9 | 224.5 | 5.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,416.0 | 250.0 | 5.66× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,416.0 | 250.0 | 5.66× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,416.0 | 250.0 | 5.66× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,416.5 | 250.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,416.5 | 250.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,375.0 | 417.0 | 5.70× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,375.0 | 417.0 | 5.70× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,375.0 | 417.0 | 5.70× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 10,583.0 | 1,854.5 | 5.71× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,391.7 | 768.8 | 5.71× faster |
| degrees | 1,024 elements | 1,271.2 | 221.9 | 5.73× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,437.5 | 250.0 | 5.75× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,125.0 | 541.0 | 5.78× faster |
| Output reuse: amin | 512 × 3, float64 | 6,650.0 | 1,150.0 | 5.78× faster |
| fabs | 1,024 elements | 1,263.5 | 218.5 | 5.78× faster |
| tile | 1,024 elements | 1,880.6 | 323.5 | 5.81× faster |
| argmax | 3 elements | 603.5 | 103.7 | 5.82× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,023.0 | 1,204.2 | 5.83× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,459.0 | 250.0 | 5.84× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,417.0 | 583.0 | 5.86× faster |
| Array method: mean | 3 elements | 1,176.7 | 200.6 | 5.87× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,916.0 | 667.0 | 5.87× faster |
| argmin | 3 elements | 609.8 | 103.7 | 5.88× faster |
| Output reuse: sum | 8 × 3, float64 | 1,179.1 | 200.0 | 5.90× faster |
| argwhere | 1,024 elements | 3,752.3 | 636.4 | 5.90× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,459.0 | 417.0 | 5.90× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,958.5 | 500.0 | 5.92× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 2,959.0 | 500.0 | 5.92× faster |
| searchsorted | 3 elements | 570.6 | 96.3 | 5.93× faster |
| in-place floor divide | 3 elements | 500.0 | 84.0 | 5.95× faster |
| in-place bitwise xor | 3 elements | 500.0 | 84.0 | 5.95× faster |
| in-place left shift | 3 elements | 500.0 | 84.0 | 5.95× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,193.7 | 200.0 | 5.97× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,195.9 | 366.6 | 5.99× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 417.0 | 6.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,250.0 | 542.0 | 6.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 250.0 | 6.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 950.0 | 158.3 | 6.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 583.0 | 6.00× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,781.2 | 1,295.8 | 6.00× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,160.4 | 358.4 | 6.03× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,766.7 | 291.7 | 6.06× faster |
| unique: return index | 512 elements | 13,641.7 | 2,250.0 | 6.06× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 6,083.0 | 1,000.0 | 6.08× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 6,083.0 | 1,000.0 | 6.08× faster |
| operator.matmul | 3 elements | 510.8 | 83.3 | 6.13× faster |
| Output reuse: radians | 512 × 3, float64 | 1,766.6 | 287.5 | 6.14× faster |
| inner | 3 elements | 476.2 | 77.3 | 6.16× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,541.7 | 412.5 | 6.16× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,583.0 | 416.0 | 6.21× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,314.6 | 533.3 | 6.22× faster |
| hstack | 3 elements | 844.5 | 135.8 | 6.22× faster |
| around | 3 elements | 607.3 | 97.5 | 6.23× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,408.3 | 385.5 | 6.25× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,102.1 | 175.0 | 6.30× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,625.0 | 416.0 | 6.31× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,625.0 | 416.0 | 6.31× faster |
| argsort | 3 elements, non-monotonic | 732.7 | 114.8 | 6.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,666.0 | 417.0 | 6.39× faster |
| Output reuse: prod | 8 × 3, float64 | 1,145.9 | 179.2 | 6.39× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,333.0 | 208.0 | 6.41× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,334.0 | 208.0 | 6.41× faster |
| Output reuse: take | 8 × 3, float64 | 1,016.7 | 158.4 | 6.42× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,084.0 | 792.0 | 6.42× faster |
| mean | 1,024 elements | 1,569.0 | 243.5 | 6.44× faster |
| Output reuse: remainder | 512 × 3, float64 | 8,679.2 | 1,345.8 | 6.45× faster |
| Output reuse: amax | 8 × 3, float64 | 1,237.5 | 191.6 | 6.46× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 541.0 | 6.47× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 5,125.0 | 792.0 | 6.47× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,708.5 | 416.5 | 6.50× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,658.4 | 254.2 | 6.52× faster |
| linspace: dtype=int64 | 512 samples | 3,808.4 | 583.4 | 6.53× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 458.0 | 6.55× faster |
| dot | 3 elements | 363.5 | 55.4 | 6.56× faster |
| 3D vector dot product | pre-existing rows | 364.3 | 55.4 | 6.58× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,667.0 | 708.0 | 6.59× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,021.0 | 458.0 | 6.60× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,612.5 | 850.0 | 6.60× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,375.0 | 208.0 | 6.61× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,375.0 | 208.0 | 6.61× faster |
| diagflat | 32 elements | 2,553.3 | 384.6 | 6.64× faster |
| 2D vector dot product | pre-existing rows | 363.2 | 54.7 | 6.64× faster |
| ones | 3 elements | 539.6 | 80.9 | 6.67× faster |
| Output reuse: logical xor | 8 × 3, float64 | 933.3 | 139.5 | 6.69× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,220.8 | 779.2 | 6.70× faster |
| unique: return index | 8 elements | 2,656.2 | 395.8 | 6.71× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 1,959.0 | 291.0 | 6.73× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,666.5 | 395.5 | 6.74× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,812.5 | 417.0 | 6.74× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,416.5 | 209.0 | 6.78× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,104.5 | 458.0 | 6.78× faster |
| Output reuse: any | 8 × 3, float64 | 1,162.5 | 170.8 | 6.81× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,416.0 | 208.0 | 6.81× faster |
| Arguments: unique options | 512 elements | 20,127.1 | 2,956.2 | 6.81× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,416.5 | 208.0 | 6.81× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,417.0 | 208.0 | 6.81× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,417.0 | 208.0 | 6.81× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,708.5 | 250.0 | 6.83× faster |
| Output reuse: all | 8 × 3, float64 | 1,170.9 | 170.8 | 6.86× faster |
| Output reuse: amin | 8 × 3, float64 | 1,229.2 | 179.2 | 6.86× faster |
| Output reuse: all | 512 × 3, float64 | 4,489.6 | 654.2 | 6.86× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,470.8 | 1,810.4 | 6.89× faster |
| Output reuse: logical and | 8 × 3, float64 | 947.9 | 137.5 | 6.89× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,458.5 | 500.0 | 6.92× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,333.0 | 625.0 | 6.93× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,181.2 | 1,752.1 | 6.95× faster |
| round | 3 elements | 588.6 | 84.5 | 6.97× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,141.7 | 1,741.7 | 6.97× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.5 | 208.5 | 7.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.0 | 208.0 | 7.01× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,917.0 | 416.0 | 7.01× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,041.0 | 291.0 | 7.01× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,041.0 | 291.0 | 7.01× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,459.0 | 208.0 | 7.01× faster |
| isclose | 1,024 elements | 9,639.4 | 1,364.4 | 7.06× faster |
| Output reuse: fabs | 512 × 3, float64 | 1,766.7 | 250.0 | 7.07× faster |
| ones like | 3 elements | 695.8 | 98.3 | 7.08× faster |
| Output reuse: logical or | 8 × 3, float64 | 945.8 | 133.4 | 7.09× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,958.0 | 417.0 | 7.09× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,250.0 | 458.0 | 7.10× faster |
| linspace: dtype=bool | 512 samples | 3,400.0 | 479.1 | 7.10× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,462.5 | 345.8 | 7.12× faster |
| squared length | 3 elements | 382.3 | 53.6 | 7.13× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,175.0 | 304.1 | 7.15× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,291.0 | 458.5 | 7.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,083.5 | 708.0 | 7.18× faster |
| 2D vector squared length | pre-existing rows | 381.8 | 53.1 | 7.19× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 417.0 | 7.19× faster |
| argmin | 1,024 elements | 1,293.5 | 179.6 | 7.20× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,104.5 | 708.0 | 7.21× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 208.0 | 7.21× faster |
| 3D vector squared length | pre-existing rows | 388.1 | 53.7 | 7.23× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,435.4 | 335.5 | 7.26× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,750.0 | 1,604.5 | 7.32× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 5,854.0 | 792.0 | 7.39× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 50,043.7 | 6,758.4 | 7.40× faster |
| linspace: dtype=float64 | 8 samples | 2,589.6 | 348.0 | 7.44× faster |
| allclose | 1,024 elements | 10,637.9 | 1,424.4 | 7.47× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,583.0 | 479.0 | 7.48× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,810.4 | 375.0 | 7.49× faster |
| linspace: dtype=int64 | 8 samples | 2,983.3 | 395.9 | 7.54× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,459.0 | 459.0 | 7.54× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,508.3 | 200.0 | 7.54× faster |
| outer | 3 elements | 1,083.3 | 143.3 | 7.56× faster |
| isposinf | 1,024 elements | 1,449.2 | 191.0 | 7.59× faster |
| ptp | 3 elements | 1,281.2 | 168.1 | 7.62× faster |
| cumsum | 3 elements | 846.7 | 111.0 | 7.63× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,833.0 | 500.0 | 7.67× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 375.0 | 7.67× faster |
| vector norm: ord=1, axis=0 | 8 elements | 960.4 | 125.0 | 7.68× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,541.0 | 458.0 | 7.73× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,514.6 | 195.8 | 7.74× faster |
| Array protocol: contains | 1,024 int64 elements | 1,157.6 | 149.1 | 7.76× faster |
| nansum | 1,024 elements, finite/NaN | 4,136.9 | 531.2 | 7.79× faster |
| unique: return index, return counts, return inverse | 512 elements | 20,906.2 | 2,683.3 | 7.79× faster |
| Arguments: interp period | 8 elements | 5,370.9 | 687.5 | 7.81× faster |
| random.uniform | 3 elements | 1,055.2 | 135.0 | 7.82× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,292.0 | 417.0 | 7.89× faster |
| Arguments: index memoryview | 8 × 3, float64 | 970.8 | 120.8 | 8.04× faster |
| zeros like | 3 elements | 638.6 | 79.1 | 8.07× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,041.0 | 375.0 | 8.11× faster |
| outer | 1,024 elements | 8,699.0 | 1,069.6 | 8.13× faster |
| isneginf | 3 elements | 784.6 | 96.0 | 8.17× faster |
| linspace: endpoint=False | 512 samples | 2,658.4 | 325.0 | 8.18× faster |
| linspace: retstep=True | 512 samples | 2,864.6 | 350.0 | 8.18× faster |
| 3D vector squared distance | pre-existing rows | 630.8 | 77.0 | 8.19× faster |
| squared distance | 3 elements | 629.4 | 76.7 | 8.21× faster |
| Output reuse: isneginf | 8 × 3, float64 | 820.8 | 100.0 | 8.21× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,129.2 | 137.5 | 8.21× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,250.0 | 395.5 | 8.22× faster |
| cross | 1,024 × 3 | 14,878.3 | 1,802.3 | 8.26× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,521.0 | 667.0 | 8.28× faster |
| prod | 3 elements | 848.7 | 102.5 | 8.28× faster |
| Output reuse: any | 512 × 3, float64 | 4,162.5 | 500.0 | 8.32× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,125.0 | 375.0 | 8.33× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,633.3 | 195.9 | 8.34× faster |
| linspace: dtype=bool | 8 samples | 2,752.1 | 329.2 | 8.36× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,750.0 | 209.0 | 8.37× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,643.8 | 195.8 | 8.40× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,104.2 | 131.3 | 8.41× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,854.5 | 458.0 | 8.42× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,584.0 | 1,375.0 | 8.42× faster |
| diagflat | 3 elements | 2,251.9 | 266.9 | 8.44× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,167.0 | 375.0 | 8.45× faster |
| 2D vector squared distance | pre-existing rows | 629.4 | 74.5 | 8.45× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,233.3 | 145.9 | 8.45× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,462.5 | 643.7 | 8.49× faster |
| any | 3 elements | 1,092.5 | 128.1 | 8.53× faster |
| indices | 2 × 2 | 1,507.5 | 176.2 | 8.56× faster |
| cumprod | 3 elements | 819.3 | 95.7 | 8.56× faster |
| linspace: retstep=True | 8 samples | 2,418.8 | 281.2 | 8.60× faster |
| in-place floor divide | 1,024 elements | 1,791.0 | 208.0 | 8.61× faster |
| linspace: endpoint=False | 8 samples | 2,222.9 | 254.2 | 8.74× faster |
| Output reuse: take | 512 × 3, float64 | 3,893.7 | 441.7 | 8.82× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,291.5 | 250.0 | 9.17× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,292.0 | 250.0 | 9.17× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,208.0 | 458.0 | 9.19× faster |
| interp.periodic | 3 elements | 5,197.7 | 562.9 | 9.23× faster |
| 3D vector distance | pre-existing rows | 960.7 | 103.3 | 9.30× faster |
| distance | 3 elements | 961.8 | 103.2 | 9.32× faster |
| sum | 3 elements | 844.9 | 89.2 | 9.47× faster |
| amax | 3 elements | 819.0 | 86.4 | 9.48× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,318.8 | 350.0 | 9.48× faster |
| linspace | 1,024 elements | 2,970.0 | 312.1 | 9.52× faster |
| 2D vector distance | pre-existing rows | 960.0 | 100.5 | 9.55× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,154.2 | 225.0 | 9.57× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,200.0 | 125.0 | 9.60× faster |
| amin | 3 elements | 820.1 | 85.1 | 9.64× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,172.9 | 225.0 | 9.66× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,083.5 | 625.0 | 9.73× faster |
| roll | 1,024 elements | 3,477.7 | 355.2 | 9.79× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,145.5 | 625.0 | 9.83× faster |
| clip | 3 elements | 1,154.1 | 117.2 | 9.85× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,050.0 | 104.1 | 10.09× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,208.0 | 417.0 | 10.09× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,687.5 | 167.0 | 10.10× faster |
| isposinf | 3 elements | 993.1 | 97.3 | 10.21× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,417.0 | 625.0 | 10.27× faster |
| Output reuse: mean | 8 × 3, float64 | 2,060.4 | 200.0 | 10.30× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,042.0 | 583.5 | 10.35× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,641.7 | 158.3 | 10.37× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,083.5 | 584.0 | 10.42× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,808.4 | 172.9 | 10.46× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,334.0 | 583.0 | 10.86× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,335.4 | 675.0 | 10.87× faster |
| linalg.norm | 3 elements | 673.6 | 61.7 | 10.92× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,396.0 | 584.0 | 10.95× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,396.0 | 583.5 | 10.96× faster |
| 3D vector length (norm) | pre-existing rows | 678.5 | 61.7 | 11.00× faster |
| mean | 3 elements | 1,366.7 | 123.1 | 11.10× faster |
| 2D vector length (norm) | pre-existing rows | 676.8 | 60.7 | 11.15× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,333.5 | 208.0 | 11.22× faster |
| random.randint | 3 elements | 2,152.1 | 188.1 | 11.44× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,416.0 | 208.5 | 11.59× faster |
| any | 1,024 elements | 1,490.8 | 128.3 | 11.62× faster |
| interp | 1,024 elements | 4,851.0 | 417.1 | 11.63× faster |
| nansum | 3 elements, finite/NaN | 2,087.3 | 179.0 | 11.66× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,487.5 | 120.9 | 12.30× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 15,118.8 | 1,223.0 | 12.36× faster |
| all | 3 elements | 1,056.7 | 84.4 | 12.52× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,750.0 | 458.0 | 12.55× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,791.0 | 458.0 | 12.64× faster |
| unique: return counts | 8 elements | 4,408.3 | 347.9 | 12.67× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,529.2 | 197.9 | 12.78× faster |
| Output reuse: var | 8 × 3, float64 | 4,987.5 | 389.6 | 12.80× faster |
| roll | 3 elements | 3,272.1 | 254.0 | 12.88× faster |
| linalg.det | 3 × 3 | 1,428.9 | 110.4 | 12.94× faster |
| determinant | 3 × 3 | 1,442.0 | 110.4 | 13.06× faster |
| Output reuse: std | 8 × 3, float64 | 5,291.7 | 400.0 | 13.23× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,868.7 | 2,320.8 | 13.30× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,146.0 | 458.0 | 13.42× faster |
| argwhere | 3 elements | 1,256.0 | 93.5 | 13.43× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,167.0 | 458.0 | 13.47× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,729.0 | 417.0 | 13.74× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,687.5 | 558.3 | 13.77× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,750.0 | 417.0 | 13.79× faster |
| tile | 3 elements | 1,620.6 | 116.7 | 13.89× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 31,472.9 | 2,254.2 | 13.96× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,868.8 | 133.3 | 14.02× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,270.5 | 375.0 | 14.05× faster |
| normalize | 3 elements | 1,082.4 | 76.8 | 14.09× faster |
| Arguments: unique equal nan | 8 elements | 4,350.0 | 308.4 | 14.11× faster |
| linspace | 3 elements | 2,276.8 | 160.0 | 14.23× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,979.5 | 208.0 | 14.32× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,416.0 | 167.0 | 14.47× faster |
| 3D vector normalization | pre-existing rows | 1,123.4 | 77.2 | 14.55× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,883.3 | 2,322.9 | 14.59× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,577.1 | 1,879.2 | 14.67× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,125.0 | 417.0 | 14.69× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,639.5 | 1,879.2 | 14.71× faster |
| unique with inverse indices | 8 elements, int64, reversed | 4,917.0 | 333.0 | 14.77× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,167.0 | 417.0 | 14.79× faster |
| 2D vector normalization | pre-existing rows | 1,118.5 | 75.5 | 14.81× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 4,937.5 | 333.0 | 14.83× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,806.2 | 454.1 | 14.99× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,058.4 | 1,845.9 | 15.20× faster |
| Arguments: unique options | 8 elements | 7,531.2 | 491.7 | 15.32× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,435.4 | 1,854.1 | 15.34× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,166.7 | 329.1 | 15.70× faster |
| Output reuse: ptp | 512 × 3, float64 | 12,766.7 | 812.5 | 15.71× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,570.8 | 1,608.3 | 15.90× faster |
| nanmax | 3 elements, finite/NaN | 1,516.5 | 94.6 | 16.03× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,337.5 | 145.8 | 16.03× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,354.0 | 333.0 | 16.08× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,883.3 | 1,604.1 | 16.14× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,396.0 | 334.0 | 16.16× faster |
| Arguments: var correction | 8 × 3, float64 | 5,131.3 | 316.6 | 16.21× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,437.5 | 333.0 | 16.33× faster |
| nanmin | 3 elements, finite/NaN | 1,515.2 | 91.9 | 16.49× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,500.0 | 333.5 | 16.49× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,450.0 | 329.2 | 16.56× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,125.0 | 187.5 | 16.67× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,297.5 | 1,634.2 | 16.70× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,014.5 | 300.0 | 16.71× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,406.2 | 1,579.2 | 16.72× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,583.0 | 333.5 | 16.74× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,625.0 | 334.0 | 16.84× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,712.5 | 1,575.0 | 16.96× faster |
| random.seed | seed value | 1,513.1 | 87.9 | 17.21× faster |
| Arguments: std correction | 8 × 3, float64 | 5,429.1 | 304.2 | 17.85× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,372.9 | 300.0 | 17.91× faster |
| Array protocol: contains | 3 int64 elements | 963.5 | 50.5 | 19.08× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,495.8 | 695.9 | 19.39× faster |
| unique | 3 elements | 3,708.0 | 185.6 | 19.98× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 52,414.6 | 2,295.9 | 22.83× faster |
| unique | 1,024 elements | 13,549.2 | 522.1 | 25.95× faster |
| std | 3 elements | 4,671.9 | 177.1 | 26.38× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 15,947.9 | 579.2 | 27.53× faster |
| sort | 1,024 elements, non-monotonic, repeated | 37,241.9 | 1,298.5 | 28.68× faster |
| unique: axis=0, return index | 8 × 2 | 12,864.6 | 433.3 | 29.69× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 18,002.1 | 604.2 | 29.79× faster |
| unique: axis=0, return counts | 512 × 2 | 126,493.8 | 3,958.3 | 31.96× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 174,664.6 | 5,400.0 | 32.35× faster |
| unique: axis=0, return counts | 8 × 2 | 14,658.3 | 441.7 | 33.19× faster |
| isclose | 3 elements | 7,340.0 | 219.2 | 33.49× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 141,410.4 | 4,041.7 | 34.99× faster |
| unique: axis=0, return index | 512 × 2 | 133,987.5 | 3,414.6 | 39.24× faster |
| allclose | 3 elements | 8,277.9 | 123.1 | 67.25× faster |
| cross | 3 elements | 9,530.0 | 85.4 | 111.59× faster |
| 3D vector cross product | pre-existing rows | 9,603.0 | 85.9 | 111.79× faster |
| Array protocol: repr | 3 int64 elements | 9,908.3 | 81.5 | 121.57× faster |
| coplanar | 4 points | 11,724.2 | 49.0 | 239.27× faster |
| coplanar | 1,024 points | 691,990.4 | 1,081.3 | 639.96× faster |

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
