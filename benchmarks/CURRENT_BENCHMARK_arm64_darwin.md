# nvarray full benchmark (arm64, darwin)

**2026-12-16 07:55 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1989/1997**
Median nvarray vs NumPy: **3.33× faster** · Average nvarray vs NumPy: **4.97× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| 2D exp finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 459.0 | 500.0 | 1.09× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 58.7 | 61.3 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 58.7 | 61.2 | 1.04× slower |
| exp **NumPy wins** | 1,024 elements | 2,753.3 | 2,800.0 | 1.02× slower |
| Output reuse: exp **NumPy wins** | 8 × 3, float64 | 302.0 | 304.1 | 1.01× slower |
| Output reuse: exp **NumPy wins** | 512 × 3, float64 | 3,970.8 | 3,987.5 | 1.00× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 38.0 | 38.1 | 1.00× slower |
| Array protocol: len | 1,024 int64 elements | 38.0 | 38.0 | same speed |
| asarray | 1,024 elements | 58.8 | 58.7 | 1.00× faster |
| asarray | 3 elements | 58.7 | 58.3 | 1.01× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 10,012.5 | 9,922.9 | 1.01× faster |
| Output reuse: power | 512 × 3, float64 | 12,100.0 | 11,835.4 | 1.02× faster |
| Array method: tobytes | 1,024 elements | 214.4 | 207.6 | 1.03× faster |
| Array method: reshape | 1,024 elements | 141.2 | 136.2 | 1.04× faster |
| Array method: tobytes | 3 elements | 82.3 | 76.0 | 1.08× faster |
| Array protocol: reversed | 3 int64 elements | 207.8 | 191.3 | 1.09× faster |
| Array method: tolist | 3 elements | 110.3 | 101.2 | 1.09× faster |
| Array method: tolist | 1,024 elements | 11,780.4 | 10,576.2 | 1.11× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 52,387.7 | 46,690.8 | 1.12× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 58,790.2 | 51,472.7 | 1.14× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 66,753.3 | 58,375.4 | 1.14× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,251.3 | 1,075.6 | 1.16× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 44,836.5 | 38,466.9 | 1.17× faster |
| Array method: transpose | 1,024 elements | 151.5 | 128.3 | 1.18× faster |
| Arguments: array copy | 8 × 3, float64 | 108.4 | 91.7 | 1.18× faster |
| Arguments: array copy | 512 × 3, float64 | 108.4 | 91.7 | 1.18× faster |
| Arguments: asarray copy | 512 × 3, float64 | 108.3 | 89.5 | 1.21× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 916.5 | 750.0 | 1.22× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 412.5 | 337.5 | 1.22× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,283.3 | 5,133.4 | 1.22× faster |
| Array method: transpose | 3 elements | 158.3 | 129.0 | 1.23× faster |
| Array method: reshape | 3 elements | 141.2 | 114.7 | 1.23× faster |
| Arguments: asarray copy | 8 × 3, float64 | 108.3 | 87.5 | 1.24× faster |
| Array method: tolist.rows | 3 × 3 float64 | 170.6 | 137.5 | 1.24× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,758.3 | 5,279.2 | 1.28× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,664.6 | 8,316.6 | 1.28× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 134.6 | 103.7 | 1.30× faster |
| arcsinh | 1,024 elements | 7,267.9 | 5,582.3 | 1.30× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 22,084.0 | 16,958.5 | 1.30× faster |
| Output reuse: sqrt | 512 × 3, float64 | 758.4 | 575.0 | 1.32× faster |
| Arguments: astype copy | 512 × 3, float64 | 116.6 | 87.5 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 116.7 | 87.5 | 1.33× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,333.0 | 16,729.5 | 1.33× faster |
| Array method: ravel | 3 elements | 96.2 | 71.5 | 1.35× faster |
| Array method: ravel | 1,024 elements | 96.2 | 71.5 | 1.35× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,310.4 | 11,345.9 | 1.35× faster |
| zeros | 1,024 elements | 239.4 | 177.1 | 1.35× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,425.0 | 11,383.3 | 1.36× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 708.0 | 520.5 | 1.36× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,475.7 | 1,079.1 | 1.37× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,597.9 | 11,377.1 | 1.37× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 458.5 | 333.0 | 1.38× faster |
| float64 | scalar 1,024 | 86.0 | 61.5 | 1.40× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 7,417.0 | 5,291.0 | 1.40× faster |
| float64 | scalar 3 | 86.5 | 61.7 | 1.40× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 354.5 | 1.41× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,125.0 | 791.0 | 1.42× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 541.0 | 375.0 | 1.44× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,030.9 | 1,404.0 | 1.45× faster |
| Output reuse: log | 8 × 3, float64 | 316.7 | 216.7 | 1.46× faster |
| Output reuse: log2 | 8 × 3, float64 | 316.7 | 216.7 | 1.46× faster |
| nvarray | 1,024 elements | 237.8 | 162.4 | 1.46× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 7,645.5 | 5,187.5 | 1.47× faster |
| Output reuse: log10 | 8 × 3, float64 | 322.9 | 216.7 | 1.49× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.0 | 333.0 | 1.50× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 7,542.0 | 5,000.0 | 1.51× faster |
| sqrt | 1,024 elements | 594.0 | 393.1 | 1.51× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,709.0 | 1,125.0 | 1.52× faster |
| Output reuse: arctan | 8 × 3, float64 | 333.3 | 218.8 | 1.52× faster |
| Output reuse: expm1 | 8 × 3, float64 | 312.5 | 204.2 | 1.53× faster |
| Output reuse: cos | 8 × 3, float64 | 308.4 | 200.0 | 1.54× faster |
| Output reuse: sinh | 8 × 3, float64 | 325.0 | 210.4 | 1.54× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,352.1 | 875.0 | 1.55× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,709.0 | 1,104.5 | 1.55× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,583.5 | 6,166.5 | 1.55× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 583.0 | 375.0 | 1.55× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,042.0 | 667.0 | 1.56× faster |
| Output reuse: sin | 8 × 3, float64 | 312.5 | 200.0 | 1.56× faster |
| iterable | 1,024 elements | 92.3 | 59.0 | 1.56× faster |
| Output reuse: log1p | 8 × 3, float64 | 345.8 | 220.9 | 1.57× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 458.0 | 292.0 | 1.57× faster |
| iterable | 3 elements | 92.9 | 59.0 | 1.57× faster |
| Output reuse: arccos | 8 × 3, float64 | 341.6 | 216.7 | 1.58× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 7,750.0 | 4,916.0 | 1.58× faster |
| empty | 1,024 elements | 142.0 | 89.4 | 1.59× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,177.1 | 737.5 | 1.60× faster |
| Output reuse: cos | 512 × 3, float64 | 3,764.5 | 2,354.1 | 1.60× faster |
| Output reuse: log | 512 × 3, float64 | 4,706.3 | 2,939.5 | 1.60× faster |
| maximum | 1,024 elements | 497.0 | 310.4 | 1.60× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,375.0 | 5,792.0 | 1.62× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 541.0 | 333.5 | 1.62× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 542.0 | 334.0 | 1.62× faster |
| log | 1,024 elements | 3,248.3 | 2,001.7 | 1.62× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 541.0 | 333.0 | 1.62× faster |
| Output reuse: tan | 8 × 3, float64 | 325.0 | 200.0 | 1.62× faster |
| arccos | 3 elements | 234.6 | 144.2 | 1.63× faster |
| Output reuse: square | 512 × 3, float64 | 441.7 | 270.8 | 1.63× faster |
| minimum | 1,024 elements | 497.2 | 304.8 | 1.63× faster |
| sqrt out | 512 elements | 425.0 | 260.4 | 1.63× faster |
| Array protocol: unpickle | 3 int64 elements | 1,883.2 | 1,147.4 | 1.64× faster |
| array | 3 elements | 220.9 | 134.2 | 1.65× faster |
| nvarray | 3 elements | 123.2 | 74.8 | 1.65× faster |
| Array method: flatten | 1,024 elements | 335.1 | 203.0 | 1.65× faster |
| Output reuse: arcsin | 8 × 3, float64 | 345.8 | 208.3 | 1.66× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,750.0 | 2,841.6 | 1.67× faster |
| zeros | 3 elements | 123.2 | 73.5 | 1.68× faster |
| Output reuse: invert | 512 × 3, int64 | 437.5 | 260.4 | 1.68× faster |
| Output reuse: negative | 512 × 3, float64 | 441.7 | 262.5 | 1.68× faster |
| empty | 3 elements | 117.3 | 69.7 | 1.68× faster |
| Output reuse: sin | 512 × 3, float64 | 3,766.7 | 2,233.3 | 1.69× faster |
| Array method: copy | 1,024 elements | 335.9 | 197.4 | 1.70× faster |
| ndim | 3 elements | 120.0 | 70.4 | 1.70× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 604.5 | 354.5 | 1.71× faster |
| log2 | 1,024 elements | 3,303.3 | 1,935.8 | 1.71× faster |
| Output reuse: abs | 512 × 3, float64 | 448.0 | 262.5 | 1.71× faster |
| ndim | 1,024 elements | 119.8 | 70.0 | 1.71× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,022.2 | 1,762.3 | 1.71× faster |
| Output reuse: trunc | 512 × 3, float64 | 437.5 | 254.2 | 1.72× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,125.0 | 5,292.0 | 1.72× faster |
| Output reuse: rint | 512 × 3, float64 | 433.4 | 250.0 | 1.73× faster |
| frombuffer.writable | 1,024 elements | 141.5 | 81.5 | 1.74× faster |
| frombuffer.writable | 3 elements | 141.7 | 81.5 | 1.74× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,583.0 | 2,625.0 | 1.75× faster |
| trunc | 3 elements | 236.7 | 134.4 | 1.76× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,625.0 | 2,625.0 | 1.76× faster |
| Output reuse: log10 | 512 × 3, float64 | 5,197.9 | 2,939.6 | 1.77× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 666.0 | 375.0 | 1.78× faster |
| Output reuse: power | 8 × 3, float64 | 579.2 | 325.0 | 1.78× faster |
| Arguments: empty like shape | 8 × 3, float64 | 275.0 | 154.2 | 1.78× faster |
| Output reuse: signbit | 512 × 3, float64 | 379.2 | 212.5 | 1.78× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 10,375.0 | 5,812.5 | 1.78× faster |
| add | 1,024 elements | 453.1 | 253.8 | 1.79× faster |
| log10 | 1,024 elements | 3,574.4 | 2,001.2 | 1.79× faster |
| cos | 1,024 elements | 2,846.4 | 1,590.5 | 1.79× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 10,104.5 | 5,645.5 | 1.79× faster |
| isfinite | 1,024 elements | 381.7 | 213.1 | 1.79× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,167.0 | 1,208.0 | 1.79× faster |
| Output reuse: floor | 512 × 3, float64 | 441.6 | 245.8 | 1.80× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| Array method: flatten | 3 elements | 170.6 | 94.8 | 1.80× faster |
| subtract | 1,024 elements | 451.8 | 250.5 | 1.80× faster |
| Output reuse: degrees | 8 × 3, float64 | 270.8 | 150.0 | 1.81× faster |
| Arguments: argsort descending | 512 × 3, float64 | 10,077.1 | 5,579.2 | 1.81× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,354.5 | 5,166.0 | 1.81× faster |
| Output reuse: ceil | 512 × 3, float64 | 441.7 | 243.8 | 1.81× faster |
| Output reuse: radians | 8 × 3, float64 | 268.7 | 148.0 | 1.82× faster |
| multiply | 1,024 elements | 455.9 | 250.6 | 1.82× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 720.8 | 395.9 | 1.82× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 9,416.0 | 5,166.5 | 1.82× faster |
| isnan | 1,024 elements | 394.0 | 215.8 | 1.83× faster |
| isinf | 1,024 elements | 393.3 | 215.4 | 1.83× faster |
| Output reuse: divide | 512 × 3, float64 | 685.4 | 375.0 | 1.83× faster |
| logical not | 1,024 elements | 634.7 | 347.1 | 1.83× faster |
| integer subtract | 1,024 elements, int64 | 450.2 | 246.0 | 1.83× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 917.0 | 500.0 | 1.83× faster |
| concatenate | 1,024 elements | 697.3 | 379.6 | 1.84× faster |
| sin | 1,024 elements | 2,775.3 | 1,510.3 | 1.84× faster |
| Array method: copy | 3 elements | 169.1 | 91.9 | 1.84× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 770.5 | 417.0 | 1.85× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 854.5 | 458.5 | 1.86× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 10,334.0 | 5,541.0 | 1.87× faster |
| Arguments: bincount weights | 8 elements | 350.0 | 187.5 | 1.87× faster |
| mod | 3 elements | 268.7 | 143.9 | 1.87× faster |
| remainder | 3 elements | 268.7 | 143.9 | 1.87× faster |
| fmax | 1,024 elements | 508.5 | 271.7 | 1.87× faster |
| fmin | 1,024 elements | 509.6 | 271.7 | 1.88× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 625.0 | 333.0 | 1.88× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 12,291.5 | 6,541.0 | 1.88× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,562.5 | 2,416.0 | 1.89× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,208.0 | 1,167.0 | 1.89× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 820.8 | 433.3 | 1.89× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 820.8 | 433.3 | 1.89× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 791.0 | 417.0 | 1.90× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 417.0 | 1.90× faster |
| true divide | 1,024 elements | 481.1 | 253.3 | 1.90× faster |
| divide | 1,024 elements | 481.2 | 253.2 | 1.90× faster |
| right shift | 1,024 elements | 490.8 | 257.8 | 1.90× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,562.5 | 2,395.5 | 1.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 875.0 | 459.0 | 1.91× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,145.5 | 1,125.0 | 1.91× faster |
| Output reuse: fmax | 512 × 3, float64 | 822.9 | 431.3 | 1.91× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 916.0 | 479.5 | 1.91× faster |
| Output reuse: fmin | 512 × 3, float64 | 825.0 | 429.2 | 1.92× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 616.7 | 320.8 | 1.92× faster |
| Output reuse: tan | 512 × 3, float64 | 4,527.0 | 2,354.1 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,167.0 | 1,125.0 | 1.93× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 566.7 | 293.7 | 1.93× faster |
| trunc | 1,024 elements | 411.3 | 212.9 | 1.93× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 9,625.0 | 4,979.5 | 1.93× faster |
| integer operator.subtract | 1,024 elements, int64 | 463.7 | 239.8 | 1.93× faster |
| bitwise and | 1,024 elements | 448.5 | 231.7 | 1.94× faster |
| Output reuse: sign | 512 × 3, float64 | 1,033.4 | 533.3 | 1.94× faster |
| bitwise or | 1,024 elements | 449.3 | 231.7 | 1.94× faster |
| sin out | 8 elements | 266.7 | 137.5 | 1.94× faster |
| sinh | 1,024 elements | 3,497.7 | 1,802.5 | 1.94× faster |
| fromiter | 3 elements | 346.9 | 178.5 | 1.94× faster |
| left shift | 1,024 elements | 462.8 | 238.1 | 1.94× faster |
| fmin.different | 1,024 elements | 485.0 | 249.4 | 1.94× faster |
| integer operator.matmul | 1,024 elements, int64 | 841.4 | 432.4 | 1.95× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,704.2 | 2,408.3 | 1.95× faster |
| operator.right shift | 1,024 elements | 501.8 | 255.9 | 1.96× faster |
| expm1 | 1,024 elements | 3,234.2 | 1,647.3 | 1.96× faster |
| integer multiply | 1,024 elements, int64 | 727.2 | 370.2 | 1.96× faster |
| size | 1,024 elements | 145.0 | 73.8 | 1.96× faster |
| size | 3 elements | 144.6 | 73.5 | 1.97× faster |
| Arguments: empty like shape | 512 × 3, float64 | 304.1 | 154.2 | 1.97× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,834.0 | 6,000.0 | 1.97× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,770.5 | 1.98× faster |
| bitwise xor | 1,024 elements | 459.3 | 231.1 | 1.99× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,520.5 | 1,771.0 | 1.99× faster |
| arccos | 1,024 elements | 4,173.2 | 2,097.2 | 1.99× faster |
| bincount | 3 elements | 239.4 | 119.8 | 2.00× faster |
| empty like | 3 elements | 177.9 | 89.0 | 2.00× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 750.0 | 375.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 250.0 | 125.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 250.0 | 125.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 250.0 | 125.0 | 2.00× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,225.0 | 3,112.5 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 833.0 | 416.0 | 2.00× faster |
| fabs | 3 elements | 234.8 | 117.1 | 2.01× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,708.5 | 6,334.0 | 2.01× faster |
| operator.left shift | 1,024 elements | 474.4 | 235.6 | 2.01× faster |
| arcsinh | 3 elements | 251.3 | 124.8 | 2.01× faster |
| Output reuse: isfinite | 512 × 3, float64 | 395.8 | 195.8 | 2.02× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 337.5 | 166.6 | 2.03× faster |
| square | 1,024 elements | 407.9 | 201.3 | 2.03× faster |
| Array method: min | 1,024 elements | 461.7 | 227.8 | 2.03× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 304.2 | 150.0 | 2.03× faster |
| where(condition): 2d | 512 × 2 | 4,443.7 | 2,189.5 | 2.03× faster |
| Output reuse: floor divide | 8 × 3, float64 | 525.0 | 258.3 | 2.03× faster |
| integer operator.multiply | 1,024 elements, int64 | 742.1 | 365.1 | 2.03× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 900.0 | 441.6 | 2.04× faster |
| integer abs | 1,024 elements, int64 | 400.7 | 196.6 | 2.04× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 539.6 | 264.6 | 2.04× faster |
| rint | 1,024 elements | 419.6 | 205.6 | 2.04× faster |
| Output reuse: isnan | 512 × 3, float64 | 416.6 | 204.1 | 2.04× faster |
| fmin | 3 elements | 266.7 | 130.6 | 2.04× faster |
| Output reuse: concatenate | 8 × 3, float64 | 570.9 | 279.2 | 2.04× faster |
| copy | 1,024 elements | 444.4 | 217.3 | 2.05× faster |
| operator.xor | 1,024 elements | 464.5 | 227.1 | 2.05× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 464.4 | 227.0 | 2.05× faster |
| abs | 1,024 elements | 405.6 | 198.2 | 2.05× faster |
| Array protocol: pickle | 3 int64 elements | 2,842.5 | 1,388.8 | 2.05× faster |
| fmax | 3 elements | 266.5 | 130.2 | 2.05× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 464.9 | 226.8 | 2.05× faster |
| integer negative | 1,024 elements, int64 | 398.4 | 194.2 | 2.05× faster |
| Arguments: fromiter count | 8 Python integers | 454.1 | 220.9 | 2.06× faster |
| nanmin | 1,024 elements, finite/NaN | 1,620.4 | 787.9 | 2.06× faster |
| nanmax | 1,024 elements, finite/NaN | 1,623.1 | 788.1 | 2.06× faster |
| divmod | 1,024 elements | 5,207.4 | 2,527.8 | 2.06× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,334.0 | 6,458.5 | 2.06× faster |
| pow | 1,024 elements | 7,684.5 | 3,716.7 | 2.07× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,847.9 | 2,825.0 | 2.07× faster |
| Output reuse: sinh | 512 × 3, float64 | 5,479.1 | 2,645.8 | 2.07× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 12,083.0 | 5,834.0 | 2.07× faster |
| Output reuse: remainder | 8 × 3, float64 | 527.0 | 254.2 | 2.07× faster |
| radians | 3 elements | 228.5 | 110.2 | 2.07× faster |
| arctan | 1,024 elements | 3,984.8 | 1,921.7 | 2.07× faster |
| integer less | 1,024 elements, int64 | 431.4 | 207.9 | 2.08× faster |
| integer less equal | 1,024 elements, int64 | 431.9 | 208.0 | 2.08× faster |
| arcsin | 3 elements | 240.6 | 115.8 | 2.08× faster |
| sin out | 512 elements | 1,775.0 | 854.1 | 2.08× faster |
| power | 1,024 elements | 7,684.6 | 3,697.0 | 2.08× faster |
| integer equal | 1,024 elements, int64 | 432.2 | 207.9 | 2.08× faster |
| deg2rad | 3 elements | 228.2 | 109.7 | 2.08× faster |
| Output reuse: isinf | 512 × 3, float64 | 416.6 | 200.0 | 2.08× faster |
| ceil | 1,024 elements | 399.1 | 191.4 | 2.09× faster |
| integer greater equal | 1,024 elements, int64 | 435.7 | 208.7 | 2.09× faster |
| absolute | 1,024 elements | 412.6 | 197.6 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 958.5 | 459.0 | 2.09× faster |
| sqrt out | 8 elements | 243.8 | 116.7 | 2.09× faster |
| integer positive | 1,024 elements, int64 | 396.8 | 189.7 | 2.09× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 959.0 | 458.0 | 2.09× faster |
| integer greater | 1,024 elements, int64 | 435.4 | 207.9 | 2.09× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 314.5 | 150.0 | 2.10× faster |
| frombuffer | 1,024 elements | 159.4 | 76.0 | 2.10× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 875.0 | 417.0 | 2.10× faster |
| reshape | 1,024 elements | 408.5 | 194.4 | 2.10× faster |
| floor divide | 3 elements | 271.9 | 129.3 | 2.10× faster |
| integer absolute | 1,024 elements, int64 | 406.8 | 193.3 | 2.10× faster |
| frombuffer | 3 elements | 159.6 | 75.8 | 2.11× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,667.0 | 791.0 | 2.11× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 791.0 | 375.0 | 2.11× faster |
| divide | 3 elements | 251.0 | 118.9 | 2.11× faster |
| integer maximum | 1,024 elements, int64 | 508.5 | 240.8 | 2.11× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 375.0 | 2.11× faster |
| arctan2 | 1,024 elements | 6,872.6 | 3,252.2 | 2.11× faster |
| true divide | 3 elements | 250.0 | 118.3 | 2.11× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,667.0 | 2,208.0 | 2.11× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 750.0 | 354.5 | 2.12× faster |
| invert | 1,024 elements | 395.7 | 186.9 | 2.12× faster |
| integer add | 1,024 elements, int64 | 451.7 | 213.3 | 2.12× faster |
| Output reuse: add | 512 × 3, float64 | 600.0 | 283.3 | 2.12× faster |
| signbit | 1,024 elements | 362.7 | 171.0 | 2.12× faster |
| integer not equal | 1,024 elements, int64 | 442.3 | 208.4 | 2.12× faster |
| arange | 1,024 elements | 427.6 | 201.4 | 2.12× faster |
| integer minimum | 1,024 elements, int64 | 508.5 | 239.5 | 2.12× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 708.0 | 333.0 | 2.13× faster |
| Output reuse: sum | 512 × 3, float64 | 4,200.0 | 1,975.0 | 2.13× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 709.0 | 333.0 | 2.13× faster |
| rint | 3 elements | 232.1 | 109.0 | 2.13× faster |
| Array method: astype | 3 elements | 212.1 | 99.6 | 2.13× faster |
| Arguments: index range | 512 × 3, float64 | 16,837.5 | 7,904.2 | 2.13× faster |
| floor | 1,024 elements | 402.2 | 188.8 | 2.13× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,708.5 | 2,209.0 | 2.13× faster |
| Output reuse: multiply | 512 × 3, float64 | 604.1 | 283.3 | 2.13× faster |
| bitwise not | 1,024 elements | 398.3 | 186.5 | 2.14× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,791.0 | 4,583.0 | 2.14× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,895.5 | 1,354.5 | 2.14× faster |
| logical xor | 3 elements | 261.7 | 122.3 | 2.14× faster |
| negative | 1,024 elements | 414.3 | 193.4 | 2.14× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 230.9 | 107.5 | 2.15× faster |
| Output reuse: subtract | 512 × 3, float64 | 604.2 | 281.2 | 2.15× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,542.0 | 6,291.0 | 2.15× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 583.0 | 270.5 | 2.16× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,792.0 | 4,542.0 | 2.16× faster |
| integer operator.absolute | 1,024 elements, int64 | 411.3 | 190.5 | 2.16× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,708.0 | 791.0 | 2.16× faster |
| integer operator.less | 1,024 elements, int64 | 449.0 | 207.7 | 2.16× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,458.0 | 4,375.0 | 2.16× faster |
| bitwise invert | 1,024 elements | 403.2 | 186.5 | 2.16× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 541.0 | 250.0 | 2.16× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 270.5 | 125.0 | 2.16× faster |
| integer operator.less equal | 1,024 elements, int64 | 449.3 | 207.6 | 2.16× faster |
| integer operator.equal | 1,024 elements, int64 | 449.3 | 207.6 | 2.16× faster |
| expm1 | 3 elements | 238.3 | 110.0 | 2.17× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 812.5 | 375.0 | 2.17× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 352.1 | 162.5 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 542.0 | 250.0 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 542.0 | 250.0 | 2.17× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 284.4 | 131.0 | 2.17× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,500.0 | 4,375.0 | 2.17× faster |
| integer operator.negative | 1,024 elements, int64 | 412.4 | 189.9 | 2.17× faster |
| integer operator.greater equal | 1,024 elements, int64 | 451.2 | 207.7 | 2.17× faster |
| where(condition): 1d | 8 elements | 262.5 | 120.8 | 2.17× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,825.0 | 839.6 | 2.17× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,042.0 | 937.5 | 2.18× faster |
| Output reuse: abs | 8 × 3, float64 | 254.2 | 116.7 | 2.18× faster |
| Output reuse: negative | 8 × 3, float64 | 254.2 | 116.7 | 2.18× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,662.5 | 3,058.3 | 2.18× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 459.0 | 2.18× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 754.1 | 345.8 | 2.18× faster |
| integer operator.greater | 1,024 elements, int64 | 453.4 | 207.7 | 2.18× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 458.0 | 2.18× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 729.5 | 334.0 | 2.18× faster |
| log1p | 3 elements | 241.2 | 110.4 | 2.18× faster |
| integer add | 3 elements, int64 | 258.2 | 118.1 | 2.19× faster |
| integer operator.positive | 1,024 elements, int64 | 409.1 | 186.9 | 2.19× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,004.2 | 458.3 | 2.19× faster |
| Arguments: transpose axes | 512 × 3, float64 | 329.2 | 150.0 | 2.19× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,020.5 | 1,375.0 | 2.20× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 916.0 | 416.0 | 2.20× faster |
| Array method: max | 1,024 elements | 460.9 | 209.0 | 2.21× faster |
| log | 3 elements | 238.1 | 107.9 | 2.21× faster |
| integer operator.not equal | 1,024 elements, int64 | 459.0 | 208.0 | 2.21× faster |
| integer floor divide | 1,024 elements, int64 | 1,580.7 | 716.2 | 2.21× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 395.8 | 179.2 | 2.21× faster |
| log1p | 1,024 elements | 4,583.5 | 2,075.0 | 2.21× faster |
| where(condition): 2d | 8 × 2 | 433.3 | 195.9 | 2.21× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 395.5 | 2.21× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,120.8 | 958.3 | 2.21× faster |
| sinh | 3 elements | 240.0 | 108.3 | 2.22× faster |
| squeeze | 1 × 16 × 64 | 199.2 | 89.8 | 2.22× faster |
| logical or | 3 elements | 270.3 | 121.8 | 2.22× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 833.0 | 375.0 | 2.22× faster |
| integer operator.add | 1,024 elements, int64 | 466.3 | 209.9 | 2.22× faster |
| Arguments: transpose axes | 8 × 3, float64 | 333.3 | 150.0 | 2.22× faster |
| Output reuse: divmod | 8 × 3, float64 | 829.1 | 372.9 | 2.22× faster |
| arctan | 3 elements | 241.0 | 108.3 | 2.23× faster |
| random.rand | 1,024 elements | 3,760.2 | 1,683.8 | 2.23× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 354.5 | 2.23× faster |
| log2 | 3 elements | 238.1 | 106.5 | 2.24× faster |
| tan | 1,024 elements | 3,562.4 | 1,591.3 | 2.24× faster |
| log10 | 3 elements | 239.4 | 106.9 | 2.24× faster |
| Output reuse: square | 8 × 3, float64 | 252.1 | 112.5 | 2.24× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,895.5 | 1,291.0 | 2.24× faster |
| fmin.different | 3 elements | 242.5 | 108.1 | 2.24× faster |
| exp | 3 elements | 236.2 | 105.2 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 375.0 | 167.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 375.0 | 167.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 375.0 | 167.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 750.0 | 334.0 | 2.25× faster |
| Output reuse: positive | 8 × 3, float64 | 262.5 | 116.7 | 2.25× faster |
| Output reuse: sign | 8 × 3, float64 | 262.5 | 116.6 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 750.0 | 333.0 | 2.25× faster |
| concatenate | 3 elements | 395.4 | 175.4 | 2.25× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,916.5 | 1,291.0 | 2.26× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,542.0 | 1,125.0 | 2.26× faster |
| integer multiply | 3 elements, int64 | 257.9 | 114.1 | 2.26× faster |
| Output reuse: var | 512 × 3, float64 | 12,931.2 | 5,720.8 | 2.26× faster |
| degrees | 3 elements | 228.4 | 101.0 | 2.26× faster |
| operator.floordiv | 1,024 elements | 1,620.5 | 716.1 | 2.26× faster |
| rad2deg | 3 elements | 228.7 | 100.7 | 2.27× faster |
| empty like | 1,024 elements | 205.0 | 90.2 | 2.27× faster |
| Arguments: reshape copy | 512 × 3, float64 | 918.8 | 404.2 | 2.27× faster |
| integer subtract | 3 elements, int64 | 257.1 | 113.0 | 2.28× faster |
| copysign | 3 elements | 257.3 | 112.9 | 2.28× faster |
| logical and | 1,024 elements | 1,064.0 | 465.3 | 2.29× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 667.0 | 291.5 | 2.29× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 291.5 | 2.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 666.0 | 291.0 | 2.29× faster |
| atleast 1d | 1,024 elements | 161.7 | 70.4 | 2.30× faster |
| integer divide | 1,024 elements, int64 | 1,577.7 | 684.4 | 2.31× faster |
| integer operator.invert | 1,024 elements, int64 | 414.9 | 179.9 | 2.31× faster |
| operator.divmod | 1,024 elements | 2,246.0 | 973.5 | 2.31× faster |
| operator.divmod | 3 elements | 618.5 | 267.8 | 2.31× faster |
| integer true divide | 1,024 elements, int64 | 1,581.8 | 684.3 | 2.31× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,312.5 | 1,000.0 | 2.31× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 770.5 | 333.0 | 2.31× faster |
| integer divmod | 1,024 elements, int64 | 2,227.0 | 961.9 | 2.32× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,208.0 | 1,812.5 | 2.32× faster |
| shape | 1,024 elements | 137.5 | 59.2 | 2.32× faster |
| Array method: all | 1,024 elements | 1,071.6 | 460.6 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 291.0 | 125.0 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 291.0 | 125.0 | 2.33× faster |
| integer power | 3 elements, int64 | 256.3 | 110.0 | 2.33× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,089.5 | 5,616.7 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 375.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 375.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 375.0 | 2.33× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 875.0 | 375.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 875.0 | 375.0 | 2.33× faster |
| Output reuse: logical not | 8 × 3, float64 | 262.5 | 112.5 | 2.33× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,042.0 | 875.0 | 2.33× faster |
| vstack | 1,024 elements | 1,477.5 | 632.1 | 2.34× faster |
| Arguments: var correction | 512 × 3, float64 | 13,081.2 | 5,595.8 | 2.34× faster |
| atleast 1d | 3 elements | 164.2 | 70.2 | 2.34× faster |
| shape | 3 elements | 138.1 | 59.0 | 2.34× faster |
| integer pow | 3 elements, int64 | 256.0 | 109.2 | 2.34× faster |
| Output reuse: std | 512 × 3, float64 | 13,404.1 | 5,716.7 | 2.34× faster |
| arctan2 | 3 elements | 265.4 | 112.8 | 2.35× faster |
| integer divmod | 3 elements, int64 | 601.7 | 255.4 | 2.36× faster |
| Arguments: var dtype | 512 × 3, float64 | 12,958.3 | 5,497.9 | 2.36× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,592.4 | 674.8 | 2.36× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 687.5 | 291.0 | 2.36× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 334.0 | 2.37× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 791.0 | 333.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 791.0 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 791.0 | 333.0 | 2.38× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 333.0 | 2.38× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,166.5 | 1,750.0 | 2.38× faster |
| Output reuse: rint | 8 × 3, float64 | 248.0 | 104.1 | 2.38× faster |
| copy | 3 elements | 280.0 | 117.5 | 2.38× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,062.5 | 3,791.0 | 2.39× faster |
| in-place power | 3 elements | 250.0 | 104.5 | 2.39× faster |
| interp.periodic | 1,024 elements | 22,081.0 | 9,215.4 | 2.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 417.0 | 2.40× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,062.5 | 3,770.5 | 2.40× faster |
| Output reuse: vecdot | 8 × 3, float64 | 591.6 | 245.9 | 2.41× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,283.4 | 533.3 | 2.41× faster |
| integer minimum | 3 elements, int64 | 256.6 | 106.6 | 2.41× faster |
| integer operator.add | 3 elements, int64 | 272.9 | 113.0 | 2.42× faster |
| integer maximum | 3 elements, int64 | 255.6 | 105.8 | 2.42× faster |
| left shift | 3 elements | 256.2 | 105.8 | 2.42× faster |
| Arguments: tobytes order | 8 × 3, float64 | 262.5 | 108.3 | 2.42× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 292.0 | 2.42× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 708.0 | 292.0 | 2.42× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 708.0 | 292.0 | 2.42× faster |
| normalize | 1,024 elements | 1,465.4 | 604.0 | 2.43× faster |
| right shift | 3 elements | 253.3 | 104.4 | 2.43× faster |
| copysign | 1,024 elements | 704.8 | 290.4 | 2.43× faster |
| Arguments: std correction | 512 × 3, float64 | 13,495.8 | 5,554.2 | 2.43× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,708.0 | 3,583.5 | 2.43× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,708.0 | 3,583.5 | 2.43× faster |
| square | 3 elements | 237.1 | 97.5 | 2.43× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,229.1 | 916.6 | 2.43× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 291.0 | 2.43× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 291.0 | 2.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 291.0 | 2.43× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,585.4 | 5,583.4 | 2.43× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,667.0 | 1,917.0 | 2.43× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,667.0 | 1,916.5 | 2.44× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,402.1 | 575.0 | 2.44× faster |
| Output reuse: sqrt | 8 × 3, float64 | 254.1 | 104.2 | 2.44× faster |
| Output reuse: floor | 8 × 3, float64 | 254.2 | 104.2 | 2.44× faster |
| Output reuse: trunc | 8 × 3, float64 | 254.2 | 104.1 | 2.44× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 916.5 | 375.0 | 2.44× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,056.3 | 431.3 | 2.45× faster |
| 2D vector component-wise division | pre-existing rows | 264.8 | 108.1 | 2.45× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,483.3 | 5,504.2 | 2.45× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 833.0 | 2.45× faster |
| reshape | 3 elements | 420.4 | 171.3 | 2.45× faster |
| Output reuse: ceil | 8 × 3, float64 | 256.3 | 104.2 | 2.46× faster |
| Output reuse: isnan | 8 × 3, float64 | 256.2 | 104.1 | 2.46× faster |
| 3D vector component-wise division | pre-existing rows | 266.2 | 107.9 | 2.47× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 354.5 | 2.47× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 354.5 | 2.47× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 354.5 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,500.0 | 1,417.0 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,500.0 | 1,417.0 | 2.47× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,750.0 | 708.0 | 2.47× faster |
| transpose | 16 × 64 | 238.7 | 96.3 | 2.48× faster |
| Output reuse: isinf | 8 × 3, float64 | 258.3 | 104.2 | 2.48× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,375.0 | 958.0 | 2.48× faster |
| where(condition): 1d | 512 elements | 1,085.4 | 437.5 | 2.48× faster |
| Output reuse: isfinite | 8 × 3, float64 | 258.3 | 104.1 | 2.48× faster |
| tan | 3 elements | 234.3 | 94.4 | 2.48× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,429.1 | 573.0 | 2.49× faster |
| transpose | 1 × 3 | 240.2 | 96.3 | 2.49× faster |
| hypot | 3 elements | 257.7 | 103.3 | 2.49× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,083.0 | 834.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 333.5 | 2.50× faster |
| cos | 3 elements | 232.1 | 92.9 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 625.0 | 250.0 | 2.50× faster |
| Output reuse: signbit | 8 × 3, float64 | 250.0 | 100.0 | 2.50× faster |
| Output reuse: invert | 8 × 3, int64 | 250.0 | 100.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 333.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 333.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 333.0 | 2.50× faster |
| isfinite | 3 elements | 239.8 | 95.8 | 2.50× faster |
| Arguments: interp period | 512 elements | 9,495.9 | 3,791.7 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 834.0 | 333.0 | 2.50× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 13,208.5 | 5,271.0 | 2.51× faster |
| signbit | 3 elements | 230.8 | 92.1 | 2.51× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 5,958.0 | 2,375.0 | 2.51× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 417.0 | 166.0 | 2.51× faster |
| column stack | 1,024 elements | 1,873.3 | 745.6 | 2.51× faster |
| maximum | 3 elements | 261.0 | 103.5 | 2.52× faster |
| Output reuse: clip | 512 × 3, float64 | 2,225.0 | 881.3 | 2.52× faster |
| unravel index | 3 elements | 469.4 | 185.8 | 2.53× faster |
| round.decimals | 1,024 elements | 1,992.5 | 787.9 | 2.53× faster |
| integer operator.subtract | 3 elements, int64 | 270.7 | 107.0 | 2.53× faster |
| integer floor divide | 3 elements, int64 | 255.8 | 101.1 | 2.53× faster |
| unique: return counts | 512 elements | 7,537.5 | 2,977.1 | 2.53× faster |
| squared distance | 1,024 elements | 971.7 | 383.4 | 2.53× faster |
| minimum | 3 elements | 260.6 | 102.7 | 2.54× faster |
| count nonzero | 3 elements | 167.7 | 66.0 | 2.54× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 687.5 | 270.5 | 2.54× faster |
| integer operator.multiply | 3 elements, int64 | 274.4 | 107.9 | 2.54× faster |
| sign | 3 elements | 234.9 | 92.3 | 2.54× faster |
| sin | 3 elements | 234.5 | 92.1 | 2.55× faster |
| integer operator.power | 3 elements, int64 | 264.9 | 104.0 | 2.55× faster |
| around.decimals | 1,024 elements | 1,991.2 | 780.8 | 2.55× faster |
| bitwise xor | 3 elements | 254.8 | 99.7 | 2.56× faster |
| Output reuse: right shift | 512 × 3, int64 | 650.0 | 254.2 | 2.56× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 479.5 | 187.5 | 2.56× faster |
| isinf | 3 elements | 238.1 | 93.1 | 2.56× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,584.0 | 1,791.0 | 2.56× faster |
| nonzero | 3 elements | 335.4 | 131.0 | 2.56× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,479.5 | 4,083.5 | 2.57× faster |
| isnan | 3 elements | 239.6 | 93.3 | 2.57× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,542.0 | 4,104.5 | 2.57× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 750.0 | 292.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 875.0 | 2.57× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 875.0 | 2.57× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 875.0 | 2.57× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 875.0 | 2.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 291.5 | 2.57× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,083.5 | 3,916.0 | 2.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 291.0 | 2.58× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 291.0 | 2.58× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 291.0 | 2.58× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 750.0 | 291.0 | 2.58× faster |
| positive | 3 elements | 233.0 | 90.2 | 2.58× faster |
| bitwise or | 3 elements | 255.3 | 98.8 | 2.58× faster |
| integer remainder | 3 elements, int64 | 257.4 | 99.6 | 2.58× faster |
| result type | 3 elements | 134.5 | 52.0 | 2.59× faster |
| bitwise and | 3 elements | 255.1 | 98.6 | 2.59× faster |
| integer mod | 3 elements, int64 | 257.7 | 99.6 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 541.0 | 209.0 | 2.59× faster |
| atleast 2d | 1,024 elements | 309.6 | 119.6 | 2.59× faster |
| atleast 2d | 3 elements | 308.5 | 119.0 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 542.0 | 209.0 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 542.0 | 209.0 | 2.59× faster |
| result type | 1,024 elements | 134.6 | 51.9 | 2.59× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,458.0 | 4,416.0 | 2.59× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,270.5 | 875.0 | 2.59× faster |
| integer positive | 3 elements, int64 | 230.5 | 88.8 | 2.60× faster |
| integer negative | 3 elements, int64 | 229.4 | 88.3 | 2.60× faster |
| sign | 1,024 elements | 979.2 | 376.7 | 2.60× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 650.0 | 250.0 | 2.60× faster |
| Output reuse: left shift | 512 × 3, int64 | 650.0 | 250.0 | 2.60× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,166.0 | 833.0 | 2.60× faster |
| bitwise invert | 3 elements | 228.3 | 87.7 | 2.60× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,562.5 | 1,750.0 | 2.61× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,229.5 | 3,916.0 | 2.61× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 654.2 | 250.0 | 2.62× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 270.5 | 2.62× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,417.0 | 4,354.5 | 2.62× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,750.0 | 667.0 | 2.62× faster |
| invert | 3 elements | 231.2 | 87.9 | 2.63× faster |
| bitwise not | 3 elements | 230.7 | 87.6 | 2.63× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,500.0 | 5,125.0 | 2.63× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,416.0 | 916.0 | 2.64× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,416.0 | 916.0 | 2.64× faster |
| linalg.norm | 1,024 elements | 818.3 | 310.2 | 2.64× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 770.5 | 292.0 | 2.64× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 770.5 | 292.0 | 2.64× faster |
| Output reuse: fabs | 8 × 3, float64 | 275.0 | 104.2 | 2.64× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,312.5 | 875.0 | 2.64× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 770.5 | 291.5 | 2.64× faster |
| isscalar | 1,024 elements | 469.8 | 177.5 | 2.65× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,042.0 | 3,416.0 | 2.65× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.5 | 291.0 | 2.65× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 408.3 | 154.2 | 2.65× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 595.8 | 225.0 | 2.65× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 771.0 | 291.0 | 2.65× faster |
| Arguments: reshape copy | 8 × 3, float64 | 695.9 | 262.5 | 2.65× faster |
| logical and | 3 elements | 270.2 | 101.7 | 2.66× faster |
| isscalar | 3 elements | 470.0 | 176.9 | 2.66× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,104.5 | 792.0 | 2.66× faster |
| Output reuse: mean | 512 × 3, float64 | 5,243.8 | 1,973.0 | 2.66× faster |
| integer abs | 3 elements, int64 | 232.6 | 87.5 | 2.66× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 666.0 | 250.0 | 2.66× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 250.0 | 2.66× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 250.0 | 2.66× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 250.0 | 2.67× faster |
| unravel index | 1,024 elements | 1,886.3 | 707.5 | 2.67× faster |
| operator.right shift | 3 elements | 267.2 | 100.2 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| in-place power | 1,024 elements | 667.0 | 250.0 | 2.67× faster |
| integer absolute | 3 elements, int64 | 233.5 | 87.5 | 2.67× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,459.0 | 4,292.0 | 2.67× faster |
| integer remainder | 1,024 elements, int64 | 1,796.4 | 672.6 | 2.67× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,020.5 | 3,375.0 | 2.67× faster |
| arcsin | 1,024 elements | 4,532.9 | 1,695.8 | 2.67× faster |
| integer mod | 1,024 elements, int64 | 1,796.3 | 671.5 | 2.68× faster |
| searchsorted | 1,024 elements | 8,113.3 | 3,032.1 | 2.68× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 658.3 | 245.9 | 2.68× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,500.0 | 4,292.0 | 2.68× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,729.5 | 4,375.0 | 2.68× faster |
| Output reuse: fmax | 8 × 3, float64 | 408.3 | 152.1 | 2.68× faster |
| operator.left shift | 3 elements | 268.6 | 99.7 | 2.69× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,792.0 | 4,375.0 | 2.70× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,584.0 | 958.0 | 2.70× faster |
| integer greater equal | 3 elements, int64 | 259.6 | 95.9 | 2.71× faster |
| around.decimals | 3 elements | 1,433.1 | 529.4 | 2.71× faster |
| diag | 32 elements | 888.1 | 327.9 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 791.0 | 292.0 | 2.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 792.0 | 292.0 | 2.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 792.0 | 291.5 | 2.72× faster |
| integer less | 3 elements, int64 | 257.9 | 94.9 | 2.72× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,737.5 | 2,479.2 | 2.72× faster |
| integer not equal | 3 elements, int64 | 258.5 | 95.1 | 2.72× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 291.0 | 2.72× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 791.5 | 291.0 | 2.72× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 792.0 | 291.0 | 2.72× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 408.4 | 150.0 | 2.72× faster |
| integer pow | 1,024 elements, int64 | 1,818.8 | 667.8 | 2.72× faster |
| integer power | 1,024 elements, int64 | 1,818.2 | 667.2 | 2.73× faster |
| Arguments: astype dtype | 8 × 3, float64 | 250.0 | 91.7 | 2.73× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,646.0 | 5,000.0 | 2.73× faster |
| integer less equal | 3 elements, int64 | 258.5 | 94.7 | 2.73× faster |
| greater equal | 3 elements | 263.6 | 96.5 | 2.73× faster |
| Array method: sum | 1,024 elements | 570.7 | 208.8 | 2.73× faster |
| integer equal | 3 elements, int64 | 258.6 | 94.6 | 2.73× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,792.0 | 4,312.5 | 2.73× faster |
| integer operator.power | 1,024 elements, int64 | 1,828.3 | 668.4 | 2.74× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,667.0 | 3,167.0 | 2.74× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,625.0 | 959.0 | 2.74× faster |
| integer greater | 3 elements, int64 | 258.4 | 94.4 | 2.74× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,167.0 | 791.5 | 2.74× faster |
| sqrt | 3 elements | 226.7 | 82.7 | 2.74× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 458.0 | 167.0 | 2.74× faster |
| less | 3 elements | 263.1 | 95.9 | 2.74× faster |
| Output reuse: maximum | 512 × 3, float64 | 972.9 | 354.2 | 2.75× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,750.0 | 5,000.0 | 2.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 687.5 | 250.0 | 2.75× faster |
| Output reuse: fmin | 8 × 3, float64 | 412.5 | 150.0 | 2.75× faster |
| not equal | 3 elements | 262.8 | 95.5 | 2.75× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,708.4 | 620.8 | 2.75× faster |
| Output reuse: minimum | 512 × 3, float64 | 975.0 | 354.2 | 2.75× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 459.0 | 166.5 | 2.76× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,833.0 | 4,291.5 | 2.76× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 379.2 | 137.5 | 2.76× faster |
| equal | 3 elements | 262.3 | 95.1 | 2.76× faster |
| Array method: astype | 1,024 elements | 649.0 | 235.0 | 2.76× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,472.9 | 533.3 | 2.76× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,458.0 | 1,250.0 | 2.77× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,020.5 | 729.5 | 2.77× faster |
| less equal | 3 elements | 263.2 | 95.0 | 2.77× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 270.5 | 2.77× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 270.5 | 2.77× faster |
| operator.floordiv | 3 elements | 269.1 | 97.0 | 2.77× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,847.8 | 666.0 | 2.77× faster |
| column stack | 3 elements | 1,078.8 | 388.8 | 2.77× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,542.0 | 916.0 | 2.78× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,417.0 | 4,834.0 | 2.78× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,312.5 | 4,792.0 | 2.78× faster |
| greater | 3 elements | 263.5 | 94.8 | 2.78× faster |
| flip | 1,024 elements | 269.0 | 96.7 | 2.78× faster |
| flip | 3 elements | 269.6 | 96.9 | 2.78× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 812.5 | 292.0 | 2.78× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,729.1 | 620.8 | 2.79× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,708.0 | 3,125.0 | 2.79× faster |
| negative | 3 elements | 233.6 | 83.8 | 2.79× faster |
| integer operator.remainder | 3 elements, int64 | 266.7 | 95.6 | 2.79× faster |
| round.decimals | 3 elements | 1,449.6 | 519.4 | 2.79× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,562.5 | 917.0 | 2.79× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,562.5 | 916.0 | 2.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,500.0 | 1,250.0 | 2.80× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,250.0 | 2.80× faster |
| abs | 3 elements | 234.0 | 83.5 | 2.80× faster |
| absolute | 3 elements | 234.1 | 83.5 | 2.80× faster |
| power | 3 elements | 277.0 | 98.8 | 2.80× faster |
| vstack | 3 elements | 1,148.8 | 409.4 | 2.81× faster |
| ix  | 1,024 elements | 1,281.9 | 456.7 | 2.81× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 584.0 | 208.0 | 2.81× faster |
| pow | 3 elements | 277.0 | 98.6 | 2.81× faster |
| arange | 3 elements | 258.3 | 91.9 | 2.81× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 917.0 | 2.82× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 917.0 | 2.82× faster |
| 3D vector absolute value | pre-existing rows | 235.6 | 83.6 | 2.82× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,000.0 | 708.0 | 2.82× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,125.0 | 750.0 | 2.83× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 991.7 | 350.0 | 2.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.5 | 250.0 | 2.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.5 | 250.0 | 2.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.5 | 250.0 | 2.83× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 250.0 | 2.84× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 250.0 | 2.84× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 250.0 | 2.84× faster |
| Output reuse: copysign | 8 × 3, float64 | 402.0 | 141.7 | 2.84× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,550.0 | 545.8 | 2.84× faster |
| Arguments: tobytes order | 512 × 3, float64 | 887.5 | 312.5 | 2.84× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,250.0 | 792.0 | 2.84× faster |
| 2D vector absolute value | pre-existing rows | 236.2 | 83.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 292.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 833.0 | 292.0 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,104.1 | 737.5 | 2.85× faster |
| operator.xor | 3 elements | 270.8 | 94.9 | 2.85× faster |
| diagonal | 1 × 3 | 405.4 | 141.9 | 2.86× faster |
| bool | scalar 1,024 | 162.3 | 56.7 | 2.86× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 291.0 | 2.86× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 291.0 | 2.86× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,458.0 | 1,208.0 | 2.86× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 417.0 | 145.5 | 2.87× faster |
| diagonal | 32 × 32 | 406.7 | 141.9 | 2.87× faster |
| Arguments: bincount weights | 512 elements | 1,627.1 | 566.7 | 2.87× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,708.5 | 1,291.5 | 2.87× faster |
| integer operator.less | 3 elements, int64 | 272.8 | 95.0 | 2.87× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,395.5 | 833.0 | 2.88× faster |
| integer operator.bitwise or | 3 elements, int64 | 271.2 | 94.3 | 2.88× faster |
| floor divide | 1,024 elements | 5,160.1 | 1,792.9 | 2.88× faster |
| integer operator.not equal | 3 elements, int64 | 272.6 | 94.7 | 2.88× faster |
| integer operator.greater equal | 3 elements, int64 | 273.2 | 94.9 | 2.88× faster |
| stack | 1,024 elements | 1,567.6 | 544.3 | 2.88× faster |
| bool | scalar 3 | 162.9 | 56.5 | 2.88× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 708.0 | 2.88× faster |
| integer operator.less equal | 3 elements, int64 | 273.3 | 94.7 | 2.89× faster |
| integer operator.bitwise and | 3 elements, int64 | 271.0 | 93.8 | 2.89× faster |
| Arguments: searchsorted right | 512 elements | 662.5 | 229.2 | 2.89× faster |
| integer operator.equal | 3 elements, int64 | 273.8 | 94.7 | 2.89× faster |
| integer operator.greater | 3 elements, int64 | 273.9 | 94.4 | 2.90× faster |
| integer operator.positive | 3 elements, int64 | 242.0 | 83.3 | 2.91× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 229.5 | 2.91× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 917.0 | 2.91× faster |
| Output reuse: divide | 8 × 3, float64 | 400.0 | 137.5 | 2.91× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,412.5 | 485.5 | 2.91× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.5 | 916.5 | 2.91× faster |
| take | 1,024 elements | 2,894.8 | 994.8 | 2.91× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.0 | 916.0 | 2.91× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.5 | 916.0 | 2.91× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 916.0 | 2.91× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,917.0 | 1,000.0 | 2.92× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,917.0 | 1,000.0 | 2.92× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,033.4 | 354.2 | 2.92× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 729.5 | 250.0 | 2.92× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,375.0 | 4,583.0 | 2.92× faster |
| squeeze | 1 × 3 | 193.3 | 66.2 | 2.92× faster |
| integer operator.negative | 3 elements, int64 | 240.2 | 82.1 | 2.93× faster |
| Output reuse: divmod | 512 × 3, float64 | 8,108.3 | 2,770.8 | 2.93× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 270.5 | 2.93× faster |
| logical not | 3 elements | 235.1 | 80.2 | 2.93× faster |
| Output reuse: subtract | 8 × 3, float64 | 404.1 | 137.5 | 2.94× faster |
| Output reuse: add | 8 × 3, float64 | 404.2 | 137.5 | 2.94× faster |
| Output reuse: multiply | 8 × 3, float64 | 404.2 | 137.5 | 2.94× faster |
| 2D vector unary plus | pre-existing rows | 244.7 | 83.2 | 2.94× faster |
| 3D vector unary plus | pre-existing rows | 245.9 | 83.6 | 2.94× faster |
| matmul | 1,024 elements | 655.1 | 222.5 | 2.94× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,334.0 | 792.0 | 2.95× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,333.0 | 791.5 | 2.95× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,458.3 | 1,172.9 | 2.95× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,333.0 | 791.0 | 2.95× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,521.0 | 4,583.0 | 2.95× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,458.0 | 833.0 | 2.95× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,583.0 | 875.0 | 2.95× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 943.8 | 318.8 | 2.96× faster |
| random.uniform | 1,024 elements | 5,093.1 | 1,720.2 | 2.96× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,808.4 | 610.4 | 2.96× faster |
| ceil | 3 elements | 231.3 | 77.9 | 2.97× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,354.5 | 792.0 | 2.97× faster |
| dot | 1,024 elements | 504.7 | 169.7 | 2.97× faster |
| fliplr | 3 elements | 228.5 | 76.7 | 2.98× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 245.2 | 82.3 | 2.98× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,729.0 | 4,604.5 | 2.98× faster |
| integer operator.invert | 3 elements, int64 | 242.2 | 81.2 | 2.98× faster |
| ix  | 3 elements | 1,297.5 | 434.7 | 2.98× faster |
| Output reuse: maximum | 8 × 3, float64 | 410.5 | 137.5 | 2.99× faster |
| floor | 3 elements | 232.9 | 77.9 | 2.99× faster |
| Arguments: index range | 8 × 3, float64 | 1,270.8 | 425.0 | 2.99× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 167.0 | 2.99× faster |
| variable-count repeat | 8 elements, float64, reversed | 875.0 | 292.0 | 3.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 875.0 | 292.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,000.0 | 667.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,375.0 | 792.0 | 3.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,167.0 | 3.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 750.0 | 250.0 | 3.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,125.0 | 4,375.0 | 3.00× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,125.0 | 4,375.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,625.0 | 875.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,875.0 | 958.0 | 3.00× faster |
| in-place bitwise and | 1,024 elements | 625.0 | 208.0 | 3.00× faster |
| variable-count repeat | 8 elements, int64, reversed | 875.0 | 291.0 | 3.01× faster |
| array | 1,024 elements | 20,037.9 | 6,656.5 | 3.01× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.0 | 3.01× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,750.0 | 4,562.5 | 3.01× faster |
| fliplr | 1,024 elements | 231.2 | 76.7 | 3.01× faster |
| diag | 3 elements | 646.7 | 214.0 | 3.02× faster |
| Array method: max | 3 elements | 367.9 | 121.7 | 3.02× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,718.7 | 1,560.4 | 3.02× faster |
| Output reuse: round | 512 × 3, float64 | 808.3 | 266.7 | 3.03× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,629.2 | 537.5 | 3.03× faster |
| determinant | 32 × 32 | 4,846.5 | 1,598.5 | 3.03× faster |
| Output reuse: logical not | 512 × 3, float64 | 795.9 | 262.5 | 3.03× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,395.5 | 4,416.5 | 3.03× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,500.0 | 1,812.5 | 3.03× faster |
| integer operator.absolute | 3 elements, int64 | 243.4 | 80.2 | 3.03× faster |
| diff | 1,024 elements | 1,324.2 | 434.8 | 3.05× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.0 | 875.0 | 3.05× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.0 | 875.0 | 3.05× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,625.0 | 533.3 | 3.05× faster |
| linalg.det | 32 × 32 | 4,871.7 | 1,598.7 | 3.05× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,072.9 | 3,958.3 | 3.05× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,291.0 | 750.0 | 3.05× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,583.0 | 1,500.0 | 3.06× faster |
| broadcast arrays | 1,024 elements | 745.0 | 243.8 | 3.06× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,959.0 | 3,250.0 | 3.06× faster |
| Output reuse: positive | 512 × 3, float64 | 791.7 | 258.3 | 3.07× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,583.0 | 3,125.0 | 3.07× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,583.5 | 3,125.0 | 3.07× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 754.1 | 245.8 | 3.07× faster |
| Array method: min | 3 elements | 368.7 | 120.1 | 3.07× faster |
| add | 3 elements | 257.7 | 83.9 | 3.07× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 270.5 | 3.08× faster |
| broadcast arrays | 3 elements | 750.8 | 243.8 | 3.08× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,416.5 | 4,354.5 | 3.08× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 770.5 | 250.0 | 3.08× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.5 | 250.0 | 3.08× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 770.5 | 250.0 | 3.08× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,375.0 | 770.5 | 3.08× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,002.1 | 325.0 | 3.08× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,958.5 | 958.0 | 3.09× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 645.5 | 209.0 | 3.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,416.0 | 458.0 | 3.09× faster |
| Output reuse: minimum | 8 × 3, float64 | 412.5 | 133.4 | 3.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,417.0 | 458.0 | 3.09× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,584.0 | 834.0 | 3.10× faster |
| array equiv | 3 elements | 915.0 | 295.2 | 3.10× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,958.0 | 3,208.5 | 3.10× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,334.0 | 750.0 | 3.11× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,542.0 | 1,458.5 | 3.11× faster |
| Arguments: take clip | 8 × 3, float64 | 741.6 | 237.5 | 3.12× faster |
| random.rand | 3 elements | 342.5 | 109.4 | 3.13× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,875.0 | 917.0 | 3.14× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 954.1 | 304.2 | 3.14× faster |
| frombuffer.offset | 3 elements | 316.9 | 101.0 | 3.14× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,200.0 | 1,975.0 | 3.14× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,500.0 | 1,750.0 | 3.14× faster |
| distance | 1,024 elements | 1,299.3 | 411.0 | 3.16× faster |
| hypot | 1,024 elements | 2,274.8 | 719.4 | 3.16× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,175.0 | 687.5 | 3.16× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 250.0 | 3.16× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,241.7 | 708.3 | 3.16× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.5 | 250.0 | 3.17× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 791.5 | 250.0 | 3.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.5 | 250.0 | 3.17× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,042.0 | 959.0 | 3.17× faster |
| inner | 1,024 elements | 611.5 | 192.7 | 3.17× faster |
| not equal | 1,024 elements | 667.7 | 210.4 | 3.17× faster |
| Arguments: ones like shape | 512 × 3, float64 | 966.7 | 304.1 | 3.18× faster |
| frombuffer.offset | 1,024 elements | 323.3 | 101.7 | 3.18× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 666.0 | 209.0 | 3.19× faster |
| Arguments: full like shape | 512 × 3, float64 | 983.4 | 308.4 | 3.19× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 666.5 | 209.0 | 3.19× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 209.0 | 3.19× faster |
| in-place bitwise or | 1,024 elements | 666.0 | 208.5 | 3.19× faster |
| sort | 3 elements, non-monotonic | 522.5 | 163.5 | 3.20× faster |
| greater equal | 1,024 elements | 668.3 | 209.0 | 3.20× faster |
| Arguments: unique equal nan | 512 elements | 7,552.1 | 2,360.4 | 3.20× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 312.5 | 3.20× faster |
| less equal | 1,024 elements | 667.5 | 208.5 | 3.20× faster |
| in-place left shift | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place right shift | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| less | 1,024 elements | 667.1 | 208.3 | 3.20× faster |
| equal | 1,024 elements | 667.7 | 208.4 | 3.20× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 208.0 | 3.20× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 208.0 | 3.21× faster |
| in-place bitwise xor | 1,024 elements | 667.0 | 208.0 | 3.21× faster |
| eye | 32 × 32 | 976.2 | 304.4 | 3.21× faster |
| logical xor | 1,024 elements | 971.7 | 302.9 | 3.21× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,208.0 | 1,000.0 | 3.21× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,208.0 | 1,000.0 | 3.21× faster |
| greater | 1,024 elements | 668.8 | 208.4 | 3.21× faster |
| subtract | 3 elements | 254.9 | 79.4 | 3.21× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,167.0 | 2,854.5 | 3.21× faster |
| Array method: prod | 3 elements | 450.2 | 140.0 | 3.22× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 479.5 | 3.22× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,875.0 | 583.0 | 3.22× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,270.5 | 3,500.0 | 3.22× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,125.0 | 2,833.0 | 3.22× faster |
| positive | 1,024 elements | 632.7 | 196.4 | 3.22× faster |
| flatnonzero | 3 elements | 583.3 | 181.0 | 3.22× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,291.7 | 1,020.8 | 3.22× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,958.0 | 917.0 | 3.23× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,959.0 | 917.0 | 3.23× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,750.0 | 542.0 | 3.23× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,181.2 | 675.0 | 3.23× faster |
| hstack | 1,024 elements | 1,147.5 | 355.1 | 3.23× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,458.0 | 3,542.0 | 3.23× faster |
| multiply | 3 elements | 257.5 | 79.4 | 3.24× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 812.5 | 250.0 | 3.25× faster |
| 3D vector negation | pre-existing rows | 246.2 | 75.7 | 3.25× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,417.0 | 4,125.0 | 3.25× faster |
| moveaxis | 16 × 64 | 1,557.3 | 478.5 | 3.25× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,141.6 | 350.0 | 3.26× faster |
| Output reuse: clip | 8 × 3, float64 | 1,216.7 | 372.9 | 3.26× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 542.0 | 166.0 | 3.27× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,041.0 | 625.0 | 3.27× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,500.0 | 3,520.5 | 3.27× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,437.5 | 3,500.0 | 3.27× faster |
| 2D vector negation | pre-existing rows | 246.3 | 75.3 | 3.27× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 917.0 | 3.27× faster |
| squared length | 1,024 elements | 523.9 | 160.1 | 3.27× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,500.0 | 4,125.0 | 3.27× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,250.0 | 687.5 | 3.27× faster |
| cumprod | 1,024 elements | 4,471.8 | 1,364.9 | 3.28× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,917.0 | 583.0 | 3.29× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,162.5 | 1,566.7 | 3.30× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 834.0 | 3.30× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 834.0 | 3.30× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 834.0 | 3.30× faster |
| moveaxis | 1 × 3 | 1,580.8 | 479.4 | 3.30× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,666.6 | 808.3 | 3.30× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 833.0 | 3.30× faster |
| Array protocol: repr | 1,024 int64 elements | 14,141.7 | 4,266.0 | 3.31× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,145.5 | 3,958.0 | 3.32× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,146.0 | 3,958.0 | 3.32× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,770.5 | 834.0 | 3.32× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 250.0 | 3.33× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,875.0 | 562.5 | 3.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 625.0 | 187.5 | 3.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 417.0 | 125.0 | 3.34× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 417.0 | 125.0 | 3.34× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 417.0 | 125.0 | 3.34× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 417.0 | 125.0 | 3.34× faster |
| count nonzero | 1,024 elements | 511.7 | 153.3 | 3.34× faster |
| array equiv | 1,024 elements | 1,372.5 | 410.4 | 3.34× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,854.0 | 3,541.0 | 3.35× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 834.0 | 3.35× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,729.5 | 3,500.0 | 3.35× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,542.0 | 459.0 | 3.36× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,542.0 | 459.0 | 3.36× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,958.0 | 2,666.0 | 3.36× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,750.0 | 1,708.0 | 3.37× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,791.5 | 3,500.0 | 3.37× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,792.0 | 3,500.0 | 3.37× faster |
| Output reuse: amax | 512 × 3, float64 | 6,620.9 | 1,964.6 | 3.37× faster |
| Arguments: take wrap | 8 × 3, float64 | 758.3 | 225.0 | 3.37× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,917.0 | 2,645.5 | 3.37× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,712.5 | 1,398.0 | 3.37× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,181.3 | 350.0 | 3.38× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,000.0 | 2,666.0 | 3.38× faster |
| intp | scalar 1,024 | 187.7 | 55.6 | 3.38× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,210.4 | 654.1 | 3.38× faster |
| intp | scalar 3 | 187.5 | 55.4 | 3.38× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,958.0 | 2,645.5 | 3.39× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 709.0 | 209.0 | 3.39× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,250.0 | 958.0 | 3.39× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,250.0 | 958.0 | 3.39× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,833.0 | 834.0 | 3.40× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,833.0 | 834.0 | 3.40× faster |
| 3D vector addition | pre-existing rows | 275.2 | 81.0 | 3.40× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,125.0 | 625.0 | 3.40× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,275.0 | 375.0 | 3.40× faster |
| int64 | scalar 3 | 187.5 | 55.0 | 3.41× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,687.5 | 1,667.0 | 3.41× faster |
| rollaxis | 16 × 64 | 388.3 | 113.5 | 3.42× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,141.7 | 333.4 | 3.42× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 292.0 | 3.42× faster |
| int64 | scalar 1,024 | 187.7 | 54.8 | 3.43× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 875.0 | 3.43× faster |
| full | 1,024 elements | 638.7 | 186.2 | 3.43× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 583.0 | 3.43× faster |
| array equal | 3 elements | 777.1 | 226.5 | 3.43× faster |
| rollaxis | 1 × 3 | 391.5 | 114.0 | 3.43× faster |
| Output reuse: floor divide | 512 × 3, float64 | 8,750.0 | 2,543.8 | 3.44× faster |
| diff | 3 elements | 1,118.3 | 325.0 | 3.44× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,167.0 | 1,792.0 | 3.44× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 750.0 | 3.44× faster |
| all | 1,024 elements | 1,463.5 | 424.6 | 3.45× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,583.5 | 459.0 | 3.45× faster |
| vecdot | 1,024 elements | 624.2 | 180.8 | 3.45× faster |
| 2D vector addition | pre-existing rows | 274.2 | 79.4 | 3.45× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,875.0 | 542.0 | 3.46× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,875.0 | 542.0 | 3.46× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,125.0 | 1,770.5 | 3.46× faster |
| operator.matmul | 1,024 elements | 667.5 | 192.9 | 3.46× faster |
| trace | 32 × 32 | 690.0 | 199.2 | 3.46× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,875.0 | 541.0 | 3.47× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,083.0 | 1,750.0 | 3.48× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,083.0 | 1,750.0 | 3.48× faster |
| logical or | 1,024 elements | 1,064.0 | 305.8 | 3.48× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,479.5 | 1,000.0 | 3.48× faster |
| Array method: prod | 1,024 elements | 1,761.5 | 506.0 | 3.48× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,875.0 | 2,833.5 | 3.49× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,500.0 | 1,291.0 | 3.49× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 729.5 | 209.0 | 3.49× faster |
| Output reuse: stack | 8 × 3, float64 | 1,529.2 | 437.5 | 3.50× faster |
| Output reuse: copysign | 512 × 3, float64 | 991.6 | 283.4 | 3.50× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,270.5 | 1,792.0 | 3.50× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,042.0 | 583.0 | 3.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,042.0 | 583.0 | 3.50× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,708.5 | 1,625.0 | 3.51× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,833.0 | 520.5 | 3.52× faster |
| Array protocol: iter | 3 int64 elements | 420.3 | 119.3 | 3.52× faster |
| eye | 2 × 2 | 692.3 | 196.5 | 3.52× faster |
| Arguments: astype dtype | 512 × 3, float64 | 881.2 | 250.0 | 3.52× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,937.5 | 833.0 | 3.53× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,417.0 | 1,250.0 | 3.53× faster |
| Arguments: index tuple | 8 × 3, float64 | 950.0 | 268.7 | 3.54× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,750.0 | 1,625.0 | 3.54× faster |
| divmod | 3 elements | 610.7 | 172.5 | 3.54× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,771.0 | 500.0 | 3.54× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,250.0 | 917.0 | 3.54× faster |
| 3D vector subtraction | pre-existing rows | 270.8 | 76.3 | 3.55× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,625.0 | 1,020.5 | 3.55× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 187.5 | 3.55× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 187.5 | 3.56× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,042.0 | 854.5 | 3.56× faster |
| 3D vector component-wise multiplication | pre-existing rows | 275.3 | 77.3 | 3.56× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,792.0 | 1,625.0 | 3.56× faster |
| meshgrid | two 32-element vectors | 6,422.5 | 1,801.0 | 3.57× faster |
| Output reuse: hypot | 8 × 3, float64 | 445.8 | 125.0 | 3.57× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,312.5 | 1,208.0 | 3.57× faster |
| 2D vector subtraction | pre-existing rows | 270.2 | 75.6 | 3.57× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,291.5 | 1,479.5 | 3.58× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,979.5 | 833.0 | 3.58× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,375.0 | 1,500.0 | 3.58× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 209.0 | 3.59× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 209.0 | 3.59× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 209.0 | 3.59× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 209.0 | 3.59× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 209.0 | 3.59× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 750.0 | 209.0 | 3.59× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 750.0 | 209.0 | 3.59× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,437.5 | 1,792.0 | 3.59× faster |
| Output reuse: argmax | 8 × 3, float64 | 629.2 | 175.0 | 3.60× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 208.5 | 3.60× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 3,750.0 | 1,041.0 | 3.60× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 208.0 | 3.61× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 208.0 | 3.61× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 208.0 | 3.61× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,862.5 | 6,612.5 | 3.61× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,722.9 | 1,308.3 | 3.61× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.5 | 958.0 | 3.61× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,959.0 | 542.0 | 3.61× faster |
| where | 1,024 elements | 1,050.2 | 290.4 | 3.62× faster |
| Output reuse: argmin | 8 × 3, float64 | 633.3 | 175.0 | 3.62× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,958.0 | 541.0 | 3.62× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,152.1 | 1,975.0 | 3.62× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,145.9 | 1,970.8 | 3.63× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,021.0 | 833.0 | 3.63× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,500.0 | 1,791.0 | 3.63× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,750.0 | 1,584.0 | 3.63× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,875.0 | 791.0 | 3.63× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,833.4 | 504.2 | 3.64× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 3,791.0 | 1,042.0 | 3.64× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,687.5 | 1,562.5 | 3.64× faster |
| Arguments: index tuple | 512 × 3, float64 | 970.8 | 266.7 | 3.64× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 23,966.7 | 6,583.3 | 3.64× faster |
| Array method: any | 3 elements | 747.3 | 205.0 | 3.65× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,771.0 | 1,583.0 | 3.65× faster |
| array equal | 1,024 elements | 1,247.5 | 341.9 | 3.65× faster |
| full like | 1,024 elements | 747.5 | 204.8 | 3.65× faster |
| 2D vector component-wise multiplication | pre-existing rows | 273.5 | 74.9 | 3.65× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,539.6 | 420.9 | 3.66× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 458.0 | 125.0 | 3.66× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,833.0 | 500.0 | 3.67× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,708.0 | 2,375.0 | 3.67× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,708.0 | 2,375.0 | 3.67× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,834.0 | 500.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,542.0 | 417.0 | 3.70× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 770.5 | 208.0 | 3.70× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,500.0 | 1,750.0 | 3.71× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,500.0 | 1,750.0 | 3.71× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,408.4 | 6,570.9 | 3.71× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,416.5 | 1,458.0 | 3.72× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,167.0 | 583.0 | 3.72× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 542.0 | 145.5 | 3.73× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 542.0 | 145.5 | 3.73× faster |
| isneginf | 1,024 elements | 1,156.7 | 310.4 | 3.73× faster |
| trace | 1 × 3 | 689.2 | 184.8 | 3.73× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,729.5 | 1,000.0 | 3.73× faster |
| Output reuse: greater | 8 × 3, float64 | 412.5 | 110.5 | 3.73× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,695.8 | 454.1 | 3.73× faster |
| Output reuse: not equal | 8 × 3, float64 | 412.5 | 110.4 | 3.74× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,460.4 | 6,545.8 | 3.74× faster |
| identity | 32 × 32 | 1,222.9 | 326.9 | 3.74× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,187.5 | 584.0 | 3.75× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,437.5 | 917.0 | 3.75× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,437.5 | 917.0 | 3.75× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,437.5 | 917.0 | 3.75× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,875.0 | 500.0 | 3.75× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,875.0 | 500.0 | 3.75× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,437.5 | 916.0 | 3.75× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.0 | 708.0 | 3.77× faster |
| Output reuse: less equal | 8 × 3, float64 | 408.4 | 108.4 | 3.77× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 917.0 | 3.77× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,084.0 | 1,083.0 | 3.77× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,500.0 | 1,458.0 | 3.77× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,458.0 | 916.0 | 3.78× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,208.0 | 583.0 | 3.79× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,209.0 | 583.0 | 3.79× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 209.0 | 3.79× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,583.5 | 417.0 | 3.80× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,584.0 | 417.0 | 3.80× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,584.0 | 417.0 | 3.80× faster |
| repeat | 1,024 elements | 1,279.4 | 336.5 | 3.80× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,095.9 | 6,595.9 | 3.80× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 208.0 | 3.81× faster |
| Output reuse: equal | 8 × 3, float64 | 412.5 | 108.3 | 3.81× faster |
| Output reuse: less | 8 × 3, float64 | 412.5 | 108.3 | 3.81× faster |
| Output reuse: greater equal | 8 × 3, float64 | 412.5 | 108.3 | 3.81× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,750.0 | 458.5 | 3.82× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 916.0 | 3.82× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 916.0 | 3.82× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,583.0 | 937.5 | 3.82× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 812.5 | 212.5 | 3.82× faster |
| stack | 3 elements | 1,228.0 | 320.9 | 3.83× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,439.5 | 1,420.9 | 3.83× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,667.0 | 1,479.5 | 3.83× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,916.0 | 500.0 | 3.83× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,447.9 | 1,420.8 | 3.83× faster |
| take | 3 elements | 589.0 | 153.5 | 3.84× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,266.7 | 6,575.0 | 3.84× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 505.0 | 131.4 | 3.84× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 816.7 | 212.5 | 3.84× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,125.0 | 812.5 | 3.85× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,406.3 | 6,604.2 | 3.85× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,250.0 | 584.0 | 3.85× faster |
| Output reuse: prod | 512 × 3, float64 | 3,825.0 | 991.7 | 3.86× faster |
| ones | 1,024 elements | 701.3 | 181.8 | 3.86× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,250.0 | 583.0 | 3.86× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,541.0 | 917.0 | 3.86× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,312.5 | 854.5 | 3.88× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 517.4 | 133.4 | 3.88× faster |
| expand dims | 3 elements | 910.4 | 234.0 | 3.89× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,618.8 | 6,581.3 | 3.89× faster |
| expand dims | 1,024 elements | 913.8 | 234.6 | 3.90× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,166.5 | 1,583.0 | 3.90× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,625.0 | 417.0 | 3.90× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,417.0 | 875.0 | 3.91× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,417.0 | 875.0 | 3.91× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,770.5 | 2,500.0 | 3.91× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 524.1 | 134.1 | 3.91× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,792.0 | 458.0 | 3.91× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,708.0 | 1,458.0 | 3.91× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,791.5 | 2,500.0 | 3.92× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,208.0 | 1,584.0 | 3.92× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,208.0 | 562.5 | 3.93× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,437.5 | 875.0 | 3.93× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,437.5 | 875.0 | 3.93× faster |
| Output reuse: not equal | 512 × 3, float64 | 966.6 | 245.8 | 3.93× faster |
| 2D vector addition | indexed row, tuple as left operand | 525.5 | 133.5 | 3.94× faster |
| around | 1,024 elements | 799.0 | 202.9 | 3.94× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 708.0 | 3.94× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,125.0 | 792.0 | 3.95× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,595.8 | 404.2 | 3.95× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 875.0 | 3.95× faster |
| ravel multi index | 3 elements | 601.7 | 152.1 | 3.96× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,125.0 | 1,042.0 | 3.96× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,125.0 | 1,042.0 | 3.96× faster |
| Arguments: fromiter count | 512 Python integers | 6,108.3 | 1,535.5 | 3.98× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 666.0 | 167.0 | 3.99× faster |
| broadcast shapes | 3 elements | 745.6 | 186.9 | 3.99× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,479.5 | 2,875.0 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 667.0 | 167.0 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 667.0 | 167.0 | 3.99× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,167.0 | 542.0 | 4.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,167.0 | 1,542.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 750.0 | 4.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 125.0 | 4.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 125.0 | 4.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 125.0 | 4.00× faster |
| in-place bitwise or | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place left shift | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place right shift | 3 elements | 500.0 | 125.0 | 4.00× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 541.5 | 135.3 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,333.0 | 333.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,334.0 | 333.0 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 667.0 | 166.5 | 4.01× faster |
| integer true divide | 3 elements, int64 | 534.6 | 133.4 | 4.01× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 530.4 | 132.3 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 666.0 | 166.0 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 666.5 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 667.0 | 166.0 | 4.02× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 453.1 | 112.7 | 4.02× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,229.5 | 1,542.0 | 4.04× faster |
| round | 1,024 elements | 775.5 | 191.7 | 4.05× faster |
| ptp | 1,024 elements | 1,499.6 | 370.2 | 4.05× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 519.9 | 127.9 | 4.06× faster |
| broadcast shapes | 1,024 elements | 759.4 | 186.7 | 4.07× faster |
| Output reuse: greater | 512 × 3, float64 | 966.7 | 237.5 | 4.07× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 513.8 | 125.9 | 4.08× faster |
| in-place mod | 1,024 elements | 2,041.0 | 500.0 | 4.08× faster |
| 2D vector addition | indexed row, tuple as right operand | 526.3 | 128.9 | 4.08× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,652.0 | 404.2 | 4.09× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 525.0 | 128.4 | 4.09× faster |
| 3D vector addition | indexed row, tuple as left operand | 548.4 | 134.1 | 4.09× faster |
| Output reuse: left shift | 8 × 3, int64 | 468.7 | 114.6 | 4.09× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 547.4 | 133.6 | 4.10× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,208.5 | 2,000.0 | 4.10× faster |
| integer divide | 3 elements, int64 | 549.3 | 133.5 | 4.11× faster |
| Arguments: searchsorted right | 8 elements | 643.8 | 156.3 | 4.12× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,437.0 | 834.0 | 4.12× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,437.0 | 833.5 | 4.12× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,152.1 | 279.2 | 4.13× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,334.0 | 1,292.0 | 4.13× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,583.5 | 625.0 | 4.13× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,584.0 | 625.0 | 4.13× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,673.0 | 404.2 | 4.14× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,458.5 | 833.5 | 4.15× faster |
| 3D vector addition | indexed row, tuple as right operand | 549.1 | 132.2 | 4.15× faster |
| Arguments: full like shape | 8 × 3, float64 | 814.6 | 195.9 | 4.16× faster |
| fromiter | 1,024 elements | 11,800.4 | 2,833.5 | 4.16× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,083.0 | 500.0 | 4.17× faster |
| Output reuse: right shift | 8 × 3, int64 | 468.7 | 112.5 | 4.17× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,042.0 | 250.0 | 4.17× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,042.0 | 250.0 | 4.17× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,623.3 | 4,695.1 | 4.18× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 470.8 | 112.5 | 4.18× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,416.0 | 1,292.0 | 4.19× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 549.0 | 130.9 | 4.19× faster |
| cumsum | 1,024 elements | 4,472.9 | 1,066.0 | 4.20× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 544.0 | 129.6 | 4.20× faster |
| Output reuse: less equal | 512 × 3, float64 | 962.5 | 229.2 | 4.20× faster |
| argmax | 1,024 elements | 1,303.5 | 310.4 | 4.20× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,625.0 | 625.0 | 4.20× faster |
| Output reuse: equal | 512 × 3, float64 | 964.5 | 229.2 | 4.21× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,417.0 | 2,000.0 | 4.21× faster |
| Output reuse: less | 512 × 3, float64 | 966.6 | 229.2 | 4.22× faster |
| Output reuse: greater equal | 512 × 3, float64 | 966.7 | 229.2 | 4.22× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,208.3 | 760.4 | 4.22× faster |
| Array method: sum | 3 elements | 373.0 | 88.3 | 4.22× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,162.5 | 275.0 | 4.23× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 538.3 | 127.3 | 4.23× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,225.0 | 762.5 | 4.23× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,708.5 | 875.0 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 708.0 | 167.0 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 708.5 | 167.0 | 4.24× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 787.5 | 185.4 | 4.25× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,417.0 | 333.0 | 4.26× faster |
| Output reuse: hypot | 512 × 3, float64 | 3,379.2 | 793.8 | 4.26× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,209.0 | 1,458.0 | 4.26× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 604.2 | 141.7 | 4.26× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 470.8 | 110.4 | 4.26× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,118.7 | 495.8 | 4.27× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,584.0 | 604.5 | 4.27× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,141.6 | 266.7 | 4.28× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,708.5 | 2,500.0 | 4.28× faster |
| interp.unordered | 3 elements | 498.3 | 116.0 | 4.30× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,079.1 | 483.3 | 4.30× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,416.7 | 329.1 | 4.30× faster |
| Array protocol: iter | 1,024 int64 elements | 19,888.8 | 4,619.7 | 4.31× faster |
| identity | 2 × 2 | 912.7 | 210.8 | 4.33× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 542.0 | 125.0 | 4.34× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 542.0 | 125.0 | 4.34× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 470.8 | 108.3 | 4.35× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,541.5 | 584.0 | 4.35× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,542.0 | 584.0 | 4.35× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,541.0 | 583.5 | 4.35× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,541.5 | 583.0 | 4.36× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,542.0 | 583.0 | 4.36× faster |
| bincount | 1,024 elements | 1,552.5 | 355.6 | 4.37× faster |
| integer operator.true divide | 3 elements, int64 | 548.5 | 125.5 | 4.37× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,458.0 | 791.0 | 4.37× faster |
| interp | 3 elements | 508.8 | 116.3 | 4.37× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,062.5 | 470.8 | 4.38× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,459.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,459.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,375.0 | 542.0 | 4.38× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 916.0 | 209.0 | 4.38× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 2,167.0 | 4.38× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,170.8 | 950.0 | 4.39× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 11,166.5 | 2,541.5 | 4.39× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 917.0 | 208.0 | 4.41× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 917.0 | 208.0 | 4.41× faster |
| Arguments: ones like shape | 8 × 3, float64 | 808.3 | 183.3 | 4.41× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,041.5 | 916.5 | 4.41× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 792.0 | 4.42× faster |
| array split | 1,024 elements | 3,574.2 | 808.3 | 4.42× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,687.5 | 833.0 | 4.43× faster |
| meshgrid | two 3-element vectors | 5,912.9 | 1,334.2 | 4.43× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,584.0 | 583.0 | 4.43× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,292.0 | 291.5 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,479.5 | 333.0 | 4.44× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,416.0 | 542.0 | 4.46× faster |
| 2D vector addition | existing row, tuple as right operand | 453.6 | 101.6 | 4.46× faster |
| Array method: mean | 1,024 elements | 1,429.6 | 320.2 | 4.46× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 750.0 | 167.0 | 4.49× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 750.0 | 167.0 | 4.49× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,250.0 | 500.0 | 4.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,250.0 | 500.0 | 4.50× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,625.0 | 583.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,979.2 | 1,104.2 | 4.51× faster |
| 2D vector subtraction | existing row, tuple as left operand | 449.6 | 99.7 | 4.51× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,312.5 | 291.0 | 4.51× faster |
| split | 1,024 elements | 3,908.3 | 865.2 | 4.52× faster |
| broadcast to | 1,024 elements | 1,375.6 | 304.4 | 4.52× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,771.0 | 834.0 | 4.52× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 312.5 | 4.53× faster |
| broadcast to | 3 elements | 1,381.7 | 304.2 | 4.54× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,333.0 | 292.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,333.0 | 292.0 | 4.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,334.0 | 292.0 | 4.57× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,667.0 | 583.5 | 4.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,333.5 | 291.5 | 4.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,333.5 | 291.5 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,333.5 | 291.5 | 4.57× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,334.0 | 291.5 | 4.58× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,333.0 | 291.0 | 4.58× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,333.0 | 291.0 | 4.58× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,333.0 | 291.0 | 4.58× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,291.0 | 500.0 | 4.58× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 667.0 | 145.5 | 4.58× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,139.5 | 466.7 | 4.58× faster |
| array split | 3 elements | 3,069.8 | 669.0 | 4.59× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,250.0 | 708.0 | 4.59× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,584.0 | 562.5 | 4.59× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 958.0 | 208.0 | 4.61× faster |
| prod | 1,024 elements | 2,149.6 | 466.7 | 4.61× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 439.5 | 95.3 | 4.61× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 542.0 | 4.61× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| indices | 32 × 32 | 2,065.6 | 445.6 | 4.64× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,708.0 | 584.0 | 4.64× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,708.0 | 583.5 | 4.64× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,354.5 | 291.0 | 4.65× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 312.5 | 4.67× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,333.0 | 500.0 | 4.67× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,083.5 | 875.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,458.5 | 312.5 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,459.0 | 312.5 | 4.67× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,787.5 | 1,450.0 | 4.68× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,541.0 | 542.0 | 4.69× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,542.0 | 542.0 | 4.69× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,542.0 | 542.0 | 4.69× faster |
| ones like | 1,024 elements | 871.5 | 185.6 | 4.70× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,958.0 | 416.5 | 4.70× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,312.5 | 917.0 | 4.70× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,375.0 | 292.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,375.0 | 292.0 | 4.71× faster |
| 2D vector subtraction | existing row, tuple as right operand | 447.2 | 94.9 | 4.71× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,125.0 | 875.0 | 4.71× faster |
| amin | 1,024 elements | 913.5 | 193.7 | 4.72× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,375.0 | 291.5 | 4.72× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 291.0 | 4.73× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,375.0 | 291.0 | 4.73× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,375.0 | 291.0 | 4.73× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,375.0 | 291.0 | 4.73× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 291.0 | 4.73× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 450.7 | 95.3 | 4.73× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,334.0 | 916.0 | 4.73× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,167.0 | 458.0 | 4.73× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,248.0 | 475.0 | 4.73× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,959.0 | 625.0 | 4.73× faster |
| full | 3 elements | 481.0 | 101.5 | 4.74× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,375.0 | 500.0 | 4.75× faster |
| split | 3 elements | 3,446.9 | 725.6 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,583.0 | 333.0 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,583.5 | 333.0 | 4.76× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,584.0 | 333.0 | 4.76× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,577.1 | 541.7 | 4.76× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 439.2 | 92.3 | 4.76× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,979.5 | 416.0 | 4.76× faster |
| where | 3 elements | 523.6 | 109.9 | 4.76× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 791.0 | 166.0 | 4.77× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,125.0 | 445.9 | 4.77× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,375.0 | 917.0 | 4.77× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,375.0 | 917.0 | 4.77× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,187.5 | 458.0 | 4.78× faster |
| 3D vector addition | existing row, tuple as right operand | 476.5 | 99.7 | 4.78× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,791.0 | 583.5 | 4.78× faster |
| in-place bitwise and | 3 elements | 500.0 | 104.5 | 4.78× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 450.8 | 94.2 | 4.79× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,687.5 | 770.5 | 4.79× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 312.5 | 4.80× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 312.5 | 4.80× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 625.0 | 4.80× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 32,750.0 | 6,818.7 | 4.80× faster |
| zeros like | 1,024 elements | 804.2 | 167.4 | 4.80× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,604.0 | 542.0 | 4.80× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,604.5 | 542.0 | 4.81× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,208.5 | 875.0 | 4.81× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,208.5 | 667.0 | 4.81× faster |
| matmul | 3 elements | 522.3 | 108.4 | 4.82× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,812.5 | 583.5 | 4.82× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,566.7 | 325.0 | 4.82× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,812.5 | 583.0 | 4.82× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,917.0 | 604.5 | 4.83× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 10,458.0 | 2,167.0 | 4.83× faster |
| 3D vector subtraction | existing row, tuple as right operand | 473.1 | 98.0 | 4.83× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,416.0 | 500.0 | 4.83× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,625.0 | 750.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,416.5 | 292.0 | 4.85× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,042.0 | 833.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,375.0 | 283.3 | 4.85× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,416.0 | 291.5 | 4.86× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,833.0 | 583.0 | 4.86× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,416.0 | 291.0 | 4.87× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,042.0 | 625.0 | 4.87× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,416.5 | 291.0 | 4.87× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,416.5 | 291.0 | 4.87× faster |
| 3D vector subtraction | existing row, tuple as left operand | 475.1 | 97.6 | 4.87× faster |
| 2D vector addition | existing row, tuple as left operand | 453.8 | 93.2 | 4.87× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,417.0 | 291.0 | 4.87× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,417.0 | 291.0 | 4.87× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 475.8 | 97.7 | 4.87× faster |
| full like | 3 elements | 587.1 | 120.4 | 4.88× faster |
| zeros like: dtype=float | 512 elements | 812.5 | 166.6 | 4.88× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,459.0 | 709.0 | 4.88× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,904.2 | 1,004.2 | 4.88× faster |
| zeros like: dtype=int | 512 elements | 816.6 | 166.6 | 4.90× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,687.5 | 750.0 | 4.92× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,437.5 | 292.0 | 4.92× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,437.5 | 292.0 | 4.92× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,333.0 | 270.5 | 4.93× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 466.3 | 94.6 | 4.93× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,875.0 | 583.0 | 4.93× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,883.3 | 583.3 | 4.94× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,375.0 | 479.5 | 4.95× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 464.0 | 93.6 | 4.96× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,895.5 | 584.0 | 4.96× faster |
| sum | 1,024 elements | 1,044.1 | 210.3 | 4.96× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,562.5 | 916.0 | 4.98× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,887.5 | 579.2 | 4.99× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,458.0 | 292.0 | 4.99× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.5 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,458.5 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,458.5 | 292.0 | 4.99× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,917.0 | 584.0 | 4.99× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.5 | 292.0 | 4.99× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,458.5 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,708.5 | 542.0 | 5.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,084.0 | 417.0 | 5.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,917.0 | 583.5 | 5.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,125.0 | 625.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 291.5 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 291.5 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.5 | 291.5 | 5.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,708.0 | 541.0 | 5.01× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,708.0 | 541.0 | 5.01× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,459.0 | 291.0 | 5.01× faster |
| vecdot | 3 elements | 471.5 | 94.0 | 5.02× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 477.3 | 95.1 | 5.02× faster |
| 3D vector addition | existing row, tuple as left operand | 477.3 | 94.9 | 5.03× faster |
| mod | 1,024 elements | 5,226.2 | 1,037.6 | 5.04× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,937.5 | 583.0 | 5.04× faster |
| Output reuse: amin | 512 × 3, float64 | 6,637.5 | 1,316.7 | 5.04× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,416.5 | 875.0 | 5.05× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,417.0 | 875.0 | 5.05× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,625.0 | 916.0 | 5.05× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,850.0 | 562.5 | 5.07× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,479.5 | 292.0 | 5.07× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,479.5 | 292.0 | 5.07× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,479.5 | 292.0 | 5.07× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,479.5 | 292.0 | 5.07× faster |
| Output reuse: round | 8 × 3, float64 | 612.5 | 120.8 | 5.07× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 29,735.5 | 5,860.4 | 5.07× faster |
| remainder | 1,024 elements | 5,265.7 | 1,037.2 | 5.08× faster |
| repeat | 3 elements | 567.5 | 111.7 | 5.08× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,750.0 | 541.0 | 5.08× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,375.0 | 270.5 | 5.08× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,825.0 | 358.3 | 5.09× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,333.5 | 458.0 | 5.09× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 787.5 | 154.1 | 5.11× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,770.5 | 542.0 | 5.11× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,833.5 | 1,916.5 | 5.13× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| integer operator.matmul | 3 elements, int64 | 494.0 | 96.1 | 5.14× faster |
| Arguments: take clip | 512 × 3, float64 | 4,458.3 | 866.7 | 5.14× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 583.0 | 5.15× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 291.5 | 5.15× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,687.0 | 520.5 | 5.16× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,292.0 | 250.0 | 5.17× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,283.3 | 441.7 | 5.17× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,660.4 | 320.8 | 5.18× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,021.0 | 583.5 | 5.18× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,375.0 | 458.0 | 5.19× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,541.5 | 875.0 | 5.19× faster |
| unique with inverse indices | 512 elements, int64, reversed | 9,979.5 | 1,917.0 | 5.21× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,520.5 | 292.0 | 5.21× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 30,312.6 | 5,820.8 | 5.21× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,041.0 | 583.5 | 5.21× faster |
| amax | 1,024 elements | 912.0 | 174.7 | 5.22× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,583.0 | 875.0 | 5.24× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 270.5 | 5.24× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 667.0 | 5.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,541.5 | 292.0 | 5.28× faster |
| 2D vector cross product | pre-existing rows | 301.6 | 57.1 | 5.28× faster |
| flatnonzero | 1,024 elements | 2,633.7 | 497.9 | 5.29× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,542.0 | 291.5 | 5.29× faster |
| clip | 1,024 elements | 1,888.8 | 357.0 | 5.29× faster |
| nonzero | 1,024 elements | 2,383.7 | 450.0 | 5.30× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,541.5 | 291.0 | 5.30× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 291.0 | 5.30× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,542.0 | 291.0 | 5.30× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,504.2 | 283.3 | 5.31× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 541.0 | 5.31× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,333.0 | 250.0 | 5.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 667.0 | 125.0 | 5.34× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,562.5 | 292.0 | 5.35× faster |
| Output reuse: stack | 512 × 3, float64 | 6,131.3 | 1,145.8 | 5.35× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,833.0 | 1,833.0 | 5.36× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,625.0 | 1,792.0 | 5.37× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 270.5 | 5.39× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,917.0 | 541.0 | 5.39× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,459.0 | 270.5 | 5.39× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,708.0 | 500.0 | 5.42× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,417.0 | 1,000.0 | 5.42× faster |
| random.randint | 1,024 elements | 8,402.7 | 1,532.3 | 5.48× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,208.0 | 583.5 | 5.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,437.5 | 625.0 | 5.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,375.0 | 250.0 | 5.50× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,441.7 | 443.8 | 5.50× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,514.6 | 275.0 | 5.51× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,514.6 | 275.0 | 5.51× faster |
| zeros like: dtype=bool | 512 elements | 758.3 | 137.5 | 5.51× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,375.0 | 792.0 | 5.52× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,375.0 | 792.0 | 5.52× faster |
| interp.unordered | 1,024 elements | 52,086.9 | 9,406.0 | 5.54× faster |
| Array method: all | 3 elements | 659.6 | 119.1 | 5.54× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 270.5 | 5.55× faster |
| zeros like: dtype=int | 8 elements | 716.7 | 129.2 | 5.55× faster |
| zeros like: dtype=float | 8 elements | 716.7 | 129.2 | 5.55× faster |
| zeros like: dtype=bool | 8 elements | 716.7 | 129.2 | 5.55× faster |
| ravel multi index | 1,024 elements | 3,609.0 | 649.8 | 5.55× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,791.0 | 500.0 | 5.58× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,958.0 | 708.0 | 5.59× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,334.0 | 417.0 | 5.60× faster |
| linspace: dtype=float64 | 512 samples | 2,993.8 | 533.4 | 5.61× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,800.0 | 498.0 | 5.62× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,416.5 | 250.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 250.0 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,397.9 | 775.0 | 5.67× faster |
| Array method: any | 1,024 elements | 1,166.9 | 205.4 | 5.68× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,375.0 | 417.0 | 5.70× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,375.0 | 417.0 | 5.70× faster |
| degrees | 1,024 elements | 1,271.8 | 222.1 | 5.73× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,104.5 | 541.0 | 5.74× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,743.8 | 650.0 | 5.76× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,062.5 | 1,225.0 | 5.77× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,125.0 | 541.0 | 5.78× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 10,604.5 | 1,834.0 | 5.78× faster |
| radians | 1,024 elements | 1,271.8 | 219.9 | 5.78× faster |
| deg2rad | 1,024 elements | 1,271.9 | 219.7 | 5.79× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 687.5 | 5.82× faster |
| fabs | 1,024 elements | 1,287.1 | 221.0 | 5.82× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 250.0 | 5.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.5 | 250.0 | 5.83× faster |
| tile | 1,024 elements | 1,899.0 | 325.2 | 5.84× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,417.0 | 583.0 | 5.86× faster |
| rad2deg | 1,024 elements | 1,278.6 | 218.0 | 5.87× faster |
| argwhere | 1,024 elements | 3,733.4 | 636.5 | 5.87× faster |
| argmin | 3 elements | 615.4 | 104.4 | 5.89× faster |
| Output reuse: sum | 8 × 3, float64 | 1,179.1 | 200.0 | 5.90× faster |
| argmax | 3 elements | 618.3 | 104.6 | 5.91× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,479.5 | 250.0 | 5.92× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,458.5 | 583.0 | 5.93× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,958.0 | 666.5 | 5.94× faster |
| searchsorted | 3 elements | 572.3 | 96.3 | 5.94× faster |
| in-place floor divide | 3 elements | 500.0 | 84.0 | 5.95× faster |
| in-place bitwise xor | 3 elements | 500.0 | 84.0 | 5.95× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,762.5 | 295.9 | 5.96× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,229.5 | 542.0 | 5.96× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,979.5 | 500.0 | 5.96× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,385.4 | 400.0 | 5.96× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,218.8 | 370.8 | 5.98× faster |
| unique: return index | 512 elements | 13,570.9 | 2,266.6 | 5.99× faster |
| in-place mod | 3 elements | 500.0 | 83.5 | 5.99× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 417.0 | 6.00× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 417.0 | 6.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 250.0 | 6.00× faster |
| Array method: mean | 3 elements | 1,209.6 | 201.3 | 6.01× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,181.2 | 362.5 | 6.02× faster |
| Output reuse: radians | 512 × 3, float64 | 1,762.5 | 291.7 | 6.04× faster |
| around | 3 elements | 619.4 | 102.5 | 6.04× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,087.5 | 179.1 | 6.07× faster |
| operator.matmul | 3 elements | 515.4 | 84.8 | 6.08× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 6,083.0 | 1,000.0 | 6.08× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,042.0 | 500.0 | 6.08× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 6,084.0 | 1,000.0 | 6.08× faster |
| inner | 3 elements | 468.5 | 76.7 | 6.11× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,558.3 | 416.6 | 6.14× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,541.0 | 250.0 | 6.16× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,416.5 | 229.5 | 6.17× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,235.4 | 200.0 | 6.18× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 954.2 | 154.2 | 6.19× faster |
| argsort | 3 elements, non-monotonic | 716.9 | 115.8 | 6.19× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,583.0 | 416.5 | 6.20× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,343.7 | 535.5 | 6.24× faster |
| Output reuse: amax | 8 × 3, float64 | 1,229.2 | 195.8 | 6.28× faster |
| Output reuse: prod | 8 × 3, float64 | 1,139.6 | 181.2 | 6.29× faster |
| hstack | 3 elements | 835.7 | 132.8 | 6.29× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,652.1 | 262.5 | 6.29× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,625.0 | 417.0 | 6.29× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,895.5 | 458.5 | 6.32× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,333.5 | 208.0 | 6.41× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,479.5 | 541.0 | 6.43× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,958.5 | 458.0 | 6.46× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,125.0 | 792.0 | 6.47× faster |
| Output reuse: remainder | 512 × 3, float64 | 8,687.5 | 1,339.5 | 6.49× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,709.0 | 416.0 | 6.51× faster |
| linspace: dtype=int64 | 512 samples | 3,779.2 | 579.2 | 6.52× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 229.5 | 6.54× faster |
| mean | 1,024 elements | 1,586.9 | 242.3 | 6.55× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,595.8 | 854.2 | 6.55× faster |
| Output reuse: any | 8 × 3, float64 | 1,150.0 | 175.0 | 6.57× faster |
| dot | 3 elements | 364.6 | 55.3 | 6.59× faster |
| 3D vector dot product | pre-existing rows | 365.3 | 55.3 | 6.61× faster |
| unique: return index | 8 elements | 2,618.7 | 395.9 | 6.61× faster |
| diagflat | 32 elements | 2,448.1 | 368.7 | 6.64× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,841.6 | 1,179.1 | 6.65× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,770.5 | 416.0 | 6.66× faster |
| 2D vector dot product | pre-existing rows | 364.8 | 54.5 | 6.69× faster |
| isclose | 1,024 elements | 9,693.5 | 1,447.1 | 6.70× faster |
| Output reuse: amin | 8 × 3, float64 | 1,229.2 | 183.3 | 6.71× faster |
| Output reuse: logical xor | 8 × 3, float64 | 923.0 | 137.5 | 6.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 520.5 | 6.72× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,225.0 | 777.0 | 6.72× faster |
| Output reuse: all | 8 × 3, float64 | 1,150.0 | 170.9 | 6.73× faster |
| Output reuse: logical and | 8 × 3, float64 | 929.2 | 137.5 | 6.76× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,416.5 | 209.0 | 6.78× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,417.0 | 209.0 | 6.78× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 5,374.5 | 792.0 | 6.79× faster |
| ones | 3 elements | 542.3 | 79.9 | 6.79× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,667.0 | 687.5 | 6.79× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,833.5 | 417.0 | 6.79× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,417.0 | 208.5 | 6.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,416.0 | 208.0 | 6.81× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,416.5 | 208.0 | 6.81× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,417.0 | 208.0 | 6.81× faster |
| Arguments: unique options | 512 elements | 20,193.8 | 2,962.5 | 6.82× faster |
| Output reuse: all | 512 × 3, float64 | 4,495.8 | 658.3 | 6.83× faster |
| Output reuse: take | 8 × 3, float64 | 1,039.5 | 152.1 | 6.83× faster |
| ones like | 3 elements | 689.2 | 99.8 | 6.91× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,437.5 | 208.0 | 6.91× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,020.5 | 292.0 | 6.92× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,564.6 | 1,814.5 | 6.92× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,020.5 | 291.5 | 6.93× faster |
| round | 3 elements | 588.8 | 84.3 | 6.98× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,750.0 | 250.0 | 7.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 500.0 | 7.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,208.0 | 458.0 | 7.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.0 | 208.0 | 7.01× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.0 | 208.0 | 7.01× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.5 | 208.0 | 7.01× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,917.0 | 416.0 | 7.01× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,229.0 | 458.0 | 7.05× faster |
| Output reuse: fabs | 512 × 3, float64 | 1,766.7 | 250.0 | 7.07× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 5,750.0 | 812.5 | 7.08× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,104.5 | 437.5 | 7.10× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,250.0 | 458.0 | 7.10× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,360.4 | 1,741.7 | 7.10× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,667.0 | 375.0 | 7.11× faster |
| linspace: dtype=bool | 512 samples | 3,381.2 | 475.0 | 7.12× faster |
| 3D vector squared length | pre-existing rows | 383.1 | 53.8 | 7.12× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,387.5 | 1,737.5 | 7.13× faster |
| squared length | 3 elements | 382.8 | 53.6 | 7.14× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,479.2 | 345.8 | 7.17× faster |
| argmin | 1,024 elements | 1,295.8 | 180.6 | 7.17× faster |
| Output reuse: logical or | 8 × 3, float64 | 927.1 | 129.2 | 7.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,083.0 | 708.0 | 7.18× faster |
| 2D vector squared length | pre-existing rows | 383.2 | 53.2 | 7.20× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,162.5 | 300.0 | 7.21× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,125.0 | 708.0 | 7.24× faster |
| allclose | 1,024 elements | 10,659.2 | 1,471.9 | 7.24× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,541.0 | 625.0 | 7.27× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,041.0 | 417.0 | 7.29× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,464.5 | 337.5 | 7.30× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,666.5 | 1,583.0 | 7.37× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 50,068.7 | 6,762.5 | 7.40× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,396.0 | 458.0 | 7.41× faster |
| linspace: dtype=int64 | 8 samples | 2,975.0 | 400.0 | 7.44× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,820.8 | 379.2 | 7.44× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,791.0 | 375.0 | 7.44× faster |
| linspace: dtype=float64 | 8 samples | 2,579.1 | 345.8 | 7.46× faster |
| outer | 3 elements | 1,074.4 | 143.5 | 7.49× faster |
| ptp | 3 elements | 1,295.0 | 172.5 | 7.51× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,125.0 | 416.0 | 7.51× faster |
| cumsum | 3 elements | 848.7 | 111.9 | 7.58× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 458.0 | 7.64× faster |
| vector norm: ord=1, axis=0 | 8 elements | 958.3 | 125.0 | 7.67× faster |
| unique: return index, return counts, return inverse | 512 elements | 20,916.7 | 2,716.6 | 7.70× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,208.5 | 416.0 | 7.71× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,542.0 | 459.0 | 7.72× faster |
| Array protocol: contains | 1,024 int64 elements | 1,151.9 | 149.1 | 7.73× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,516.6 | 195.9 | 7.74× faster |
| Output reuse: isneginf | 8 × 3, float64 | 810.5 | 104.1 | 7.79× faster |
| nansum | 1,024 elements, finite/NaN | 4,143.3 | 530.6 | 7.81× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,270.5 | 417.0 | 7.84× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,575.0 | 200.0 | 7.88× faster |
| isposinf | 1,024 elements | 1,480.0 | 187.3 | 7.90× faster |
| Arguments: interp period | 8 elements | 5,512.5 | 695.9 | 7.92× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,000.0 | 250.0 | 8.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,021.0 | 500.0 | 8.04× faster |
| outer | 1,024 elements | 8,601.5 | 1,069.4 | 8.04× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,041.0 | 375.0 | 8.11× faster |
| squared distance | 3 elements | 624.0 | 76.9 | 8.11× faster |
| 3D vector squared distance | pre-existing rows | 626.7 | 77.1 | 8.13× faster |
| Arguments: index memoryview | 8 × 3, float64 | 983.3 | 120.8 | 8.14× faster |
| linspace: retstep=True | 512 samples | 2,825.0 | 345.8 | 8.17× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,625.0 | 687.5 | 8.18× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,641.6 | 200.0 | 8.21× faster |
| linspace: endpoint=False | 512 samples | 2,639.6 | 320.8 | 8.23× faster |
| random.uniform | 3 elements | 1,079.8 | 131.0 | 8.24× faster |
| diagflat | 3 elements | 2,157.5 | 261.5 | 8.25× faster |
| var | 1,024 elements | 5,179.4 | 627.1 | 8.26× faster |
| Output reuse: any | 512 × 3, float64 | 4,166.7 | 504.2 | 8.26× faster |
| zeros like | 3 elements | 640.2 | 77.1 | 8.30× faster |
| std | 1,024 elements | 5,435.4 | 654.4 | 8.31× faster |
| prod | 3 elements | 842.3 | 101.3 | 8.31× faster |
| cross | 1,024 × 3 | 14,930.4 | 1,795.6 | 8.31× faster |
| indices | 2 × 2 | 1,481.7 | 178.1 | 8.32× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,125.0 | 375.0 | 8.33× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,633.3 | 195.9 | 8.34× faster |
| linspace: dtype=bool | 8 samples | 2,762.5 | 329.2 | 8.39× faster |
| 2D vector squared distance | pre-existing rows | 625.9 | 74.1 | 8.45× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,127.1 | 133.3 | 8.46× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,875.0 | 458.0 | 8.46× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,466.7 | 645.9 | 8.46× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,239.6 | 145.8 | 8.50× faster |
| isneginf | 3 elements | 789.2 | 92.1 | 8.57× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,792.0 | 209.0 | 8.57× faster |
| in-place floor divide | 1,024 elements | 1,792.0 | 208.0 | 8.62× faster |
| linspace: retstep=True | 8 samples | 2,416.7 | 279.2 | 8.66× faster |
| cumprod | 3 elements | 814.8 | 94.1 | 8.66× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,625.0 | 1,334.0 | 8.71× faster |
| any | 3 elements | 1,094.8 | 125.2 | 8.74× faster |
| linspace: endpoint=False | 8 samples | 2,229.2 | 254.2 | 8.77× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,100.0 | 125.0 | 8.80× faster |
| Output reuse: take | 512 × 3, float64 | 3,912.5 | 441.7 | 8.86× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,125.0 | 458.0 | 9.01× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,125.0 | 458.0 | 9.01× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 20,204.2 | 2,208.4 | 9.15× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,292.0 | 250.0 | 9.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,729.5 | 187.5 | 9.22× faster |
| distance | 3 elements | 952.2 | 103.2 | 9.23× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,312.5 | 250.0 | 9.25× faster |
| 3D vector distance | pre-existing rows | 957.2 | 103.3 | 9.27× faster |
| interp.periodic | 3 elements | 5,172.7 | 555.4 | 9.31× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,352.1 | 358.4 | 9.35× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,183.3 | 125.0 | 9.47× faster |
| linspace | 1,024 elements | 2,966.5 | 312.8 | 9.48× faster |
| 2D vector distance | pre-existing rows | 952.5 | 100.4 | 9.49× faster |
| sum | 3 elements | 847.1 | 89.0 | 9.52× faster |
| amax | 3 elements | 825.3 | 86.7 | 9.52× faster |
| amin | 3 elements | 821.8 | 85.5 | 9.61× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,177.1 | 225.0 | 9.68× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,179.2 | 225.0 | 9.69× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,083.0 | 625.0 | 9.73× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,084.0 | 625.0 | 9.73× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,104.0 | 625.0 | 9.77× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,145.5 | 625.0 | 9.83× faster |
| clip | 3 elements | 1,163.3 | 116.4 | 9.99× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,458.5 | 645.5 | 10.01× faster |
| roll | 1,024 elements | 3,493.5 | 346.3 | 10.09× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,459.0 | 625.0 | 10.33× faster |
| Output reuse: mean | 8 × 3, float64 | 2,072.9 | 200.0 | 10.36× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,479.0 | 625.0 | 10.37× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,045.8 | 100.0 | 10.46× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,658.3 | 158.3 | 10.48× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,416.0 | 229.5 | 10.53× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,816.6 | 170.9 | 10.63× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,437.5 | 604.5 | 10.65× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,318.7 | 677.1 | 10.81× faster |
| isposinf | 3 elements | 1,007.9 | 91.7 | 10.99× faster |
| linalg.norm | 3 elements | 678.3 | 61.7 | 10.99× faster |
| 3D vector length (norm) | pre-existing rows | 683.2 | 61.7 | 11.07× faster |
| mean | 3 elements | 1,364.8 | 122.1 | 11.18× faster |
| 2D vector length (norm) | pre-existing rows | 682.5 | 60.7 | 11.24× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,375.0 | 208.0 | 11.42× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,375.0 | 208.0 | 11.42× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,737.5 | 1,272.9 | 11.58× faster |
| nansum | 3 elements, finite/NaN | 2,105.0 | 180.2 | 11.68× faster |
| random.randint | 3 elements | 2,191.9 | 184.2 | 11.90× faster |
| interp | 1,024 elements | 4,956.7 | 416.2 | 11.91× faster |
| any | 1,024 elements | 1,503.1 | 125.6 | 11.97× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,483.3 | 120.9 | 12.27× faster |
| Output reuse: var | 8 × 3, float64 | 5,066.7 | 412.5 | 12.28× faster |
| all | 3 elements | 1,051.2 | 84.5 | 12.44× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,729.0 | 458.0 | 12.51× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,813.0 | 459.0 | 12.66× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,812.5 | 458.0 | 12.69× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,833.0 | 459.0 | 12.71× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,558.3 | 200.0 | 12.79× faster |
| unique: return counts | 8 elements | 4,464.6 | 345.8 | 12.91× faster |
| roll | 3 elements | 3,262.5 | 247.3 | 13.19× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,772.9 | 2,329.1 | 13.21× faster |
| linalg.det | 3 × 3 | 1,466.3 | 110.6 | 13.26× faster |
| determinant | 3 × 3 | 1,464.0 | 110.4 | 13.26× faster |
| Output reuse: std | 8 × 3, float64 | 5,325.0 | 400.0 | 13.31× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,618.7 | 570.8 | 13.35× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,145.5 | 458.0 | 13.42× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,167.0 | 459.0 | 13.44× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,167.0 | 458.5 | 13.45× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 31,316.6 | 2,300.0 | 13.62× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,250.0 | 458.0 | 13.65× faster |
| argwhere | 3 elements | 1,261.1 | 91.0 | 13.86× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,866.7 | 133.4 | 13.99× faster |
| tile | 3 elements | 1,610.2 | 114.2 | 14.10× faster |
| normalize | 3 elements | 1,075.0 | 76.2 | 14.11× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,292.0 | 375.0 | 14.11× faster |
| linspace | 3 elements | 2,274.3 | 160.4 | 14.18× faster |
| Arguments: unique equal nan | 8 elements | 4,379.2 | 308.3 | 14.20× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,958.0 | 208.0 | 14.22× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,333.0 | 375.0 | 14.22× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,727.0 | 2,329.2 | 14.48× faster |
| 3D vector normalization | pre-existing rows | 1,127.4 | 76.8 | 14.68× faster |
| 2D vector normalization | pre-existing rows | 1,115.6 | 75.2 | 14.84× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 4,958.0 | 333.0 | 14.89× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,795.8 | 456.3 | 14.89× faster |
| unique with inverse indices | 8 elements, int64, reversed | 4,979.0 | 333.0 | 14.95× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,197.9 | 345.8 | 15.03× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,667.0 | 375.0 | 15.11× faster |
| Arguments: unique options | 8 elements | 7,677.1 | 502.1 | 15.29× faster |
| Arguments: var correction | 8 × 3, float64 | 5,131.3 | 329.2 | 15.59× faster |
| Output reuse: ptp | 512 × 3, float64 | 12,762.5 | 812.5 | 15.71× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,941.7 | 441.6 | 15.72× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,322.9 | 1,712.5 | 15.95× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,350.1 | 1,712.5 | 15.97× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,333.4 | 145.9 | 15.99× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,354.0 | 334.0 | 16.03× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,838.5 | 1,704.0 | 16.34× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,458.0 | 333.5 | 16.37× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,031.3 | 304.1 | 16.54× faster |
| nanmax | 3 elements, finite/NaN | 1,510.2 | 91.0 | 16.60× faster |
| nanmin | 3 elements, finite/NaN | 1,505.4 | 90.4 | 16.65× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,562.0 | 333.0 | 16.70× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,268.7 | 1,683.4 | 16.79× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,493.8 | 1,683.3 | 16.93× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,666.5 | 334.0 | 16.97× faster |
| random.seed | seed value | 1,512.3 | 88.1 | 17.17× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,516.7 | 320.9 | 17.19× faster |
| Arguments: std correction | 8 × 3, float64 | 5,450.0 | 304.2 | 17.92× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,389.6 | 300.0 | 17.97× faster |
| sum method: out | 512 × 4 × 3, float64 | 26,108.3 | 1,445.8 | 18.06× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,266.7 | 1,445.8 | 18.17× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,791.0 | 208.0 | 18.23× faster |
| Array protocol: contains | 3 int64 elements | 954.8 | 51.4 | 18.58× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,416.7 | 708.3 | 18.94× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,918.8 | 1,420.9 | 18.94× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,781.3 | 1,412.5 | 18.96× faster |
| unique | 3 elements | 3,875.0 | 183.0 | 21.17× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 51,797.9 | 2,298.0 | 22.54× faster |
| unique | 1,024 elements | 13,592.9 | 532.2 | 25.54× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 15,893.7 | 595.8 | 26.68× faster |
| sort | 1,024 elements, non-monotonic, repeated | 37,282.5 | 1,292.5 | 28.85× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 18,014.6 | 608.3 | 29.61× faster |
| unique: axis=0, return index | 8 × 2 | 13,100.0 | 437.5 | 29.94× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 171,445.9 | 5,445.8 | 31.48× faster |
| unique: axis=0, return counts | 512 × 2 | 125,591.7 | 3,950.0 | 31.80× faster |
| unique: axis=0, return counts | 8 × 2 | 14,725.0 | 445.8 | 33.03× faster |
| isclose | 3 elements | 7,390.8 | 215.2 | 34.34× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 140,922.9 | 4,020.8 | 35.05× faster |
| std | 3 elements | 4,679.4 | 124.2 | 37.68× faster |
| unique: axis=0, return index | 512 × 2 | 133,399.9 | 3,414.5 | 39.07× faster |
| var | 3 elements | 4,439.6 | 95.0 | 46.73× faster |
| allclose | 3 elements | 8,321.9 | 123.3 | 67.49× faster |
| cross | 3 elements | 9,480.2 | 80.6 | 117.62× faster |
| 3D vector cross product | pre-existing rows | 9,546.6 | 81.1 | 117.71× faster |
| Array protocol: repr | 3 int64 elements | 10,041.0 | 81.8 | 122.75× faster |
| coplanar | 4 points | 11,667.1 | 49.8 | 234.28× faster |
| coplanar | 1,024 points | 699,437.1 | 1,082.1 | 646.37× faster |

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
