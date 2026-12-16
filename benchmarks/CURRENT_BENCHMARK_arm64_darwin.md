# nvarray full benchmark (arm64, darwin)

**2026-12-16 07:10 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1987/1997**
Median nvarray vs NumPy: **3.30× faster** · Average nvarray vs NumPy: **4.97× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Array protocol: len **NumPy wins** | 3 int64 elements | 38.0 | 39.3 | 1.03× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 38.0 | 39.3 | 1.03× slower |
| exp **NumPy wins** | 1,024 elements | 2,750.6 | 2,801.9 | 1.02× slower |
| asarray **NumPy wins** | 3 elements | 58.5 | 59.0 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 58.3 | 58.7 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 58.8 | 59.2 | 1.01× slower |
| Output reuse: exp **NumPy wins** | 512 × 3, float64 | 3,968.8 | 3,987.5 | 1.00× slower |
| Output reuse: exp **NumPy wins** | 8 × 3, float64 | 304.1 | 304.2 | 1.00× slower |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 500.0 | same speed |
| asarray | 1,024 elements | 58.5 | 58.5 | same speed |
| Output reuse: arctan2 | 512 × 3, float64 | 10,016.7 | 9,931.3 | 1.01× faster |
| Output reuse: power | 512 × 3, float64 | 12,095.9 | 11,841.7 | 1.02× faster |
| Array method: reshape | 1,024 elements | 142.8 | 138.6 | 1.03× faster |
| Array method: tobytes | 1,024 elements | 219.2 | 206.8 | 1.06× faster |
| Array method: tolist | 3 elements | 110.7 | 101.4 | 1.09× faster |
| Array protocol: reversed | 3 int64 elements | 210.4 | 191.8 | 1.10× faster |
| Array method: tobytes | 3 elements | 83.6 | 76.0 | 1.10× faster |
| Array method: tolist | 1,024 elements | 11,984.2 | 10,830.4 | 1.11× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 52,221.3 | 46,479.2 | 1.12× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 66,816.5 | 58,769.8 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 58,547.5 | 51,175.6 | 1.14× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,247.5 | 1,075.2 | 1.16× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 44,549.4 | 38,267.3 | 1.16× faster |
| Arguments: array copy | 8 × 3, float64 | 108.4 | 91.7 | 1.18× faster |
| Arguments: asarray copy | 8 × 3, float64 | 108.3 | 91.6 | 1.18× faster |
| Arguments: array copy | 512 × 3, float64 | 108.3 | 91.6 | 1.18× faster |
| Array method: transpose | 1,024 elements | 154.4 | 129.0 | 1.20× faster |
| Array method: transpose | 3 elements | 152.9 | 127.3 | 1.20× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 412.5 | 337.5 | 1.22× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 917.0 | 750.0 | 1.22× faster |
| Array method: reshape | 3 elements | 142.9 | 116.8 | 1.22× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,295.8 | 5,135.4 | 1.23× faster |
| Arguments: asarray copy | 512 × 3, float64 | 108.3 | 87.5 | 1.24× faster |
| Array method: tolist.rows | 3 × 3 float64 | 168.5 | 134.8 | 1.25× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,770.8 | 5,281.3 | 1.28× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,670.8 | 8,320.8 | 1.28× faster |
| arcsinh | 1,024 elements | 7,262.7 | 5,583.3 | 1.30× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 133.7 | 102.7 | 1.30× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 22,104.5 | 16,937.5 | 1.31× faster |
| Output reuse: sqrt | 512 × 3, float64 | 758.3 | 579.2 | 1.31× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 708.5 | 541.0 | 1.31× faster |
| Arguments: astype copy | 8 × 3, float64 | 116.7 | 87.5 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 116.7 | 87.5 | 1.33× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,395.5 | 16,791.0 | 1.33× faster |
| zeros | 1,024 elements | 239.7 | 176.1 | 1.36× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,479.0 | 1,078.5 | 1.37× faster |
| Array method: ravel | 3 elements | 98.1 | 71.5 | 1.37× faster |
| Array method: ravel | 1,024 elements | 98.1 | 71.5 | 1.37× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 458.0 | 333.0 | 1.38× faster |
| float64 | scalar 1,024 | 87.1 | 63.3 | 1.38× faster |
| float64 | scalar 3 | 86.3 | 62.7 | 1.38× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,600.0 | 11,308.4 | 1.38× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,591.6 | 11,287.5 | 1.38× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,837.5 | 11,445.9 | 1.38× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 7,375.0 | 5,292.0 | 1.39× faster |
| Output reuse: log | 8 × 3, float64 | 312.5 | 218.8 | 1.43× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,009.4 | 1,405.8 | 1.43× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 541.0 | 375.0 | 1.44× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,708.0 | 1,166.5 | 1.46× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 458.0 | 312.5 | 1.47× faster |
| Output reuse: log2 | 8 × 3, float64 | 316.6 | 214.6 | 1.48× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 7,625.0 | 5,167.0 | 1.48× faster |
| Output reuse: log10 | 8 × 3, float64 | 320.9 | 216.7 | 1.48× faster |
| Output reuse: arctan | 8 × 3, float64 | 329.2 | 220.8 | 1.49× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 7,541.0 | 5,042.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.0 | 333.0 | 1.50× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,167.0 | 770.5 | 1.51× faster |
| sqrt | 1,024 elements | 595.6 | 393.2 | 1.51× faster |
| nvarray | 1,024 elements | 243.3 | 160.6 | 1.51× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,709.0 | 1,125.0 | 1.52× faster |
| Output reuse: expm1 | 8 × 3, float64 | 312.5 | 204.2 | 1.53× faster |
| Output reuse: sin | 8 × 3, float64 | 308.4 | 200.0 | 1.54× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,350.0 | 875.0 | 1.54× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,583.0 | 6,209.0 | 1.54× faster |
| Output reuse: log1p | 8 × 3, float64 | 345.8 | 222.9 | 1.55× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 584.0 | 375.0 | 1.56× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 584.0 | 375.0 | 1.56× faster |
| Output reuse: arccos | 8 × 3, float64 | 337.5 | 216.7 | 1.56× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 520.5 | 334.0 | 1.56× faster |
| Output reuse: sinh | 8 × 3, float64 | 325.0 | 208.4 | 1.56× faster |
| Output reuse: cos | 8 × 3, float64 | 312.5 | 200.0 | 1.56× faster |
| Array protocol: unpickle | 3 int64 elements | 1,863.0 | 1,178.3 | 1.58× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 7,750.0 | 4,895.5 | 1.58× faster |
| Output reuse: cos | 512 × 3, float64 | 3,768.7 | 2,358.3 | 1.60× faster |
| Output reuse: log | 512 × 3, float64 | 4,708.3 | 2,941.7 | 1.60× faster |
| maximum | 1,024 elements | 498.2 | 310.1 | 1.61× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,375.0 | 5,833.0 | 1.61× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,183.3 | 733.3 | 1.61× faster |
| Output reuse: square | 512 × 3, float64 | 437.5 | 270.8 | 1.62× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 541.5 | 334.0 | 1.62× faster |
| log | 1,024 elements | 3,245.8 | 2,000.4 | 1.62× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 542.0 | 334.0 | 1.62× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 541.0 | 333.0 | 1.62× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,083.0 | 666.5 | 1.62× faster |
| Output reuse: tan | 8 × 3, float64 | 325.0 | 200.0 | 1.62× faster |
| iterable | 1,024 elements | 96.7 | 59.2 | 1.63× faster |
| minimum | 1,024 elements | 498.4 | 305.1 | 1.63× faster |
| isinf | 1,024 elements | 390.8 | 239.0 | 1.64× faster |
| Array method: flatten | 1,024 elements | 337.8 | 206.4 | 1.64× faster |
| empty | 1,024 elements | 145.4 | 88.8 | 1.64× faster |
| isnan | 1,024 elements | 389.6 | 237.5 | 1.64× faster |
| Output reuse: arcsin | 8 × 3, float64 | 341.7 | 208.3 | 1.64× faster |
| iterable | 3 elements | 96.7 | 58.8 | 1.64× faster |
| sqrt out | 512 elements | 429.1 | 258.3 | 1.66× faster |
| Output reuse: invert | 512 × 3, int64 | 429.2 | 258.3 | 1.66× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,750.0 | 2,845.9 | 1.67× faster |
| array | 3 elements | 223.2 | 132.9 | 1.68× faster |
| Output reuse: abs | 512 × 3, float64 | 441.7 | 262.5 | 1.68× faster |
| Output reuse: sin | 512 × 3, float64 | 3,766.7 | 2,235.4 | 1.69× faster |
| Arguments: empty like shape | 8 × 3, float64 | 275.0 | 162.5 | 1.69× faster |
| Output reuse: negative | 512 × 3, float64 | 445.8 | 262.5 | 1.70× faster |
| ndim | 3 elements | 120.0 | 70.6 | 1.70× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 709.0 | 417.0 | 1.70× faster |
| Array method: copy | 1,024 elements | 338.2 | 198.9 | 1.70× faster |
| empty | 3 elements | 119.2 | 70.0 | 1.70× faster |
| log2 | 1,024 elements | 3,300.4 | 1,936.0 | 1.70× faster |
| Output reuse: rint | 512 × 3, float64 | 433.3 | 254.1 | 1.71× faster |
| ndim | 1,024 elements | 120.6 | 70.4 | 1.71× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 720.8 | 418.8 | 1.72× faster |
| Output reuse: trunc | 512 × 3, float64 | 441.7 | 256.3 | 1.72× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,125.0 | 5,291.0 | 1.72× faster |
| zeros | 3 elements | 128.1 | 73.9 | 1.73× faster |
| Output reuse: floor | 512 × 3, float64 | 437.5 | 250.0 | 1.75× faster |
| trunc | 3 elements | 235.6 | 134.2 | 1.76× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,625.0 | 2,625.0 | 1.76× faster |
| Output reuse: log10 | 512 × 3, float64 | 5,195.8 | 2,941.7 | 1.77× faster |
| Output reuse: ceil | 512 × 3, float64 | 441.7 | 250.0 | 1.77× faster |
| frombuffer.writable | 3 elements | 143.8 | 81.3 | 1.77× faster |
| nvarray | 3 elements | 130.4 | 73.7 | 1.77× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 666.0 | 375.0 | 1.78× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,667.0 | 2,625.0 | 1.78× faster |
| frombuffer.writable | 1,024 elements | 144.6 | 81.3 | 1.78× faster |
| Output reuse: power | 8 × 3, float64 | 579.2 | 325.0 | 1.78× faster |
| log10 | 1,024 elements | 3,572.7 | 2,000.0 | 1.79× faster |
| add | 1,024 elements | 455.6 | 255.0 | 1.79× faster |
| Arguments: argsort descending | 512 × 3, float64 | 10,062.5 | 5,620.8 | 1.79× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 10,375.0 | 5,792.0 | 1.79× faster |
| cos | 1,024 elements | 2,851.7 | 1,590.7 | 1.79× faster |
| logical not | 1,024 elements | 644.0 | 359.1 | 1.79× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 10,125.0 | 5,625.0 | 1.80× faster |
| Output reuse: signbit | 512 × 3, float64 | 375.0 | 208.3 | 1.80× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,116.0 | 1,728.9 | 1.80× faster |
| Array method: flatten | 3 elements | 175.4 | 97.3 | 1.80× faster |
| Output reuse: degrees | 8 × 3, float64 | 270.8 | 150.0 | 1.81× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,354.5 | 5,167.0 | 1.81× faster |
| Output reuse: divide | 512 × 3, float64 | 687.5 | 379.1 | 1.81× faster |
| integer subtract | 1,024 elements, int64 | 448.8 | 246.5 | 1.82× faster |
| concatenate | 1,024 elements | 697.9 | 383.3 | 1.82× faster |
| subtract | 1,024 elements | 453.9 | 248.7 | 1.83× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 875.0 | 479.0 | 1.83× faster |
| multiply | 1,024 elements | 456.7 | 250.0 | 1.83× faster |
| Array method: copy | 3 elements | 170.1 | 93.0 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 917.0 | 500.0 | 1.83× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 917.0 | 500.0 | 1.83× faster |
| isfinite | 1,024 elements | 380.2 | 207.1 | 1.84× faster |
| sin | 1,024 elements | 2,773.8 | 1,510.0 | 1.84× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 9,416.5 | 5,125.0 | 1.84× faster |
| rint | 1,024 elements | 397.9 | 215.0 | 1.85× faster |
| remainder | 3 elements | 269.6 | 145.4 | 1.85× faster |
| fmax | 1,024 elements | 506.5 | 273.1 | 1.85× faster |
| Output reuse: radians | 8 × 3, float64 | 270.9 | 145.9 | 1.86× faster |
| mod | 3 elements | 270.7 | 145.4 | 1.86× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,250.0 | 1,208.0 | 1.86× faster |
| fmin | 1,024 elements | 508.3 | 272.3 | 1.87× faster |
| Arguments: empty like shape | 512 × 3, float64 | 304.2 | 162.5 | 1.87× faster |
| Output reuse: fmin | 512 × 3, float64 | 820.8 | 437.5 | 1.88× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 625.0 | 333.0 | 1.88× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 12,291.0 | 6,541.5 | 1.88× faster |
| Output reuse: fmax | 512 × 3, float64 | 816.7 | 433.4 | 1.88× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 612.5 | 325.0 | 1.88× faster |
| Arguments: bincount weights | 8 elements | 354.2 | 187.5 | 1.89× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 10,334.0 | 5,458.0 | 1.89× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 820.9 | 433.3 | 1.89× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,583.0 | 2,416.5 | 1.90× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 791.0 | 417.0 | 1.90× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 825.0 | 433.3 | 1.90× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,229.0 | 1,167.0 | 1.91× faster |
| fromiter | 3 elements | 348.1 | 182.1 | 1.91× faster |
| true divide | 1,024 elements | 484.5 | 253.1 | 1.91× faster |
| integer operator.subtract | 1,024 elements, int64 | 461.5 | 241.0 | 1.91× faster |
| trunc | 1,024 elements | 406.3 | 211.7 | 1.92× faster |
| Output reuse: tan | 512 × 3, float64 | 4,527.1 | 2,358.3 | 1.92× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 304.2 | 158.3 | 1.92× faster |
| divide | 1,024 elements | 487.5 | 253.6 | 1.92× faster |
| Output reuse: isnan | 512 × 3, float64 | 416.7 | 216.7 | 1.92× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 9,625.0 | 5,000.0 | 1.93× faster |
| fmin.different | 1,024 elements | 481.7 | 250.2 | 1.93× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 562.5 | 291.7 | 1.93× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,458.5 | 1,792.0 | 1.93× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,625.0 | 2,395.5 | 1.93× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,542.0 | 1,833.5 | 1.93× faster |
| Output reuse: sign | 512 × 3, float64 | 1,033.4 | 533.4 | 1.94× faster |
| size | 3 elements | 144.2 | 74.4 | 1.94× faster |
| bitwise and | 1,024 elements | 448.2 | 231.2 | 1.94× faster |
| sin out | 8 elements | 266.6 | 137.5 | 1.94× faster |
| integer operator.matmul | 1,024 elements, int64 | 839.2 | 431.9 | 1.94× faster |
| operator.right shift | 1,024 elements | 515.3 | 265.1 | 1.94× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 729.5 | 375.0 | 1.95× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,166.5 | 1,625.0 | 1.95× faster |
| right shift | 1,024 elements | 501.4 | 257.3 | 1.95× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,704.2 | 2,412.5 | 1.95× faster |
| bincount | 3 elements | 236.0 | 121.0 | 1.95× faster |
| sinh | 1,024 elements | 3,514.4 | 1,801.5 | 1.95× faster |
| integer multiply | 1,024 elements, int64 | 724.0 | 371.0 | 1.95× faster |
| bitwise or | 1,024 elements | 449.8 | 229.9 | 1.96× faster |
| empty like | 3 elements | 177.5 | 90.6 | 1.96× faster |
| size | 1,024 elements | 145.4 | 74.2 | 1.96× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,209.0 | 1,125.0 | 1.96× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,209.0 | 1,125.0 | 1.96× faster |
| expm1 | 1,024 elements | 3,232.5 | 1,644.4 | 1.97× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,875.0 | 6,020.5 | 1.97× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,125.0 | 1,583.0 | 1.97× faster |
| bitwise xor | 1,024 elements | 459.8 | 232.5 | 1.98× faster |
| left shift | 1,024 elements | 472.2 | 237.3 | 1.99× faster |
| arccos | 1,024 elements | 4,174.9 | 2,097.3 | 1.99× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,708.0 | 6,375.0 | 1.99× faster |
| operator.left shift | 1,024 elements | 488.2 | 244.8 | 1.99× faster |
| arcsinh | 3 elements | 250.6 | 125.6 | 2.00× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,225.0 | 3,116.7 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 958.0 | 479.5 | 2.00× faster |
| copy | 1,024 elements | 443.1 | 221.7 | 2.00× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 541.7 | 270.9 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,250.0 | 1,125.0 | 2.00× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 750.0 | 375.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 750.0 | 375.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 250.0 | 125.0 | 2.00× faster |
| Output reuse: isinf | 512 × 3, float64 | 416.6 | 208.3 | 2.00× faster |
| Output reuse: isfinite | 512 × 3, float64 | 400.0 | 200.0 | 2.00× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 333.3 | 166.6 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 416.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 833.0 | 416.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 417.0 | 208.0 | 2.00× faster |
| absolute | 1,024 elements | 409.5 | 203.9 | 2.01× faster |
| integer negative | 1,024 elements, int64 | 405.0 | 200.9 | 2.02× faster |
| Arguments: fromiter count | 8 Python integers | 454.2 | 225.0 | 2.02× faster |
| square | 1,024 elements | 405.2 | 200.6 | 2.02× faster |
| fabs | 3 elements | 234.6 | 116.0 | 2.02× faster |
| integer operator.multiply | 1,024 elements, int64 | 738.9 | 364.8 | 2.03× faster |
| where(condition): 2d | 512 × 2 | 4,445.8 | 2,187.5 | 2.03× faster |
| nanmax | 1,024 elements, finite/NaN | 1,617.9 | 795.2 | 2.03× faster |
| fmin | 3 elements | 266.0 | 130.6 | 2.04× faster |
| fmax | 3 elements | 265.8 | 130.4 | 2.04× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 465.3 | 228.1 | 2.04× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 464.5 | 227.6 | 2.04× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 937.5 | 459.0 | 2.04× faster |
| nanmin | 1,024 elements, finite/NaN | 1,613.7 | 789.0 | 2.05× faster |
| signbit | 1,024 elements | 357.9 | 174.4 | 2.05× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 12,104.5 | 5,895.5 | 2.05× faster |
| Output reuse: add | 512 × 3, float64 | 600.0 | 291.7 | 2.06× faster |
| Array protocol: pickle | 3 int64 elements | 2,881.1 | 1,399.5 | 2.06× faster |
| integer less | 1,024 elements, int64 | 430.2 | 208.6 | 2.06× faster |
| Output reuse: subtract | 512 × 3, float64 | 602.0 | 291.7 | 2.06× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,839.6 | 2,829.2 | 2.06× faster |
| divmod | 1,024 elements | 5,207.5 | 2,522.0 | 2.06× faster |
| integer abs | 1,024 elements, int64 | 408.1 | 197.6 | 2.07× faster |
| Output reuse: floor divide | 8 × 3, float64 | 525.0 | 254.2 | 2.07× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 904.2 | 437.5 | 2.07× faster |
| integer less equal | 1,024 elements, int64 | 430.2 | 208.1 | 2.07× faster |
| Output reuse: sinh | 512 × 3, float64 | 5,479.2 | 2,645.8 | 2.07× faster |
| arctan | 1,024 elements | 3,983.3 | 1,922.9 | 2.07× faster |
| sqrt out | 8 elements | 241.7 | 116.6 | 2.07× faster |
| sin out | 512 elements | 1,770.8 | 854.1 | 2.07× faster |
| integer equal | 1,024 elements, int64 | 431.2 | 207.9 | 2.07× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,250.0 | 1,084.0 | 2.08× faster |
| pow | 1,024 elements | 7,680.0 | 3,699.0 | 2.08× faster |
| power | 1,024 elements | 7,681.0 | 3,695.5 | 2.08× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,354.5 | 6,417.0 | 2.08× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,083.0 | 1,000.0 | 2.08× faster |
| operator.xor | 1,024 elements | 473.7 | 227.4 | 2.08× faster |
| reshape | 1,024 elements | 409.8 | 196.3 | 2.09× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 958.0 | 458.0 | 2.09× faster |
| negative | 1,024 elements | 413.8 | 197.7 | 2.09× faster |
| arcsin | 3 elements | 240.4 | 114.8 | 2.09× faster |
| arange | 1,024 elements | 425.9 | 203.2 | 2.10× faster |
| floor divide | 3 elements | 268.8 | 128.2 | 2.10× faster |
| arctan2 | 1,024 elements | 6,823.6 | 3,253.7 | 2.10× faster |
| integer greater equal | 1,024 elements, int64 | 436.7 | 208.0 | 2.10× faster |
| integer greater | 1,024 elements, int64 | 437.0 | 208.0 | 2.10× faster |
| Array method: astype | 3 elements | 212.2 | 101.0 | 2.10× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 875.0 | 416.0 | 2.10× faster |
| abs | 1,024 elements | 418.4 | 198.9 | 2.10× faster |
| Output reuse: concatenate | 8 × 3, float64 | 587.5 | 279.1 | 2.10× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 316.7 | 150.0 | 2.11× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 792.0 | 375.0 | 2.11× faster |
| integer not equal | 1,024 elements, int64 | 441.6 | 209.0 | 2.11× faster |
| integer absolute | 1,024 elements, int64 | 412.1 | 194.9 | 2.11× faster |
| integer maximum | 1,024 elements, int64 | 508.1 | 239.6 | 2.12× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 708.5 | 334.0 | 2.12× faster |
| floor | 1,024 elements | 405.1 | 190.9 | 2.12× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 228.0 | 107.4 | 2.12× faster |
| integer minimum | 1,024 elements, int64 | 508.7 | 239.5 | 2.12× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 708.0 | 333.0 | 2.13× faster |
| bitwise invert | 1,024 elements | 399.6 | 187.8 | 2.13× faster |
| logical xor | 3 elements | 259.6 | 122.0 | 2.13× faster |
| Arguments: index range | 512 × 3, float64 | 16,856.2 | 7,920.8 | 2.13× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,020.5 | 479.5 | 2.13× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 754.1 | 354.1 | 2.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,041.0 | 958.0 | 2.13× faster |
| radians | 3 elements | 229.6 | 107.6 | 2.13× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 667.0 | 312.5 | 2.13× faster |
| deg2rad | 3 elements | 230.1 | 107.8 | 2.13× faster |
| integer add | 1,024 elements, int64 | 450.2 | 210.6 | 2.14× faster |
| Output reuse: sum | 512 × 3, float64 | 4,222.9 | 1,975.0 | 2.14× faster |
| ceil | 1,024 elements | 408.9 | 191.2 | 2.14× faster |
| integer add | 3 elements, int64 | 255.6 | 119.4 | 2.14× faster |
| frombuffer | 1,024 elements | 162.3 | 75.8 | 2.14× faster |
| frombuffer | 3 elements | 161.9 | 75.6 | 2.14× faster |
| logical or | 3 elements | 262.4 | 122.3 | 2.15× faster |
| true divide | 3 elements | 252.9 | 117.8 | 2.15× faster |
| integer operator.less | 1,024 elements, int64 | 446.0 | 207.6 | 2.15× faster |
| Output reuse: multiply | 512 × 3, float64 | 600.0 | 279.2 | 2.15× faster |
| invert | 1,024 elements | 401.2 | 186.6 | 2.15× faster |
| integer operator.add | 1,024 elements, int64 | 466.8 | 217.0 | 2.15× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,750.0 | 2,208.0 | 2.15× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,958.0 | 1,375.0 | 2.15× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,542.0 | 6,291.0 | 2.15× faster |
| integer operator.less equal | 1,024 elements, int64 | 446.9 | 207.6 | 2.15× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 350.0 | 162.5 | 2.15× faster |
| bitwise not | 1,024 elements | 404.3 | 187.5 | 2.16× faster |
| integer operator.equal | 1,024 elements, int64 | 448.3 | 207.5 | 2.16× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,709.0 | 791.0 | 2.16× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 270.5 | 125.0 | 2.16× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 270.5 | 125.0 | 2.16× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 542.0 | 250.0 | 2.17× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,791.5 | 2,209.0 | 2.17× faster |
| log1p | 3 elements | 241.0 | 111.0 | 2.17× faster |
| arctan | 3 elements | 240.8 | 110.8 | 2.17× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,658.4 | 3,058.3 | 2.18× faster |
| integer positive | 1,024 elements, int64 | 421.5 | 193.3 | 2.18× faster |
| integer operator.greater equal | 1,024 elements, int64 | 453.1 | 207.6 | 2.18× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,458.0 | 4,333.0 | 2.18× faster |
| divide | 3 elements | 254.3 | 116.5 | 2.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 458.0 | 2.18× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 458.0 | 2.18× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,829.2 | 837.5 | 2.18× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,833.5 | 4,500.0 | 2.19× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 391.7 | 179.2 | 2.19× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,520.5 | 4,354.5 | 2.19× faster |
| Output reuse: remainder | 8 × 3, float64 | 537.5 | 245.8 | 2.19× faster |
| integer operator.greater | 1,024 elements, int64 | 454.8 | 207.6 | 2.19× faster |
| integer operator.not equal | 1,024 elements, int64 | 456.5 | 208.3 | 2.19× faster |
| Arguments: transpose axes | 8 × 3, float64 | 329.1 | 150.0 | 2.19× faster |
| Arguments: transpose axes | 512 × 3, float64 | 329.2 | 150.0 | 2.19× faster |
| Output reuse: negative | 8 × 3, float64 | 256.3 | 116.7 | 2.20× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,792.0 | 4,458.5 | 2.20× faster |
| rint | 3 elements | 231.0 | 105.0 | 2.20× faster |
| Array method: max | 1,024 elements | 468.4 | 212.8 | 2.20× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 458.0 | 208.0 | 2.20× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,937.5 | 1,333.0 | 2.20× faster |
| log1p | 1,024 elements | 4,581.7 | 2,075.0 | 2.21× faster |
| exp | 3 elements | 237.5 | 107.5 | 2.21× faster |
| expm1 | 3 elements | 238.3 | 107.7 | 2.21× faster |
| Output reuse: abs | 8 × 3, float64 | 258.3 | 116.7 | 2.21× faster |
| where(condition): 1d | 8 elements | 258.4 | 116.7 | 2.21× faster |
| Array method: min | 1,024 elements | 469.2 | 211.3 | 2.22× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 375.0 | 2.22× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 833.0 | 375.0 | 2.22× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 375.0 | 2.22× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 375.0 | 2.22× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 833.0 | 375.0 | 2.22× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 833.0 | 375.0 | 2.22× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,120.8 | 954.2 | 2.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,667.0 | 750.0 | 2.22× faster |
| log10 | 3 elements | 238.5 | 107.3 | 2.22× faster |
| integer floor divide | 1,024 elements, int64 | 1,599.5 | 718.9 | 2.22× faster |
| copysign | 3 elements | 258.1 | 116.0 | 2.23× faster |
| sinh | 3 elements | 241.0 | 108.3 | 2.23× faster |
| integer multiply | 3 elements, int64 | 254.7 | 114.4 | 2.23× faster |
| Output reuse: divmod | 8 × 3, float64 | 827.0 | 370.8 | 2.23× faster |
| squeeze | 1 × 16 × 64 | 201.2 | 90.2 | 2.23× faster |
| Output reuse: positive | 8 × 3, float64 | 260.5 | 116.7 | 2.23× faster |
| log | 3 elements | 238.3 | 106.7 | 2.23× faster |
| log2 | 3 elements | 238.3 | 106.7 | 2.23× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 354.5 | 2.23× faster |
| concatenate | 3 elements | 391.5 | 175.2 | 2.23× faster |
| random.rand | 1,024 elements | 3,772.5 | 1,687.7 | 2.24× faster |
| operator.divmod | 3 elements | 607.5 | 271.6 | 2.24× faster |
| tan | 1,024 elements | 3,562.4 | 1,591.4 | 2.24× faster |
| fmin.different | 3 elements | 242.5 | 108.3 | 2.24× faster |
| integer subtract | 3 elements, int64 | 254.2 | 113.3 | 2.24× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 750.0 | 334.0 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 562.5 | 250.0 | 2.25× faster |
| integer operator.negative | 1,024 elements, int64 | 420.6 | 186.8 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| Output reuse: var | 512 × 3, float64 | 12,989.5 | 5,754.1 | 2.26× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,916.5 | 1,291.5 | 2.26× faster |
| Output reuse: square | 8 × 3, float64 | 254.2 | 112.5 | 2.26× faster |
| Array method: all | 1,024 elements | 1,055.5 | 467.1 | 2.26× faster |
| where(condition): 2d | 8 × 2 | 433.3 | 191.7 | 2.26× faster |
| Arguments: reshape copy | 512 × 3, float64 | 933.4 | 412.5 | 2.26× faster |
| integer operator.absolute | 1,024 elements, int64 | 416.0 | 183.6 | 2.27× faster |
| operator.divmod | 1,024 elements | 2,240.8 | 988.5 | 2.27× faster |
| Output reuse: sign | 8 × 3, float64 | 264.6 | 116.7 | 2.27× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,020.8 | 450.0 | 2.27× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,083.0 | 917.0 | 2.27× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,167.0 | 1,833.0 | 2.27× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,125.0 | 1,812.5 | 2.28× faster |
| shape | 3 elements | 134.8 | 59.2 | 2.28× faster |
| empty like | 1,024 elements | 205.2 | 90.0 | 2.28× faster |
| logical and | 1,024 elements | 1,063.7 | 465.2 | 2.29× faster |
| operator.floordiv | 1,024 elements | 1,598.2 | 698.9 | 2.29× faster |
| Output reuse: logical not | 8 × 3, float64 | 266.7 | 116.6 | 2.29× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,833.5 | 5,166.5 | 2.29× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 291.0 | 2.29× faster |
| signbit | 3 elements | 230.0 | 100.0 | 2.30× faster |
| atleast 1d | 1,024 elements | 161.5 | 70.2 | 2.30× faster |
| atleast 1d | 3 elements | 161.5 | 70.0 | 2.31× faster |
| integer divmod | 3 elements, int64 | 600.2 | 259.7 | 2.31× faster |
| Output reuse: vecdot | 8 × 3, float64 | 587.5 | 254.1 | 2.31× faster |
| shape | 1,024 elements | 136.9 | 59.2 | 2.31× faster |
| rad2deg | 3 elements | 230.1 | 99.5 | 2.31× faster |
| integer divmod | 1,024 elements, int64 | 2,228.1 | 963.4 | 2.31× faster |
| integer divide | 1,024 elements, int64 | 1,584.8 | 685.1 | 2.31× faster |
| degrees | 3 elements | 230.2 | 99.5 | 2.31× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 770.5 | 333.0 | 2.31× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,833.0 | 5,104.5 | 2.32× faster |
| integer true divide | 1,024 elements, int64 | 1,588.5 | 685.0 | 2.32× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,000.0 | 1,291.5 | 2.32× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,437.5 | 4,917.0 | 2.33× faster |
| vstack | 1,024 elements | 1,479.2 | 635.8 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 291.0 | 125.0 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 291.0 | 125.0 | 2.33× faster |
| Arguments: var correction | 512 × 3, float64 | 13,072.9 | 5,608.3 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 291.5 | 125.0 | 2.33× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,333.0 | 1,000.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 375.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 375.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 375.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 375.0 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 375.0 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 375.0 | 2.33× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 875.0 | 375.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 875.0 | 375.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 875.0 | 375.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 583.5 | 250.0 | 2.33× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,479.0 | 4,916.0 | 2.34× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 584.0 | 250.0 | 2.34× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,135.4 | 5,622.9 | 2.34× faster |
| integer operator.invert | 1,024 elements, int64 | 420.3 | 179.8 | 2.34× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,583.0 | 1,104.5 | 2.34× faster |
| integer pow | 3 elements, int64 | 256.4 | 109.6 | 2.34× faster |
| arctan2 | 3 elements | 265.7 | 113.5 | 2.34× faster |
| integer power | 3 elements, int64 | 256.4 | 109.5 | 2.34× faster |
| Output reuse: std | 512 × 3, float64 | 13,491.6 | 5,758.3 | 2.34× faster |
| Arguments: var dtype | 512 × 3, float64 | 12,995.8 | 5,543.8 | 2.34× faster |
| Output reuse: ceil | 8 × 3, float64 | 254.2 | 108.3 | 2.35× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,589.9 | 675.0 | 2.36× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 687.5 | 291.0 | 2.36× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 687.5 | 291.0 | 2.36× faster |
| isnan | 3 elements | 237.5 | 100.4 | 2.37× faster |
| Output reuse: isnan | 8 × 3, float64 | 256.2 | 108.3 | 2.37× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,262.5 | 533.3 | 2.37× faster |
| isinf | 3 elements | 238.3 | 100.6 | 2.37× faster |
| reshape | 3 elements | 415.2 | 175.2 | 2.37× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 791.0 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 791.0 | 333.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 333.0 | 2.38× faster |
| Output reuse: rint | 8 × 3, float64 | 248.0 | 104.2 | 2.38× faster |
| integer operator.add | 3 elements, int64 | 272.8 | 114.6 | 2.38× faster |
| interp.periodic | 1,024 elements | 21,921.7 | 9,206.0 | 2.38× faster |
| copy | 3 elements | 280.8 | 117.9 | 2.38× faster |
| integer maximum | 3 elements, int64 | 254.7 | 106.9 | 2.38× faster |
| Arguments: tobytes order | 8 × 3, float64 | 258.4 | 108.3 | 2.39× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,666.5 | 3,625.0 | 2.39× faster |
| integer operator.positive | 1,024 elements, int64 | 445.1 | 186.1 | 2.39× faster |
| isfinite | 3 elements | 238.7 | 99.8 | 2.39× faster |
| Output reuse: signbit | 8 × 3, float64 | 250.0 | 104.1 | 2.40× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,416.5 | 4,750.0 | 2.40× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,052.0 | 437.5 | 2.40× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,625.0 | 3,583.0 | 2.41× faster |
| integer minimum | 3 elements, int64 | 256.9 | 106.6 | 2.41× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,750.0 | 4,875.0 | 2.41× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,041.5 | 3,750.0 | 2.41× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,042.0 | 3,750.0 | 2.41× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,708.0 | 708.0 | 2.41× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,770.5 | 4,875.0 | 2.41× faster |
| normalize | 1,024 elements | 1,466.6 | 606.7 | 2.42× faster |
| Output reuse: sqrt | 8 × 3, float64 | 252.1 | 104.2 | 2.42× faster |
| Arguments: std correction | 512 × 3, float64 | 13,529.2 | 5,589.5 | 2.42× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 708.0 | 292.0 | 2.42× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,541.0 | 1,458.0 | 2.43× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,620.9 | 5,606.3 | 2.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 708.0 | 291.0 | 2.43× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 291.0 | 2.43× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,506.2 | 5,548.0 | 2.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 708.5 | 291.0 | 2.43× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 291.0 | 2.44× faster |
| column stack | 1,024 elements | 1,857.1 | 761.9 | 2.44× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,083.0 | 854.5 | 2.44× faster |
| Output reuse: trunc | 8 × 3, float64 | 254.2 | 104.1 | 2.44× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,414.6 | 579.2 | 2.44× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,229.2 | 912.5 | 2.44× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,416.5 | 4,667.0 | 2.45× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 667.0 | 270.5 | 2.47× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 354.5 | 2.47× faster |
| transpose | 1 × 3 | 237.7 | 96.3 | 2.47× faster |
| integer operator.subtract | 3 elements, int64 | 268.9 | 108.7 | 2.47× faster |
| 3D vector component-wise division | pre-existing rows | 264.8 | 107.0 | 2.47× faster |
| maximum | 3 elements | 261.2 | 105.5 | 2.48× faster |
| integer operator.multiply | 3 elements, int64 | 271.6 | 109.7 | 2.48× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,062.5 | 833.0 | 2.48× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,750.0 | 1,917.0 | 2.48× faster |
| Output reuse: floor | 8 × 3, float64 | 258.3 | 104.2 | 2.48× faster |
| Output reuse: isinf | 8 × 3, float64 | 258.3 | 104.2 | 2.48× faster |
| copysign | 1,024 elements | 703.1 | 282.9 | 2.49× faster |
| Output reuse: clip | 512 × 3, float64 | 2,237.5 | 900.0 | 2.49× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 416.0 | 167.0 | 2.49× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 416.0 | 167.0 | 2.49× faster |
| transpose | 16 × 64 | 240.4 | 96.5 | 2.49× faster |
| right shift | 3 elements | 262.4 | 105.3 | 2.49× faster |
| arccos | 3 elements | 234.8 | 94.2 | 2.49× faster |
| minimum | 3 elements | 261.7 | 104.9 | 2.49× faster |
| cos | 3 elements | 235.4 | 94.3 | 2.50× faster |
| square | 3 elements | 236.2 | 94.6 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 417.0 | 167.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 417.0 | 167.0 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,541.0 | 1,417.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 625.0 | 250.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 833.0 | 333.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 333.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 333.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 834.0 | 333.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 834.0 | 333.0 | 2.50× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,708.0 | 1,875.0 | 2.51× faster |
| left shift | 3 elements | 266.0 | 105.8 | 2.51× faster |
| 2D vector component-wise division | pre-existing rows | 263.5 | 104.8 | 2.51× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 650.0 | 258.4 | 2.52× faster |
| Output reuse: right shift | 512 × 3, int64 | 650.0 | 258.4 | 2.52× faster |
| Arguments: interp period | 512 elements | 9,470.8 | 3,764.6 | 2.52× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 13,208.0 | 5,250.0 | 2.52× faster |
| integer floor divide | 3 elements, int64 | 256.5 | 101.9 | 2.52× faster |
| tan | 3 elements | 236.5 | 93.9 | 2.52× faster |
| Output reuse: isfinite | 8 × 3, float64 | 262.5 | 104.2 | 2.52× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,416.0 | 958.0 | 2.52× faster |
| hypot | 3 elements | 259.4 | 102.8 | 2.52× faster |
| round.decimals | 1,024 elements | 1,983.1 | 784.8 | 2.53× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 5,959.0 | 2,354.5 | 2.53× faster |
| integer mod | 3 elements, int64 | 256.0 | 101.1 | 2.53× faster |
| unique: return counts | 512 elements | 7,554.1 | 2,975.0 | 2.54× faster |
| sin | 3 elements | 235.4 | 92.7 | 2.54× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 583.0 | 229.5 | 2.54× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 645.8 | 254.2 | 2.54× faster |
| integer remainder | 3 elements, int64 | 256.7 | 101.0 | 2.54× faster |
| around.decimals | 1,024 elements | 1,992.7 | 784.0 | 2.54× faster |
| Output reuse: invert | 8 × 3, int64 | 254.2 | 100.0 | 2.54× faster |
| integer operator.power | 3 elements, int64 | 265.4 | 104.4 | 2.54× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,125.0 | 833.0 | 2.55× faster |
| squared distance | 1,024 elements | 981.6 | 383.8 | 2.56× faster |
| unravel index | 3 elements | 466.3 | 182.3 | 2.56× faster |
| Output reuse: left shift | 512 × 3, int64 | 650.0 | 254.1 | 2.56× faster |
| where(condition): 1d | 512 elements | 1,087.5 | 425.0 | 2.56× faster |
| nonzero | 3 elements | 335.4 | 131.0 | 2.56× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,708.0 | 667.0 | 2.56× faster |
| logical and | 3 elements | 261.8 | 102.2 | 2.56× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 750.0 | 292.0 | 2.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 875.0 | 2.57× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 875.0 | 2.57× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 875.0 | 2.57× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,250.0 | 875.0 | 2.57× faster |
| result type | 1,024 elements | 134.3 | 52.2 | 2.57× faster |
| logical not | 3 elements | 238.9 | 92.7 | 2.58× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 291.0 | 2.58× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,042.0 | 792.0 | 2.58× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,542.0 | 4,083.5 | 2.58× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 645.9 | 250.0 | 2.58× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,475.0 | 570.9 | 2.58× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 916.0 | 354.5 | 2.58× faster |
| atleast 2d | 1,024 elements | 310.0 | 119.8 | 2.59× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,437.5 | 4,416.5 | 2.59× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,500.0 | 5,208.0 | 2.59× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,375.0 | 916.0 | 2.59× faster |
| result type | 3 elements | 135.1 | 52.1 | 2.59× faster |
| count nonzero | 3 elements | 169.6 | 65.4 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 542.0 | 209.0 | 2.59× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 595.8 | 229.2 | 2.60× faster |
| atleast 2d | 3 elements | 311.0 | 119.6 | 2.60× faster |
| sign | 3 elements | 237.2 | 91.2 | 2.60× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,145.5 | 1,209.0 | 2.60× faster |
| integer negative | 3 elements, int64 | 230.1 | 88.4 | 2.60× faster |
| integer positive | 3 elements, int64 | 232.5 | 89.3 | 2.60× faster |
| sign | 1,024 elements | 979.8 | 375.9 | 2.61× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,542.0 | 4,042.0 | 2.61× faster |
| bitwise or | 3 elements | 255.7 | 97.7 | 2.62× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 270.5 | 2.62× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 270.5 | 2.62× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 270.5 | 2.62× faster |
| bitwise and | 3 elements | 255.8 | 97.7 | 2.62× faster |
| positive | 3 elements | 234.1 | 89.4 | 2.62× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,583.0 | 1,750.0 | 2.62× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,458.0 | 4,375.0 | 2.62× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,292.0 | 875.0 | 2.62× faster |
| Output reuse: fabs | 8 × 3, float64 | 273.0 | 104.2 | 2.62× faster |
| Output reuse: fmax | 8 × 3, float64 | 404.2 | 154.1 | 2.62× faster |
| Arguments: reshape copy | 8 × 3, float64 | 700.0 | 266.7 | 2.62× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,187.5 | 3,875.0 | 2.63× faster |
| linalg.norm | 1,024 elements | 815.5 | 310.1 | 2.63× faster |
| integer abs | 3 elements, int64 | 230.4 | 87.5 | 2.63× faster |
| isscalar | 1,024 elements | 471.9 | 179.2 | 2.63× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,417.0 | 4,333.0 | 2.63× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,417.0 | 917.0 | 2.64× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,312.5 | 875.0 | 2.64× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,187.5 | 3,854.5 | 2.64× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,459.0 | 4,334.0 | 2.64× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,042.0 | 3,417.0 | 2.65× faster |
| unravel index | 1,024 elements | 1,879.4 | 708.1 | 2.65× faster |
| integer absolute | 3 elements, int64 | 232.4 | 87.5 | 2.66× faster |
| invert | 3 elements | 233.5 | 87.9 | 2.66× faster |
| diag | 32 elements | 892.3 | 335.6 | 2.66× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 250.0 | 2.66× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 250.0 | 2.66× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 666.0 | 250.0 | 2.66× faster |
| bitwise invert | 3 elements | 233.7 | 87.7 | 2.66× faster |
| bitwise not | 3 elements | 233.7 | 87.7 | 2.66× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 666.5 | 250.0 | 2.67× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,666.0 | 1,750.0 | 2.67× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,166.5 | 812.5 | 2.67× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,000.0 | 3,375.0 | 2.67× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 366.7 | 137.5 | 2.67× faster |
| Output reuse: mean | 512 × 3, float64 | 5,273.0 | 1,977.1 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 667.0 | 250.0 | 2.67× faster |
| arcsin | 1,024 elements | 4,513.3 | 1,690.8 | 2.67× faster |
| isscalar | 3 elements | 472.7 | 176.9 | 2.67× faster |
| searchsorted | 1,024 elements | 8,111.9 | 3,034.4 | 2.67× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,437.5 | 5,020.5 | 2.68× faster |
| integer less | 3 elements, int64 | 258.0 | 96.3 | 2.68× faster |
| Arguments: astype dtype | 8 × 3, float64 | 245.8 | 91.7 | 2.68× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 408.3 | 152.1 | 2.68× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,750.0 | 4,375.0 | 2.69× faster |
| Output reuse: maximum | 512 × 3, float64 | 975.0 | 362.5 | 2.69× faster |
| bitwise xor | 3 elements | 264.9 | 98.4 | 2.69× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,584.0 | 959.0 | 2.69× faster |
| Output reuse: minimum | 512 × 3, float64 | 979.2 | 362.5 | 2.70× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,520.5 | 5,000.0 | 2.70× faster |
| column stack | 3 elements | 1,067.1 | 394.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 791.5 | 292.0 | 2.71× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,750.0 | 4,334.0 | 2.71× faster |
| integer greater equal | 3 elements, int64 | 258.2 | 95.2 | 2.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 792.0 | 292.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| integer power | 1,024 elements, int64 | 1,818.2 | 670.2 | 2.71× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 291.5 | 2.71× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,167.0 | 1,167.0 | 2.71× faster |
| integer remainder | 1,024 elements, int64 | 1,833.8 | 675.6 | 2.71× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,063.0 | 4,812.5 | 2.71× faster |
| integer not equal | 3 elements, int64 | 257.7 | 94.9 | 2.72× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,604.0 | 3,167.0 | 2.72× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 291.0 | 2.72× faster |
| integer mod | 1,024 elements, int64 | 1,834.3 | 674.7 | 2.72× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 791.5 | 291.0 | 2.72× faster |
| integer pow | 1,024 elements, int64 | 1,818.5 | 668.5 | 2.72× faster |
| integer equal | 3 elements, int64 | 258.2 | 94.9 | 2.72× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 291.0 | 2.72× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 792.0 | 291.0 | 2.72× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 291.0 | 2.72× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 408.3 | 150.0 | 2.72× faster |
| Output reuse: fmin | 8 × 3, float64 | 408.3 | 150.0 | 2.72× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,752.1 | 2,479.2 | 2.72× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,166.0 | 4,833.0 | 2.72× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,750.0 | 4,312.5 | 2.72× faster |
| integer less equal | 3 elements, int64 | 259.1 | 94.9 | 2.73× faster |
| integer greater | 3 elements, int64 | 258.6 | 94.7 | 2.73× faster |
| operator.floordiv | 3 elements | 268.8 | 98.4 | 2.73× faster |
| integer operator.power | 1,024 elements, int64 | 1,828.7 | 669.4 | 2.73× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,625.0 | 958.0 | 2.74× faster |
| integer operator.remainder | 3 elements, int64 | 264.4 | 96.4 | 2.74× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,791.0 | 4,291.0 | 2.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 687.5 | 250.0 | 2.75× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 687.5 | 250.0 | 2.75× faster |
| Array method: sum | 1,024 elements | 574.5 | 208.9 | 2.75× faster |
| operator.right shift | 3 elements | 277.8 | 101.0 | 2.75× faster |
| flip | 1,024 elements | 269.8 | 97.9 | 2.76× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,729.5 | 3,167.0 | 2.76× faster |
| pow | 3 elements | 275.1 | 99.7 | 2.76× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,846.1 | 668.8 | 2.76× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,187.5 | 792.0 | 2.76× faster |
| power | 3 elements | 275.3 | 99.6 | 2.76× faster |
| flip | 3 elements | 270.4 | 97.7 | 2.77× faster |
| less | 3 elements | 264.2 | 95.4 | 2.77× faster |
| equal | 3 elements | 262.4 | 94.5 | 2.78× faster |
| greater equal | 3 elements | 264.9 | 95.4 | 2.78× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 812.5 | 292.0 | 2.78× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 812.5 | 292.0 | 2.78× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 812.5 | 292.0 | 2.78× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 812.5 | 291.0 | 2.79× faster |
| sqrt | 3 elements | 227.3 | 81.4 | 2.79× faster |
| operator.left shift | 3 elements | 280.4 | 100.4 | 2.79× faster |
| not equal | 3 elements | 265.4 | 94.9 | 2.80× faster |
| less equal | 3 elements | 264.3 | 94.5 | 2.80× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 991.7 | 354.2 | 2.80× faster |
| vstack | 3 elements | 1,145.4 | 409.0 | 2.80× faster |
| integer operator.bitwise and | 3 elements, int64 | 270.3 | 96.5 | 2.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 583.0 | 208.0 | 2.80× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 375.6 | 134.0 | 2.80× faster |
| 2D vector absolute value | pre-existing rows | 233.4 | 83.2 | 2.81× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,712.5 | 610.4 | 2.81× faster |
| ix  | 1,024 elements | 1,301.7 | 463.8 | 2.81× faster |
| greater | 3 elements | 264.7 | 94.2 | 2.81× faster |
| bool | scalar 1,024 | 165.0 | 58.7 | 2.81× faster |
| Arguments: tobytes order | 512 × 3, float64 | 879.2 | 312.5 | 2.81× faster |
| integer operator.bitwise or | 3 elements, int64 | 272.1 | 96.7 | 2.81× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,520.5 | 1,250.0 | 2.82× faster |
| arange | 3 elements | 258.0 | 91.6 | 2.82× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 917.0 | 2.82× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 917.0 | 2.82× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 917.0 | 2.82× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,584.0 | 917.0 | 2.82× faster |
| abs | 3 elements | 234.8 | 83.0 | 2.83× faster |
| round.decimals | 3 elements | 1,441.9 | 509.4 | 2.83× faster |
| absolute | 3 elements | 234.2 | 82.7 | 2.83× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| in-place power | 1,024 elements | 708.0 | 250.0 | 2.83× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,125.0 | 750.0 | 2.83× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,487.5 | 525.0 | 2.83× faster |
| diagonal | 1 × 3 | 402.1 | 141.9 | 2.83× faster |
| integer operator.less | 3 elements, int64 | 271.2 | 95.7 | 2.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.5 | 250.0 | 2.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.5 | 250.0 | 2.83× faster |
| 3D vector absolute value | pre-existing rows | 237.0 | 83.6 | 2.83× faster |
| negative | 3 elements | 235.3 | 83.0 | 2.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 709.0 | 250.0 | 2.84× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 250.0 | 2.84× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 250.0 | 2.84× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 250.0 | 2.84× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 250.0 | 2.84× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,091.6 | 737.5 | 2.84× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,737.5 | 612.5 | 2.84× faster |
| diagonal | 32 × 32 | 403.8 | 142.3 | 2.84× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,604.5 | 917.0 | 2.84× faster |
| Array method: astype | 1,024 elements | 653.9 | 230.0 | 2.84× faster |
| around.decimals | 3 elements | 1,448.3 | 509.2 | 2.84× faster |
| Output reuse: copysign | 8 × 3, float64 | 404.1 | 141.7 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 292.0 | 2.85× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| Arguments: bincount weights | 512 elements | 1,629.1 | 570.8 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 291.0 | 2.86× faster |
| bool | scalar 3 | 163.7 | 57.1 | 2.87× faster |
| Output reuse: add | 8 × 3, float64 | 400.0 | 139.5 | 2.87× faster |
| floor divide | 1,024 elements | 5,143.9 | 1,793.6 | 2.87× faster |
| integer operator.greater equal | 3 elements, int64 | 271.9 | 94.7 | 2.87× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,556.2 | 541.7 | 2.87× faster |
| integer operator.equal | 3 elements, int64 | 271.4 | 94.4 | 2.87× faster |
| integer operator.not equal | 3 elements, int64 | 271.2 | 94.3 | 2.88× faster |
| matmul | 1,024 elements | 654.3 | 227.4 | 2.88× faster |
| stack | 1,024 elements | 1,578.3 | 548.4 | 2.88× faster |
| Output reuse: maximum | 8 × 3, float64 | 408.4 | 141.7 | 2.88× faster |
| take | 1,024 elements | 2,906.0 | 1,005.6 | 2.89× faster |
| integer operator.less equal | 3 elements, int64 | 272.8 | 94.4 | 2.89× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 939.6 | 325.0 | 2.89× faster |
| integer operator.greater | 3 elements, int64 | 272.3 | 94.1 | 2.89× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,271.0 | 4,583.0 | 2.90× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,417.0 | 833.0 | 2.90× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,750.0 | 1,291.5 | 2.90× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,208.5 | 4,542.0 | 2.91× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 917.0 | 2.91× faster |
| Output reuse: multiply | 8 × 3, float64 | 400.0 | 137.5 | 2.91× faster |
| Output reuse: divide | 8 × 3, float64 | 400.0 | 137.5 | 2.91× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 916.0 | 2.91× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,917.0 | 1,000.0 | 2.92× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 729.5 | 250.0 | 2.92× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,462.5 | 1,183.4 | 2.93× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 791.5 | 270.5 | 2.93× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 854.5 | 292.0 | 2.93× faster |
| Output reuse: divmod | 512 × 3, float64 | 8,110.4 | 2,770.9 | 2.93× faster |
| 3D vector unary plus | pre-existing rows | 244.6 | 83.5 | 2.93× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,404.1 | 479.2 | 2.93× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,687.5 | 917.0 | 2.93× faster |
| Output reuse: subtract | 8 × 3, float64 | 404.1 | 137.5 | 2.94× faster |
| integer operator.positive | 3 elements, int64 | 244.9 | 83.3 | 2.94× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,542.0 | 4,604.5 | 2.94× faster |
| ceil | 3 elements | 233.6 | 79.4 | 2.94× faster |
| integer operator.negative | 3 elements, int64 | 242.1 | 82.2 | 2.95× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,333.0 | 792.0 | 2.95× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,895.5 | 4,375.0 | 2.95× faster |
| 2D vector unary plus | pre-existing rows | 245.3 | 83.2 | 2.95× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,818.8 | 616.7 | 2.95× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,458.0 | 833.0 | 2.95× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,459.0 | 833.0 | 2.95× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,916.5 | 4,375.0 | 2.95× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 917.0 | 2.95× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 917.0 | 2.95× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,958.0 | 1,000.0 | 2.96× faster |
| ix  | 3 elements | 1,315.1 | 444.3 | 2.96× faster |
| random.uniform | 1,024 elements | 5,101.7 | 1,722.9 | 2.96× faster |
| squeeze | 1 × 3 | 195.4 | 65.8 | 2.97× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,292.0 | 770.5 | 2.97× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,354.5 | 791.5 | 2.97× faster |
| fliplr | 1,024 elements | 228.5 | 76.7 | 2.98× faster |
| dot | 1,024 elements | 505.2 | 169.3 | 2.98× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,562.5 | 4,542.0 | 2.99× faster |
| diag | 3 elements | 641.0 | 214.6 | 2.99× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,045.9 | 350.0 | 2.99× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 625.0 | 209.0 | 2.99× faster |
| floor | 3 elements | 232.5 | 77.7 | 2.99× faster |
| Output reuse: round | 512 × 3, float64 | 810.4 | 270.8 | 2.99× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 244.6 | 81.7 | 2.99× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 167.0 | 2.99× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 167.0 | 2.99× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 500.0 | 167.0 | 2.99× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 167.0 | 2.99× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 625.0 | 208.5 | 3.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,375.0 | 792.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 750.0 | 250.0 | 3.00× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,625.0 | 875.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 250.0 | 3.00× faster |
| Output reuse: minimum | 8 × 3, float64 | 412.5 | 137.5 | 3.00× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,500.0 | 1,833.0 | 3.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 333.0 | 3.00× faster |
| operator.xor | 3 elements | 282.0 | 93.9 | 3.00× faster |
| Array method: max | 3 elements | 374.6 | 124.6 | 3.01× faster |
| variable-count repeat | 8 elements, float64, reversed | 875.0 | 291.0 | 3.01× faster |
| variable-count repeat | 8 elements, int64, reversed | 875.0 | 291.0 | 3.01× faster |
| integer operator.invert | 3 elements, int64 | 244.6 | 81.3 | 3.01× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,166.0 | 4,375.0 | 3.01× faster |
| array | 1,024 elements | 20,036.0 | 6,657.7 | 3.01× faster |
| Arguments: searchsorted right | 512 elements | 664.5 | 220.8 | 3.01× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.0 | 3.01× faster |
| diff | 1,024 elements | 1,327.5 | 440.0 | 3.02× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,739.6 | 1,570.8 | 3.02× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,208.0 | 4,375.0 | 3.02× faster |
| Arguments: index range | 8 × 3, float64 | 1,283.3 | 425.0 | 3.02× faster |
| integer operator.absolute | 3 elements, int64 | 242.8 | 80.4 | 3.02× faster |
| linalg.det | 32 × 32 | 4,812.3 | 1,592.3 | 3.02× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,395.5 | 792.0 | 3.02× faster |
| determinant | 32 × 32 | 4,806.2 | 1,588.0 | 3.03× faster |
| fliplr | 3 elements | 232.3 | 76.7 | 3.03× faster |
| Output reuse: positive | 512 × 3, float64 | 795.8 | 262.5 | 3.03× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,002.1 | 329.2 | 3.04× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,583.5 | 3,145.5 | 3.05× faster |
| Output reuse: logical not | 512 × 3, float64 | 800.0 | 262.5 | 3.05× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,033.3 | 3,945.8 | 3.05× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,917.0 | 3,250.0 | 3.05× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,917.0 | 3,250.0 | 3.05× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,584.0 | 1,500.0 | 3.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,042.0 | 667.0 | 3.06× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,875.0 | 937.5 | 3.07× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,500.0 | 1,792.0 | 3.07× faster |
| array equiv | 3 elements | 928.1 | 301.9 | 3.07× faster |
| add | 3 elements | 258.4 | 84.0 | 3.08× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 743.7 | 241.7 | 3.08× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,625.0 | 3,125.0 | 3.08× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,437.5 | 791.0 | 3.08× faster |
| Arguments: ones like shape | 512 × 3, float64 | 966.7 | 312.5 | 3.09× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 875.0 | 3.09× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 875.0 | 3.09× faster |
| Array method: min | 3 elements | 375.8 | 121.3 | 3.10× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 956.3 | 308.4 | 3.10× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,654.1 | 533.3 | 3.10× faster |
| Array method: prod | 3 elements | 437.3 | 140.8 | 3.11× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,979.5 | 958.5 | 3.11× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,979.5 | 958.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,333.5 | 750.0 | 3.11× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,334.0 | 750.0 | 3.11× faster |
| broadcast arrays | 1,024 elements | 758.8 | 243.5 | 3.12× faster |
| inner | 1,024 elements | 609.2 | 195.2 | 3.12× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,666.7 | 533.4 | 3.12× faster |
| eye | 32 × 32 | 974.8 | 311.9 | 3.13× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 958.5 | 3.13× faster |
| random.rand | 3 elements | 345.0 | 110.2 | 3.13× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 958.0 | 3.13× faster |
| frombuffer.offset | 1,024 elements | 326.7 | 104.2 | 3.14× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,437.5 | 458.0 | 3.14× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,583.0 | 1,458.5 | 3.14× faster |
| distance | 1,024 elements | 1,300.9 | 413.5 | 3.15× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,625.0 | 833.0 | 3.15× faster |
| hstack | 1,024 elements | 1,150.6 | 364.5 | 3.16× faster |
| Arguments: unique equal nan | 512 elements | 7,458.4 | 2,362.5 | 3.16× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,895.5 | 917.0 | 3.16× faster |
| broadcast arrays | 3 elements | 764.2 | 241.9 | 3.16× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 250.0 | 3.16× faster |
| sort | 3 elements, non-monotonic | 516.3 | 163.1 | 3.17× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 791.5 | 250.0 | 3.17× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.5 | 250.0 | 3.17× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 791.5 | 250.0 | 3.17× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.5 | 250.0 | 3.17× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 791.5 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 791.5 | 250.0 | 3.17× faster |
| variable-count repeat | 8 elements, float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| variable-count repeat | 8 elements, int64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| hypot | 1,024 elements | 2,277.8 | 718.9 | 3.17× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,123.0 | 354.2 | 3.17× faster |
| positive | 1,024 elements | 634.7 | 200.1 | 3.17× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,270.8 | 1,975.0 | 3.18× faster |
| Arguments: take clip | 8 × 3, float64 | 720.8 | 227.0 | 3.18× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,042.0 | 958.0 | 3.18× faster |
| Arguments: full like shape | 512 × 3, float64 | 987.5 | 310.5 | 3.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,458.0 | 458.0 | 3.18× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 666.0 | 209.0 | 3.19× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 666.0 | 209.0 | 3.19× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,187.5 | 1,000.0 | 3.19× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 312.5 | 3.20× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 208.0 | 3.20× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 666.0 | 208.0 | 3.20× faster |
| in-place left shift | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,295.8 | 1,029.2 | 3.20× faster |
| in-place right shift | 1,024 elements | 666.5 | 208.0 | 3.20× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 208.0 | 3.21× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 208.0 | 3.21× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 208.0 | 3.21× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 208.0 | 3.21× faster |
| in-place bitwise and | 1,024 elements | 667.0 | 208.0 | 3.21× faster |
| in-place bitwise or | 1,024 elements | 667.0 | 208.0 | 3.21× faster |
| in-place bitwise xor | 1,024 elements | 667.0 | 208.0 | 3.21× faster |
| subtract | 3 elements | 256.8 | 80.0 | 3.21× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,270.5 | 4,125.0 | 3.22× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,125.0 | 2,833.0 | 3.22× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,175.0 | 675.0 | 3.22× faster |
| frombuffer.offset | 3 elements | 325.8 | 101.0 | 3.23× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,197.9 | 681.3 | 3.23× faster |
| moveaxis | 1 × 3 | 1,548.3 | 479.4 | 3.23× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,020.5 | 625.0 | 3.23× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,166.5 | 2,833.0 | 3.24× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,266.7 | 700.0 | 3.24× faster |
| less | 1,024 elements | 673.6 | 208.0 | 3.24× faster |
| not equal | 1,024 elements | 674.1 | 208.1 | 3.24× faster |
| multiply | 3 elements | 259.8 | 80.2 | 3.24× faster |
| moveaxis | 16 × 64 | 1,560.2 | 481.5 | 3.24× faster |
| equal | 1,024 elements | 673.3 | 207.6 | 3.24× faster |
| Output reuse: clip | 8 × 3, float64 | 1,231.3 | 379.2 | 3.25× faster |
| less equal | 1,024 elements | 674.3 | 207.5 | 3.25× faster |
| squared length | 1,024 elements | 522.0 | 160.4 | 3.25× faster |
| greater | 1,024 elements | 675.3 | 207.5 | 3.25× faster |
| greater equal | 1,024 elements | 675.6 | 207.5 | 3.26× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,916.5 | 3,958.0 | 3.26× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,041.5 | 625.0 | 3.27× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 854.5 | 3.27× faster |
| logical xor | 1,024 elements | 977.3 | 299.0 | 3.27× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,291.5 | 4,062.5 | 3.27× faster |
| flatnonzero | 3 elements | 586.5 | 179.0 | 3.28× faster |
| 3D vector negation | pre-existing rows | 248.0 | 75.6 | 3.28× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,683.4 | 816.6 | 3.29× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,916.0 | 583.0 | 3.29× faster |
| cumprod | 1,024 elements | 4,487.4 | 1,365.1 | 3.29× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,168.8 | 1,570.8 | 3.29× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,292.0 | 1,000.0 | 3.29× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,916.5 | 2,708.0 | 3.29× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 834.0 | 3.30× faster |
| Array protocol: repr | 1,024 int64 elements | 14,067.1 | 4,261.0 | 3.30× faster |
| 2D vector negation | pre-existing rows | 248.7 | 75.3 | 3.30× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,959.0 | 2,708.0 | 3.31× faster |
| array equiv | 1,024 elements | 1,387.9 | 417.7 | 3.32× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,000.0 | 2,708.5 | 3.32× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,000.0 | 2,708.0 | 3.32× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,770.5 | 833.5 | 3.32× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,260.5 | 379.2 | 3.32× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,187.5 | 958.0 | 3.33× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 417.0 | 125.0 | 3.34× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 417.0 | 125.0 | 3.34× faster |
| count nonzero | 1,024 elements | 514.2 | 154.0 | 3.34× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 834.0 | 3.35× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 834.0 | 3.35× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 833.5 | 3.35× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,812.5 | 541.0 | 3.35× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 833.0 | 3.35× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,125.0 | 335.5 | 3.35× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,062.5 | 3,895.5 | 3.35× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,727.1 | 1,408.4 | 3.36× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,958.0 | 583.0 | 3.36× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,179.1 | 2,137.5 | 3.36× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,542.0 | 459.0 | 3.36× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,189.6 | 354.1 | 3.36× faster |
| eye | 2 × 2 | 672.9 | 200.0 | 3.36× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,191.7 | 2,137.5 | 3.36× faster |
| 3D vector addition | pre-existing rows | 273.7 | 81.0 | 3.38× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 562.5 | 166.0 | 3.39× faster |
| all | 1,024 elements | 1,470.6 | 433.9 | 3.39× faster |
| intp | scalar 1,024 | 188.5 | 55.6 | 3.39× faster |
| int64 | scalar 3 | 187.5 | 55.2 | 3.40× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,833.0 | 834.0 | 3.40× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,084.0 | 1,791.0 | 3.40× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,125.0 | 625.0 | 3.40× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,562.5 | 459.0 | 3.40× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 709.0 | 208.0 | 3.41× faster |
| intp | scalar 3 | 187.5 | 55.0 | 3.41× faster |
| array equal | 3 elements | 781.5 | 229.0 | 3.41× faster |
| operator.matmul | 1,024 elements | 667.7 | 195.6 | 3.41× faster |
| Output reuse: copysign | 512 × 3, float64 | 995.9 | 291.7 | 3.41× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,708.5 | 500.0 | 3.42× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,124.5 | 1,791.0 | 3.42× faster |
| diff | 3 elements | 1,130.0 | 330.4 | 3.42× faster |
| vecdot | 1,024 elements | 624.6 | 182.5 | 3.42× faster |
| int64 | scalar 1,024 | 188.3 | 55.0 | 3.42× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 583.0 | 3.43× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 583.0 | 3.43× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,292.0 | 959.0 | 3.43× faster |
| Output reuse: floor divide | 512 × 3, float64 | 8,745.9 | 2,545.8 | 3.44× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,292.0 | 958.0 | 3.44× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,292.0 | 958.0 | 3.44× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,229.2 | 647.9 | 3.44× faster |
| 2D vector addition | pre-existing rows | 274.3 | 79.7 | 3.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,583.0 | 459.0 | 3.45× faster |
| rollaxis | 16 × 64 | 392.3 | 113.7 | 3.45× faster |
| Output reuse: hypot | 8 × 3, float64 | 445.9 | 129.2 | 3.45× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,187.5 | 1,792.0 | 3.45× faster |
| Array method: prod | 1,024 elements | 1,753.8 | 507.3 | 3.46× faster |
| trace | 32 × 32 | 694.6 | 200.8 | 3.46× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,875.0 | 542.0 | 3.46× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,875.0 | 542.0 | 3.46× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,875.0 | 542.0 | 3.46× faster |
| Arguments: take wrap | 8 × 3, float64 | 750.0 | 216.7 | 3.46× faster |
| rollaxis | 1 × 3 | 393.5 | 113.5 | 3.47× faster |
| full | 1,024 elements | 644.6 | 185.8 | 3.47× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,916.5 | 2,854.5 | 3.47× faster |
| in-place power | 3 elements | 292.0 | 84.0 | 3.48× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,500.0 | 1,292.0 | 3.48× faster |
| logical or | 1,024 elements | 1,063.3 | 304.7 | 3.49× faster |
| Arguments: astype dtype | 512 × 3, float64 | 887.5 | 254.2 | 3.49× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,041.5 | 584.0 | 3.50× faster |
| Array method: any | 3 elements | 717.1 | 205.0 | 3.50× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,833.0 | 1,667.0 | 3.50× faster |
| Output reuse: stack | 8 × 3, float64 | 1,516.7 | 433.4 | 3.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 437.5 | 125.0 | 3.50× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 3,792.0 | 1,083.0 | 3.50× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,292.0 | 1,792.0 | 3.51× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 583.0 | 166.0 | 3.51× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 583.0 | 166.0 | 3.51× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 854.0 | 3.51× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,229.5 | 917.0 | 3.52× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,166.0 | 1,750.0 | 3.52× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,417.0 | 1,250.0 | 3.53× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,750.0 | 1,625.0 | 3.54× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,916.0 | 541.0 | 3.54× faster |
| meshgrid | two 32-element vectors | 6,384.4 | 1,797.5 | 3.55× faster |
| array equal | 1,024 elements | 1,243.3 | 350.0 | 3.55× faster |
| Array protocol: iter | 3 int64 elements | 427.2 | 120.2 | 3.55× faster |
| 3D vector subtraction | pre-existing rows | 269.6 | 75.8 | 3.56× faster |
| divmod | 3 elements | 607.8 | 170.6 | 3.56× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,792.0 | 1,625.0 | 3.56× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,312.5 | 1,208.0 | 3.57× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,729.5 | 1,604.5 | 3.57× faster |
| Output reuse: argmax | 8 × 3, float64 | 625.0 | 175.0 | 3.57× faster |
| Arguments: index tuple | 8 × 3, float64 | 954.2 | 266.6 | 3.58× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,417.0 | 1,791.5 | 3.58× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,645.5 | 459.0 | 3.58× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 209.0 | 3.59× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 209.0 | 3.59× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 209.0 | 3.59× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 209.0 | 3.59× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 209.0 | 3.59× faster |
| 3D vector component-wise multiplication | pre-existing rows | 273.8 | 76.2 | 3.59× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,735.4 | 1,316.6 | 3.60× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 208.5 | 3.60× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 208.5 | 3.60× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 208.5 | 3.60× faster |
| Arguments: index tuple | 512 × 3, float64 | 952.0 | 264.6 | 3.60× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 833.0 | 3.60× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 833.0 | 3.60× faster |
| 2D vector subtraction | pre-existing rows | 268.5 | 74.5 | 3.60× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 208.0 | 3.61× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 208.0 | 3.61× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 208.0 | 3.61× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 208.0 | 3.61× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,083.0 | 854.5 | 3.61× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,083.0 | 854.5 | 3.61× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,958.5 | 542.0 | 3.61× faster |
| full like | 1,024 elements | 753.1 | 207.5 | 3.63× faster |
| Output reuse: less equal | 8 × 3, float64 | 408.4 | 112.5 | 3.63× faster |
| Output reuse: greater | 8 × 3, float64 | 408.4 | 112.5 | 3.63× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,912.6 | 6,577.1 | 3.64× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,334.0 | 917.0 | 3.64× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 23,966.7 | 6,583.4 | 3.64× faster |
| where | 1,024 elements | 1,046.4 | 287.3 | 3.64× faster |
| 2D vector component-wise multiplication | pre-existing rows | 272.0 | 74.6 | 3.65× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,584.0 | 708.5 | 3.65× faster |
| Output reuse: argmin | 8 × 3, float64 | 623.0 | 170.8 | 3.65× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,042.0 | 833.0 | 3.65× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 958.0 | 3.65× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 458.0 | 125.0 | 3.66× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,833.0 | 500.0 | 3.67× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,666.0 | 1,000.0 | 3.67× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,708.0 | 2,375.0 | 3.67× faster |
| Output reuse: equal | 8 × 3, float64 | 412.5 | 112.5 | 3.67× faster |
| Output reuse: greater equal | 8 × 3, float64 | 412.5 | 112.5 | 3.67× faster |
| identity | 32 × 32 | 1,209.4 | 329.8 | 3.67× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,812.5 | 1,583.0 | 3.67× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,750.0 | 2,375.0 | 3.68× faster |
| Output reuse: amax | 512 × 3, float64 | 6,668.7 | 1,808.4 | 3.69× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,458.5 | 1,750.0 | 3.69× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,547.9 | 418.7 | 3.70× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,854.5 | 1,583.5 | 3.70× faster |
| trace | 1 × 3 | 683.3 | 184.8 | 3.70× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,542.0 | 417.0 | 3.70× faster |
| Output reuse: less | 8 × 3, float64 | 416.7 | 112.5 | 3.70× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,167.0 | 584.0 | 3.71× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,417.0 | 1,458.0 | 3.72× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,417.0 | 1,458.0 | 3.72× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,458.4 | 6,579.1 | 3.72× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,854.2 | 497.9 | 3.72× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,833.5 | 1,562.5 | 3.73× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,489.6 | 6,558.3 | 3.73× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,542.0 | 1,750.0 | 3.74× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,437.5 | 917.0 | 3.75× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,875.0 | 500.0 | 3.75× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,875.0 | 500.0 | 3.75× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,875.0 | 500.0 | 3.75× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,750.0 | 1,000.0 | 3.75× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,125.0 | 833.0 | 3.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,125.0 | 833.0 | 3.75× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,500.0 | 1,458.5 | 3.77× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,146.0 | 834.0 | 3.77× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 916.0 | 3.78× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 916.0 | 3.78× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.5 | 916.0 | 3.78× faster |
| take | 3 elements | 589.8 | 156.2 | 3.78× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 209.0 | 3.79× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,895.5 | 500.0 | 3.79× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,479.5 | 1,708.5 | 3.79× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 791.0 | 208.5 | 3.79× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,583.0 | 417.0 | 3.80× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,854.5 | 1,542.0 | 3.80× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,583.0 | 416.5 | 3.80× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,695.8 | 445.9 | 3.80× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,229.0 | 584.0 | 3.82× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 917.0 | 3.82× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,143.8 | 6,587.6 | 3.82× faster |
| repeat | 1,024 elements | 1,304.0 | 341.5 | 3.82× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 10,979.0 | 2,875.0 | 3.82× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 708.5 | 3.82× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,229.0 | 583.0 | 3.82× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,354.0 | 875.0 | 3.83× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,875.0 | 750.0 | 3.83× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,917.0 | 500.0 | 3.83× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,491.7 | 1,429.2 | 3.84× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 816.6 | 212.5 | 3.84× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,521.0 | 916.0 | 3.84× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,208.0 | 834.0 | 3.85× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,458.5 | 1,417.0 | 3.85× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,525.0 | 1,433.3 | 3.85× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,337.5 | 6,570.9 | 3.86× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 505.6 | 131.1 | 3.86× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,250.0 | 583.0 | 3.86× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,250.0 | 583.0 | 3.86× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 820.9 | 212.5 | 3.86× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,541.5 | 916.0 | 3.87× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,379.2 | 6,560.4 | 3.87× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,524.9 | 6,589.6 | 3.87× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 518.0 | 133.5 | 3.88× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,395.5 | 875.0 | 3.88× faster |
| Output reuse: not equal | 8 × 3, float64 | 420.8 | 108.4 | 3.88× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 708.0 | 3.88× faster |
| ones | 1,024 elements | 708.8 | 182.4 | 3.89× faster |
| stack | 3 elements | 1,237.3 | 318.3 | 3.89× faster |
| Output reuse: prod | 512 × 3, float64 | 3,850.0 | 989.5 | 3.89× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,625.0 | 417.0 | 3.90× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,625.0 | 417.0 | 3.90× faster |
| isneginf | 1,024 elements | 1,152.1 | 295.6 | 3.90× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 524.3 | 134.4 | 3.90× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,584.0 | 917.0 | 3.91× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,791.0 | 458.0 | 3.91× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,792.0 | 1,479.5 | 3.91× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,958.0 | 500.0 | 3.92× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,958.0 | 500.0 | 3.92× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,791.5 | 2,500.0 | 3.92× faster |
| 2D vector addition | indexed row, tuple as left operand | 525.4 | 134.1 | 3.92× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,208.0 | 1,583.0 | 3.92× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,812.5 | 2,500.0 | 3.92× faster |
| round | 1,024 elements | 764.3 | 194.3 | 3.93× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,750.0 | 1,458.5 | 3.94× faster |
| expand dims | 3 elements | 913.5 | 231.7 | 3.94× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,250.0 | 1,583.0 | 3.95× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 875.0 | 3.95× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 875.0 | 3.95× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 875.0 | 3.95× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.0 | 875.0 | 3.95× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.0 | 875.0 | 3.95× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,597.9 | 404.1 | 3.95× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,125.0 | 1,042.0 | 3.96× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,125.0 | 1,042.0 | 3.96× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,125.0 | 1,041.5 | 3.96× faster |
| expand dims | 1,024 elements | 916.2 | 231.3 | 3.96× faster |
| Arguments: fromiter count | 512 Python integers | 6,104.1 | 1,537.5 | 3.97× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,479.5 | 875.0 | 3.98× faster |
| Output reuse: not equal | 512 × 3, float64 | 981.2 | 245.8 | 3.99× faster |
| Output reuse: greater | 512 × 3, float64 | 964.6 | 241.6 | 3.99× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 750.0 | 4.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 125.0 | 4.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 125.0 | 4.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 125.0 | 4.00× faster |
| in-place mod | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place mod | 1,024 elements | 2,000.0 | 500.0 | 4.00× faster |
| in-place left shift | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place right shift | 3 elements | 500.0 | 125.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 667.0 | 166.5 | 4.01× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 583.0 | 145.5 | 4.01× faster |
| ravel multi index | 3 elements | 598.8 | 149.4 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 667.0 | 166.0 | 4.02× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 541.5 | 134.7 | 4.02× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 530.3 | 131.9 | 4.02× faster |
| integer true divide | 3 elements, int64 | 538.0 | 133.7 | 4.02× faster |
| integer divide | 3 elements, int64 | 538.8 | 133.8 | 4.03× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 470.8 | 116.6 | 4.04× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 546.9 | 135.4 | 4.04× faster |
| Arguments: full like shape | 8 × 3, float64 | 825.0 | 204.2 | 4.04× faster |
| around | 1,024 elements | 814.4 | 201.5 | 4.04× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,541.5 | 875.0 | 4.05× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 455.1 | 112.3 | 4.05× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,250.0 | 1,542.0 | 4.05× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,250.0 | 1,542.0 | 4.05× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,208.0 | 2,020.5 | 4.06× faster |
| broadcast shapes | 1,024 elements | 760.8 | 187.1 | 4.07× faster |
| broadcast shapes | 3 elements | 759.8 | 186.7 | 4.07× faster |
| 3D vector addition | indexed row, tuple as left operand | 548.1 | 134.6 | 4.07× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,208.0 | 542.0 | 4.07× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 519.7 | 127.5 | 4.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,396.0 | 833.0 | 4.08× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 783.4 | 191.7 | 4.09× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,583.0 | 875.0 | 4.09× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 524.5 | 127.7 | 4.11× faster |
| 2D vector addition | indexed row, tuple as right operand | 525.9 | 128.0 | 4.11× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 513.4 | 124.8 | 4.11× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,437.5 | 834.0 | 4.12× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,116.6 | 270.8 | 4.12× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,666.7 | 404.1 | 4.12× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,375.0 | 333.0 | 4.13× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,895.5 | 458.0 | 4.14× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 687.5 | 166.0 | 4.14× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 687.5 | 166.0 | 4.14× faster |
| Output reuse: greater equal | 512 × 3, float64 | 966.7 | 233.3 | 4.14× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,458.0 | 2,041.0 | 4.14× faster |
| Output reuse: right shift | 8 × 3, int64 | 466.7 | 112.5 | 4.15× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,660.4 | 400.0 | 4.15× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,250.0 | 542.0 | 4.15× faster |
| fromiter | 1,024 elements | 11,812.3 | 2,839.0 | 4.16× faster |
| Output reuse: less equal | 512 × 3, float64 | 970.8 | 233.3 | 4.16× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,162.5 | 279.2 | 4.16× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,083.0 | 500.0 | 4.17× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,125.0 | 750.0 | 4.17× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,042.0 | 250.0 | 4.17× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,042.0 | 250.0 | 4.17× faster |
| Output reuse: equal | 512 × 3, float64 | 975.0 | 233.3 | 4.18× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 470.8 | 112.5 | 4.18× faster |
| Output reuse: left shift | 8 × 3, int64 | 470.8 | 112.5 | 4.18× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 470.9 | 112.5 | 4.19× faster |
| cumsum | 1,024 elements | 4,476.2 | 1,067.3 | 4.19× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 875.0 | 208.5 | 4.20× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 542.8 | 129.3 | 4.20× faster |
| identity | 2 × 2 | 902.7 | 215.0 | 4.20× faster |
| Output reuse: less | 512 × 3, float64 | 970.9 | 231.2 | 4.20× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,625.0 | 625.0 | 4.20× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,625.0 | 625.0 | 4.20× faster |
| Output reuse: hypot | 512 × 3, float64 | 3,379.2 | 804.2 | 4.20× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,225.0 | 766.6 | 4.21× faster |
| ptp | 1,024 elements | 1,503.8 | 357.1 | 4.21× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,233.4 | 766.7 | 4.22× faster |
| argmax | 1,024 elements | 1,326.9 | 314.6 | 4.22× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 548.1 | 129.9 | 4.22× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,859.6 | 4,705.7 | 4.22× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,375.0 | 562.5 | 4.22× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,458.0 | 1,292.0 | 4.22× faster |
| 3D vector addition | indexed row, tuple as right operand | 548.8 | 129.9 | 4.22× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,645.5 | 625.0 | 4.23× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,771.0 | 2,542.0 | 4.24× faster |
| integer operator.true divide | 3 elements, int64 | 539.9 | 127.4 | 4.24× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 708.0 | 167.0 | 4.24× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,395.8 | 329.2 | 4.24× faster |
| Arguments: ones like shape | 8 × 3, float64 | 812.5 | 191.6 | 4.24× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,158.3 | 273.0 | 4.24× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 537.6 | 126.7 | 4.24× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,479.5 | 1,291.0 | 4.24× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,416.5 | 333.0 | 4.25× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 708.0 | 166.0 | 4.27× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 708.0 | 166.0 | 4.27× faster |
| interp.unordered | 3 elements | 507.9 | 119.0 | 4.27× faster |
| Array method: sum | 3 elements | 377.6 | 88.3 | 4.28× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,583.5 | 834.0 | 4.30× faster |
| Array method: mean | 1,024 elements | 1,384.0 | 321.5 | 4.30× faster |
| Arguments: searchsorted right | 8 elements | 645.8 | 150.0 | 4.31× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,771.0 | 2,500.0 | 4.31× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,291.0 | 1,458.5 | 4.31× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,141.7 | 495.8 | 4.32× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,066.7 | 477.0 | 4.33× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,709.0 | 625.0 | 4.33× faster |
| array split | 1,024 elements | 3,482.3 | 802.9 | 4.34× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,625.0 | 604.5 | 4.34× faster |
| bincount | 1,024 elements | 1,550.0 | 355.8 | 4.36× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,542.0 | 583.0 | 4.36× faster |
| Array protocol: iter | 1,024 int64 elements | 20,124.8 | 4,613.5 | 4.36× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,458.5 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.5 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,459.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,459.0 | 333.0 | 4.38× faster |
| meshgrid | two 3-element vectors | 5,831.5 | 1,330.4 | 4.38× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 604.1 | 137.5 | 4.39× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,562.5 | 583.0 | 4.40× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,541.0 | 2,167.0 | 4.40× faster |
| interp | 3 elements | 506.5 | 115.0 | 4.40× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 916.5 | 208.0 | 4.41× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 916.5 | 208.0 | 4.41× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 917.0 | 208.0 | 4.41× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,292.0 | 292.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,292.0 | 292.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,292.0 | 292.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,292.0 | 292.0 | 4.42× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,583.5 | 583.0 | 4.43× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,183.4 | 943.7 | 4.43× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,062.5 | 916.0 | 4.44× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,417.0 | 542.0 | 4.46× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,604.5 | 583.0 | 4.47× faster |
| split | 1,024 elements | 3,842.3 | 859.2 | 4.47× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,167.0 | 708.0 | 4.47× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,070.9 | 462.5 | 4.48× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,709.0 | 604.5 | 4.48× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 750.0 | 167.0 | 4.49× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 750.0 | 167.0 | 4.49× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,312.5 | 292.0 | 4.49× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,312.5 | 292.0 | 4.49× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 333.5 | 4.50× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,250.0 | 500.0 | 4.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,250.0 | 500.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,625.0 | 583.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,977.1 | 1,104.2 | 4.51× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,750.0 | 1,042.0 | 4.56× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,333.0 | 292.0 | 4.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,333.0 | 292.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,333.0 | 292.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,520.5 | 333.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,334.0 | 292.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,334.0 | 292.0 | 4.57× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,667.0 | 583.5 | 4.57× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,000.0 | 875.0 | 4.57× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,000.0 | 875.0 | 4.57× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,666.0 | 583.0 | 4.57× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,666.0 | 583.0 | 4.57× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,333.5 | 291.0 | 4.58× faster |
| array split | 3 elements | 3,024.4 | 659.2 | 4.59× faster |
| prod | 1,024 elements | 2,153.3 | 469.2 | 4.59× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,584.0 | 562.5 | 4.59× faster |
| broadcast to | 1,024 elements | 1,410.6 | 306.7 | 4.60× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,875.0 | 625.0 | 4.60× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,687.5 | 584.0 | 4.60× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,270.5 | 708.0 | 4.62× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,542.0 | 333.5 | 4.62× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| broadcast to | 3 elements | 1,404.6 | 303.5 | 4.63× faster |
| indices | 32 × 32 | 2,063.5 | 445.8 | 4.63× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,541.5 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,541.5 | 333.0 | 4.63× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,542.0 | 333.0 | 4.63× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,804.2 | 1,466.7 | 4.64× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,479.5 | 750.0 | 4.64× faster |
| 2D vector subtraction | existing row, tuple as left operand | 449.3 | 96.6 | 4.65× faster |
| 2D vector addition | existing row, tuple as right operand | 452.8 | 97.3 | 4.65× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 583.0 | 125.0 | 4.66× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 583.0 | 125.0 | 4.66× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,333.0 | 500.0 | 4.67× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,625.0 | 562.5 | 4.67× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 750.0 | 4.67× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,083.5 | 875.0 | 4.67× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,566.7 | 548.0 | 4.68× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,541.5 | 542.0 | 4.69× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,562.5 | 333.0 | 4.69× faster |
| matmul | 3 elements | 514.6 | 109.5 | 4.70× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 453.8 | 96.5 | 4.70× faster |
| ones like | 1,024 elements | 855.8 | 181.9 | 4.70× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,375.0 | 292.0 | 4.71× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,256.3 | 479.1 | 4.71× faster |
| 2D vector addition | existing row, tuple as left operand | 452.3 | 95.9 | 4.72× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,162.5 | 458.4 | 4.72× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 291.0 | 4.73× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,375.0 | 291.0 | 4.73× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,375.0 | 291.0 | 4.73× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,562.5 | 542.0 | 4.73× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,166.0 | 458.0 | 4.73× faster |
| split | 3 elements | 3,375.0 | 713.3 | 4.73× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,479.5 | 312.5 | 4.73× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 791.0 | 167.0 | 4.74× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 792.0 | 167.0 | 4.74× faster |
| full | 3 elements | 481.5 | 101.5 | 4.74× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,375.0 | 500.0 | 4.75× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 440.1 | 92.6 | 4.75× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,354.0 | 916.0 | 4.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,583.5 | 333.0 | 4.76× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,167.0 | 875.0 | 4.76× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,584.0 | 542.0 | 4.77× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 792.0 | 166.0 | 4.77× faster |
| 2D vector subtraction | existing row, tuple as right operand | 446.7 | 93.6 | 4.77× faster |
| 3D vector addition | existing row, tuple as right operand | 475.4 | 99.5 | 4.78× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,583.0 | 958.0 | 4.78× faster |
| in-place bitwise xor | 3 elements | 500.0 | 104.5 | 4.78× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 32,741.7 | 6,833.4 | 4.79× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,395.5 | 291.0 | 4.80× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,395.5 | 291.0 | 4.80× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 312.5 | 4.80× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 478.3 | 99.5 | 4.81× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 416.0 | 4.81× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 450.5 | 93.6 | 4.81× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,364.6 | 283.4 | 4.82× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,604.5 | 333.0 | 4.82× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,812.5 | 583.0 | 4.82× faster |
| 3D vector subtraction | existing row, tuple as left operand | 474.3 | 98.3 | 4.83× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,229.0 | 875.0 | 4.83× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,625.0 | 750.0 | 4.83× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,417.0 | 500.0 | 4.83× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 441.0 | 91.1 | 4.84× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,862.5 | 1,004.2 | 4.84× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,625.0 | 542.0 | 4.84× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,625.0 | 542.0 | 4.84× faster |
| where | 3 elements | 521.4 | 107.6 | 4.85× faster |
| 3D vector subtraction | existing row, tuple as right operand | 471.3 | 97.2 | 4.85× faster |
| zeros like: dtype=float | 512 elements | 808.3 | 166.7 | 4.85× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,416.0 | 292.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,833.0 | 583.5 | 4.86× faster |
| zeros like | 1,024 elements | 796.1 | 163.9 | 4.86× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,579.2 | 325.0 | 4.86× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,833.0 | 583.0 | 4.86× faster |
| zeros like: dtype=int | 512 elements | 810.5 | 166.7 | 4.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,416.0 | 291.0 | 4.87× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,417.0 | 291.0 | 4.87× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 10,562.0 | 2,167.0 | 4.87× faster |
| full like | 3 elements | 588.8 | 120.8 | 4.87× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,062.5 | 833.0 | 4.88× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,854.5 | 584.0 | 4.89× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,139.6 | 437.5 | 4.89× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,250.0 | 459.0 | 4.90× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,270.5 | 667.0 | 4.90× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,458.0 | 500.0 | 4.92× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,667.0 | 541.5 | 4.93× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,875.0 | 583.5 | 4.93× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 464.2 | 94.2 | 4.93× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,333.0 | 270.5 | 4.93× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 476.1 | 96.6 | 4.93× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,541.0 | 312.5 | 4.93× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,541.5 | 312.5 | 4.93× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,541.5 | 312.5 | 4.93× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,542.0 | 312.5 | 4.93× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,437.5 | 291.0 | 4.94× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,883.4 | 583.3 | 4.94× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 762.5 | 154.2 | 4.94× faster |
| vecdot | 3 elements | 468.3 | 94.6 | 4.95× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,542.0 | 917.0 | 4.95× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,542.0 | 917.0 | 4.95× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,895.5 | 584.0 | 4.96× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,883.3 | 581.3 | 4.96× faster |
| 3D vector addition | existing row, tuple as left operand | 477.9 | 95.8 | 4.99× faster |
| sum | 1,024 elements | 1,048.7 | 210.1 | 4.99× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,458.0 | 292.0 | 4.99× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,458.0 | 292.0 | 4.99× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.5 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.5 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,709.0 | 542.0 | 5.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,583.5 | 917.0 | 5.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,917.0 | 583.5 | 5.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,500.0 | 500.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,562.5 | 312.5 | 5.00× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,854.2 | 570.8 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 291.5 | 5.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,708.5 | 541.5 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.5 | 291.5 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,459.0 | 291.5 | 5.01× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 465.5 | 93.0 | 5.01× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,708.0 | 541.0 | 5.01× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,459.0 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,459.0 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,459.0 | 291.0 | 5.01× faster |
| repeat | 3 elements | 565.4 | 112.5 | 5.03× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 29,625.0 | 5,879.2 | 5.04× faster |
| remainder | 1,024 elements | 5,227.0 | 1,036.8 | 5.04× faster |
| mod | 1,024 elements | 5,228.3 | 1,036.8 | 5.04× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,256.3 | 445.8 | 5.06× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,479.5 | 292.0 | 5.07× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,479.5 | 292.0 | 5.07× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,479.5 | 292.0 | 5.07× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,959.0 | 584.0 | 5.07× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,959.0 | 583.0 | 5.08× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,959.0 | 583.0 | 5.08× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 270.5 | 5.08× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 270.5 | 5.08× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,479.5 | 291.0 | 5.08× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,479.5 | 291.0 | 5.08× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,187.0 | 625.0 | 5.10× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,839.6 | 360.4 | 5.10× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,792.0 | 1,917.0 | 5.11× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,770.5 | 542.0 | 5.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,917.0 | 375.0 | 5.11× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,688.0 | 917.0 | 5.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 584.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| Output reuse: round | 8 × 3, float64 | 623.0 | 120.9 | 5.15× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 291.0 | 5.15× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 291.0 | 5.15× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 291.0 | 5.15× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 291.0 | 5.15× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,500.0 | 291.0 | 5.15× faster |
| integer operator.matmul | 3 elements, int64 | 495.2 | 95.9 | 5.16× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,291.5 | 250.0 | 5.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,292.0 | 250.0 | 5.17× faster |
| Arguments: take clip | 512 × 3, float64 | 4,450.0 | 858.3 | 5.18× faster |
| amax | 1,024 elements | 915.3 | 176.5 | 5.19× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 30,283.3 | 5,837.5 | 5.19× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,708.0 | 520.5 | 5.20× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,708.5 | 520.5 | 5.20× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,520.5 | 292.0 | 5.21× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,520.5 | 292.0 | 5.21× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,520.5 | 292.0 | 5.21× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,562.5 | 875.0 | 5.21× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,562.5 | 875.0 | 5.21× faster |
| amin | 1,024 elements | 915.4 | 175.4 | 5.22× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,520.5 | 291.0 | 5.23× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,021.0 | 1,917.0 | 5.23× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 270.5 | 5.24× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,417.0 | 270.5 | 5.24× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,312.5 | 250.0 | 5.25× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,541.0 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,541.5 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,541.5 | 292.0 | 5.28× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| clip | 1,024 elements | 1,880.7 | 356.0 | 5.28× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,083.0 | 583.0 | 5.29× faster |
| Output reuse: stack | 512 × 3, float64 | 6,139.6 | 1,160.5 | 5.29× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,541.0 | 291.0 | 5.30× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 291.0 | 5.30× faster |
| 2D vector cross product | pre-existing rows | 304.0 | 57.2 | 5.31× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,672.9 | 314.6 | 5.32× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,437.0 | 458.0 | 5.32× faster |
| flatnonzero | 1,024 elements | 2,634.0 | 495.0 | 5.32× faster |
| nonzero | 1,024 elements | 2,387.9 | 447.9 | 5.33× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,333.0 | 250.0 | 5.33× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,000.0 | 750.0 | 5.33× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,584.0 | 1,791.0 | 5.35× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,520.9 | 283.3 | 5.37× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,459.0 | 458.0 | 5.37× faster |
| zeros like: dtype=bool | 8 elements | 716.6 | 133.3 | 5.38× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,916.0 | 542.0 | 5.38× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,354.5 | 250.0 | 5.42× faster |
| Array method: any | 1,024 elements | 1,126.7 | 207.7 | 5.42× faster |
| Array method: all | 3 elements | 654.4 | 120.6 | 5.43× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,437.5 | 1,000.0 | 5.44× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,334.0 | 792.0 | 5.47× faster |
| random.randint | 1,024 elements | 8,413.8 | 1,537.5 | 5.47× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,812.5 | 1,792.0 | 5.48× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,510.5 | 275.0 | 5.49× faster |
| zeros like: dtype=bool | 512 elements | 756.2 | 137.5 | 5.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,750.0 | 500.0 | 5.50× faster |
| zeros like: dtype=float | 8 elements | 712.5 | 129.2 | 5.51× faster |
| zeros like: dtype=int | 8 elements | 712.5 | 129.1 | 5.52× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,375.0 | 792.0 | 5.52× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,808.4 | 508.3 | 5.53× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 625.0 | 5.53× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 542.0 | 5.54× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 270.5 | 5.55× faster |
| ravel multi index | 1,024 elements | 3,612.9 | 648.7 | 5.57× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,395.5 | 250.0 | 5.58× faster |
| linspace: dtype=float64 | 512 samples | 3,012.5 | 539.6 | 5.58× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,537.5 | 275.0 | 5.59× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,412.5 | 787.5 | 5.60× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,334.0 | 416.5 | 5.60× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,917.0 | 520.5 | 5.60× faster |
| interp.unordered | 1,024 elements | 51,947.7 | 9,258.1 | 5.61× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,042.0 | 541.0 | 5.62× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,354.0 | 417.0 | 5.65× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,000.0 | 708.0 | 5.65× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,416.5 | 250.0 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,462.5 | 433.3 | 5.68× faster |
| tile | 1,024 elements | 1,860.8 | 325.4 | 5.72× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,764.6 | 308.4 | 5.72× faster |
| radians | 1,024 elements | 1,273.9 | 222.4 | 5.73× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,739.5 | 650.0 | 5.75× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 10,562.5 | 1,834.0 | 5.76× faster |
| rad2deg | 1,024 elements | 1,274.2 | 220.5 | 5.78× faster |
| deg2rad | 1,024 elements | 1,273.6 | 220.3 | 5.78× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,895.5 | 500.0 | 5.79× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,417.0 | 417.0 | 5.80× faster |
| Output reuse: amin | 512 × 3, float64 | 6,673.0 | 1,150.0 | 5.80× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,108.3 | 1,223.0 | 5.81× faster |
| fabs | 1,024 elements | 1,285.0 | 220.8 | 5.82× faster |
| argmin | 3 elements | 613.1 | 105.0 | 5.84× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,166.5 | 542.0 | 5.84× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,437.5 | 417.0 | 5.85× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,437.5 | 417.0 | 5.85× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,197.9 | 204.2 | 5.87× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,167.0 | 708.0 | 5.89× faster |
| degrees | 1,024 elements | 1,274.4 | 216.5 | 5.89× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,187.5 | 541.0 | 5.89× faster |
| searchsorted | 3 elements | 564.6 | 95.8 | 5.89× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,437.5 | 583.0 | 5.90× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,479.5 | 250.0 | 5.92× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,209.0 | 542.0 | 5.92× faster |
| argwhere | 1,024 elements | 3,779.0 | 635.4 | 5.95× faster |
| in-place floor divide | 3 elements | 500.0 | 84.0 | 5.95× faster |
| in-place bitwise or | 3 elements | 500.0 | 84.0 | 5.95× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,479.5 | 583.0 | 5.97× faster |
| inner | 3 elements | 466.5 | 77.9 | 5.99× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,185.4 | 364.6 | 5.99× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 417.0 | 6.00× faster |
| Output reuse: radians | 512 × 3, float64 | 1,762.5 | 293.8 | 6.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| in-place bitwise and | 3 elements | 500.0 | 83.0 | 6.02× faster |
| Array method: mean | 3 elements | 1,195.8 | 198.3 | 6.03× faster |
| argmax | 3 elements | 638.1 | 105.8 | 6.03× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,393.8 | 395.9 | 6.05× faster |
| Output reuse: sum | 8 × 3, float64 | 1,214.6 | 200.0 | 6.07× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,042.0 | 500.0 | 6.08× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,042.0 | 500.0 | 6.08× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 6,084.0 | 1,000.0 | 6.08× faster |
| operator.matmul | 3 elements | 516.0 | 84.6 | 6.10× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 6,104.5 | 1,000.0 | 6.10× faster |
| unique: return index | 512 elements | 13,752.0 | 2,252.1 | 6.11× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 943.7 | 154.2 | 6.12× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,552.1 | 416.7 | 6.12× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,542.0 | 250.0 | 6.17× faster |
| around | 3 elements | 616.3 | 99.8 | 6.18× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,243.7 | 362.5 | 6.19× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,584.0 | 417.0 | 6.20× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,087.5 | 175.0 | 6.21× faster |
| hstack | 3 elements | 830.3 | 133.0 | 6.24× faster |
| argsort | 3 elements, non-monotonic | 722.3 | 115.2 | 6.27× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,875.0 | 458.0 | 6.28× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,625.0 | 417.0 | 6.29× faster |
| Output reuse: take | 8 × 3, float64 | 1,029.1 | 162.5 | 6.33× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,362.5 | 529.2 | 6.35× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,187.5 | 500.0 | 6.38× faster |
| linspace: dtype=int64 | 512 samples | 3,775.0 | 591.7 | 6.38× faster |
| Output reuse: remainder | 512 × 3, float64 | 8,683.3 | 1,360.4 | 6.38× faster |
| diagflat | 32 elements | 2,422.7 | 378.1 | 6.41× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,629.2 | 254.2 | 6.41× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,208.0 | 500.0 | 6.42× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,229.5 | 500.0 | 6.46× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,979.5 | 458.0 | 6.51× faster |
| 3D vector dot product | pre-existing rows | 363.7 | 55.9 | 6.51× faster |
| mean | 1,024 elements | 1,583.3 | 242.9 | 6.52× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,729.5 | 417.0 | 6.55× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,875.0 | 437.5 | 6.57× faster |
| Output reuse: amax | 8 × 3, float64 | 1,262.5 | 191.6 | 6.59× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,375.0 | 208.5 | 6.59× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,591.7 | 847.9 | 6.59× faster |
| Output reuse: prod | 8 × 3, float64 | 1,154.2 | 175.0 | 6.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,375.0 | 208.0 | 6.61× faster |
| dot | 3 elements | 363.4 | 54.9 | 6.62× faster |
| unique: return index | 8 elements | 2,598.0 | 391.6 | 6.63× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,845.8 | 1,179.2 | 6.65× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,225.0 | 783.3 | 6.67× faster |
| 2D vector dot product | pre-existing rows | 363.4 | 54.2 | 6.70× faster |
| Output reuse: logical xor | 8 × 3, float64 | 927.1 | 137.5 | 6.74× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,667.0 | 395.5 | 6.74× faster |
| ones | 3 elements | 542.0 | 80.0 | 6.78× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,416.0 | 209.0 | 6.78× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,666.0 | 687.5 | 6.79× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,416.0 | 208.0 | 6.81× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,416.5 | 208.0 | 6.81× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,417.0 | 208.0 | 6.81× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,417.0 | 208.0 | 6.81× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 5,395.5 | 791.0 | 6.82× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,709.0 | 250.0 | 6.84× faster |
| Output reuse: all | 512 × 3, float64 | 4,535.4 | 662.5 | 6.85× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,709.0 | 395.5 | 6.85× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,146.0 | 458.5 | 6.86× faster |
| Output reuse: logical and | 8 × 3, float64 | 945.8 | 137.5 | 6.88× faster |
| Arguments: unique options | 512 elements | 20,277.1 | 2,937.5 | 6.90× faster |
| Output reuse: fabs | 512 × 3, float64 | 1,766.7 | 254.2 | 6.95× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,187.5 | 458.0 | 6.96× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,520.5 | 792.0 | 6.97× faster |
| 3D vector squared length | pre-existing rows | 379.8 | 54.4 | 6.98× faster |
| round | 3 elements | 588.1 | 84.2 | 6.98× faster |
| squared length | 3 elements | 382.1 | 54.7 | 6.99× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,750.0 | 250.0 | 7.00× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,042.0 | 291.5 | 7.01× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.0 | 208.0 | 7.01× faster |
| Output reuse: amin | 8 × 3, float64 | 1,256.2 | 179.2 | 7.01× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,917.0 | 416.0 | 7.01× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,459.0 | 208.0 | 7.01× faster |
| ones like | 3 elements | 688.8 | 98.1 | 7.02× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,704.2 | 1,804.2 | 7.04× faster |
| argmin | 1,024 elements | 1,295.6 | 183.8 | 7.05× faster |
| Output reuse: all | 8 × 3, float64 | 1,189.6 | 168.7 | 7.05× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 5,604.5 | 792.0 | 7.08× faster |
| Output reuse: logical or | 8 × 3, float64 | 943.7 | 133.3 | 7.08× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,542.0 | 500.0 | 7.08× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,250.0 | 458.0 | 7.10× faster |
| isclose | 1,024 elements | 9,700.6 | 1,364.2 | 7.11× faster |
| linspace: dtype=bool | 512 samples | 3,418.7 | 479.2 | 7.13× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,979.5 | 417.0 | 7.15× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,177.1 | 304.2 | 7.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,083.5 | 291.0 | 7.16× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 209.0 | 7.18× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 209.0 | 7.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,084.0 | 708.0 | 7.18× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,510.4 | 1,741.7 | 7.18× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,291.0 | 458.0 | 7.19× faster |
| 2D vector squared length | pre-existing rows | 381.0 | 53.0 | 7.19× faster |
| Output reuse: any | 8 × 3, float64 | 1,200.0 | 166.7 | 7.20× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,508.3 | 1,737.5 | 7.20× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,104.5 | 708.0 | 7.21× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,709.0 | 375.0 | 7.22× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,520.5 | 209.0 | 7.28× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,504.2 | 341.7 | 7.33× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,625.0 | 1,583.0 | 7.34× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 50,008.4 | 6,804.2 | 7.35× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,508.3 | 204.2 | 7.39× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,542.0 | 208.5 | 7.40× faster |
| linspace: dtype=int64 | 8 samples | 2,995.8 | 404.2 | 7.41× faster |
| linspace: dtype=float64 | 8 samples | 2,602.1 | 350.0 | 7.43× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,448.0 | 329.2 | 7.44× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,845.8 | 381.2 | 7.47× faster |
| allclose | 1,024 elements | 10,664.4 | 1,428.1 | 7.47× faster |
| cumsum | 3 elements | 847.9 | 112.5 | 7.54× faster |
| isposinf | 1,024 elements | 1,459.4 | 193.1 | 7.56× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,583.0 | 209.0 | 7.57× faster |
| outer | 3 elements | 1,086.0 | 143.1 | 7.59× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,750.0 | 625.0 | 7.60× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,489.6 | 195.9 | 7.60× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 459.0 | 7.63× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 458.0 | 7.64× faster |
| ptp | 3 elements | 1,315.2 | 172.1 | 7.64× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 375.0 | 7.67× faster |
| vector norm: ord=1, axis=0 | 8 elements | 962.5 | 125.0 | 7.70× faster |
| unique: return index, return counts, return inverse | 512 elements | 20,895.9 | 2,695.8 | 7.75× faster |
| Array protocol: contains | 1,024 int64 elements | 1,163.4 | 149.4 | 7.79× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,584.0 | 458.0 | 7.83× faster |
| Arguments: interp period | 8 elements | 5,450.0 | 695.8 | 7.83× faster |
| nansum | 1,024 elements, finite/NaN | 4,208.3 | 534.0 | 7.88× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,291.0 | 416.0 | 7.91× faster |
| Output reuse: isneginf | 8 × 3, float64 | 808.4 | 102.1 | 7.92× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,000.0 | 250.0 | 8.00× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,000.0 | 375.0 | 8.00× faster |
| random.uniform | 3 elements | 1,057.9 | 132.1 | 8.01× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,729.5 | 708.0 | 8.09× faster |
| linspace: retstep=True | 512 samples | 2,845.9 | 350.0 | 8.13× faster |
| outer | 1,024 elements | 8,717.1 | 1,071.9 | 8.13× faster |
| 3D vector squared distance | pre-existing rows | 623.1 | 76.6 | 8.13× faster |
| isneginf | 3 elements | 793.3 | 97.5 | 8.14× faster |
| var | 1,024 elements | 5,135.6 | 628.5 | 8.17× faster |
| std | 1,024 elements | 5,391.0 | 659.2 | 8.18× faster |
| squared distance | 3 elements | 625.1 | 76.4 | 8.18× faster |
| prod | 3 elements | 845.6 | 103.3 | 8.19× faster |
| linspace: dtype=bool | 8 samples | 2,764.5 | 337.5 | 8.19× faster |
| diagflat | 3 elements | 2,166.9 | 263.8 | 8.21× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,250.0 | 395.5 | 8.22× faster |
| zeros like | 3 elements | 638.7 | 77.7 | 8.22× faster |
| linspace: endpoint=False | 512 samples | 2,639.6 | 318.8 | 8.28× faster |
| cross | 1,024 × 3 | 14,910.2 | 1,795.5 | 8.30× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,212.5 | 145.9 | 8.31× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,125.0 | 375.0 | 8.33× faster |
| Arguments: index memoryview | 8 × 3, float64 | 973.0 | 116.7 | 8.34× faster |
| Output reuse: any | 512 × 3, float64 | 4,197.9 | 502.1 | 8.36× faster |
| 2D vector squared distance | pre-existing rows | 619.8 | 74.1 | 8.36× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,679.2 | 200.0 | 8.40× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,750.0 | 208.0 | 8.41× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,483.4 | 650.0 | 8.44× faster |
| indices | 2 × 2 | 1,496.0 | 177.3 | 8.44× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,166.5 | 375.0 | 8.44× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,687.5 | 1,375.0 | 8.50× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,672.9 | 195.8 | 8.54× faster |
| any | 3 elements | 1,091.5 | 127.7 | 8.55× faster |
| linspace: retstep=True | 8 samples | 2,431.2 | 283.3 | 8.58× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,147.9 | 133.4 | 8.60× faster |
| in-place floor divide | 1,024 elements | 1,792.0 | 208.0 | 8.62× faster |
| cumprod | 3 elements | 818.1 | 93.8 | 8.72× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,093.7 | 125.0 | 8.75× faster |
| Output reuse: take | 512 × 3, float64 | 3,914.5 | 445.9 | 8.78× faster |
| linspace: endpoint=False | 8 samples | 2,223.0 | 250.0 | 8.89× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,125.0 | 458.0 | 9.01× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 20,189.6 | 2,220.8 | 9.09× faster |
| 3D vector distance | pre-existing rows | 953.3 | 104.4 | 9.13× faster |
| distance | 3 elements | 955.0 | 104.4 | 9.15× faster |
| interp.periodic | 3 elements | 5,221.7 | 570.0 | 9.16× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,291.0 | 250.0 | 9.16× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,292.0 | 250.0 | 9.17× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,208.0 | 458.0 | 9.19× faster |
| amax | 3 elements | 822.0 | 88.0 | 9.34× faster |
| 2D vector distance | pre-existing rows | 954.4 | 101.7 | 9.38× faster |
| linspace | 1,024 elements | 2,984.7 | 313.6 | 9.52× faster |
| sum | 3 elements | 847.2 | 88.9 | 9.53× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,200.0 | 125.0 | 9.60× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,364.5 | 350.0 | 9.61× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,166.6 | 225.0 | 9.63× faster |
| amin | 3 elements | 822.8 | 85.1 | 9.67× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,189.6 | 225.0 | 9.73× faster |
| roll | 1,024 elements | 3,498.1 | 358.8 | 9.75× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,145.5 | 625.0 | 9.83× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,166.5 | 625.0 | 9.87× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,188.0 | 625.0 | 9.90× faster |
| clip | 3 elements | 1,156.8 | 116.6 | 9.92× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,229.5 | 625.0 | 9.97× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,417.0 | 625.0 | 10.27× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,437.5 | 625.0 | 10.30× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,479.5 | 625.0 | 10.37× faster |
| isposinf | 3 elements | 1,012.1 | 97.5 | 10.38× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,500.0 | 625.0 | 10.40× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,041.6 | 100.0 | 10.42× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,654.2 | 158.3 | 10.45× faster |
| Output reuse: mean | 8 × 3, float64 | 2,118.7 | 200.0 | 10.59× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,825.0 | 170.9 | 10.68× faster |
| linalg.norm | 3 elements | 675.8 | 61.7 | 10.95× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,295.8 | 662.5 | 11.01× faster |
| 3D vector length (norm) | pre-existing rows | 686.1 | 61.7 | 11.12× faster |
| 2D vector length (norm) | pre-existing rows | 686.8 | 60.7 | 11.31× faster |
| mean | 3 elements | 1,381.3 | 121.7 | 11.35× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,375.0 | 208.5 | 11.39× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,375.0 | 208.0 | 11.42× faster |
| random.randint | 3 elements | 2,172.1 | 188.8 | 11.50× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,585.4 | 1,260.4 | 11.57× faster |
| nansum | 3 elements, finite/NaN | 2,137.5 | 183.3 | 11.66× faster |
| any | 1,024 elements | 1,506.9 | 129.0 | 11.68× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,437.5 | 208.5 | 11.69× faster |
| interp | 1,024 elements | 4,956.0 | 416.0 | 11.91× faster |
| Output reuse: var | 8 × 3, float64 | 5,089.6 | 416.6 | 12.22× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,495.8 | 120.9 | 12.37× faster |
| all | 3 elements | 1,064.8 | 85.9 | 12.40× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,812.5 | 458.0 | 12.69× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,833.5 | 458.5 | 12.72× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,854.5 | 459.0 | 12.75× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,875.0 | 459.0 | 12.80× faster |
| roll | 3 elements | 3,279.6 | 254.2 | 12.90× faster |
| unique: return counts | 8 elements | 4,483.3 | 345.8 | 12.97× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,612.5 | 200.0 | 13.06× faster |
| determinant | 3 × 3 | 1,445.0 | 110.4 | 13.09× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,662.5 | 2,333.3 | 13.14× faster |
| Output reuse: std | 8 × 3, float64 | 5,379.2 | 408.3 | 13.17× faster |
| linalg.det | 3 × 3 | 1,458.3 | 110.5 | 13.20× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,167.0 | 458.0 | 13.47× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,187.5 | 458.5 | 13.50× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,187.5 | 458.0 | 13.51× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 31,279.2 | 2,304.2 | 13.57× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,250.0 | 458.0 | 13.65× faster |
| argwhere | 3 elements | 1,265.6 | 91.3 | 13.86× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,758.3 | 558.3 | 13.90× faster |
| tile | 3 elements | 1,609.2 | 114.4 | 14.07× faster |
| linspace | 3 elements | 2,279.1 | 161.0 | 14.16× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,312.5 | 375.0 | 14.17× faster |
| Arguments: unique equal nan | 8 elements | 4,372.9 | 308.4 | 14.18× faster |
| normalize | 3 elements | 1,083.2 | 76.2 | 14.22× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,959.0 | 208.0 | 14.23× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,725.0 | 2,329.2 | 14.48× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,437.5 | 375.0 | 14.50× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,877.1 | 129.2 | 14.53× faster |
| 3D vector normalization | pre-existing rows | 1,120.1 | 76.5 | 14.64× faster |
| 2D vector normalization | pre-existing rows | 1,118.9 | 75.2 | 14.88× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,000.0 | 333.0 | 15.02× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,000.5 | 333.0 | 15.02× faster |
| Arguments: unique options | 8 elements | 7,679.2 | 508.3 | 15.11× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,200.0 | 341.6 | 15.22× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,877.0 | 450.0 | 15.28× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,750.0 | 375.0 | 15.33× faster |
| Arguments: var correction | 8 × 3, float64 | 5,156.2 | 329.2 | 15.66× faster |
| Output reuse: ptp | 512 × 3, float64 | 12,795.9 | 816.7 | 15.67× faster |
| nanmax | 3 elements, finite/NaN | 1,514.2 | 95.6 | 15.84× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,918.8 | 433.3 | 15.97× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,350.0 | 145.9 | 16.11× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,720.8 | 1,712.5 | 16.19× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,922.9 | 1,714.6 | 16.29× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,395.5 | 208.0 | 16.32× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,458.5 | 334.0 | 16.34× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,868.7 | 1,700.8 | 16.39× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,479.5 | 333.0 | 16.45× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,816.7 | 1,687.5 | 16.48× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,148.0 | 1,685.5 | 16.70× faster |
| nanmin | 3 elements, finite/NaN | 1,515.6 | 90.4 | 16.77× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,646.0 | 333.0 | 16.95× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,554.2 | 327.1 | 16.98× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,173.0 | 304.1 | 17.01× faster |
| random.seed | seed value | 1,510.8 | 87.7 | 17.23× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,750.0 | 333.0 | 17.27× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,893.7 | 1,447.9 | 17.88× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,979.2 | 1,441.7 | 18.02× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,420.8 | 300.0 | 18.07× faster |
| Arguments: std correction | 8 × 3, float64 | 5,475.0 | 302.1 | 18.12× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,227.1 | 1,414.6 | 18.54× faster |
| Array protocol: contains | 3 int64 elements | 961.3 | 50.7 | 18.96× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 27,016.7 | 1,412.5 | 19.13× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,635.4 | 700.0 | 19.48× faster |
| unique | 3 elements | 3,959.0 | 182.8 | 21.66× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 51,564.5 | 2,300.0 | 22.42× faster |
| unique | 1,024 elements | 13,647.9 | 520.9 | 26.20× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 15,989.6 | 600.0 | 26.65× faster |
| sort | 1,024 elements, non-monotonic, repeated | 37,876.3 | 1,326.5 | 28.55× faster |
| unique: axis=0, return index | 8 × 2 | 12,947.9 | 431.3 | 30.02× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 18,143.8 | 600.0 | 30.24× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 172,045.8 | 5,400.0 | 31.86× faster |
| unique: axis=0, return counts | 512 × 2 | 126,166.6 | 3,947.9 | 31.96× faster |
| unique: axis=0, return counts | 8 × 2 | 14,750.0 | 437.5 | 33.71× faster |
| isclose | 3 elements | 7,449.0 | 215.2 | 34.61× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 141,079.1 | 4,012.5 | 35.16× faster |
| std | 3 elements | 4,617.1 | 123.3 | 37.45× faster |
| unique: axis=0, return index | 512 × 2 | 133,529.1 | 3,387.5 | 39.42× faster |
| var | 3 elements | 4,377.3 | 93.7 | 46.72× faster |
| allclose | 3 elements | 8,315.2 | 123.5 | 67.33× faster |
| 3D vector cross product | pre-existing rows | 9,523.0 | 81.0 | 117.57× faster |
| cross | 3 elements | 9,549.8 | 80.7 | 118.34× faster |
| Array protocol: repr | 3 int64 elements | 9,974.6 | 81.5 | 122.39× faster |
| coplanar | 4 points | 11,714.8 | 49.6 | 236.19× faster |
| coplanar | 1,024 points | 694,205.8 | 1,081.9 | 641.65× faster |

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
