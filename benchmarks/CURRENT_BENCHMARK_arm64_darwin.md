# nvarray full benchmark (arm64, darwin)

**2026-12-16 08:05 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1990/1997**
Median nvarray vs NumPy: **3.34× faster** · Average nvarray vs NumPy: **5.01× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| exp **NumPy wins** | 1,024 elements | 2,750.6 | 2,801.7 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 58.5 | 59.0 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 58.8 | 59.2 | 1.01× slower |
| Output reuse: exp **NumPy wins** | 512 × 3, float64 | 3,968.8 | 3,983.4 | 1.00× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 38.0 | 38.1 | 1.00× slower |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 500.0 | same speed |
| Array protocol: len | 3 int64 elements | 38.0 | 38.0 | same speed |
| Output reuse: exp | 8 × 3, float64 | 304.2 | 304.1 | 1.00× faster |
| asarray | 3 elements | 58.8 | 58.5 | 1.01× faster |
| asarray | 1,024 elements | 59.0 | 58.5 | 1.01× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 10,020.9 | 9,920.9 | 1.01× faster |
| Output reuse: power | 512 × 3, float64 | 12,108.3 | 11,837.5 | 1.02× faster |
| Array method: reshape | 1,024 elements | 141.7 | 137.1 | 1.03× faster |
| Array method: tobytes | 1,024 elements | 218.8 | 205.1 | 1.07× faster |
| Array protocol: reversed | 3 int64 elements | 205.8 | 191.8 | 1.07× faster |
| Array method: tolist | 3 elements | 110.3 | 100.7 | 1.10× faster |
| Array method: tobytes | 3 elements | 83.6 | 76.0 | 1.10× faster |
| Array method: tolist | 1,024 elements | 12,016.7 | 10,872.1 | 1.11× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 52,239.6 | 46,256.7 | 1.13× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 66,503.8 | 58,381.7 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 58,230.0 | 50,962.9 | 1.14× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 44,328.3 | 38,021.0 | 1.17× faster |
| Array method: transpose | 1,024 elements | 153.1 | 130.6 | 1.17× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,262.4 | 1,076.5 | 1.17× faster |
| Arguments: array copy | 8 × 3, float64 | 108.3 | 91.7 | 1.18× faster |
| Arguments: array copy | 512 × 3, float64 | 108.3 | 91.7 | 1.18× faster |
| Arguments: asarray copy | 512 × 3, float64 | 108.3 | 91.6 | 1.18× faster |
| Array method: transpose | 3 elements | 154.0 | 129.6 | 1.19× faster |
| Array method: reshape | 3 elements | 141.5 | 115.8 | 1.22× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,295.8 | 5,135.4 | 1.23× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 412.5 | 335.5 | 1.23× faster |
| Arguments: asarray copy | 8 × 3, float64 | 108.3 | 87.5 | 1.24× faster |
| Array method: tolist.rows | 3 × 3 float64 | 170.2 | 136.7 | 1.25× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 917.0 | 729.5 | 1.26× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,758.3 | 5,275.0 | 1.28× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,673.0 | 8,316.7 | 1.28× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 133.3 | 102.5 | 1.30× faster |
| arcsinh | 1,024 elements | 7,263.1 | 5,576.7 | 1.30× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 22,104.5 | 16,917.0 | 1.31× faster |
| Output reuse: sqrt | 512 × 3, float64 | 758.4 | 577.1 | 1.31× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,333.0 | 16,792.0 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 116.6 | 87.5 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 116.7 | 87.5 | 1.33× faster |
| zeros | 1,024 elements | 236.5 | 175.5 | 1.35× faster |
| Array method: ravel | 3 elements | 96.6 | 71.5 | 1.35× faster |
| Array method: ravel | 1,024 elements | 96.6 | 71.5 | 1.35× faster |
| float64 | scalar 1,024 | 86.3 | 62.9 | 1.37× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,616.7 | 11,356.2 | 1.38× faster |
| float64 | scalar 3 | 86.5 | 62.9 | 1.38× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,488.1 | 1,079.5 | 1.38× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,602.0 | 11,287.5 | 1.38× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,835.5 | 11,383.3 | 1.39× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 7,416.0 | 5,291.0 | 1.40× faster |
| Output reuse: log | 8 × 3, float64 | 316.7 | 216.7 | 1.46× faster |
| Output reuse: log2 | 8 × 3, float64 | 316.7 | 216.6 | 1.46× faster |
| Array protocol: unpickle | 1,024 int64 elements | 1,983.3 | 1,356.4 | 1.46× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 459.0 | 312.5 | 1.47× faster |
| nvarray | 1,024 elements | 238.8 | 161.6 | 1.48× faster |
| Output reuse: log10 | 8 × 3, float64 | 320.9 | 216.7 | 1.48× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 7,667.0 | 5,167.0 | 1.48× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.0 | 333.5 | 1.50× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 750.0 | 500.0 | 1.50× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 333.0 | 1.50× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 7,541.0 | 5,000.0 | 1.51× faster |
| Output reuse: arctan | 8 × 3, float64 | 333.3 | 220.8 | 1.51× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,729.5 | 1,145.5 | 1.51× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,145.5 | 750.0 | 1.53× faster |
| sqrt | 1,024 elements | 608.4 | 393.5 | 1.55× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,356.3 | 870.9 | 1.56× faster |
| iterable | 3 elements | 91.9 | 59.0 | 1.56× faster |
| Output reuse: arccos | 8 × 3, float64 | 337.5 | 216.6 | 1.56× faster |
| Output reuse: sinh | 8 × 3, float64 | 325.0 | 208.4 | 1.56× faster |
| Output reuse: sin | 8 × 3, float64 | 312.5 | 200.0 | 1.56× faster |
| Output reuse: cos | 8 × 3, float64 | 312.5 | 200.0 | 1.56× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,042.0 | 666.0 | 1.56× faster |
| Output reuse: log1p | 8 × 3, float64 | 345.8 | 220.9 | 1.57× faster |
| iterable | 1,024 elements | 93.1 | 59.4 | 1.57× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 459.0 | 292.0 | 1.57× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 7,750.0 | 4,916.5 | 1.58× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,604.5 | 6,083.0 | 1.58× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,750.0 | 1,104.5 | 1.58× faster |
| Output reuse: expm1 | 8 × 3, float64 | 325.0 | 204.2 | 1.59× faster |
| Output reuse: log | 512 × 3, float64 | 4,708.4 | 2,937.5 | 1.60× faster |
| Output reuse: cos | 512 × 3, float64 | 3,775.0 | 2,354.2 | 1.60× faster |
| empty | 1,024 elements | 143.4 | 89.3 | 1.61× faster |
| Output reuse: tan | 8 × 3, float64 | 322.9 | 200.0 | 1.61× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 541.0 | 334.0 | 1.62× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 541.0 | 334.0 | 1.62× faster |
| log | 1,024 elements | 3,249.8 | 2,000.4 | 1.62× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,191.7 | 733.3 | 1.63× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 542.0 | 333.5 | 1.63× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,416.0 | 5,791.0 | 1.63× faster |
| maximum | 1,024 elements | 505.2 | 310.0 | 1.63× faster |
| sqrt out | 512 elements | 425.0 | 258.4 | 1.64× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 584.0 | 354.5 | 1.65× faster |
| zeros | 3 elements | 122.4 | 74.2 | 1.65× faster |
| array | 3 elements | 220.9 | 133.8 | 1.65× faster |
| Output reuse: square | 512 × 3, float64 | 441.6 | 266.7 | 1.66× faster |
| minimum | 1,024 elements | 504.9 | 304.6 | 1.66× faster |
| empty | 3 elements | 116.5 | 70.0 | 1.66× faster |
| Output reuse: arcsin | 8 × 3, float64 | 343.7 | 206.3 | 1.67× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 625.0 | 375.0 | 1.67× faster |
| nvarray | 3 elements | 122.5 | 73.5 | 1.67× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,754.1 | 2,845.9 | 1.67× faster |
| Array protocol: unpickle | 3 int64 elements | 1,897.9 | 1,128.5 | 1.68× faster |
| Output reuse: invert | 512 × 3, int64 | 429.2 | 254.2 | 1.69× faster |
| Output reuse: sin | 512 × 3, float64 | 3,772.9 | 2,229.2 | 1.69× faster |
| Output reuse: abs | 512 × 3, float64 | 445.8 | 262.5 | 1.70× faster |
| Output reuse: negative | 512 × 3, float64 | 445.8 | 262.5 | 1.70× faster |
| log2 | 1,024 elements | 3,302.7 | 1,936.5 | 1.71× faster |
| frombuffer.writable | 1,024 elements | 140.8 | 81.7 | 1.72× faster |
| frombuffer.writable | 3 elements | 140.8 | 81.3 | 1.73× faster |
| Output reuse: rint | 512 × 3, float64 | 433.4 | 250.0 | 1.73× faster |
| Output reuse: trunc | 512 × 3, float64 | 441.6 | 254.1 | 1.74× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,125.0 | 5,250.0 | 1.74× faster |
| Array method: copy | 1,024 elements | 348.4 | 199.7 | 1.74× faster |
| ndim | 1,024 elements | 122.9 | 70.4 | 1.75× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,584.0 | 2,625.0 | 1.75× faster |
| Array method: flatten | 1,024 elements | 353.0 | 202.0 | 1.75× faster |
| trunc | 3 elements | 236.0 | 135.0 | 1.75× faster |
| Output reuse: signbit | 512 × 3, float64 | 373.0 | 212.5 | 1.76× faster |
| Output reuse: degrees | 8 × 3, float64 | 270.8 | 154.1 | 1.76× faster |
| ndim | 3 elements | 123.3 | 70.0 | 1.76× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,625.0 | 2,625.0 | 1.76× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,025.8 | 1,714.3 | 1.77× faster |
| Output reuse: log10 | 512 × 3, float64 | 5,200.0 | 2,939.6 | 1.77× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 10,125.0 | 5,667.0 | 1.79× faster |
| log10 | 1,024 elements | 3,575.0 | 2,000.6 | 1.79× faster |
| cos | 1,024 elements | 2,857.9 | 1,590.2 | 1.80× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 10,375.0 | 5,770.5 | 1.80× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| isinf | 1,024 elements | 386.5 | 214.4 | 1.80× faster |
| isnan | 1,024 elements | 385.0 | 213.1 | 1.81× faster |
| Arguments: argsort descending | 512 × 3, float64 | 10,125.0 | 5,595.9 | 1.81× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 604.5 | 334.0 | 1.81× faster |
| Arguments: empty like shape | 8 × 3, float64 | 279.1 | 154.2 | 1.81× faster |
| Output reuse: floor | 512 × 3, float64 | 439.6 | 241.7 | 1.82× faster |
| Output reuse: radians | 8 × 3, float64 | 272.9 | 150.0 | 1.82× faster |
| concatenate | 1,024 elements | 691.0 | 379.8 | 1.82× faster |
| Output reuse: power | 8 × 3, float64 | 591.6 | 325.0 | 1.82× faster |
| Output reuse: divide | 512 × 3, float64 | 679.2 | 373.0 | 1.82× faster |
| add | 1,024 elements | 467.8 | 256.8 | 1.82× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,375.0 | 5,145.5 | 1.82× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 9,416.0 | 5,167.0 | 1.82× faster |
| Array method: flatten | 3 elements | 175.2 | 96.0 | 1.82× faster |
| Output reuse: ceil | 512 × 3, float64 | 441.7 | 241.7 | 1.83× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,208.0 | 1,208.0 | 1.83× faster |
| isfinite | 1,024 elements | 376.7 | 206.0 | 1.83× faster |
| Array method: copy | 3 elements | 168.8 | 91.9 | 1.84× faster |
| logical not | 1,024 elements | 638.7 | 347.1 | 1.84× faster |
| sin | 1,024 elements | 2,782.8 | 1,509.6 | 1.84× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 770.5 | 417.0 | 1.85× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 10,334.0 | 5,584.0 | 1.85× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 541.0 | 292.0 | 1.85× faster |
| fmin | 1,024 elements | 507.1 | 273.1 | 1.86× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,167.0 | 1,167.0 | 1.86× faster |
| mod | 3 elements | 267.9 | 144.0 | 1.86× faster |
| remainder | 3 elements | 268.0 | 143.9 | 1.86× faster |
| fmax | 1,024 elements | 509.2 | 273.1 | 1.86× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 854.5 | 458.0 | 1.87× faster |
| subtract | 1,024 elements | 465.6 | 249.5 | 1.87× faster |
| Arguments: bincount weights | 8 elements | 350.0 | 187.5 | 1.87× faster |
| multiply | 1,024 elements | 467.1 | 250.0 | 1.87× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,520.5 | 2,416.0 | 1.87× faster |
| integer subtract | 1,024 elements, int64 | 461.1 | 246.2 | 1.87× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 625.0 | 333.5 | 1.87× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 709.0 | 375.0 | 1.89× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 820.9 | 433.4 | 1.89× faster |
| Output reuse: fmin | 512 × 3, float64 | 820.8 | 433.3 | 1.89× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 612.5 | 322.9 | 1.90× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 12,417.0 | 6,541.0 | 1.90× faster |
| Output reuse: fmax | 512 × 3, float64 | 820.8 | 431.3 | 1.90× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 820.8 | 429.2 | 1.91× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,542.0 | 2,375.0 | 1.91× faster |
| trunc | 1,024 elements | 407.9 | 213.1 | 1.91× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 958.0 | 500.0 | 1.92× faster |
| rint | 1,024 elements | 399.0 | 207.5 | 1.92× faster |
| Output reuse: tan | 512 × 3, float64 | 4,529.2 | 2,354.2 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,167.0 | 1,125.0 | 1.93× faster |
| fromiter | 3 elements | 345.0 | 179.0 | 1.93× faster |
| Output reuse: sign | 512 × 3, float64 | 1,037.5 | 537.5 | 1.93× faster |
| fmin.different | 1,024 elements | 485.0 | 250.6 | 1.94× faster |
| sin out | 8 elements | 266.6 | 137.5 | 1.94× faster |
| right shift | 1,024 elements | 500.6 | 258.1 | 1.94× faster |
| sinh | 1,024 elements | 3,498.5 | 1,803.1 | 1.94× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 9,625.0 | 4,959.0 | 1.94× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 566.6 | 291.6 | 1.94× faster |
| integer operator.matmul | 1,024 elements, int64 | 844.0 | 432.1 | 1.95× faster |
| size | 3 elements | 145.0 | 74.2 | 1.95× faster |
| true divide | 1,024 elements | 495.2 | 253.3 | 1.95× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,716.7 | 2,408.3 | 1.96× faster |
| divide | 1,024 elements | 496.4 | 253.3 | 1.96× faster |
| arcsinh | 3 elements | 250.6 | 127.7 | 1.96× faster |
| expm1 | 1,024 elements | 3,234.2 | 1,645.6 | 1.97× faster |
| integer operator.subtract | 1,024 elements, int64 | 471.9 | 239.9 | 1.97× faster |
| size | 1,024 elements | 146.5 | 74.2 | 1.97× faster |
| bitwise and | 1,024 elements | 460.1 | 232.0 | 1.98× faster |
| integer multiply | 1,024 elements, int64 | 735.8 | 370.8 | 1.98× faster |
| bitwise xor | 1,024 elements | 460.3 | 231.8 | 1.99× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,834.0 | 5,959.0 | 1.99× faster |
| bitwise or | 1,024 elements | 461.2 | 232.1 | 1.99× faster |
| Arguments: fromiter count | 8 Python integers | 447.9 | 225.0 | 1.99× faster |
| operator.right shift | 1,024 elements | 510.0 | 255.9 | 1.99× faster |
| empty like | 3 elements | 178.1 | 89.2 | 2.00× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,729.5 | 6,375.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 917.0 | 459.0 | 2.00× faster |
| left shift | 1,024 elements | 474.5 | 237.5 | 2.00× faster |
| fabs | 3 elements | 234.8 | 117.5 | 2.00× faster |
| Arguments: empty like shape | 512 × 3, float64 | 308.3 | 154.2 | 2.00× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 1,750.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,250.0 | 1,125.0 | 2.00× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 750.0 | 375.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 375.0 | 187.5 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 750.0 | 375.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 250.0 | 125.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 250.0 | 125.0 | 2.00× faster |
| fmin | 3 elements | 266.3 | 133.1 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 833.0 | 416.0 | 2.00× faster |
| arccos | 1,024 elements | 4,199.4 | 2,096.1 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 583.0 | 291.0 | 2.00× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,245.9 | 3,112.5 | 2.01× faster |
| bincount | 3 elements | 237.3 | 118.1 | 2.01× faster |
| square | 1,024 elements | 405.4 | 201.5 | 2.01× faster |
| fmax | 3 elements | 268.3 | 133.1 | 2.02× faster |
| where(condition): 2d | 512 × 2 | 4,454.2 | 2,200.0 | 2.02× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 333.3 | 164.6 | 2.02× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 304.2 | 150.0 | 2.03× faster |
| Output reuse: concatenate | 8 × 3, float64 | 566.7 | 279.2 | 2.03× faster |
| Array method: min | 1,024 elements | 467.5 | 230.3 | 2.03× faster |
| copy | 1,024 elements | 442.7 | 217.9 | 2.03× faster |
| nanmin | 1,024 elements, finite/NaN | 1,614.8 | 792.1 | 2.04× faster |
| Output reuse: isinf | 512 × 3, float64 | 416.7 | 204.1 | 2.04× faster |
| Output reuse: isfinite | 512 × 3, float64 | 400.0 | 195.9 | 2.04× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 12,083.5 | 5,916.0 | 2.04× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 937.5 | 458.0 | 2.05× faster |
| operator.left shift | 1,024 elements | 484.3 | 236.2 | 2.05× faster |
| Output reuse: isnan | 512 × 3, float64 | 418.7 | 204.2 | 2.05× faster |
| nanmax | 1,024 elements, finite/NaN | 1,620.6 | 788.8 | 2.05× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 308.3 | 150.0 | 2.06× faster |
| integer operator.multiply | 1,024 elements, int64 | 751.8 | 364.2 | 2.06× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,334.0 | 6,458.0 | 2.06× faster |
| Output reuse: floor divide | 8 × 3, float64 | 525.0 | 254.2 | 2.07× faster |
| floor divide | 3 elements | 267.2 | 129.2 | 2.07× faster |
| arctan | 1,024 elements | 3,983.7 | 1,925.8 | 2.07× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,848.0 | 2,825.0 | 2.07× faster |
| arcsin | 3 elements | 240.0 | 115.8 | 2.07× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,541.5 | 1,708.5 | 2.07× faster |
| sqrt out | 8 elements | 241.7 | 116.6 | 2.07× faster |
| sin out | 512 elements | 1,770.8 | 854.2 | 2.07× faster |
| Output reuse: sinh | 512 × 3, float64 | 5,485.4 | 2,645.8 | 2.07× faster |
| radians | 3 elements | 228.7 | 110.2 | 2.08× faster |
| deg2rad | 3 elements | 228.6 | 110.0 | 2.08× faster |
| power | 1,024 elements | 7,692.0 | 3,700.0 | 2.08× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 545.8 | 262.5 | 2.08× faster |
| pow | 1,024 elements | 7,692.7 | 3,699.4 | 2.08× faster |
| integer less | 1,024 elements, int64 | 432.5 | 207.8 | 2.08× faster |
| integer less equal | 1,024 elements, int64 | 432.8 | 207.9 | 2.08× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,041.0 | 500.0 | 2.08× faster |
| integer negative | 1,024 elements, int64 | 417.1 | 200.3 | 2.08× faster |
| operator.xor | 1,024 elements | 473.6 | 227.4 | 2.08× faster |
| integer equal | 1,024 elements, int64 | 432.8 | 207.7 | 2.08× faster |
| divmod | 1,024 elements | 5,267.5 | 2,527.6 | 2.08× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 958.0 | 459.0 | 2.09× faster |
| signbit | 1,024 elements | 354.2 | 169.6 | 2.09× faster |
| reshape | 1,024 elements | 402.3 | 192.5 | 2.09× faster |
| negative | 1,024 elements | 423.9 | 202.7 | 2.09× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 958.0 | 458.0 | 2.09× faster |
| integer positive | 1,024 elements, int64 | 411.6 | 196.4 | 2.10× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 908.3 | 433.3 | 2.10× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 477.0 | 227.4 | 2.10× faster |
| integer greater | 1,024 elements, int64 | 436.3 | 207.8 | 2.10× faster |
| Array protocol: pickle | 3 int64 elements | 2,856.0 | 1,359.6 | 2.10× faster |
| arctan2 | 1,024 elements | 6,838.3 | 3,255.3 | 2.10× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 875.0 | 416.5 | 2.10× faster |
| integer greater equal | 1,024 elements, int64 | 437.1 | 207.9 | 2.10× faster |
| true divide | 3 elements | 249.5 | 118.6 | 2.10× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 833.0 | 395.5 | 2.11× faster |
| frombuffer | 3 elements | 159.8 | 75.8 | 2.11× faster |
| frombuffer | 1,024 elements | 159.4 | 75.6 | 2.11× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 792.0 | 375.0 | 2.11× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 478.9 | 226.7 | 2.11× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 226.8 | 107.3 | 2.11× faster |
| logical xor | 3 elements | 257.6 | 121.7 | 2.12× faster |
| divide | 3 elements | 250.4 | 118.1 | 2.12× faster |
| integer absolute | 1,024 elements, int64 | 420.9 | 198.3 | 2.12× faster |
| integer abs | 1,024 elements, int64 | 413.3 | 194.6 | 2.12× faster |
| Arguments: index range | 512 × 3, float64 | 16,843.7 | 7,922.9 | 2.13× faster |
| Output reuse: sum | 512 × 3, float64 | 4,204.2 | 1,975.0 | 2.13× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 709.0 | 333.0 | 2.13× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 709.0 | 333.0 | 2.13× faster |
| integer not equal | 1,024 elements, int64 | 443.6 | 208.3 | 2.13× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,792.0 | 2,250.0 | 2.13× faster |
| Output reuse: add | 512 × 3, float64 | 604.2 | 283.4 | 2.13× faster |
| Output reuse: subtract | 512 × 3, float64 | 604.2 | 283.3 | 2.13× faster |
| Output reuse: remainder | 8 × 3, float64 | 525.0 | 245.8 | 2.14× faster |
| ceil | 1,024 elements | 416.3 | 194.7 | 2.14× faster |
| integer add | 3 elements, int64 | 257.2 | 120.2 | 2.14× faster |
| Array method: astype | 3 elements | 213.2 | 99.6 | 2.14× faster |
| log1p | 3 elements | 241.5 | 112.7 | 2.14× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,750.0 | 2,209.0 | 2.15× faster |
| integer operator.equal | 1,024 elements, int64 | 446.6 | 207.6 | 2.15× faster |
| logical or | 3 elements | 260.0 | 120.6 | 2.16× faster |
| integer add | 1,024 elements, int64 | 462.1 | 214.1 | 2.16× faster |
| abs | 1,024 elements | 424.4 | 196.6 | 2.16× faster |
| integer operator.less | 1,024 elements, int64 | 448.6 | 207.7 | 2.16× faster |
| integer operator.less equal | 1,024 elements, int64 | 448.4 | 207.6 | 2.16× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 725.0 | 335.5 | 2.16× faster |
| arange | 1,024 elements | 437.4 | 202.1 | 2.16× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,792.0 | 4,520.5 | 2.17× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,583.5 | 6,270.5 | 2.17× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 812.5 | 375.0 | 2.17× faster |
| arctan | 3 elements | 240.6 | 111.0 | 2.17× faster |
| sinh | 3 elements | 239.8 | 110.6 | 2.17× faster |
| expm1 | 3 elements | 238.1 | 109.6 | 2.17× faster |
| integer operator.greater equal | 1,024 elements, int64 | 452.6 | 208.2 | 2.17× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,820.9 | 837.5 | 2.17× faster |
| integer minimum | 1,024 elements, int64 | 519.0 | 238.6 | 2.18× faster |
| Output reuse: negative | 8 × 3, float64 | 254.2 | 116.7 | 2.18× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,660.4 | 3,056.2 | 2.18× faster |
| absolute | 1,024 elements | 428.9 | 196.8 | 2.18× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 354.2 | 162.5 | 2.18× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,854.5 | 4,521.0 | 2.18× faster |
| integer maximum | 1,024 elements, int64 | 520.1 | 238.5 | 2.18× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,000.0 | 1,375.0 | 2.18× faster |
| Output reuse: multiply | 512 × 3, float64 | 600.0 | 275.0 | 2.18× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 729.5 | 334.0 | 2.18× faster |
| integer operator.greater | 1,024 elements, int64 | 455.2 | 208.2 | 2.19× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,917.0 | 1,334.0 | 2.19× faster |
| rint | 3 elements | 230.4 | 105.2 | 2.19× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 758.3 | 345.9 | 2.19× faster |
| Arguments: transpose axes | 8 × 3, float64 | 329.2 | 150.0 | 2.19× faster |
| Arguments: transpose axes | 512 × 3, float64 | 329.2 | 150.0 | 2.19× faster |
| integer subtract | 3 elements, int64 | 251.1 | 114.4 | 2.19× faster |
| copysign | 3 elements | 257.5 | 117.3 | 2.20× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 393.8 | 179.2 | 2.20× faster |
| log2 | 3 elements | 237.5 | 107.9 | 2.20× faster |
| bitwise not | 1,024 elements | 413.0 | 187.6 | 2.20× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,542.0 | 4,333.0 | 2.20× faster |
| Output reuse: vecdot | 8 × 3, float64 | 587.5 | 266.7 | 2.20× faster |
| integer operator.not equal | 1,024 elements, int64 | 458.4 | 208.0 | 2.20× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,104.1 | 954.2 | 2.21× faster |
| log1p | 1,024 elements | 4,585.2 | 2,076.2 | 2.21× faster |
| log | 3 elements | 238.3 | 107.9 | 2.21× faster |
| log10 | 3 elements | 238.3 | 107.9 | 2.21× faster |
| fmin.different | 3 elements | 242.5 | 109.8 | 2.21× faster |
| bitwise invert | 1,024 elements | 413.8 | 187.3 | 2.21× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,750.0 | 791.0 | 2.21× faster |
| where(condition): 2d | 8 × 2 | 433.3 | 195.8 | 2.21× faster |
| Output reuse: abs | 8 × 3, float64 | 258.3 | 116.7 | 2.21× faster |
| Output reuse: positive | 8 × 3, float64 | 258.4 | 116.7 | 2.21× faster |
| invert | 1,024 elements | 414.6 | 187.2 | 2.21× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,708.0 | 770.5 | 2.22× faster |
| Output reuse: square | 8 × 3, float64 | 254.1 | 114.6 | 2.22× faster |
| integer multiply | 3 elements, int64 | 256.5 | 115.5 | 2.22× faster |
| floor | 1,024 elements | 421.3 | 189.7 | 2.22× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 375.0 | 2.22× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 375.0 | 2.22× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 833.0 | 375.0 | 2.22× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 375.0 | 2.22× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 833.0 | 375.0 | 2.22× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 833.5 | 375.0 | 2.22× faster |
| exp | 3 elements | 236.3 | 106.3 | 2.22× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,541.5 | 4,292.0 | 2.22× faster |
| Array method: max | 1,024 elements | 468.5 | 210.7 | 2.22× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 834.0 | 375.0 | 2.22× faster |
| Output reuse: divmod | 8 × 3, float64 | 827.0 | 370.8 | 2.23× faster |
| operator.divmod | 3 elements | 615.5 | 275.7 | 2.23× faster |
| random.rand | 1,024 elements | 3,766.7 | 1,686.5 | 2.23× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,002.1 | 447.9 | 2.24× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 284.0 | 126.9 | 2.24× faster |
| concatenate | 3 elements | 393.3 | 175.6 | 2.24× faster |
| squeeze | 1 × 16 × 64 | 201.7 | 89.8 | 2.25× faster |
| tan | 1,024 elements | 3,576.5 | 1,590.4 | 2.25× faster |
| where(condition): 1d | 8 elements | 262.5 | 116.7 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 562.5 | 250.0 | 2.25× faster |
| Array method: all | 1,024 elements | 1,053.4 | 467.9 | 2.25× faster |
| Output reuse: logical not | 8 × 3, float64 | 258.3 | 114.6 | 2.25× faster |
| integer floor divide | 1,024 elements, int64 | 1,620.6 | 717.4 | 2.26× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,917.0 | 1,291.0 | 2.26× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 708.0 | 312.5 | 2.27× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,083.0 | 917.0 | 2.27× faster |
| logical and | 1,024 elements | 1,063.5 | 467.8 | 2.27× faster |
| integer operator.add | 1,024 elements, int64 | 477.0 | 209.8 | 2.27× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,083.0 | 916.0 | 2.27× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,042.0 | 458.0 | 2.28× faster |
| Output reuse: var | 512 × 3, float64 | 12,991.7 | 5,704.1 | 2.28× faster |
| integer power | 3 elements, int64 | 254.7 | 111.8 | 2.28× faster |
| rad2deg | 3 elements | 228.3 | 100.2 | 2.28× faster |
| degrees | 3 elements | 228.2 | 100.0 | 2.28× faster |
| empty like | 1,024 elements | 206.3 | 90.4 | 2.28× faster |
| operator.floordiv | 1,024 elements | 1,626.2 | 712.5 | 2.28× faster |
| integer operator.absolute | 1,024 elements, int64 | 428.9 | 187.9 | 2.28× faster |
| integer operator.negative | 1,024 elements, int64 | 424.8 | 186.0 | 2.28× faster |
| integer operator.positive | 1,024 elements, int64 | 421.6 | 184.2 | 2.29× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,958.0 | 1,291.0 | 2.29× faster |
| shape | 3 elements | 135.2 | 59.0 | 2.29× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 291.0 | 2.29× faster |
| shape | 1,024 elements | 134.8 | 58.8 | 2.29× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,209.0 | 1,833.0 | 2.30× faster |
| integer pow | 3 elements, int64 | 255.3 | 110.8 | 2.30× faster |
| operator.divmod | 1,024 elements | 2,254.1 | 977.9 | 2.31× faster |
| Arguments: reshape copy | 512 × 3, float64 | 933.3 | 404.2 | 2.31× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 770.5 | 333.0 | 2.31× faster |
| atleast 1d | 1,024 elements | 162.7 | 70.2 | 2.32× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,250.0 | 537.5 | 2.33× faster |
| Output reuse: sqrt | 8 × 3, float64 | 252.0 | 108.3 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 291.0 | 125.0 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 291.0 | 125.0 | 2.33× faster |
| atleast 1d | 3 elements | 162.7 | 69.8 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 375.0 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 375.0 | 2.33× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 875.0 | 375.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 875.0 | 375.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 875.0 | 375.0 | 2.33× faster |
| Output reuse: sign | 8 × 3, float64 | 262.5 | 112.5 | 2.33× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,333.5 | 1,000.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 583.5 | 250.0 | 2.33× faster |
| integer divmod | 1,024 elements, int64 | 2,244.0 | 961.2 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 292.0 | 125.0 | 2.34× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 292.0 | 125.0 | 2.34× faster |
| integer divmod | 3 elements, int64 | 600.9 | 256.7 | 2.34× faster |
| Output reuse: ceil | 8 × 3, float64 | 254.2 | 108.3 | 2.35× faster |
| arctan2 | 3 elements | 265.5 | 113.1 | 2.35× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,208.5 | 1,792.0 | 2.35× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.5 | 354.5 | 2.35× faster |
| vstack | 1,024 elements | 1,481.5 | 630.0 | 2.35× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,158.3 | 5,593.8 | 2.35× faster |
| integer operator.invert | 1,024 elements, int64 | 424.3 | 180.2 | 2.35× faster |
| Arguments: var correction | 512 × 3, float64 | 13,150.0 | 5,572.9 | 2.36× faster |
| Output reuse: std | 512 × 3, float64 | 13,489.6 | 5,702.1 | 2.37× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 791.0 | 334.0 | 2.37× faster |
| integer divide | 1,024 elements, int64 | 1,624.2 | 684.9 | 2.37× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 791.0 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 791.0 | 333.0 | 2.38× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,039.5 | 5,485.4 | 2.38× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,083.5 | 875.0 | 2.38× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,583.5 | 1,084.0 | 2.38× faster |
| interp.periodic | 1,024 elements | 21,981.2 | 9,209.0 | 2.39× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 895.5 | 375.0 | 2.39× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 895.5 | 375.0 | 2.39× faster |
| copy | 3 elements | 279.6 | 116.9 | 2.39× faster |
| integer true divide | 1,024 elements, int64 | 1,641.5 | 685.3 | 2.40× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 104.2 | 2.40× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 312.5 | 2.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 312.5 | 2.40× faster |
| Output reuse: invert | 8 × 3, int64 | 250.0 | 104.1 | 2.40× faster |
| integer maximum | 3 elements, int64 | 255.3 | 106.2 | 2.40× faster |
| right shift | 3 elements | 253.1 | 105.1 | 2.41× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,125.0 | 3,770.5 | 2.42× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,391.7 | 575.0 | 2.42× faster |
| integer operator.add | 3 elements, int64 | 271.8 | 112.1 | 2.42× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 708.0 | 292.0 | 2.42× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,750.0 | 1,958.0 | 2.43× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,041.7 | 429.2 | 2.43× faster |
| reshape | 3 elements | 414.6 | 170.8 | 2.43× faster |
| left shift | 3 elements | 255.4 | 105.2 | 2.43× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,104.5 | 3,750.0 | 2.43× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,229.1 | 916.6 | 2.43× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 291.0 | 2.43× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,642.7 | 674.9 | 2.43× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 708.5 | 291.0 | 2.43× faster |
| Output reuse: trunc | 8 × 3, float64 | 254.2 | 104.2 | 2.44× faster |
| Output reuse: floor | 8 × 3, float64 | 254.2 | 104.2 | 2.44× faster |
| Output reuse: isnan | 8 × 3, float64 | 254.2 | 104.2 | 2.44× faster |
| Arguments: tobytes order | 8 × 3, float64 | 264.6 | 108.3 | 2.44× faster |
| normalize | 1,024 elements | 1,475.3 | 603.7 | 2.44× faster |
| Arguments: std correction | 512 × 3, float64 | 13,591.7 | 5,552.1 | 2.45× faster |
| maximum | 3 elements | 260.3 | 106.1 | 2.45× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,792.0 | 3,583.5 | 2.45× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,708.0 | 1,917.0 | 2.46× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,658.4 | 5,560.4 | 2.46× faster |
| integer minimum | 3 elements, int64 | 255.9 | 104.1 | 2.46× faster |
| copysign | 1,024 elements | 703.8 | 286.2 | 2.46× faster |
| signbit | 3 elements | 226.7 | 92.1 | 2.46× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,541.0 | 1,437.5 | 2.46× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,833.0 | 3,583.5 | 2.46× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,516.7 | 5,483.3 | 2.47× faster |
| square | 3 elements | 236.2 | 95.6 | 2.47× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,750.0 | 708.0 | 2.47× faster |
| Arguments: interp period | 512 elements | 9,366.7 | 3,783.4 | 2.48× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,062.5 | 833.0 | 2.48× faster |
| transpose | 16 × 64 | 239.0 | 96.5 | 2.48× faster |
| Output reuse: isinf | 8 × 3, float64 | 258.3 | 104.2 | 2.48× faster |
| Output reuse: isfinite | 8 × 3, float64 | 258.3 | 104.2 | 2.48× faster |
| transpose | 1 × 3 | 239.6 | 96.3 | 2.49× faster |
| isinf | 3 elements | 234.4 | 94.2 | 2.49× faster |
| 2D vector component-wise division | pre-existing rows | 264.4 | 106.2 | 2.49× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 416.0 | 167.0 | 2.49× faster |
| isnan | 3 elements | 233.5 | 93.7 | 2.49× faster |
| minimum | 3 elements | 260.2 | 104.3 | 2.49× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,041.0 | 417.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 417.0 | 167.0 | 2.50× faster |
| 3D vector component-wise division | pre-existing rows | 266.3 | 106.6 | 2.50× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 729.5 | 292.0 | 2.50× faster |
| integer floor divide | 3 elements, int64 | 255.6 | 102.3 | 2.50× faster |
| column stack | 1,024 elements | 1,859.0 | 744.0 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,541.5 | 1,417.0 | 2.50× faster |
| round.decimals | 1,024 elements | 1,955.0 | 782.1 | 2.50× faster |
| Output reuse: signbit | 8 × 3, float64 | 250.0 | 100.0 | 2.50× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,083.0 | 833.0 | 2.50× faster |
| hypot | 3 elements | 257.6 | 103.0 | 2.50× faster |
| arccos | 3 elements | 234.6 | 93.8 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 333.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 333.0 | 2.50× faster |
| integer operator.subtract | 3 elements, int64 | 267.8 | 106.9 | 2.51× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 729.5 | 291.0 | 2.51× faster |
| around.decimals | 1,024 elements | 1,960.8 | 781.7 | 2.51× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 417.0 | 166.0 | 2.51× faster |
| integer mod | 3 elements, int64 | 254.2 | 101.1 | 2.51× faster |
| integer operator.multiply | 3 elements, int64 | 271.3 | 107.9 | 2.51× faster |
| integer negative | 3 elements, int64 | 224.1 | 89.1 | 2.52× faster |
| cos | 3 elements | 231.9 | 92.2 | 2.52× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 13,208.0 | 5,250.0 | 2.52× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 5,979.5 | 2,375.0 | 2.52× faster |
| unravel index | 3 elements | 467.3 | 185.6 | 2.52× faster |
| logical and | 3 elements | 259.6 | 103.1 | 2.52× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,417.0 | 958.0 | 2.52× faster |
| count nonzero | 3 elements | 165.6 | 65.6 | 2.52× faster |
| integer remainder | 3 elements, int64 | 255.8 | 101.3 | 2.53× faster |
| unique: return counts | 512 elements | 7,502.0 | 2,968.8 | 2.53× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,167.0 | 1,250.0 | 2.53× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 312.5 | 2.53× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,417.0 | 4,500.0 | 2.54× faster |
| tan | 3 elements | 235.0 | 92.6 | 2.54× faster |
| sin | 3 elements | 234.3 | 92.3 | 2.54× faster |
| integer operator.power | 3 elements, int64 | 264.8 | 104.3 | 2.54× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 583.0 | 229.5 | 2.54× faster |
| bitwise invert | 3 elements | 228.0 | 89.6 | 2.54× faster |
| where(condition): 1d | 512 elements | 1,087.5 | 425.0 | 2.56× faster |
| Output reuse: clip | 512 × 3, float64 | 2,239.6 | 875.0 | 2.56× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,083.0 | 812.5 | 2.56× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,470.8 | 573.0 | 2.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 875.0 | 2.57× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,250.0 | 875.0 | 2.57× faster |
| integer positive | 3 elements, int64 | 229.8 | 89.3 | 2.57× faster |
| Output reuse: left shift | 512 × 3, int64 | 654.2 | 254.1 | 2.57× faster |
| bitwise xor | 3 elements | 254.2 | 98.7 | 2.58× faster |
| atleast 2d | 1,024 elements | 310.2 | 120.4 | 2.58× faster |
| squared distance | 1,024 elements | 991.6 | 384.2 | 2.58× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,542.0 | 4,083.0 | 2.58× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 645.5 | 250.0 | 2.58× faster |
| sign | 3 elements | 235.5 | 91.2 | 2.58× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 917.0 | 354.5 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 541.5 | 209.0 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 542.0 | 209.0 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 542.0 | 209.0 | 2.59× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,645.5 | 1,791.0 | 2.59× faster |
| nonzero | 3 elements | 336.7 | 129.8 | 2.59× faster |
| bitwise and | 3 elements | 256.3 | 98.8 | 2.59× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,270.5 | 875.0 | 2.59× faster |
| Output reuse: right shift | 512 × 3, int64 | 654.2 | 252.1 | 2.60× faster |
| bitwise not | 3 elements | 230.7 | 88.9 | 2.60× faster |
| atleast 2d | 3 elements | 312.7 | 120.4 | 2.60× faster |
| positive | 3 elements | 231.9 | 89.2 | 2.60× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 650.0 | 250.0 | 2.60× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 650.0 | 250.0 | 2.60× faster |
| bitwise or | 3 elements | 256.6 | 98.6 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 542.0 | 208.0 | 2.61× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,541.5 | 4,417.0 | 2.61× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 654.1 | 250.0 | 2.62× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 270.5 | 2.62× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 270.5 | 2.62× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 270.5 | 2.62× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,291.0 | 875.0 | 2.62× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,583.0 | 1,750.0 | 2.62× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,292.0 | 875.0 | 2.62× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,292.0 | 875.0 | 2.62× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 334.0 | 2.62× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 334.0 | 2.62× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 334.0 | 2.62× faster |
| Output reuse: fabs | 8 × 3, float64 | 273.0 | 104.2 | 2.62× faster |
| integer abs | 3 elements, int64 | 230.4 | 87.9 | 2.62× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 404.2 | 154.2 | 2.62× faster |
| linalg.norm | 1,024 elements | 812.9 | 310.1 | 2.62× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,750.0 | 667.0 | 2.62× faster |
| invert | 3 elements | 230.4 | 87.8 | 2.62× faster |
| operator.right shift | 3 elements | 267.0 | 101.7 | 2.63× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,458.5 | 5,125.0 | 2.63× faster |
| isfinite | 3 elements | 239.0 | 91.0 | 2.63× faster |
| result type | 1,024 elements | 134.5 | 51.2 | 2.63× faster |
| sign | 1,024 elements | 989.2 | 376.0 | 2.63× faster |
| result type | 3 elements | 134.5 | 51.1 | 2.63× faster |
| Arguments: reshape copy | 8 × 3, float64 | 691.7 | 262.5 | 2.64× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,417.0 | 917.0 | 2.64× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,416.5 | 916.0 | 2.64× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 770.5 | 292.0 | 2.64× faster |
| integer absolute | 3 elements, int64 | 232.4 | 88.0 | 2.64× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 595.8 | 225.0 | 2.65× faster |
| operator.left shift | 3 elements | 268.1 | 101.2 | 2.65× faster |
| isscalar | 1,024 elements | 470.0 | 177.3 | 2.65× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,604.5 | 4,000.0 | 2.65× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,208.0 | 1,209.0 | 2.65× faster |
| unravel index | 1,024 elements | 1,876.7 | 705.8 | 2.66× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,208.5 | 3,834.0 | 2.66× faster |
| diag | 32 elements | 882.7 | 331.5 | 2.66× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 666.0 | 250.0 | 2.66× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 250.0 | 2.66× faster |
| Output reuse: mean | 512 × 3, float64 | 5,262.5 | 1,975.0 | 2.66× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 366.7 | 137.5 | 2.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 667.0 | 250.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| in-place power | 1,024 elements | 667.0 | 250.0 | 2.67× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,792.0 | 4,417.0 | 2.67× faster |
| arcsin | 1,024 elements | 4,520.4 | 1,692.5 | 2.67× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,583.0 | 4,333.5 | 2.67× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,583.0 | 4,333.0 | 2.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,229.5 | 1,208.0 | 2.67× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,250.0 | 3,834.0 | 2.67× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,146.0 | 3,416.5 | 2.68× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,833.0 | 4,417.0 | 2.68× faster |
| searchsorted | 1,024 elements | 8,127.3 | 3,033.5 | 2.68× faster |
| Output reuse: fmax | 8 × 3, float64 | 404.1 | 150.0 | 2.69× faster |
| isscalar | 3 elements | 471.2 | 174.6 | 2.70× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,125.0 | 3,375.0 | 2.70× faster |
| Arguments: astype dtype | 8 × 3, float64 | 248.0 | 91.7 | 2.70× faster |
| integer pow | 1,024 elements, int64 | 1,828.4 | 675.4 | 2.71× faster |
| Output reuse: fmin | 8 × 3, float64 | 406.3 | 150.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 791.5 | 292.0 | 2.71× faster |
| flip | 3 elements | 269.0 | 99.2 | 2.71× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 792.0 | 292.0 | 2.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| integer less | 3 elements, int64 | 257.7 | 94.9 | 2.72× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 291.0 | 2.72× faster |
| integer equal | 3 elements, int64 | 257.3 | 94.6 | 2.72× faster |
| integer not equal | 3 elements, int64 | 257.4 | 94.6 | 2.72× faster |
| integer power | 1,024 elements, int64 | 1,828.2 | 671.9 | 2.72× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 291.0 | 2.72× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 291.0 | 2.72× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,729.5 | 5,042.0 | 2.72× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,754.2 | 2,479.2 | 2.72× faster |
| operator.floordiv | 3 elements | 267.3 | 98.1 | 2.72× faster |
| Output reuse: maximum | 512 × 3, float64 | 970.9 | 356.3 | 2.72× faster |
| integer greater equal | 3 elements, int64 | 259.1 | 94.9 | 2.73× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 404.2 | 148.0 | 2.73× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,771.0 | 5,042.0 | 2.73× faster |
| integer less equal | 3 elements, int64 | 258.7 | 94.7 | 2.73× faster |
| flip | 1,024 elements | 268.1 | 98.1 | 2.73× faster |
| power | 3 elements | 272.0 | 99.5 | 2.73× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,854.5 | 4,334.0 | 2.74× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,167.0 | 792.0 | 2.74× faster |
| pow | 3 elements | 272.3 | 99.5 | 2.74× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,791.5 | 3,209.0 | 2.74× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,625.0 | 958.0 | 2.74× faster |
| integer greater | 3 elements, int64 | 258.8 | 94.4 | 2.74× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,896.0 | 4,333.5 | 2.75× faster |
| less | 3 elements | 262.3 | 95.5 | 2.75× faster |
| Array method: sum | 1,024 elements | 574.0 | 208.9 | 2.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 459.0 | 167.0 | 2.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,209.0 | 1,167.0 | 2.75× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 687.5 | 250.0 | 2.75× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 687.5 | 250.0 | 2.75× faster |
| integer remainder | 1,024 elements, int64 | 1,850.3 | 672.3 | 2.75× faster |
| integer mod | 1,024 elements, int64 | 1,850.3 | 672.0 | 2.75× faster |
| Output reuse: minimum | 512 × 3, float64 | 975.0 | 354.1 | 2.75× faster |
| integer operator.power | 1,024 elements, int64 | 1,837.4 | 667.3 | 2.75× faster |
| equal | 3 elements | 262.4 | 95.2 | 2.76× faster |
| integer operator.remainder | 3 elements, int64 | 265.0 | 96.1 | 2.76× faster |
| greater equal | 3 elements | 262.8 | 95.3 | 2.76× faster |
| less equal | 3 elements | 262.5 | 95.0 | 2.76× faster |
| sqrt | 3 elements | 226.1 | 81.8 | 2.76× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 542.0 | 2.77× faster |
| negative | 3 elements | 233.1 | 84.1 | 2.77× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 270.5 | 2.77× faster |
| not equal | 3 elements | 264.2 | 95.2 | 2.78× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,791.5 | 3,167.0 | 2.78× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,083.0 | 750.0 | 2.78× faster |
| greater | 3 elements | 263.5 | 94.7 | 2.78× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,716.7 | 616.7 | 2.78× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,667.0 | 958.0 | 2.78× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,458.0 | 4,833.0 | 2.78× faster |
| column stack | 3 elements | 1,069.8 | 384.0 | 2.79× faster |
| absolute | 3 elements | 233.6 | 83.8 | 2.79× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 812.5 | 291.0 | 2.79× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,500.0 | 4,833.0 | 2.79× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,716.6 | 614.5 | 2.79× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 583.0 | 208.5 | 2.80× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,858.3 | 664.4 | 2.80× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,041.0 | 729.5 | 2.80× faster |
| round.decimals | 3 elements | 1,419.4 | 507.3 | 2.80× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,250.0 | 2.80× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 875.0 | 312.5 | 2.80× faster |
| 2D vector absolute value | pre-existing rows | 235.4 | 84.0 | 2.80× faster |
| arange | 3 elements | 256.5 | 91.3 | 2.81× faster |
| abs | 3 elements | 234.4 | 83.4 | 2.81× faster |
| around.decimals | 3 elements | 1,437.9 | 511.5 | 2.81× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 917.0 | 2.82× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 917.0 | 2.82× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,584.0 | 917.0 | 2.82× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,584.0 | 917.0 | 2.82× faster |
| operator.xor | 3 elements | 270.8 | 96.0 | 2.82× faster |
| Output reuse: divide | 8 × 3, float64 | 393.8 | 139.6 | 2.82× faster |
| 3D vector absolute value | pre-existing rows | 236.0 | 83.6 | 2.82× faster |
| ix  | 1,024 elements | 1,305.9 | 461.6 | 2.83× faster |
| vstack | 3 elements | 1,156.7 | 408.8 | 2.83× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| diagonal | 1 × 3 | 405.4 | 143.1 | 2.83× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,487.5 | 525.0 | 2.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.5 | 250.0 | 2.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.5 | 250.0 | 2.83× faster |
| diagonal | 32 × 32 | 406.7 | 143.5 | 2.83× faster |
| Arguments: tobytes order | 512 × 3, float64 | 891.7 | 314.5 | 2.84× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 250.0 | 2.84× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 250.0 | 2.84× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 250.0 | 2.84× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 250.0 | 2.84× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 250.0 | 2.84× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 250.0 | 2.84× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 250.0 | 2.84× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,091.6 | 737.5 | 2.84× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,250.0 | 792.0 | 2.84× faster |
| stack | 1,024 elements | 1,568.4 | 550.4 | 2.85× faster |
| Output reuse: copysign | 8 × 3, float64 | 404.2 | 141.7 | 2.85× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 292.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 833.0 | 292.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 292.0 | 2.85× faster |
| integer operator.less | 3 elements, int64 | 271.1 | 94.9 | 2.86× faster |
| integer operator.greater equal | 3 elements, int64 | 271.1 | 94.9 | 2.86× faster |
| integer operator.not equal | 3 elements, int64 | 270.5 | 94.6 | 2.86× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 833.0 | 291.0 | 2.86× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 291.0 | 2.86× faster |
| integer operator.equal | 3 elements, int64 | 270.8 | 94.6 | 2.86× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,625.0 | 917.0 | 2.86× faster |
| integer operator.positive | 3 elements, int64 | 238.2 | 83.2 | 2.86× faster |
| Arguments: bincount weights | 512 elements | 1,635.4 | 570.8 | 2.87× faster |
| Output reuse: add | 8 × 3, float64 | 400.0 | 139.5 | 2.87× faster |
| integer operator.less equal | 3 elements, int64 | 271.9 | 94.6 | 2.87× faster |
| integer operator.bitwise or | 3 elements, int64 | 273.6 | 95.1 | 2.88× faster |
| integer operator.greater | 3 elements, int64 | 271.9 | 94.3 | 2.88× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,562.5 | 541.7 | 2.88× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,166.0 | 750.0 | 2.89× faster |
| integer operator.bitwise and | 3 elements, int64 | 273.2 | 94.5 | 2.89× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,000.0 | 345.9 | 2.89× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,291.0 | 792.0 | 2.89× faster |
| floor divide | 1,024 elements | 5,187.6 | 1,792.5 | 2.89× faster |
| Array method: astype | 1,024 elements | 663.0 | 229.0 | 2.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,500.0 | 1,208.0 | 2.90× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,416.0 | 833.0 | 2.90× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,416.0 | 833.0 | 2.90× faster |
| bool | scalar 3 | 163.1 | 56.2 | 2.90× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,750.0 | 1,292.0 | 2.90× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 666.5 | 229.5 | 2.90× faster |
| Output reuse: multiply | 8 × 3, float64 | 400.0 | 137.5 | 2.91× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 916.0 | 2.91× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,031.3 | 354.2 | 2.91× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,408.4 | 483.3 | 2.91× faster |
| bool | scalar 1,024 | 163.3 | 56.0 | 2.92× faster |
| ceil | 3 elements | 229.8 | 78.8 | 2.92× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,917.0 | 1,000.0 | 2.92× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 729.5 | 250.0 | 2.92× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 729.5 | 250.0 | 2.92× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,437.5 | 4,604.5 | 2.92× faster |
| take | 1,024 elements | 2,902.7 | 994.2 | 2.92× faster |
| integer operator.negative | 3 elements, int64 | 240.2 | 82.1 | 2.93× faster |
| logical not | 3 elements | 233.2 | 79.7 | 2.93× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 791.5 | 270.5 | 2.93× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 854.5 | 292.0 | 2.93× faster |
| Output reuse: divmod | 512 × 3, float64 | 8,116.6 | 2,764.5 | 2.94× faster |
| Arguments: searchsorted right | 512 elements | 666.7 | 227.0 | 2.94× faster |
| matmul | 1,024 elements | 653.1 | 222.2 | 2.94× faster |
| squeeze | 1 × 3 | 193.5 | 65.8 | 2.94× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,479.5 | 4,583.5 | 2.94× faster |
| 2D vector unary plus | pre-existing rows | 244.4 | 82.9 | 2.95× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,458.0 | 833.5 | 2.95× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,458.5 | 833.0 | 2.95× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 917.0 | 2.95× faster |
| 3D vector unary plus | pre-existing rows | 245.8 | 83.2 | 2.95× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 916.0 | 2.96× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 916.0 | 2.96× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,709.0 | 916.0 | 2.96× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,959.0 | 1,000.0 | 2.96× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 950.0 | 320.9 | 2.96× faster |
| Arguments: index range | 8 × 3, float64 | 1,258.4 | 425.0 | 2.96× faster |
| ix  | 3 elements | 1,300.2 | 438.9 | 2.96× faster |
| random.uniform | 1,024 elements | 5,115.0 | 1,724.0 | 2.97× faster |
| Output reuse: subtract | 8 × 3, float64 | 408.3 | 137.5 | 2.97× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,831.3 | 616.7 | 2.97× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,125.0 | 4,417.0 | 2.97× faster |
| dot | 1,024 elements | 504.4 | 169.7 | 2.97× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,750.0 | 4,625.0 | 2.97× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,145.5 | 4,417.0 | 2.98× faster |
| integer operator.invert | 3 elements, int64 | 241.8 | 81.2 | 2.98× faster |
| fliplr | 3 elements | 229.4 | 76.9 | 2.98× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,542.0 | 1,854.5 | 2.99× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 167.0 | 2.99× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 167.0 | 2.99× faster |
| floor | 3 elements | 232.2 | 77.5 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 875.0 | 292.0 | 3.00× faster |
| fliplr | 1,024 elements | 229.4 | 76.5 | 3.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,375.0 | 792.0 | 3.00× faster |
| determinant | 32 × 32 | 4,800.9 | 1,600.8 | 3.00× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,750.0 | 4,583.5 | 3.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 875.0 | 291.5 | 3.00× faster |
| in-place bitwise xor | 1,024 elements | 625.0 | 208.0 | 3.00× faster |
| linalg.det | 32 × 32 | 4,810.8 | 1,600.9 | 3.01× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,583.5 | 3,187.5 | 3.01× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,416.0 | 4,458.0 | 3.01× faster |
| array | 1,024 elements | 20,032.1 | 6,652.6 | 3.01× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.0 | 3.01× faster |
| integer operator.absolute | 3 elements, int64 | 241.7 | 80.2 | 3.01× faster |
| diag | 3 elements | 643.1 | 212.9 | 3.02× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 246.9 | 81.7 | 3.02× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,645.5 | 875.0 | 3.02× faster |
| Output reuse: logical not | 512 × 3, float64 | 795.9 | 262.5 | 3.03× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,417.0 | 4,417.0 | 3.04× faster |
| Array method: max | 3 elements | 373.2 | 122.6 | 3.04× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,739.6 | 1,556.2 | 3.05× faster |
| Output reuse: round | 512 × 3, float64 | 812.5 | 266.7 | 3.05× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,060.5 | 3,950.0 | 3.05× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,417.0 | 791.0 | 3.06× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,292.0 | 750.0 | 3.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,041.0 | 667.0 | 3.06× faster |
| Array method: min | 3 elements | 374.0 | 122.2 | 3.06× faster |
| Output reuse: maximum | 8 × 3, float64 | 408.3 | 133.4 | 3.06× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 995.8 | 325.0 | 3.06× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,958.5 | 3,250.0 | 3.06× faster |
| add | 3 elements | 259.0 | 84.5 | 3.07× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,584.0 | 3,125.0 | 3.07× faster |
| array equiv | 3 elements | 911.7 | 297.1 | 3.07× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,500.0 | 1,792.0 | 3.07× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,650.0 | 537.5 | 3.07× faster |
| variable-count repeat | 8 elements, int64, reversed | 895.5 | 291.5 | 3.07× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,000.0 | 3,250.0 | 3.08× faster |
| Output reuse: positive | 512 × 3, float64 | 795.9 | 258.4 | 3.08× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 770.5 | 250.0 | 3.08× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 745.9 | 241.7 | 3.09× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,959.0 | 958.0 | 3.09× faster |
| Output reuse: minimum | 8 × 3, float64 | 412.5 | 133.4 | 3.09× faster |
| Arguments: full like shape | 512 × 3, float64 | 972.9 | 314.6 | 3.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,417.0 | 458.0 | 3.09× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 875.0 | 3.09× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 875.0 | 3.09× faster |
| diff | 1,024 elements | 1,334.0 | 431.0 | 3.10× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,666.6 | 537.5 | 3.10× faster |
| broadcast arrays | 1,024 elements | 747.9 | 240.8 | 3.11× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,333.0 | 750.0 | 3.11× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,666.0 | 1,500.0 | 3.11× faster |
| broadcast arrays | 3 elements | 750.4 | 241.0 | 3.11× faster |
| frombuffer.offset | 1,024 elements | 316.0 | 101.3 | 3.12× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 958.5 | 3.13× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,170.8 | 691.6 | 3.14× faster |
| sort | 3 elements, non-monotonic | 523.3 | 166.5 | 3.14× faster |
| Arguments: unique equal nan | 512 elements | 7,443.7 | 2,366.6 | 3.15× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,235.4 | 710.4 | 3.15× faster |
| variable-count repeat | 8 elements, float64, reversed | 916.0 | 291.0 | 3.15× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,625.0 | 833.0 | 3.15× faster |
| inner | 1,024 elements | 609.8 | 193.5 | 3.15× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,604.5 | 1,458.0 | 3.16× faster |
| Array method: prod | 3 elements | 439.4 | 139.0 | 3.16× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 791.0 | 250.0 | 3.16× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,454.1 | 1,091.6 | 3.16× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,375.0 | 750.0 | 3.17× faster |
| variable-count repeat | 8 elements, int64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 966.6 | 304.2 | 3.18× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,264.6 | 1,970.9 | 3.18× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,112.5 | 350.0 | 3.18× faster |
| hypot | 1,024 elements | 2,287.6 | 719.2 | 3.18× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,917.0 | 917.0 | 3.18× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,917.0 | 917.0 | 3.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,458.0 | 458.0 | 3.18× faster |
| distance | 1,024 elements | 1,321.3 | 415.0 | 3.18× faster |
| random.rand | 3 elements | 350.6 | 110.0 | 3.19× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 875.0 | 3.19× faster |
| Arguments: ones like shape | 512 × 3, float64 | 970.8 | 304.2 | 3.19× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,168.8 | 679.2 | 3.19× faster |
| frombuffer.offset | 3 elements | 322.9 | 101.0 | 3.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 666.0 | 208.0 | 3.20× faster |
| in-place bitwise and | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place bitwise or | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place right shift | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 208.0 | 3.21× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 208.0 | 3.21× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 208.0 | 3.21× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 208.0 | 3.21× faster |
| in-place left shift | 1,024 elements | 667.0 | 208.0 | 3.21× faster |
| subtract | 3 elements | 254.9 | 79.3 | 3.21× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,542.0 | 479.5 | 3.22× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,875.0 | 583.0 | 3.22× faster |
| Arguments: take clip | 8 × 3, float64 | 737.5 | 229.2 | 3.22× faster |
| eye | 32 × 32 | 980.2 | 304.6 | 3.22× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,083.0 | 958.0 | 3.22× faster |
| not equal | 1,024 elements | 673.0 | 209.1 | 3.22× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,300.0 | 1,025.0 | 3.22× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,125.0 | 2,833.0 | 3.22× faster |
| less | 1,024 elements | 673.2 | 209.0 | 3.22× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,479.0 | 3,562.5 | 3.22× faster |
| equal | 1,024 elements | 672.5 | 208.5 | 3.23× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,458.5 | 4,166.0 | 3.23× faster |
| flatnonzero | 3 elements | 582.3 | 180.2 | 3.23× faster |
| less equal | 1,024 elements | 673.9 | 208.4 | 3.23× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,458.5 | 3,542.0 | 3.24× faster |
| greater | 1,024 elements | 674.2 | 208.4 | 3.24× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,167.0 | 2,833.0 | 3.24× faster |
| greater equal | 1,024 elements | 674.8 | 208.3 | 3.24× faster |
| multiply | 3 elements | 256.9 | 79.3 | 3.24× faster |
| moveaxis | 16 × 64 | 1,555.2 | 479.2 | 3.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 542.0 | 167.0 | 3.25× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,395.5 | 4,125.0 | 3.25× faster |
| logical xor | 1,024 elements | 977.8 | 301.1 | 3.25× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,916.0 | 3,666.5 | 3.25× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 812.5 | 250.0 | 3.25× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,250.0 | 1,000.0 | 3.25× faster |
| squared length | 1,024 elements | 520.5 | 160.0 | 3.25× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,541.5 | 3,541.0 | 3.26× faster |
| 3D vector negation | pre-existing rows | 246.8 | 75.6 | 3.26× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 542.0 | 166.0 | 3.27× faster |
| moveaxis | 1 × 3 | 1,564.2 | 478.8 | 3.27× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 459.0 | 3.27× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 917.0 | 3.27× faster |
| positive | 1,024 elements | 643.6 | 196.4 | 3.28× faster |
| 2D vector negation | pre-existing rows | 246.8 | 75.3 | 3.28× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,479.5 | 3,500.0 | 3.28× faster |
| Output reuse: clip | 8 × 3, float64 | 1,206.3 | 366.6 | 3.29× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,167.0 | 4,000.0 | 3.29× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,020.5 | 917.0 | 3.29× faster |
| cumprod | 1,024 elements | 4,505.3 | 1,365.0 | 3.30× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 833.0 | 3.30× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,164.6 | 1,562.5 | 3.31× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,520.5 | 459.0 | 3.31× faster |
| Array protocol: repr | 1,024 int64 elements | 14,151.2 | 4,270.1 | 3.31× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,875.0 | 3,583.0 | 3.31× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,833.0 | 854.5 | 3.32× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,145.5 | 3,959.0 | 3.32× faster |
| all | 1,024 elements | 1,448.0 | 435.5 | 3.32× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 833.0 | 250.0 | 3.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 250.0 | 3.33× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,333.0 | 1,000.0 | 3.33× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,250.0 | 375.0 | 3.33× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,083.5 | 625.0 | 3.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 417.0 | 125.0 | 3.34× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 417.0 | 125.0 | 3.34× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 417.0 | 125.0 | 3.34× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 417.0 | 125.0 | 3.34× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,683.4 | 804.2 | 3.34× faster |
| count nonzero | 1,024 elements | 511.0 | 153.1 | 3.34× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 834.0 | 3.35× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.5 | 834.0 | 3.35× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 834.0 | 3.35× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 833.0 | 3.35× faster |
| intp | scalar 1,024 | 187.3 | 55.8 | 3.36× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,958.0 | 583.0 | 3.36× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,104.5 | 625.0 | 3.37× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,937.5 | 3,542.0 | 3.37× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,125.0 | 333.4 | 3.37× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,000.0 | 2,667.0 | 3.37× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,000.0 | 2,666.0 | 3.38× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,958.0 | 3,541.0 | 3.38× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 562.5 | 166.5 | 3.38× faster |
| intp | scalar 3 | 187.9 | 55.6 | 3.38× faster |
| array equiv | 1,024 elements | 1,379.2 | 408.1 | 3.38× faster |
| hstack | 1,024 elements | 1,171.3 | 346.3 | 3.38× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,208.0 | 1,833.0 | 3.39× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 709.0 | 209.0 | 3.39× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 208.5 | 3.40× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,833.0 | 834.0 | 3.40× faster |
| int64 | scalar 3 | 186.9 | 55.0 | 3.40× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,731.3 | 1,391.7 | 3.40× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 709.0 | 208.5 | 3.40× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 208.0 | 3.40× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 708.0 | 208.0 | 3.40× faster |
| int64 | scalar 1,024 | 187.3 | 55.0 | 3.41× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 708.5 | 208.0 | 3.41× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,222.9 | 652.1 | 3.41× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,270.5 | 666.0 | 3.41× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,270.5 | 959.0 | 3.41× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,833.5 | 1,708.0 | 3.42× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,041.0 | 2,645.5 | 3.42× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,042.0 | 2,645.5 | 3.42× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 292.0 | 3.42× faster |
| full | 1,024 elements | 639.8 | 186.7 | 3.43× faster |
| eye | 2 × 2 | 673.5 | 195.8 | 3.44× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,189.5 | 345.8 | 3.44× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,166.5 | 1,792.0 | 3.44× faster |
| Arguments: take wrap | 8 × 3, float64 | 745.8 | 216.7 | 3.44× faster |
| rollaxis | 16 × 64 | 392.5 | 114.0 | 3.44× faster |
| Output reuse: floor divide | 512 × 3, float64 | 8,750.0 | 2,537.5 | 3.45× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,917.0 | 2,875.0 | 3.45× faster |
| rollaxis | 1 × 3 | 391.5 | 113.3 | 3.46× faster |
| array equal | 3 elements | 777.7 | 225.0 | 3.46× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,875.0 | 542.0 | 3.46× faster |
| trace | 32 × 32 | 694.2 | 200.6 | 3.46× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,875.0 | 541.0 | 3.47× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,875.0 | 541.0 | 3.47× faster |
| Array method: prod | 1,024 elements | 1,753.1 | 505.4 | 3.47× faster |
| diff | 3 elements | 1,112.5 | 320.6 | 3.47× faster |
| in-place power | 3 elements | 291.5 | 84.0 | 3.47× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,146.0 | 1,770.5 | 3.47× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,333.5 | 959.0 | 3.48× faster |
| vecdot | 1,024 elements | 630.2 | 181.2 | 3.48× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,500.0 | 1,292.0 | 3.48× faster |
| logical or | 1,024 elements | 1,063.8 | 305.3 | 3.48× faster |
| operator.matmul | 1,024 elements | 674.2 | 192.9 | 3.50× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,687.5 | 1,625.0 | 3.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 437.5 | 125.0 | 3.50× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 3,792.0 | 1,083.0 | 3.50× faster |
| 3D vector addition | pre-existing rows | 280.2 | 79.9 | 3.51× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,292.0 | 1,792.0 | 3.51× faster |
| Arguments: index tuple | 512 × 3, float64 | 954.1 | 270.8 | 3.52× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,166.0 | 1,750.0 | 3.52× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,083.0 | 875.0 | 3.52× faster |
| Output reuse: stack | 8 × 3, float64 | 1,516.7 | 429.2 | 3.53× faster |
| Array method: any | 3 elements | 732.3 | 207.1 | 3.54× faster |
| 2D vector addition | pre-existing rows | 279.1 | 78.5 | 3.56× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 187.5 | 3.56× faster |
| meshgrid | two 32-element vectors | 6,397.5 | 1,795.8 | 3.56× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,792.0 | 1,625.0 | 3.56× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,041.0 | 292.0 | 3.57× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,229.0 | 625.0 | 3.57× faster |
| Output reuse: hypot | 8 × 3, float64 | 445.8 | 125.0 | 3.57× faster |
| Output reuse: copysign | 512 × 3, float64 | 995.8 | 279.2 | 3.57× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,312.5 | 1,209.0 | 3.57× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,083.5 | 583.0 | 3.57× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,812.5 | 1,625.0 | 3.58× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,812.5 | 1,625.0 | 3.58× faster |
| Array protocol: iter | 3 int64 elements | 430.6 | 120.2 | 3.58× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,792.0 | 500.0 | 3.58× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 209.0 | 3.59× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 209.0 | 3.59× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 209.0 | 3.59× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 209.0 | 3.59× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 209.0 | 3.59× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,292.0 | 917.0 | 3.59× faster |
| Arguments: astype dtype | 512 × 3, float64 | 897.9 | 250.0 | 3.59× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 208.5 | 3.60× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 833.5 | 3.60× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 833.0 | 3.60× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 833.0 | 3.60× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 833.0 | 3.60× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,875.0 | 520.5 | 3.60× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 208.0 | 3.61× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 208.0 | 3.61× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 208.0 | 3.61× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,104.0 | 583.0 | 3.61× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,542.0 | 1,812.5 | 3.61× faster |
| 3D vector component-wise multiplication | pre-existing rows | 275.4 | 76.3 | 3.61× faster |
| Arguments: index tuple | 8 × 3, float64 | 947.9 | 262.5 | 3.61× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,875.0 | 1,625.0 | 3.62× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,875.0 | 1,625.0 | 3.62× faster |
| Output reuse: argmax | 8 × 3, float64 | 633.4 | 175.0 | 3.62× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,914.6 | 6,604.1 | 3.62× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,437.5 | 1,500.0 | 3.62× faster |
| divmod | 3 elements | 617.7 | 170.4 | 3.62× faster |
| where | 1,024 elements | 1,053.0 | 290.3 | 3.63× faster |
| 3D vector subtraction | pre-existing rows | 276.1 | 76.0 | 3.63× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,154.2 | 1,968.8 | 3.63× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,875.0 | 791.0 | 3.63× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,333.0 | 917.0 | 3.63× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,520.5 | 1,792.0 | 3.64× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,125.0 | 584.0 | 3.64× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,333.5 | 916.0 | 3.64× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 709.0 | 3.64× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,173.0 | 1,966.7 | 3.65× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,764.6 | 1,306.3 | 3.65× faster |
| full like | 1,024 elements | 750.4 | 205.6 | 3.65× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,542.0 | 1,792.0 | 3.65× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,979.5 | 542.0 | 3.65× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,416.0 | 1,208.0 | 3.66× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 24,072.9 | 6,583.4 | 3.66× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,541.6 | 420.8 | 3.66× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,833.0 | 500.0 | 3.67× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,666.5 | 1,000.0 | 3.67× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,833.3 | 500.0 | 3.67× faster |
| Output reuse: less | 8 × 3, float64 | 412.5 | 112.5 | 3.67× faster |
| Output reuse: less equal | 8 × 3, float64 | 412.5 | 112.5 | 3.67× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,709.0 | 2,375.0 | 3.67× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,833.5 | 500.0 | 3.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 458.5 | 125.0 | 3.67× faster |
| 2D vector component-wise multiplication | pre-existing rows | 274.4 | 74.7 | 3.67× faster |
| array equal | 1,024 elements | 1,243.8 | 338.5 | 3.67× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,520.5 | 958.0 | 3.67× faster |
| Output reuse: amax | 512 × 3, float64 | 6,643.8 | 1,804.1 | 3.68× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,604.0 | 1,250.0 | 3.68× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,834.0 | 1,583.5 | 3.68× faster |
| 2D vector subtraction | pre-existing rows | 275.1 | 74.6 | 3.69× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 542.0 | 3.69× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,542.0 | 959.0 | 3.69× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.5 | 208.5 | 3.70× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,791.0 | 2,375.0 | 3.70× faster |
| Output reuse: not equal | 8 × 3, float64 | 416.7 | 112.5 | 3.70× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,854.5 | 500.0 | 3.71× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,500.0 | 1,750.0 | 3.71× faster |
| identity | 32 × 32 | 1,224.0 | 328.5 | 3.73× faster |
| isneginf | 1,024 elements | 1,158.8 | 310.8 | 3.73× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,021.0 | 542.0 | 3.73× faster |
| Output reuse: argmin | 8 × 3, float64 | 637.5 | 170.9 | 3.73× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,406.2 | 6,541.6 | 3.73× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 808.3 | 216.6 | 3.73× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,584.0 | 958.0 | 3.74× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,700.0 | 454.2 | 3.74× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,562.5 | 417.0 | 3.75× faster |
| trace | 1 × 3 | 688.8 | 183.8 | 3.75× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,875.0 | 500.0 | 3.75× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,875.0 | 500.0 | 3.75× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,750.0 | 1,000.0 | 3.75× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,527.0 | 6,537.5 | 3.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,958.0 | 520.5 | 3.76× faster |
| Output reuse: equal | 8 × 3, float64 | 408.4 | 108.4 | 3.77× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,500.0 | 1,459.0 | 3.77× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,500.0 | 1,458.0 | 3.77× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,458.5 | 916.5 | 3.77× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,145.5 | 833.0 | 3.78× faster |
| repeat | 1,024 elements | 1,276.3 | 337.3 | 3.78× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,208.0 | 583.0 | 3.79× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,208.0 | 583.0 | 3.79× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,209.0 | 583.0 | 3.79× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,209.0 | 583.0 | 3.79× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 209.0 | 3.79× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,687.5 | 708.0 | 3.80× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,583.0 | 417.0 | 3.80× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,584.0 | 417.0 | 3.80× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,541.5 | 1,458.0 | 3.80× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 791.0 | 208.0 | 3.80× faster |
| stack | 3 elements | 1,217.4 | 319.9 | 3.81× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,583.5 | 416.0 | 3.81× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,137.5 | 6,589.7 | 3.81× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 917.0 | 3.82× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 917.0 | 3.82× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,208.5 | 1,625.0 | 3.82× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 916.0 | 3.82× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 916.0 | 3.82× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 916.0 | 3.82× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,917.0 | 500.0 | 3.83× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,250.0 | 6,575.0 | 3.84× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 506.5 | 131.8 | 3.84× faster |
| Output reuse: greater | 8 × 3, float64 | 416.7 | 108.4 | 3.84× faster |
| Output reuse: greater equal | 8 × 3, float64 | 416.7 | 108.4 | 3.84× faster |
| take | 3 elements | 591.7 | 153.5 | 3.85× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,250.0 | 583.0 | 3.86× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 820.8 | 212.5 | 3.86× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,429.1 | 6,581.3 | 3.86× faster |
| Output reuse: prod | 512 × 3, float64 | 3,833.3 | 991.7 | 3.87× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,541.5 | 916.0 | 3.87× faster |
| round | 1,024 elements | 780.5 | 201.7 | 3.87× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,502.1 | 1,420.8 | 3.87× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,812.5 | 1,500.0 | 3.88× faster |
| ones | 1,024 elements | 713.5 | 183.8 | 3.88× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,535.4 | 1,425.0 | 3.88× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,209.0 | 2,875.0 | 3.90× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,416.5 | 875.0 | 3.90× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 523.0 | 133.9 | 3.91× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,614.6 | 6,556.3 | 3.91× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,595.8 | 408.3 | 3.91× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 895.5 | 3.91× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 525.7 | 134.5 | 3.91× faster |
| expand dims | 3 elements | 910.4 | 232.7 | 3.91× faster |
| expand dims | 1,024 elements | 910.0 | 232.3 | 3.92× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,208.0 | 1,584.0 | 3.92× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,209.0 | 562.5 | 3.93× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,833.0 | 2,500.0 | 3.93× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,833.5 | 2,500.0 | 3.93× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,229.5 | 1,583.5 | 3.93× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,125.0 | 792.0 | 3.95× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,250.0 | 1,584.0 | 3.95× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,125.0 | 792.0 | 3.95× faster |
| Output reuse: not equal | 512 × 3, float64 | 970.8 | 245.8 | 3.95× faster |
| broadcast shapes | 3 elements | 750.6 | 189.8 | 3.95× faster |
| around | 1,024 elements | 805.2 | 203.5 | 3.96× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,125.0 | 1,042.0 | 3.96× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,125.0 | 1,042.0 | 3.96× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,125.0 | 1,042.0 | 3.96× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,479.5 | 875.0 | 3.98× faster |
| 2D vector addition | indexed row, tuple as left operand | 531.0 | 133.5 | 3.98× faster |
| Arguments: fromiter count | 512 Python integers | 6,116.6 | 1,537.5 | 3.98× faster |
| integer divide | 3 elements, int64 | 533.1 | 133.9 | 3.98× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 667.0 | 167.0 | 3.99× faster |
| ravel multi index | 3 elements | 602.5 | 150.8 | 4.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,416.5 | 854.5 | 4.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 875.0 | 4.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 875.0 | 4.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 875.0 | 4.00× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 875.0 | 4.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 125.0 | 4.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 125.0 | 4.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 125.0 | 4.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 125.0 | 4.00× faster |
| in-place mod | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place mod | 1,024 elements | 2,000.0 | 500.0 | 4.00× faster |
| in-place bitwise and | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place bitwise xor | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place right shift | 3 elements | 500.0 | 125.0 | 4.00× faster |
| broadcast shapes | 1,024 elements | 756.0 | 189.0 | 4.00× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,834.0 | 1,458.0 | 4.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,834.0 | 458.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 583.0 | 145.5 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 666.5 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 667.0 | 166.0 | 4.02× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 530.9 | 132.0 | 4.02× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,520.5 | 875.0 | 4.02× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,020.5 | 750.0 | 4.03× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 548.4 | 135.7 | 4.04× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 455.5 | 112.7 | 4.04× faster |
| ptp | 1,024 elements | 1,495.0 | 369.2 | 4.05× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 548.5 | 135.4 | 4.05× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,208.5 | 2,020.5 | 4.06× faster |
| integer true divide | 3 elements, int64 | 545.4 | 134.0 | 4.07× faster |
| Output reuse: less | 512 × 3, float64 | 966.7 | 237.5 | 4.07× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,666.7 | 408.3 | 4.08× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 524.8 | 128.4 | 4.09× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,812.5 | 687.5 | 4.09× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,654.1 | 404.2 | 4.09× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,416.0 | 834.0 | 4.10× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,250.0 | 792.0 | 4.10× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 513.4 | 124.8 | 4.11× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 526.4 | 127.7 | 4.12× faster |
| 2D vector addition | indexed row, tuple as right operand | 530.2 | 128.6 | 4.12× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,500.0 | 1,333.5 | 4.12× faster |
| 3D vector addition | indexed row, tuple as left operand | 554.9 | 134.5 | 4.13× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,129.2 | 272.9 | 4.14× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 687.5 | 166.0 | 4.14× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,645.5 | 395.5 | 4.16× faster |
| fromiter | 1,024 elements | 11,786.9 | 2,832.7 | 4.16× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,042.0 | 250.0 | 4.17× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,042.0 | 250.0 | 4.17× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,084.0 | 500.0 | 4.17× faster |
| argmax | 1,024 elements | 1,294.4 | 310.2 | 4.17× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 470.8 | 112.5 | 4.18× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 470.9 | 112.5 | 4.19× faster |
| Output reuse: less equal | 512 × 3, float64 | 964.6 | 229.2 | 4.21× faster |
| cumsum | 1,024 elements | 4,500.8 | 1,068.1 | 4.21× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 548.3 | 130.0 | 4.22× faster |
| Output reuse: equal | 512 × 3, float64 | 966.7 | 229.2 | 4.22× faster |
| Output reuse: greater | 512 × 3, float64 | 966.7 | 229.2 | 4.22× faster |
| Output reuse: greater equal | 512 × 3, float64 | 966.7 | 229.2 | 4.22× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,166.0 | 750.0 | 4.22× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 475.0 | 112.5 | 4.22× faster |
| Output reuse: right shift | 8 × 3, int64 | 475.0 | 112.5 | 4.22× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,850.8 | 4,695.3 | 4.23× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,708.5 | 875.0 | 4.24× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,479.0 | 2,000.0 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 708.0 | 167.0 | 4.24× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 549.2 | 129.5 | 4.24× faster |
| Arguments: ones like shape | 8 × 3, float64 | 795.8 | 187.5 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 709.0 | 167.0 | 4.25× faster |
| 3D vector addition | indexed row, tuple as right operand | 553.3 | 130.2 | 4.25× faster |
| Output reuse: hypot | 512 × 3, float64 | 3,383.3 | 795.8 | 4.25× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 537.7 | 126.4 | 4.25× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,417.0 | 333.0 | 4.26× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,500.0 | 1,292.0 | 4.26× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,646.0 | 2,500.0 | 4.26× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 781.3 | 183.4 | 4.26× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,404.2 | 329.2 | 4.27× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,666.0 | 625.0 | 4.27× faster |
| identity | 2 × 2 | 903.1 | 211.3 | 4.27× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,229.1 | 754.1 | 4.28× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,750.0 | 875.0 | 4.29× faster |
| integer operator.true divide | 3 elements, int64 | 539.9 | 125.8 | 4.29× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,131.2 | 495.9 | 4.30× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,241.7 | 754.1 | 4.30× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,271.0 | 1,458.0 | 4.30× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 895.5 | 208.0 | 4.31× faster |
| array split | 1,024 elements | 3,509.2 | 812.5 | 4.32× faster |
| Array method: sum | 3 elements | 381.4 | 88.3 | 4.32× faster |
| interp.unordered | 3 elements | 507.5 | 117.3 | 4.33× faster |
| in-place bitwise or | 3 elements | 541.0 | 125.0 | 4.33× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,145.9 | 264.6 | 4.33× faster |
| Array method: mean | 1,024 elements | 1,388.7 | 320.6 | 4.33× faster |
| Arguments: searchsorted right | 8 elements | 650.0 | 150.0 | 4.33× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 542.0 | 125.0 | 4.34× faster |
| Arguments: full like shape | 8 × 3, float64 | 795.9 | 183.3 | 4.34× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,158.3 | 266.7 | 4.34× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,100.0 | 483.3 | 4.35× faster |
| Array protocol: iter | 1,024 int64 elements | 20,138.5 | 4,621.8 | 4.36× faster |
| Output reuse: left shift | 8 × 3, int64 | 473.0 | 108.4 | 4.36× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 11,104.0 | 2,542.0 | 4.37× faster |
| bincount | 1,024 elements | 1,552.9 | 355.2 | 4.37× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 602.1 | 137.5 | 4.38× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,916.0 | 437.5 | 4.38× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.5 | 333.0 | 4.38× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,583.0 | 2,187.5 | 4.38× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,062.5 | 470.8 | 4.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,459.0 | 333.0 | 4.38× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,750.0 | 1,083.0 | 4.39× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 917.0 | 209.0 | 4.39× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,375.0 | 541.0 | 4.39× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,375.0 | 541.0 | 4.39× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,562.5 | 583.0 | 4.40× faster |
| interp | 3 elements | 506.0 | 115.0 | 4.40× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,042.0 | 917.0 | 4.41× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,667.0 | 604.5 | 4.41× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,291.0 | 292.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,292.0 | 292.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,292.0 | 292.0 | 4.42× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,875.0 | 875.0 | 4.43× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,183.3 | 943.7 | 4.43× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,291.0 | 291.0 | 4.44× faster |
| split | 1,024 elements | 3,846.3 | 861.9 | 4.46× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,417.0 | 541.5 | 4.46× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,709.0 | 604.5 | 4.48× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 750.0 | 167.0 | 4.49× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,250.0 | 500.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,975.0 | 1,104.2 | 4.51× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 937.5 | 208.0 | 4.51× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,312.5 | 291.0 | 4.51× faster |
| meshgrid | two 3-element vectors | 5,907.9 | 1,309.6 | 4.51× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,208.0 | 709.0 | 4.52× faster |
| broadcast to | 3 elements | 1,371.3 | 302.7 | 4.53× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,209.0 | 708.0 | 4.53× faster |
| array split | 3 elements | 3,049.4 | 670.2 | 4.55× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,106.3 | 462.5 | 4.55× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,667.0 | 584.0 | 4.57× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,667.0 | 583.5 | 4.57× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,666.0 | 583.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,333.0 | 291.0 | 4.58× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,291.0 | 500.0 | 4.58× faster |
| 2D vector addition | existing row, tuple as right operand | 456.4 | 99.6 | 4.58× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,333.5 | 291.0 | 4.58× faster |
| broadcast to | 1,024 elements | 1,393.3 | 304.0 | 4.58× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,292.0 | 500.0 | 4.58× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 667.0 | 145.5 | 4.58× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 667.0 | 145.5 | 4.58× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 667.0 | 145.5 | 4.58× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,437.5 | 312.5 | 4.60× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 958.0 | 208.0 | 4.61× faster |
| prod | 1,024 elements | 2,156.7 | 467.5 | 4.61× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 770.5 | 167.0 | 4.61× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,541.5 | 333.0 | 4.63× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,604.5 | 562.5 | 4.63× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,708.0 | 584.0 | 4.64× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,354.5 | 292.0 | 4.64× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,125.0 | 458.0 | 4.64× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,708.0 | 583.0 | 4.64× faster |
| indices | 32 × 32 | 2,064.0 | 444.0 | 4.65× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,291.5 | 708.0 | 4.65× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,560.4 | 550.0 | 4.66× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 583.0 | 125.0 | 4.66× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,625.0 | 562.5 | 4.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,625.0 | 562.5 | 4.67× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,083.5 | 875.0 | 4.67× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,831.2 | 1,462.5 | 4.67× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,541.0 | 542.0 | 4.69× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,542.0 | 542.0 | 4.69× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,542.0 | 542.0 | 4.69× faster |
| full | 3 elements | 477.1 | 101.7 | 4.69× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,645.5 | 562.5 | 4.70× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,375.0 | 292.0 | 4.71× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,375.0 | 292.0 | 4.71× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,750.0 | 583.0 | 4.72× faster |
| amin | 1,024 elements | 919.6 | 194.7 | 4.72× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,375.0 | 291.0 | 4.73× faster |
| split | 3 elements | 3,413.1 | 722.1 | 4.73× faster |
| ones like | 1,024 elements | 875.4 | 185.2 | 4.73× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,563.0 | 542.0 | 4.73× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,958.0 | 625.0 | 4.73× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,959.0 | 625.0 | 4.73× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 448.9 | 94.8 | 4.74× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,250.0 | 475.0 | 4.74× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,375.0 | 500.0 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,583.0 | 333.0 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,583.0 | 333.0 | 4.75× faster |
| where | 3 elements | 519.8 | 109.3 | 4.76× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 791.0 | 166.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,583.0 | 542.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,584.0 | 542.0 | 4.77× faster |
| 2D vector subtraction | existing row, tuple as right operand | 451.1 | 94.6 | 4.77× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,584.0 | 541.5 | 4.77× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,291.5 | 270.5 | 4.77× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 439.4 | 92.0 | 4.78× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,395.5 | 291.5 | 4.79× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,792.0 | 583.0 | 4.79× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,396.0 | 917.0 | 4.79× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,395.5 | 291.0 | 4.80× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 312.5 | 4.80× faster |
| 2D vector subtraction | existing row, tuple as left operand | 454.7 | 94.7 | 4.80× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 416.0 | 4.81× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,133.3 | 443.7 | 4.81× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 32,812.5 | 6,820.8 | 4.81× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,881.2 | 1,014.6 | 4.81× faster |
| matmul | 3 elements | 515.4 | 107.1 | 4.81× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 453.0 | 94.0 | 4.82× faster |
| 3D vector addition | existing row, tuple as right operand | 479.6 | 99.3 | 4.83× faster |
| full like | 3 elements | 586.2 | 121.3 | 4.83× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,625.0 | 750.0 | 4.83× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 440.5 | 91.1 | 4.84× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,438.0 | 917.0 | 4.84× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,625.0 | 542.0 | 4.84× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,625.0 | 542.0 | 4.84× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,383.3 | 285.5 | 4.85× faster |
| vecdot | 3 elements | 467.9 | 96.5 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,416.0 | 292.0 | 4.85× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,416.5 | 292.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,558.3 | 320.9 | 4.86× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,416.5 | 291.5 | 4.86× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,833.0 | 583.0 | 4.86× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,459.0 | 916.5 | 4.87× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,520.5 | 312.5 | 4.87× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,416.0 | 291.0 | 4.87× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,416.0 | 291.0 | 4.87× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 708.0 | 145.5 | 4.87× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,041.5 | 625.0 | 4.87× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,416.5 | 291.0 | 4.87× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,417.0 | 291.0 | 4.87× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,250.0 | 667.0 | 4.87× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,062.5 | 833.0 | 4.88× faster |
| zeros like: dtype=float | 512 elements | 812.5 | 166.6 | 4.88× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 473.8 | 97.0 | 4.88× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,854.5 | 584.0 | 4.89× faster |
| 3D vector subtraction | existing row, tuple as right operand | 476.2 | 97.4 | 4.89× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,333.5 | 271.0 | 4.92× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,437.5 | 292.0 | 4.92× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,875.0 | 583.5 | 4.93× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,437.5 | 291.0 | 4.94× faster |
| repeat | 3 elements | 562.3 | 113.7 | 4.95× faster |
| zeros like: dtype=int | 512 elements | 825.0 | 166.7 | 4.95× faster |
| zeros like | 1,024 elements | 819.3 | 165.5 | 4.95× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,166.0 | 437.5 | 4.95× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,333.5 | 875.0 | 4.95× faster |
| 2D vector addition | existing row, tuple as left operand | 460.1 | 92.9 | 4.95× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,542.0 | 917.0 | 4.95× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 463.9 | 93.5 | 4.96× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,104.0 | 625.0 | 4.97× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,898.0 | 583.3 | 4.97× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,729.0 | 750.0 | 4.97× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,891.6 | 581.3 | 4.97× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,562.5 | 917.0 | 4.98× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,820.8 | 566.7 | 4.98× faster |
| mod | 1,024 elements | 5,203.6 | 1,042.2 | 4.99× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.5 | 292.0 | 4.99× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,917.0 | 584.0 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.5 | 292.0 | 4.99× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,458.5 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,375.0 | 875.0 | 5.00× faster |
| sum | 1,024 elements | 1,048.0 | 209.6 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 291.5 | 5.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,916.0 | 583.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.0 | 291.5 | 5.00× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 464.8 | 92.9 | 5.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,917.0 | 583.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,458.5 | 291.5 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.5 | 291.5 | 5.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,292.0 | 458.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,459.0 | 291.5 | 5.01× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,708.0 | 541.0 | 5.01× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,708.5 | 541.0 | 5.01× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| 3D vector subtraction | existing row, tuple as left operand | 479.8 | 95.7 | 5.01× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,459.0 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,459.0 | 291.0 | 5.01× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,396.0 | 875.0 | 5.02× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 478.0 | 94.9 | 5.04× faster |
| remainder | 1,024 elements | 5,245.5 | 1,041.2 | 5.04× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 29,731.2 | 5,883.4 | 5.05× faster |
| Output reuse: amin | 512 × 3, float64 | 6,645.8 | 1,312.5 | 5.06× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,958.5 | 584.0 | 5.07× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,258.4 | 445.8 | 5.07× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,479.5 | 292.0 | 5.07× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,479.5 | 292.0 | 5.07× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,479.5 | 292.0 | 5.07× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,479.5 | 292.0 | 5.07× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,479.5 | 292.0 | 5.07× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,479.5 | 292.0 | 5.07× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,375.0 | 271.0 | 5.07× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,750.0 | 542.0 | 5.07× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,959.0 | 583.0 | 5.08× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,750.0 | 541.0 | 5.08× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,917.0 | 375.0 | 5.11× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 11,083.5 | 2,167.0 | 5.11× faster |
| 3D vector addition | existing row, tuple as left operand | 483.6 | 94.3 | 5.13× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 291.5 | 5.15× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,791.5 | 542.0 | 5.15× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 291.0 | 5.15× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 291.0 | 5.15× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,521.0 | 875.0 | 5.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,292.0 | 250.0 | 5.17× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,916.5 | 1,917.0 | 5.17× faster |
| Arguments: take clip | 512 × 3, float64 | 4,470.9 | 862.5 | 5.18× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 30,302.1 | 5,833.3 | 5.19× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,647.9 | 316.7 | 5.20× faster |
| integer operator.matmul | 3 elements, int64 | 495.2 | 95.1 | 5.21× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,520.5 | 292.0 | 5.21× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,520.5 | 292.0 | 5.21× faster |
| Output reuse: round | 8 × 3, float64 | 629.2 | 120.8 | 5.21× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,042.0 | 583.0 | 5.22× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 783.3 | 150.0 | 5.22× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,021.0 | 1,916.0 | 5.23× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,417.0 | 270.5 | 5.24× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,709.0 | 708.0 | 5.24× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,584.0 | 875.0 | 5.24× faster |
| amax | 1,024 elements | 917.5 | 175.1 | 5.24× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,812.5 | 345.9 | 5.24× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,062.5 | 584.0 | 5.24× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,312.5 | 250.0 | 5.25× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,312.5 | 250.0 | 5.25× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,541.5 | 292.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,541.5 | 292.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| flatnonzero | 1,024 elements | 2,632.1 | 497.9 | 5.29× faster |
| clip | 1,024 elements | 1,884.0 | 356.2 | 5.29× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,542.0 | 291.5 | 5.29× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,541.0 | 291.0 | 5.30× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,541.5 | 291.0 | 5.30× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,541.5 | 291.0 | 5.30× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,541.5 | 291.0 | 5.30× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 291.0 | 5.30× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,437.5 | 458.5 | 5.32× faster |
| 2D vector cross product | pre-existing rows | 304.8 | 57.2 | 5.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,333.0 | 250.0 | 5.33× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,666.5 | 875.0 | 5.33× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,667.0 | 500.0 | 5.33× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,667.0 | 500.0 | 5.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 667.0 | 125.0 | 5.34× faster |
| nonzero | 1,024 elements | 2,387.1 | 447.3 | 5.34× faster |
| Output reuse: stack | 512 × 3, float64 | 6,125.0 | 1,141.7 | 5.36× faster |
| Array method: all | 3 elements | 639.5 | 119.1 | 5.37× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,510.4 | 281.2 | 5.37× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,645.5 | 1,791.0 | 5.39× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,425.0 | 450.0 | 5.39× faster |
| Array method: any | 1,024 elements | 1,131.7 | 210.0 | 5.39× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.5 | 270.5 | 5.39× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,937.5 | 542.0 | 5.42× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,583.0 | 292.0 | 5.42× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,500.0 | 459.0 | 5.45× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,458.0 | 1,000.0 | 5.46× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,334.0 | 791.5 | 5.48× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,833.0 | 1,792.0 | 5.49× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,354.5 | 792.0 | 5.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,750.0 | 500.0 | 5.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,375.0 | 250.0 | 5.50× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,512.5 | 275.0 | 5.50× faster |
| zeros like: dtype=bool | 512 elements | 758.4 | 137.5 | 5.52× faster |
| interp.unordered | 1,024 elements | 52,047.9 | 9,421.7 | 5.52× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,417.0 | 437.5 | 5.52× faster |
| random.randint | 1,024 elements | 8,487.7 | 1,534.6 | 5.53× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,525.0 | 275.0 | 5.55× faster |
| ravel multi index | 1,024 elements | 3,610.0 | 648.3 | 5.57× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,835.4 | 508.3 | 5.58× faster |
| zeros like: dtype=float | 8 elements | 720.8 | 129.2 | 5.58× faster |
| zeros like: dtype=bool | 8 elements | 720.8 | 129.2 | 5.58× faster |
| zeros like: dtype=int | 8 elements | 722.9 | 129.2 | 5.60× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,520.5 | 270.5 | 5.62× faster |
| linspace: dtype=float64 | 512 samples | 3,033.3 | 537.5 | 5.64× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,416.0 | 250.0 | 5.66× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,416.0 | 250.0 | 5.66× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,417.0 | 250.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,417.0 | 250.0 | 5.67× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| rad2deg | 1,024 elements | 1,283.1 | 226.1 | 5.67× faster |
| degrees | 1,024 elements | 1,282.1 | 225.7 | 5.68× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,375.0 | 417.0 | 5.70× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,541.5 | 270.5 | 5.70× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,666.0 | 292.0 | 5.71× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,854.5 | 500.0 | 5.71× faster |
| radians | 1,024 elements | 1,283.5 | 224.7 | 5.71× faster |
| deg2rad | 1,024 elements | 1,282.4 | 223.9 | 5.73× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,062.5 | 708.0 | 5.74× faster |
| Array method: mean | 3 elements | 1,184.6 | 206.0 | 5.75× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 520.5 | 5.76× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,747.9 | 650.0 | 5.77× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 10,583.0 | 1,834.0 | 5.77× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,125.0 | 541.0 | 5.78× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,429.2 | 766.7 | 5.78× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,077.1 | 1,225.0 | 5.78× faster |
| tile | 1,024 elements | 1,889.2 | 324.8 | 5.82× faster |
| fabs | 1,024 elements | 1,287.5 | 221.0 | 5.83× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.0 | 250.0 | 5.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.0 | 250.0 | 5.83× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,916.5 | 500.0 | 5.83× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.5 | 250.0 | 5.83× faster |
| argmax | 3 elements | 607.3 | 103.7 | 5.86× faster |
| argwhere | 1,024 elements | 3,743.9 | 637.7 | 5.87× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,459.0 | 417.0 | 5.90× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,459.0 | 417.0 | 5.90× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,458.0 | 416.0 | 5.91× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,479.5 | 250.0 | 5.92× faster |
| argmin | 3 elements | 614.6 | 103.8 | 5.92× faster |
| in-place floor divide | 3 elements | 500.0 | 84.0 | 5.95× faster |
| in-place left shift | 3 elements | 500.0 | 84.0 | 5.95× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,175.0 | 364.6 | 5.97× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,479.5 | 583.0 | 5.97× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,214.6 | 370.9 | 5.97× faster |
| inner | 3 elements | 469.4 | 78.5 | 5.98× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 584.0 | 5.99× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 417.0 | 6.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,250.0 | 542.0 | 6.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,500.0 | 250.0 | 6.00× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,200.0 | 200.0 | 6.00× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,766.7 | 293.8 | 6.01× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,412.5 | 400.0 | 6.03× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,020.5 | 666.5 | 6.03× faster |
| unique: return index | 512 elements | 13,612.5 | 2,254.2 | 6.04× faster |
| Output reuse: sum | 8 × 3, float64 | 1,183.3 | 195.9 | 6.04× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,520.5 | 417.0 | 6.04× faster |
| operator.matmul | 3 elements | 510.4 | 84.4 | 6.05× faster |
| Output reuse: radians | 512 × 3, float64 | 1,766.7 | 291.7 | 6.06× faster |
| searchsorted | 3 elements | 571.0 | 94.0 | 6.07× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,041.0 | 500.0 | 6.08× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,572.9 | 423.0 | 6.08× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 6,084.0 | 1,000.0 | 6.08× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 6,104.5 | 1,000.0 | 6.10× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 945.8 | 154.2 | 6.13× faster |
| around | 3 elements | 619.6 | 101.0 | 6.13× faster |
| hstack | 3 elements | 827.3 | 134.1 | 6.17× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,370.9 | 539.6 | 6.25× faster |
| argsort | 3 elements, non-monotonic | 713.5 | 113.7 | 6.28× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,625.0 | 416.5 | 6.30× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,167.0 | 500.0 | 6.33× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,437.5 | 542.0 | 6.34× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,645.5 | 417.0 | 6.34× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,333.0 | 209.0 | 6.38× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,333.0 | 208.0 | 6.41× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,667.0 | 416.0 | 6.41× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,208.0 | 500.0 | 6.42× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,123.0 | 175.0 | 6.42× faster |
| linspace: dtype=int64 | 512 samples | 3,752.1 | 583.3 | 6.43× faster |
| Output reuse: prod | 8 × 3, float64 | 1,154.1 | 179.2 | 6.44× faster |
| mean | 1,024 elements | 1,573.1 | 243.8 | 6.45× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,959.0 | 458.0 | 6.46× faster |
| Output reuse: amax | 8 × 3, float64 | 1,229.1 | 189.6 | 6.48× faster |
| Output reuse: remainder | 512 × 3, float64 | 8,685.4 | 1,337.5 | 6.49× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,708.0 | 416.5 | 6.50× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,635.4 | 250.0 | 6.54× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,629.2 | 858.3 | 6.56× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,729.5 | 416.0 | 6.56× faster |
| dot | 3 elements | 363.0 | 55.2 | 6.58× faster |
| 3D vector dot product | pre-existing rows | 363.8 | 55.3 | 6.58× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 209.0 | 6.58× faster |
| diagflat | 32 elements | 2,441.5 | 369.2 | 6.61× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,041.5 | 458.0 | 6.64× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,708.0 | 708.0 | 6.65× faster |
| 2D vector dot product | pre-existing rows | 362.8 | 54.5 | 6.66× faster |
| unique: return index | 8 elements | 2,612.5 | 391.6 | 6.67× faster |
| Output reuse: logical xor | 8 × 3, float64 | 918.7 | 137.5 | 6.68× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,062.5 | 458.0 | 6.69× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,860.4 | 1,175.0 | 6.69× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,395.5 | 208.5 | 6.69× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,229.1 | 781.2 | 6.69× faster |
| Output reuse: amin | 8 × 3, float64 | 1,229.2 | 183.3 | 6.71× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,541.0 | 229.5 | 6.71× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,541.0 | 229.5 | 6.71× faster |
| Output reuse: logical and | 8 × 3, float64 | 925.0 | 137.5 | 6.73× faster |
| ones | 3 elements | 540.2 | 80.2 | 6.74× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,250.0 | 479.5 | 6.78× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,417.0 | 209.0 | 6.78× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,417.0 | 208.5 | 6.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,417.0 | 208.0 | 6.81× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,417.0 | 208.0 | 6.81× faster |
| Output reuse: all | 512 × 3, float64 | 4,491.7 | 658.4 | 6.82× faster |
| Output reuse: all | 8 × 3, float64 | 1,170.8 | 170.9 | 6.85× faster |
| Output reuse: any | 8 × 3, float64 | 1,170.8 | 170.9 | 6.85× faster |
| Output reuse: take | 8 × 3, float64 | 1,031.2 | 150.0 | 6.87× faster |
| Arguments: unique options | 512 elements | 20,304.2 | 2,943.8 | 6.90× faster |
| Output reuse: logical or | 8 × 3, float64 | 922.9 | 133.3 | 6.92× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,500.0 | 792.0 | 6.94× faster |
| ones like | 3 elements | 692.9 | 99.6 | 6.96× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 5,521.5 | 792.0 | 6.97× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.0 | 209.0 | 6.98× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,459.0 | 209.0 | 6.98× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.0 | 208.5 | 6.99× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,042.0 | 292.0 | 6.99× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,917.0 | 417.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,312.5 | 187.5 | 7.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,750.0 | 250.0 | 7.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,750.0 | 250.0 | 7.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.5 | 208.0 | 7.01× faster |
| round | 3 elements | 590.1 | 84.1 | 7.02× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,062.5 | 292.0 | 7.06× faster |
| Output reuse: fabs | 512 × 3, float64 | 1,766.7 | 250.0 | 7.07× faster |
| isclose | 1,024 elements | 9,630.8 | 1,362.7 | 7.07× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,542.0 | 500.0 | 7.08× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,812.5 | 1,808.3 | 7.09× faster |
| 3D vector squared length | pre-existing rows | 380.9 | 53.7 | 7.09× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,958.0 | 417.0 | 7.09× faster |
| squared length | 3 elements | 380.3 | 53.6 | 7.10× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,250.0 | 458.0 | 7.10× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,667.0 | 375.0 | 7.11× faster |
| 2D vector squared length | pre-existing rows | 380.1 | 53.2 | 7.14× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,477.1 | 1,737.5 | 7.18× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,158.3 | 300.0 | 7.19× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,552.0 | 1,741.7 | 7.21× faster |
| argmin | 1,024 elements | 1,296.0 | 179.8 | 7.21× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 208.0 | 7.21× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,125.0 | 709.0 | 7.23× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,125.0 | 708.5 | 7.23× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 5,729.5 | 791.5 | 7.24× faster |
| linspace: dtype=bool | 512 samples | 3,408.3 | 470.8 | 7.24× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,333.0 | 459.0 | 7.26× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,483.3 | 341.7 | 7.27× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,464.6 | 337.5 | 7.30× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 50,093.7 | 6,785.5 | 7.38× faster |
| cumsum | 3 elements | 835.2 | 112.5 | 7.42× faster |
| allclose | 1,024 elements | 10,634.6 | 1,430.2 | 7.44× faster |
| linspace: dtype=int64 | 8 samples | 3,006.3 | 400.0 | 7.52× faster |
| outer | 3 elements | 1,076.9 | 143.1 | 7.53× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,829.2 | 375.0 | 7.54× faster |
| linspace: dtype=float64 | 8 samples | 2,591.7 | 341.7 | 7.58× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,485.4 | 195.8 | 7.59× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,518.7 | 200.0 | 7.59× faster |
| ptp | 3 elements | 1,300.2 | 171.2 | 7.59× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,770.5 | 625.0 | 7.63× faster |
| vector norm: ord=1, axis=0 | 8 elements | 958.3 | 125.0 | 7.67× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,833.0 | 1,542.0 | 7.67× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,895.5 | 375.0 | 7.72× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,541.5 | 458.0 | 7.73× faster |
| Array protocol: contains | 1,024 int64 elements | 1,153.4 | 149.1 | 7.74× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,229.5 | 417.0 | 7.74× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,292.0 | 166.5 | 7.76× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,250.0 | 417.0 | 7.79× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,016.6 | 2,695.8 | 7.80× faster |
| Output reuse: isneginf | 8 × 3, float64 | 812.5 | 104.1 | 7.80× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,583.0 | 459.0 | 7.81× faster |
| Arguments: interp period | 8 elements | 5,425.0 | 691.7 | 7.84× faster |
| nansum | 1,024 elements, finite/NaN | 4,167.1 | 529.8 | 7.87× faster |
| isposinf | 1,024 elements | 1,480.8 | 187.3 | 7.91× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,292.0 | 416.0 | 7.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,625.0 | 458.0 | 7.91× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,333.0 | 167.0 | 7.98× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,000.0 | 250.0 | 8.00× faster |
| Arguments: index memoryview | 8 × 3, float64 | 970.8 | 120.8 | 8.04× faster |
| outer | 1,024 elements | 8,603.5 | 1,068.7 | 8.05× faster |
| squared distance | 3 elements | 621.2 | 76.9 | 8.08× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,042.0 | 375.0 | 8.11× faster |
| random.uniform | 3 elements | 1,080.6 | 132.7 | 8.14× faster |
| 3D vector squared distance | pre-existing rows | 629.7 | 77.3 | 8.15× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,875.0 | 229.5 | 8.17× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,708.0 | 209.0 | 8.17× faster |
| zeros like | 3 elements | 634.5 | 77.1 | 8.23× faster |
| linspace: retstep=True | 512 samples | 2,850.0 | 345.9 | 8.24× faster |
| var | 1,024 elements | 5,168.3 | 626.5 | 8.25× faster |
| diagflat | 3 elements | 2,165.0 | 261.9 | 8.27× faster |
| std | 1,024 elements | 5,460.6 | 658.1 | 8.30× faster |
| cross | 1,024 × 3 | 14,940.8 | 1,798.2 | 8.31× faster |
| prod | 3 elements | 850.2 | 102.3 | 8.31× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,125.0 | 375.0 | 8.33× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,650.0 | 198.0 | 8.33× faster |
| Output reuse: any | 512 × 3, float64 | 4,175.0 | 500.0 | 8.35× faster |
| linspace: endpoint=False | 512 samples | 2,650.0 | 316.7 | 8.37× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,641.6 | 195.8 | 8.38× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,145.5 | 375.0 | 8.39× faster |
| linspace: dtype=bool | 8 samples | 2,766.7 | 329.2 | 8.40× faster |
| 2D vector squared distance | pre-existing rows | 626.6 | 74.4 | 8.42× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,466.7 | 645.8 | 8.47× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,235.4 | 145.9 | 8.47× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,688.0 | 1,375.0 | 8.50× faster |
| indices | 2 × 2 | 1,520.4 | 178.3 | 8.53× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,209.0 | 375.0 | 8.56× faster |
| isneginf | 3 elements | 793.5 | 92.3 | 8.60× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,437.5 | 167.0 | 8.61× faster |
| in-place floor divide | 1,024 elements | 1,792.0 | 208.0 | 8.62× faster |
| cumprod | 3 elements | 820.6 | 94.7 | 8.67× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,158.3 | 133.4 | 8.68× faster |
| linspace: retstep=True | 8 samples | 2,435.5 | 279.2 | 8.72× faster |
| any | 3 elements | 1,105.2 | 126.0 | 8.77× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,100.0 | 125.0 | 8.80× faster |
| Output reuse: take | 512 × 3, float64 | 3,912.5 | 441.7 | 8.86× faster |
| linspace: endpoint=False | 8 samples | 2,229.2 | 250.0 | 8.92× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,000.0 | 667.0 | 9.00× faster |
| distance | 3 elements | 954.3 | 105.1 | 9.08× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,167.0 | 458.5 | 9.09× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 20,245.8 | 2,225.0 | 9.10× faster |
| 3D vector distance | pre-existing rows | 963.9 | 105.2 | 9.16× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,291.5 | 250.0 | 9.17× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,208.0 | 459.0 | 9.17× faster |
| interp.periodic | 3 elements | 5,153.3 | 561.0 | 9.19× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,312.5 | 250.0 | 9.25× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,200.0 | 129.1 | 9.30× faster |
| 2D vector distance | pre-existing rows | 964.8 | 102.5 | 9.41× faster |
| linspace | 1,024 elements | 2,993.4 | 313.9 | 9.54× faster |
| amax | 3 elements | 825.7 | 86.4 | 9.56× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,350.0 | 350.0 | 9.57× faster |
| sum | 3 elements | 852.5 | 88.9 | 9.59× faster |
| amin | 3 elements | 823.3 | 85.5 | 9.63× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,170.9 | 225.0 | 9.65× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,183.4 | 225.0 | 9.70× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,520.5 | 666.0 | 9.79× faster |
| clip | 3 elements | 1,155.8 | 117.8 | 9.81× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,458.0 | 250.0 | 9.83× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,145.5 | 625.0 | 9.83× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,250.0 | 625.0 | 10.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,270.5 | 625.0 | 10.03× faster |
| roll | 1,024 elements | 3,505.8 | 348.3 | 10.07× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,292.0 | 625.0 | 10.07× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,708.5 | 167.0 | 10.23× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,479.5 | 625.0 | 10.37× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,541.5 | 625.0 | 10.47× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,541.5 | 625.0 | 10.47× faster |
| Output reuse: mean | 8 × 3, float64 | 2,097.9 | 200.0 | 10.49× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,050.0 | 100.0 | 10.50× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,800.0 | 170.9 | 10.53× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,381.3 | 679.1 | 10.87× faster |
| linalg.norm | 3 elements | 671.5 | 61.7 | 10.88× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,683.4 | 154.2 | 10.92× faster |
| isposinf | 3 elements | 1,006.2 | 91.3 | 11.02× faster |
| 3D vector length (norm) | pre-existing rows | 682.9 | 61.7 | 11.07× faster |
| mean | 3 elements | 1,365.6 | 123.3 | 11.08× faster |
| 2D vector length (norm) | pre-existing rows | 681.9 | 60.7 | 11.23× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,395.5 | 208.0 | 11.52× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,395.5 | 208.0 | 11.52× faster |
| nansum | 3 elements, finite/NaN | 2,103.5 | 182.5 | 11.53× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,787.5 | 1,262.5 | 11.71× faster |
| random.randint | 3 elements | 2,195.0 | 185.8 | 11.81× faster |
| interp | 1,024 elements | 4,941.5 | 415.8 | 11.88× faster |
| any | 1,024 elements | 1,501.9 | 126.2 | 11.90× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,875.0 | 479.5 | 12.25× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,500.0 | 120.8 | 12.42× faster |
| Output reuse: var | 8 × 3, float64 | 5,075.0 | 404.2 | 12.56× faster |
| all | 3 elements | 1,070.7 | 85.1 | 12.58× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,875.0 | 459.0 | 12.80× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,572.9 | 200.0 | 12.86× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,895.5 | 458.0 | 12.87× faster |
| unique: return counts | 8 elements | 4,447.9 | 343.8 | 12.94× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,937.5 | 458.0 | 12.96× faster |
| linalg.det | 3 × 3 | 1,434.5 | 110.4 | 12.99× faster |
| determinant | 3 × 3 | 1,435.1 | 110.4 | 13.00× faster |
| roll | 3 elements | 3,276.5 | 249.8 | 13.12× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,712.5 | 2,325.0 | 13.21× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,167.0 | 458.0 | 13.47× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,229.5 | 459.0 | 13.57× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,229.0 | 458.5 | 13.59× faster |
| Output reuse: std | 8 × 3, float64 | 5,387.5 | 395.8 | 13.61× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,250.0 | 459.0 | 13.62× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 31,287.5 | 2,295.9 | 13.63× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,629.1 | 558.3 | 13.66× faster |
| argwhere | 3 elements | 1,256.8 | 91.3 | 13.77× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,868.8 | 133.3 | 14.02× faster |
| tile | 3 elements | 1,621.7 | 115.4 | 14.05× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,270.5 | 375.0 | 14.05× faster |
| linspace | 3 elements | 2,264.2 | 160.9 | 14.07× faster |
| normalize | 3 elements | 1,073.9 | 76.1 | 14.11× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 208.0 | 14.42× faster |
| Arguments: unique equal nan | 8 elements | 4,387.5 | 304.2 | 14.42× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,733.3 | 2,329.2 | 14.48× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,041.0 | 209.0 | 14.55× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,041.5 | 209.0 | 14.55× faster |
| 3D vector normalization | pre-existing rows | 1,120.3 | 76.4 | 14.66× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,499.5 | 375.0 | 14.67× faster |
| 2D vector normalization | pre-existing rows | 1,116.7 | 75.0 | 14.89× faster |
| Arguments: unique options | 8 elements | 7,602.1 | 500.0 | 15.20× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,218.8 | 341.6 | 15.28× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,750.0 | 375.0 | 15.33× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,500.0 | 354.5 | 15.51× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,833.5 | 375.0 | 15.56× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,864.6 | 439.6 | 15.62× faster |
| Output reuse: ptp | 512 × 3, float64 | 12,754.1 | 814.6 | 15.66× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,931.3 | 441.6 | 15.70× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 4,937.0 | 312.5 | 15.80× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,423.0 | 1,716.7 | 15.97× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,406.2 | 1,714.6 | 15.98× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,333.0 | 208.0 | 16.02× faster |
| Arguments: var correction | 8 × 3, float64 | 5,208.3 | 325.0 | 16.03× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,337.5 | 145.8 | 16.03× faster |
| nanmin | 3 elements, finite/NaN | 1,515.0 | 94.2 | 16.08× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,041.0 | 312.5 | 16.13× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,458.0 | 333.0 | 16.39× faster |
| nanmax | 3 elements, finite/NaN | 1,513.1 | 91.5 | 16.54× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,809.0 | 1,664.2 | 16.71× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,329.2 | 1,687.5 | 16.79× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,625.0 | 333.0 | 16.89× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,514.5 | 1,685.4 | 16.92× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,064.6 | 295.9 | 17.12× faster |
| random.seed | seed value | 1,511.3 | 87.9 | 17.19× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,585.4 | 320.9 | 17.41× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,797.9 | 1,445.8 | 17.84× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,206.3 | 1,447.9 | 18.10× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,412.6 | 295.8 | 18.30× faster |
| Arguments: std correction | 8 × 3, float64 | 5,487.5 | 298.0 | 18.41× faster |
| Array protocol: contains | 3 int64 elements | 951.5 | 51.4 | 18.51× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,510.4 | 1,412.5 | 18.77× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,654.2 | 1,416.7 | 18.81× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,454.2 | 695.8 | 19.34× faster |
| unique | 3 elements | 3,708.0 | 185.0 | 20.04× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 51,531.2 | 2,298.0 | 22.42× faster |
| unique | 1,024 elements | 13,638.8 | 519.8 | 26.24× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 16,016.7 | 591.6 | 27.07× faster |
| sort | 1,024 elements, non-monotonic, repeated | 37,197.9 | 1,298.1 | 28.66× faster |
| unique: axis=0, return index | 8 × 2 | 13,002.1 | 429.1 | 30.30× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 18,131.2 | 591.6 | 30.65× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 172,331.2 | 5,412.5 | 31.84× faster |
| unique: axis=0, return counts | 512 × 2 | 126,098.0 | 3,960.4 | 31.84× faster |
| unique: axis=0, return counts | 8 × 2 | 14,764.5 | 433.4 | 34.07× faster |
| isclose | 3 elements | 7,422.3 | 216.5 | 34.28× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 141,068.8 | 4,025.0 | 35.05× faster |
| std | 3 elements | 4,708.5 | 125.8 | 37.43× faster |
| unique: axis=0, return index | 512 × 2 | 133,370.8 | 3,441.6 | 38.75× faster |
| var | 3 elements | 4,395.4 | 94.4 | 46.56× faster |
| allclose | 3 elements | 8,313.8 | 127.1 | 65.41× faster |
| cross | 3 elements | 9,554.0 | 80.7 | 118.39× faster |
| 3D vector cross product | pre-existing rows | 9,566.9 | 80.7 | 118.55× faster |
| Array protocol: repr | 3 int64 elements | 10,047.9 | 81.5 | 123.29× faster |
| coplanar | 4 points | 11,711.7 | 49.2 | 238.04× faster |
| coplanar | 1,024 points | 692,595.4 | 1,083.1 | 639.46× faster |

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
