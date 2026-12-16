# nvarray full benchmark (amd64, windows)

**2026-12-16 07:13 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1993/1997**
Median nvarray vs NumPy: **3.43× faster** · Average nvarray vs NumPy: **5.58× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| ascontiguousarray **NumPy wins** | 1,024 elements | 97.0 | 100.0 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 98.5 | 101.0 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 97.5 | 99.5 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 97.5 | 99.5 | 1.02× slower |
| Array method: tobytes | 1,024 elements | 238.7 | 238.4 | 1.00× faster |
| Array protocol: len | 3 int64 elements | 55.8 | 53.9 | 1.04× faster |
| Array protocol: len | 1,024 int64 elements | 56.0 | 53.8 | 1.04× faster |
| Array method: tobytes | 3 elements | 102.4 | 98.1 | 1.04× faster |
| Output reuse: log | 512 × 3, float64 | 8,090.0 | 7,730.0 | 1.05× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 20,935.0 | 19,785.0 | 1.06× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Output reuse: tan | 512 × 3, float64 | 6,450.0 | 6,010.0 | 1.07× faster |
| Output reuse: power | 512 × 3, float64 | 28,165.0 | 26,150.0 | 1.08× faster |
| Output reuse: sinh | 512 × 3, float64 | 12,490.0 | 11,530.0 | 1.08× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,940.0 | 9,160.0 | 1.09× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,460.0 | 8,700.0 | 1.09× faster |
| Output reuse: log1p | 512 × 3, float64 | 10,380.0 | 9,510.0 | 1.09× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 28,115.0 | 25,705.0 | 1.09× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 84,621.0 | 77,170.0 | 1.10× faster |
| Output reuse: expm1 | 512 × 3, float64 | 9,380.0 | 8,550.0 | 1.10× faster |
| Output reuse: log2 | 512 × 3, float64 | 13,675.0 | 12,450.0 | 1.10× faster |
| Array method: tolist | 3 elements | 140.3 | 127.3 | 1.10× faster |
| expm1 | 1,024 elements | 6,275.5 | 5,660.0 | 1.11× faster |
| log1p | 1,024 elements | 7,587.0 | 6,837.0 | 1.11× faster |
| arcsinh | 1,024 elements | 18,409.0 | 16,521.5 | 1.11× faster |
| log2 | 1,024 elements | 9,048.5 | 8,103.5 | 1.12× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 74,205.0 | 66,383.5 | 1.12× faster |
| arcsin | 1,024 elements | 6,662.5 | 5,928.5 | 1.12× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,100.0 | 7,180.0 | 1.13× faster |
| Array method: tolist | 1,024 elements | 17,432.0 | 15,447.5 | 1.13× faster |
| log10 | 1,024 elements | 5,896.0 | 5,197.5 | 1.13× faster |
| sin out | 512 elements | 3,020.0 | 2,650.0 | 1.14× faster |
| log | 1,024 elements | 5,671.0 | 4,964.5 | 1.14× faster |
| Arguments: array copy | 8 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| Arguments: array copy | 512 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| sinh | 1,024 elements | 8,679.5 | 7,569.0 | 1.15× faster |
| Output reuse: cos | 512 × 3, float64 | 4,645.0 | 4,045.0 | 1.15× faster |
| Array protocol: reversed | 3 int64 elements | 347.2 | 301.6 | 1.15× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,709.2 | 2,350.7 | 1.15× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Output reuse: trunc | 512 × 3, float64 | 890.0 | 765.0 | 1.16× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 53,755.5 | 45,064.0 | 1.19× faster |
| trunc | 1,024 elements | 897.5 | 749.0 | 1.20× faster |
| exp | 1,024 elements | 5,694.5 | 4,751.5 | 1.20× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| arctan | 1,024 elements | 5,905.5 | 4,904.0 | 1.20× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 68,790.5 | 57,097.5 | 1.20× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,300.0 | 1,900.0 | 1.21× faster |
| Output reuse: log10 | 512 × 3, float64 | 8,540.0 | 7,020.0 | 1.22× faster |
| Output reuse: exp | 512 × 3, float64 | 9,030.0 | 7,400.0 | 1.22× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| Output reuse: sin | 512 × 3, float64 | 4,955.0 | 4,040.0 | 1.23× faster |
| Array method: reshape | 1,024 elements | 221.2 | 179.9 | 1.23× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Array method: tolist.rows | 3 × 3 float64 | 202.0 | 163.5 | 1.24× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,660.0 | 1,340.0 | 1.24× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| Array method: transpose | 3 elements | 245.0 | 195.0 | 1.26× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 810.0 | 640.0 | 1.27× faster |
| Array method: transpose | 1,024 elements | 260.0 | 203.0 | 1.28× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 1,000.0 | 1.30× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,050.0 | 800.0 | 1.31× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 14,350.0 | 10,810.0 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| vector norm: ord=3, axis=0 | 512 elements | 14,590.0 | 10,920.0 | 1.34× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 163.5 | 121.5 | 1.35× faster |
| float64 | scalar 1,024 | 131.5 | 97.5 | 1.35× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,700.0 | 2,000.0 | 1.35× faster |
| maximum | 1,024 elements | 828.2 | 601.3 | 1.38× faster |
| logical not | 1,024 elements | 1,224.4 | 875.1 | 1.40× faster |
| Array method: reshape | 3 elements | 225.0 | 160.8 | 1.40× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| ceil | 1,024 elements | 759.9 | 542.5 | 1.40× faster |
| minimum | 1,024 elements | 840.6 | 599.8 | 1.40× faster |
| Arguments: bincount weights | 512 elements | 1,240.0 | 880.0 | 1.41× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 3,400.0 | 1.41× faster |
| floor | 1,024 elements | 768.3 | 540.8 | 1.42× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,434.6 | 2,411.7 | 1.42× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| Output reuse: sinh | 8 × 3, float64 | 590.0 | 410.0 | 1.44× faster |
| isnan | 1,024 elements | 726.5 | 504.5 | 1.44× faster |
| Output reuse: ceil | 512 × 3, float64 | 840.0 | 575.0 | 1.46× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 5,100.0 | 3,400.0 | 1.50× faster |
| float64 | scalar 3 | 138.0 | 92.0 | 1.50× faster |
| integer maximum | 1,024 elements, int64 | 815.0 | 542.0 | 1.50× faster |
| Output reuse: arcsin | 8 × 3, float64 | 560.0 | 370.0 | 1.51× faster |
| Output reuse: floor | 512 × 3, float64 | 875.0 | 575.0 | 1.52× faster |
| power | 3 elements | 495.2 | 324.3 | 1.53× faster |
| pow | 3 elements | 492.9 | 322.5 | 1.53× faster |
| add | 3 elements | 436.6 | 281.8 | 1.55× faster |
| sqrt | 1,024 elements | 1,202.6 | 772.4 | 1.56× faster |
| integer minimum | 1,024 elements, int64 | 859.4 | 547.7 | 1.57× faster |
| sqrt out | 512 elements | 850.0 | 540.0 | 1.57× faster |
| Output reuse: log2 | 8 × 3, float64 | 600.0 | 380.0 | 1.58× faster |
| multiply | 3 elements | 430.2 | 270.1 | 1.59× faster |
| isfinite | 1,024 elements | 762.0 | 476.5 | 1.60× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| iterable | 1,024 elements | 145.0 | 90.5 | 1.60× faster |
| Array method: ravel | 1,024 elements | 151.6 | 94.2 | 1.61× faster |
| Arguments: empty like shape | 8 × 3, float64 | 435.0 | 270.0 | 1.61× faster |
| Output reuse: log1p | 8 × 3, float64 | 580.0 | 360.0 | 1.61× faster |
| Array method: ravel | 3 elements | 153.1 | 94.8 | 1.61× faster |
| iterable | 3 elements | 141.5 | 87.5 | 1.62× faster |
| Output reuse: expm1 | 8 × 3, float64 | 550.0 | 340.0 | 1.62× faster |
| subtract | 3 elements | 427.0 | 261.6 | 1.63× faster |
| Output reuse: signbit | 512 × 3, float64 | 670.0 | 410.0 | 1.63× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,800.0 | 1,100.0 | 1.64× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,590.0 | 970.0 | 1.64× faster |
| mod | 3 elements | 472.2 | 284.3 | 1.66× faster |
| fmin | 1,024 elements | 869.0 | 522.5 | 1.66× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,500.0 | 900.0 | 1.67× faster |
| in-place floor divide | 1,024 elements | 2,500.0 | 1,500.0 | 1.67× faster |
| Output reuse: divide | 512 × 3, float64 | 1,570.0 | 940.0 | 1.67× faster |
| trunc | 3 elements | 407.0 | 242.0 | 1.68× faster |
| remainder | 3 elements | 474.6 | 282.0 | 1.68× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 1,900.0 | 1.68× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,000.0 | 1.70× faster |
| Output reuse: power | 8 × 3, float64 | 1,125.0 | 660.0 | 1.70× faster |
| Output reuse: isnan | 512 × 3, float64 | 700.0 | 410.0 | 1.71× faster |
| fmax | 1,024 elements | 893.0 | 520.5 | 1.72× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,450.0 | 2,000.0 | 1.72× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,330.0 | 770.0 | 1.73× faster |
| fmin.different | 1,024 elements | 827.5 | 479.0 | 1.73× faster |
| frombuffer.writable | 1,024 elements | 228.5 | 132.0 | 1.73× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,990.0 | 4,035.0 | 1.73× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,900.0 | 3,400.0 | 1.74× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,900.0 | 1.74× faster |
| Output reuse: arctan | 8 × 3, float64 | 540.0 | 310.0 | 1.74× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| Arguments: empty like shape | 512 × 3, float64 | 490.0 | 280.0 | 1.75× faster |
| nvarray | 3 elements | 190.2 | 108.5 | 1.75× faster |
| zeros | 3 elements | 192.5 | 109.8 | 1.75× faster |
| Output reuse: degrees | 8 × 3, float64 | 440.0 | 250.0 | 1.76× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,340.0 | 760.0 | 1.76× faster |
| Output reuse: exp | 8 × 3, float64 | 530.0 | 300.0 | 1.77× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| Output reuse: clip | 512 × 3, float64 | 2,980.0 | 1,675.0 | 1.78× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,100.0 | 2,300.0 | 1.78× faster |
| divide | 1,024 elements | 1,034.5 | 579.5 | 1.79× faster |
| empty | 3 elements | 193.6 | 108.4 | 1.79× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,095.0 | 610.0 | 1.80× faster |
| Output reuse: negative | 512 × 3, float64 | 790.0 | 440.0 | 1.80× faster |
| fabs | 3 elements | 396.0 | 220.5 | 1.80× faster |
| negative | 1,024 elements | 737.6 | 410.5 | 1.80× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 6,200.0 | 3,450.0 | 1.80× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 28,090.0 | 15,630.0 | 1.80× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,800.0 | 1,000.0 | 1.80× faster |
| Output reuse: log10 | 8 × 3, float64 | 540.0 | 300.0 | 1.80× faster |
| floor divide | 3 elements | 471.8 | 261.6 | 1.80× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,800.0 | 2,100.0 | 1.81× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 29,155.0 | 16,110.0 | 1.81× faster |
| 2D vector addition | pre-existing rows | 465.4 | 256.5 | 1.81× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 28,480.0 | 15,680.0 | 1.82× faster |
| integer true divide | 1,024 elements, int64 | 2,661.0 | 1,461.9 | 1.82× faster |
| Output reuse: tan | 8 × 3, float64 | 510.0 | 280.0 | 1.82× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,420.9 | 2,424.7 | 1.82× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,200.0 | 2,300.0 | 1.83× faster |
| Output reuse: square | 8 × 3, float64 | 420.0 | 230.0 | 1.83× faster |
| 3D vector addition | pre-existing rows | 476.4 | 260.5 | 1.83× faster |
| Arguments: argsort descending | 512 × 3, float64 | 13,820.0 | 7,555.0 | 1.83× faster |
| zeros | 1,024 elements | 338.7 | 185.1 | 1.83× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 9,900.0 | 5,400.0 | 1.83× faster |
| ndim | 1,024 elements | 209.0 | 114.0 | 1.83× faster |
| true divide | 1,024 elements | 1,061.8 | 578.7 | 1.83× faster |
| size | 3 elements | 247.0 | 134.5 | 1.84× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,900.0 | 1.84× faster |
| Arguments: sort descending | 512 × 3, float64 | 13,915.0 | 7,550.0 | 1.84× faster |
| Output reuse: cos | 8 × 3, float64 | 480.0 | 260.0 | 1.85× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 6,100.0 | 3,300.0 | 1.85× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 10,000.0 | 5,400.0 | 1.85× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,300.0 | 3,400.0 | 1.85× faster |
| size | 1,024 elements | 249.5 | 134.5 | 1.86× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,900.0 | 2,100.0 | 1.86× faster |
| integer absolute | 1,024 elements, int64 | 1,080.2 | 581.1 | 1.86× faster |
| arcsinh | 3 elements | 450.5 | 242.0 | 1.86× faster |
| Output reuse: log | 8 × 3, float64 | 540.0 | 290.0 | 1.86× faster |
| logical and | 1,024 elements | 1,610.2 | 860.9 | 1.87× faster |
| interp.periodic | 1,024 elements | 51,788.0 | 27,625.5 | 1.87× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,200.0 | 3,300.0 | 1.88× faster |
| ndim | 3 elements | 209.5 | 111.5 | 1.88× faster |
| integer abs | 1,024 elements, int64 | 1,094.2 | 581.1 | 1.88× faster |
| Output reuse: rint | 512 × 3, float64 | 840.0 | 445.0 | 1.89× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,800.0 | 1.89× faster |
| Output reuse: abs | 512 × 3, float64 | 850.0 | 450.0 | 1.89× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 24,000.0 | 12,700.0 | 1.89× faster |
| abs | 1,024 elements | 759.1 | 401.6 | 1.89× faster |
| Array protocol: pickle | 1,024 int64 elements | 7,390.6 | 3,902.5 | 1.89× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 1,900.0 | 1.89× faster |
| absolute | 1,024 elements | 761.0 | 401.5 | 1.90× faster |
| integer divide | 1,024 elements, int64 | 2,773.2 | 1,463.1 | 1.90× faster |
| Array method: min | 1,024 elements | 950.0 | 500.5 | 1.90× faster |
| linalg.norm | 1,024 elements | 1,696.2 | 892.0 | 1.90× faster |
| Output reuse: radians | 8 × 3, float64 | 440.0 | 230.0 | 1.91× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,150.0 | 5,300.0 | 1.92× faster |
| integer mod | 1,024 elements, int64 | 8,167.6 | 4,257.7 | 1.92× faster |
| less | 1,024 elements | 722.7 | 376.1 | 1.92× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,821.2 | 1,466.9 | 1.92× faster |
| integer remainder | 1,024 elements, int64 | 8,177.6 | 4,228.6 | 1.93× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 24,000.0 | 12,400.0 | 1.94× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 6,200.0 | 3,200.0 | 1.94× faster |
| greater | 1,024 elements | 728.7 | 376.1 | 1.94× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,256.1 | 4,251.9 | 1.94× faster |
| isscalar | 1,024 elements | 628.5 | 323.5 | 1.94× faster |
| greater equal | 1,024 elements | 733.5 | 377.4 | 1.94× faster |
| Array method: max | 1,024 elements | 939.3 | 482.4 | 1.95× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 2,000.0 | 1.95× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 2,000.0 | 1.95× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,150.0 | 5,200.0 | 1.95× faster |
| 2D vector component-wise multiplication | pre-existing rows | 483.9 | 247.0 | 1.96× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 990.0 | 505.0 | 1.96× faster |
| isscalar | 3 elements | 645.0 | 329.0 | 1.96× faster |
| empty like | 3 elements | 361.0 | 184.0 | 1.96× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 24,350.0 | 12,400.0 | 1.96× faster |
| Output reuse: arccos | 8 × 3, float64 | 550.0 | 280.0 | 1.96× faster |
| signbit | 1,024 elements | 728.0 | 370.5 | 1.96× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,130.1 | 574.3 | 1.97× faster |
| frombuffer.writable | 3 elements | 232.5 | 118.0 | 1.97× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,550.0 | 1,800.0 | 1.97× faster |
| equal | 1,024 elements | 739.0 | 374.5 | 1.97× faster |
| nvarray | 1,024 elements | 331.4 | 167.7 | 1.98× faster |
| empty | 1,024 elements | 240.5 | 121.1 | 1.99× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 24,400.0 | 12,250.0 | 1.99× faster |
| logical xor | 3 elements | 435.4 | 218.4 | 1.99× faster |
| subtract | 1,024 elements | 810.3 | 405.2 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,800.0 | 900.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,800.0 | 1,400.0 | 2.00× faster |
| Output reuse: isfinite | 512 × 3, float64 | 750.0 | 375.0 | 2.00× faster |
| Array protocol: unpickle | 3 int64 elements | 3,985.4 | 1,991.5 | 2.00× faster |
| integer add | 3 elements, int64 | 451.1 | 225.2 | 2.00× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,150.0 | 1,570.0 | 2.01× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,800.0 | 11,850.0 | 2.01× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,470.0 | 730.0 | 2.01× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,860.0 | 920.0 | 2.02× faster |
| 3D vector component-wise multiplication | pre-existing rows | 486.1 | 240.2 | 2.02× faster |
| mod | 1,024 elements | 15,201.5 | 7,485.4 | 2.03× faster |
| log1p | 3 elements | 395.5 | 194.5 | 2.03× faster |
| remainder | 1,024 elements | 15,212.0 | 7,475.5 | 2.03× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,800.0 | 2,350.0 | 2.04× faster |
| sin out | 8 elements | 450.0 | 220.0 | 2.05× faster |
| arctan | 3 elements | 386.5 | 188.5 | 2.05× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,500.0 | 9,500.0 | 2.05× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,900.0 | 1,900.0 | 2.05× faster |
| Output reuse: isinf | 512 × 3, float64 | 770.0 | 375.0 | 2.05× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,800.0 | 1,850.0 | 2.05× faster |
| log10 | 3 elements | 428.5 | 208.5 | 2.06× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,850.0 | 900.0 | 2.06× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,500.0 | 11,400.0 | 2.06× faster |
| sinh | 3 elements | 435.0 | 211.0 | 2.06× faster |
| expm1 | 3 elements | 406.0 | 196.5 | 2.07× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 448.6 | 217.0 | 2.07× faster |
| left shift | 3 elements | 427.2 | 206.6 | 2.07× faster |
| 3D vector subtraction | pre-existing rows | 492.0 | 237.8 | 2.07× faster |
| logical or | 3 elements | 437.0 | 211.1 | 2.07× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,450.0 | 700.0 | 2.07× faster |
| right shift | 3 elements | 426.7 | 205.6 | 2.08× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,400.0 | 2,600.0 | 2.08× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 24,200.0 | 11,650.0 | 2.08× faster |
| isinf | 1,024 elements | 758.5 | 365.0 | 2.08× faster |
| integer multiply | 3 elements, int64 | 424.7 | 203.9 | 2.08× faster |
| power | 1,024 elements | 18,306.0 | 8,787.2 | 2.08× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,500.0 | 3,600.0 | 2.08× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 7,100.0 | 3,400.0 | 2.09× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,550.0 | 5,050.0 | 2.09× faster |
| pow | 1,024 elements | 18,357.0 | 8,772.3 | 2.09× faster |
| exp | 3 elements | 420.0 | 200.5 | 2.09× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,500.0 | 3,100.0 | 2.10× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,700.0 | 11,300.0 | 2.10× faster |
| less equal | 1,024 elements | 734.7 | 350.3 | 2.10× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,300.0 | 3,000.0 | 2.10× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 4,200.0 | 2,000.0 | 2.10× faster |
| Output reuse: logical not | 8 × 3, float64 | 420.0 | 200.0 | 2.10× faster |
| Arguments: fromiter count | 8 Python integers | 820.0 | 390.0 | 2.10× faster |
| Array method: copy | 3 elements | 282.5 | 134.3 | 2.10× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,050.0 | 2,400.0 | 2.10× faster |
| Array method: flatten | 3 elements | 286.5 | 135.9 | 2.11× faster |
| 2D vector subtraction | pre-existing rows | 490.7 | 232.7 | 2.11× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,600.0 | 3,600.0 | 2.11× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,700.0 | 2,700.0 | 2.11× faster |
| rint | 3 elements | 423.5 | 200.5 | 2.11× faster |
| Output reuse: remainder | 512 × 3, float64 | 23,625.0 | 11,175.0 | 2.11× faster |
| arctan2 | 1,024 elements | 13,926.0 | 6,587.0 | 2.11× faster |
| argmax | 1,024 elements | 1,268.0 | 599.0 | 2.12× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,000.0 | 3,300.0 | 2.12× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,610.0 | 1,230.0 | 2.12× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,380.0 | 650.0 | 2.12× faster |
| fromiter | 3 elements | 655.0 | 308.5 | 2.12× faster |
| not equal | 1,024 elements | 734.1 | 345.6 | 2.12× faster |
| log2 | 3 elements | 427.0 | 201.0 | 2.12× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 1,600.0 | 2.12× faster |
| Output reuse: sign | 8 × 3, float64 | 425.0 | 200.0 | 2.12× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,300.0 | 1,550.0 | 2.13× faster |
| integer floor divide | 3 elements, int64 | 440.5 | 206.9 | 2.13× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,500.0 | 2.13× faster |
| rint | 1,024 elements | 801.5 | 375.5 | 2.13× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,200.0 | 2,900.0 | 2.14× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,200.0 | 2,900.0 | 2.14× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,540.0 | 720.0 | 2.14× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 20,000.0 | 9,350.0 | 2.14× faster |
| array | 3 elements | 412.3 | 192.6 | 2.14× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,525.0 | 710.0 | 2.15× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 580.0 | 270.0 | 2.15× faster |
| square | 3 elements | 395.5 | 184.0 | 2.15× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 2,000.0 | 2.15× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,100.0 | 3,300.0 | 2.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,600.0 | 2,600.0 | 2.15× faster |
| Output reuse: rint | 8 × 3, float64 | 410.0 | 190.0 | 2.16× faster |
| arcsin | 3 elements | 429.5 | 199.0 | 2.16× faster |
| Arguments: stack dtype | 512 × 3, float64 | 5,310.0 | 2,460.0 | 2.16× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,700.0 | 1,250.0 | 2.16× faster |
| integer subtract | 3 elements, int64 | 416.3 | 192.7 | 2.16× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,900.0 | 1,800.0 | 2.17× faster |
| frombuffer | 3 elements | 244.0 | 112.5 | 2.17× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,300.0 | 2,900.0 | 2.17× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,700.0 | 2.18× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,700.0 | 2.18× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,700.0 | 2.18× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,700.0 | 2.18× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,700.0 | 1,700.0 | 2.18× faster |
| deg2rad | 3 elements | 394.8 | 181.0 | 2.18× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 1,650.0 | 2.18× faster |
| isinf | 3 elements | 437.5 | 200.5 | 2.18× faster |
| radians | 3 elements | 395.4 | 181.2 | 2.18× faster |
| signbit | 3 elements | 428.5 | 196.0 | 2.19× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,500.0 | 1,600.0 | 2.19× faster |
| log | 3 elements | 431.0 | 197.0 | 2.19× faster |
| where(condition): 1d | 512 elements | 1,970.0 | 900.0 | 2.19× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,800.0 | 3,100.0 | 2.19× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,800.0 | 820.0 | 2.20× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,300.0 | 1,500.0 | 2.20× faster |
| matmul | 1,024 elements | 1,133.3 | 514.4 | 2.20× faster |
| frombuffer | 1,024 elements | 242.5 | 110.0 | 2.20× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 27,150.0 | 12,300.0 | 2.21× faster |
| rad2deg | 3 elements | 393.4 | 178.2 | 2.21× faster |
| Output reuse: trunc | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| isnan | 3 elements | 437.0 | 197.5 | 2.21× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 620.0 | 280.0 | 2.21× faster |
| Output reuse: sqrt | 8 × 3, float64 | 410.0 | 185.0 | 2.22× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,100.0 | 8,600.0 | 2.22× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 490.0 | 220.0 | 2.23× faster |
| Output reuse: sin | 8 × 3, float64 | 490.0 | 220.0 | 2.23× faster |
| isfinite | 3 elements | 436.5 | 195.5 | 2.23× faster |
| arctan2 | 3 elements | 476.7 | 213.5 | 2.23× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,050.0 | 4,500.0 | 2.23× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,700.0 | 3,000.0 | 2.23× faster |
| degrees | 3 elements | 393.8 | 176.2 | 2.23× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,950.0 | 4,450.0 | 2.24× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 20,800.0 | 9,300.0 | 2.24× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,800.0 | 9,300.0 | 2.24× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 26,850.0 | 12,000.0 | 2.24× faster |
| bitwise xor | 3 elements | 428.4 | 191.1 | 2.24× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,660.0 | 740.0 | 2.24× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,650.0 | 4,300.0 | 2.24× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,800.0 | 800.0 | 2.25× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 2,000.0 | 2.25× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| Output reuse: ptp | 512 × 3, float64 | 32,085.0 | 14,260.0 | 2.25× faster |
| logical or | 1,024 elements | 1,597.2 | 709.5 | 2.25× faster |
| Output reuse: add | 512 × 3, float64 | 1,130.0 | 500.0 | 2.26× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,600.0 | 1,150.0 | 2.26× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,900.0 | 2.26× faster |
| vector norm: ord=2, axis=0 | 512 elements | 3,010.0 | 1,330.0 | 2.26× faster |
| Array protocol: pickle | 3 int64 elements | 6,390.6 | 2,822.2 | 2.26× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 1,500.0 | 2.27× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 1,500.0 | 2.27× faster |
| Arguments: transpose axes | 8 × 3, float64 | 510.0 | 225.0 | 2.27× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 27,900.0 | 12,300.0 | 2.27× faster |
| Output reuse: floor | 8 × 3, float64 | 420.0 | 185.0 | 2.27× faster |
| integer remainder | 3 elements, int64 | 439.4 | 193.4 | 2.27× faster |
| multiply | 1,024 elements | 809.3 | 355.9 | 2.27× faster |
| sqrt out | 8 elements | 410.0 | 180.0 | 2.28× faster |
| Output reuse: signbit | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| Output reuse: invert | 8 × 3, int64 | 410.0 | 180.0 | 2.28× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,650.0 | 1,600.0 | 2.28× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,400.0 | 8,500.0 | 2.28× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 28,100.0 | 12,300.0 | 2.28× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 350.0 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 700.0 | 2.29× faster |
| Output reuse: greater equal | 512 × 3, float64 | 960.0 | 420.0 | 2.29× faster |
| integer greater | 1,024 elements, int64 | 829.3 | 362.8 | 2.29× faster |
| integer less | 1,024 elements, int64 | 853.4 | 373.3 | 2.29× faster |
| integer power | 3 elements, int64 | 424.1 | 185.3 | 2.29× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,350.0 | 1,900.0 | 2.29× faster |
| Output reuse: square | 512 × 3, float64 | 870.0 | 380.0 | 2.29× faster |
| integer greater equal | 1,024 elements, int64 | 834.0 | 363.7 | 2.29× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,700.0 | 2.29× faster |
| integer pow | 1,024 elements, int64 | 2,149.6 | 934.3 | 2.30× faster |
| Arguments: transpose axes | 512 × 3, float64 | 530.0 | 230.0 | 2.30× faster |
| integer mod | 3 elements, int64 | 445.9 | 193.5 | 2.30× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,150.0 | 1,800.0 | 2.31× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,130.0 | 490.0 | 2.31× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| cumprod | 1,024 elements | 5,222.6 | 2,256.1 | 2.31× faster |
| integer less equal | 1,024 elements, int64 | 841.1 | 363.2 | 2.32× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,150.0 | 8,700.0 | 2.32× faster |
| nonzero | 3 elements | 627.5 | 270.0 | 2.32× faster |
| where(condition): 2d | 512 × 2 | 6,565.0 | 2,820.0 | 2.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 6,300.0 | 2,700.0 | 2.33× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| where(condition): 1d | 8 elements | 420.0 | 180.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 300.0 | 2.33× faster |
| Arguments: astype dtype | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| Output reuse: ceil | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| Output reuse: isinf | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,050.0 | 450.0 | 2.33× faster |
| greater equal | 3 elements | 442.6 | 189.4 | 2.34× faster |
| Array method: astype | 3 elements | 379.1 | 162.2 | 2.34× faster |
| bitwise and | 3 elements | 445.3 | 190.3 | 2.34× faster |
| Output reuse: concatenate | 8 × 3, float64 | 1,030.0 | 440.0 | 2.34× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 20,200.0 | 8,600.0 | 2.35× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,700.0 | 2,000.0 | 2.35× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,700.0 | 2.35× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 27,300.0 | 11,600.0 | 2.35× faster |
| integer greater | 3 elements, int64 | 432.0 | 183.5 | 2.35× faster |
| integer power | 1,024 elements, int64 | 2,199.7 | 934.1 | 2.35× faster |
| bitwise or | 3 elements | 451.3 | 191.6 | 2.36× faster |
| floor divide | 1,024 elements | 15,324.0 | 6,497.1 | 2.36× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,600.0 | 1,950.0 | 2.36× faster |
| integer greater equal | 3 elements, int64 | 434.1 | 183.9 | 2.36× faster |
| floor | 3 elements | 404.2 | 171.2 | 2.36× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 520.0 | 220.0 | 2.36× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,500.0 | 1,900.0 | 2.37× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,500.0 | 1,900.0 | 2.37× faster |
| integer less equal | 3 elements, int64 | 434.4 | 183.3 | 2.37× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 27,500.0 | 11,600.0 | 2.37× faster |
| copy | 3 elements | 513.5 | 216.5 | 2.37× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 27,550.0 | 11,600.0 | 2.38× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,700.0 | 2,400.0 | 2.38× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,140.0 | 480.0 | 2.38× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 6,300.0 | 2,650.0 | 2.38× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 5,000.0 | 2,100.0 | 2.38× faster |
| ceil | 3 elements | 408.5 | 171.4 | 2.38× faster |
| integer equal | 3 elements, int64 | 434.1 | 182.0 | 2.39× faster |
| dot | 1,024 elements | 894.5 | 374.6 | 2.39× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 27,700.0 | 11,600.0 | 2.39× faster |
| less | 3 elements | 441.8 | 185.0 | 2.39× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,800.0 | 2.39× faster |
| Output reuse: amax | 512 × 3, float64 | 16,125.0 | 6,750.0 | 2.39× faster |
| hypot | 3 elements | 436.1 | 182.5 | 2.39× faster |
| Output reuse: equal | 512 × 3, float64 | 980.0 | 410.0 | 2.39× faster |
| logical and | 3 elements | 434.7 | 181.2 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| Output reuse: positive | 8 × 3, float64 | 420.0 | 175.0 | 2.40× faster |
| not equal | 3 elements | 446.0 | 185.6 | 2.40× faster |
| equal | 3 elements | 446.3 | 185.6 | 2.40× faster |
| Output reuse: greater | 512 × 3, float64 | 1,010.0 | 420.0 | 2.40× faster |
| around.decimals | 3 elements | 2,678.0 | 1,111.5 | 2.41× faster |
| 3D vector component-wise division | pre-existing rows | 478.8 | 198.6 | 2.41× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,700.0 | 2.41× faster |
| Arguments: tobytes order | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| normalize | 1,024 elements | 3,888.2 | 1,611.8 | 2.41× faster |
| less equal | 3 elements | 447.9 | 185.6 | 2.41× faster |
| greater | 3 elements | 455.3 | 188.5 | 2.42× faster |
| integer less | 3 elements, int64 | 445.3 | 184.3 | 2.42× faster |
| Output reuse: negative | 8 × 3, float64 | 435.0 | 180.0 | 2.42× faster |
| integer operator.add | 3 elements, int64 | 470.2 | 194.4 | 2.42× faster |
| where(condition): 2d | 8 × 2 | 750.0 | 310.0 | 2.42× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,600.0 | 1,900.0 | 2.42× faster |
| integer not equal | 3 elements, int64 | 440.6 | 181.8 | 2.42× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,000.0 | 1,650.0 | 2.42× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,650.0 | 2.42× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,950.0 | 800.0 | 2.44× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| Output reuse: amin | 512 × 3, float64 | 16,300.0 | 6,680.0 | 2.44× faster |
| round.decimals | 3 elements | 2,633.5 | 1,077.5 | 2.44× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,100.0 | 450.0 | 2.44× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,400.0 | 1,800.0 | 2.44× faster |
| Output reuse: abs | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| Output reuse: fabs | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| copysign | 3 elements | 440.0 | 180.0 | 2.44× faster |
| integer negative | 1,024 elements, int64 | 719.1 | 294.1 | 2.45× faster |
| integer operator.power | 1,024 elements, int64 | 2,340.9 | 957.2 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 2,000.0 | 2.45× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,900.0 | 2,000.0 | 2.45× faster |
| integer divmod | 3 elements, int64 | 1,079.5 | 440.0 | 2.45× faster |
| Output reuse: isnan | 8 × 3, float64 | 430.0 | 175.0 | 2.46× faster |
| diagonal | 1 × 3 | 742.5 | 302.0 | 2.46× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,980.0 | 1,210.0 | 2.46× faster |
| Arguments: bincount weights | 8 elements | 690.0 | 280.0 | 2.46× faster |
| squeeze | 1 × 16 × 64 | 367.5 | 149.0 | 2.47× faster |
| column stack | 1,024 elements | 3,599.0 | 1,459.0 | 2.47× faster |
| bincount | 3 elements | 519.5 | 210.5 | 2.47× faster |
| interp.unordered | 1,024 elements | 37,400.0 | 15,147.0 | 2.47× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,700.0 | 2.47× faster |
| Output reuse: isfinite | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| operator.divmod | 3 elements | 1,177.3 | 476.5 | 2.47× faster |
| 2D vector component-wise division | pre-existing rows | 480.2 | 194.3 | 2.47× faster |
| broadcast arrays | 1,024 elements | 1,444.5 | 584.0 | 2.47× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,900.0 | 2.47× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 5,200.0 | 2,100.0 | 2.48× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,400.0 | 5,000.0 | 2.48× faster |
| integer pow | 3 elements, int64 | 426.7 | 171.5 | 2.49× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,045.0 | 420.0 | 2.49× faster |
| integer operator.multiply | 3 elements, int64 | 478.7 | 192.0 | 2.49× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 800.0 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,500.0 | 600.0 | 2.50× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,500.0 | 600.0 | 2.50× faster |
| in-place power | 3 elements | 500.0 | 200.0 | 2.50× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,100.0 | 440.0 | 2.50× faster |
| Output reuse: concatenate | 512 × 3, float64 | 6,670.0 | 2,650.0 | 2.52× faster |
| reshape | 1,024 elements | 725.0 | 287.5 | 2.52× faster |
| integer equal | 1,024 elements, int64 | 781.1 | 309.7 | 2.52× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 22,100.0 | 8,750.0 | 2.53× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,700.0 | 2.53× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 1,500.0 | 2.53× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,550.0 | 1,400.0 | 2.54× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,600.0 | 2,600.0 | 2.54× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 550.0 | 2.55× faster |
| integer operator.greater equal | 1,024 elements, int64 | 879.1 | 345.0 | 2.55× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,100.0 | 2,000.0 | 2.55× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,300.0 | 900.0 | 2.56× faster |
| result type | 1,024 elements | 216.9 | 84.8 | 2.56× faster |
| fmin | 3 elements | 457.0 | 178.0 | 2.57× faster |
| operator.floordiv | 3 elements | 502.6 | 195.5 | 2.57× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 900.0 | 350.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 700.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 700.0 | 2.57× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 12,900.0 | 5,000.0 | 2.58× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,950.0 | 1,530.0 | 2.58× faster |
| invert | 3 elements | 396.0 | 153.3 | 2.58× faster |
| operator.left shift | 3 elements | 484.1 | 187.4 | 2.58× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 620.0 | 240.0 | 2.58× faster |
| integer not equal | 1,024 elements, int64 | 814.9 | 315.4 | 2.58× faster |
| operator.right shift | 3 elements | 487.6 | 188.7 | 2.58× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,700.0 | 2.59× faster |
| nanmax | 1,024 elements, finite/NaN | 3,274.0 | 1,261.5 | 2.60× faster |
| arccos | 3 elements | 414.1 | 159.5 | 2.60× faster |
| squared length | 1,024 elements | 928.0 | 357.1 | 2.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,300.0 | 500.0 | 2.60× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,900.0 | 1,500.0 | 2.60× faster |
| in-place power | 1,024 elements | 1,300.0 | 500.0 | 2.60× faster |
| Array method: astype | 1,024 elements | 1,088.6 | 418.0 | 2.60× faster |
| sin | 3 elements | 398.7 | 152.9 | 2.61× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 1,800.0 | 2.61× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,800.0 | 2.61× faster |
| logical not | 3 elements | 401.5 | 153.6 | 2.61× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 27,200.0 | 10,400.0 | 2.62× faster |
| result type | 3 elements | 217.9 | 83.3 | 2.62× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,900.0 | 7,600.0 | 2.62× faster |
| concatenate | 3 elements | 826.5 | 315.5 | 2.62× faster |
| integer operator.less | 1,024 elements, int64 | 890.0 | 339.5 | 2.62× faster |
| bitwise not | 3 elements | 394.9 | 150.5 | 2.62× faster |
| minimum | 3 elements | 448.8 | 170.9 | 2.63× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,390.0 | 910.0 | 2.63× faster |
| maximum | 3 elements | 448.0 | 170.5 | 2.63× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,000.0 | 1,900.0 | 2.63× faster |
| Output reuse: not equal | 512 × 3, float64 | 1,000.0 | 380.0 | 2.63× faster |
| bitwise invert | 3 elements | 397.3 | 150.6 | 2.64× faster |
| tan | 3 elements | 403.5 | 152.9 | 2.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,700.0 | 1,400.0 | 2.64× faster |
| cos | 3 elements | 398.3 | 150.7 | 2.64× faster |
| integer negative | 3 elements, int64 | 403.9 | 152.6 | 2.65× faster |
| integer operator.negative | 1,024 elements, int64 | 730.3 | 275.9 | 2.65× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,700.0 | 2.65× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,700.0 | 2.65× faster |
| fmax | 3 elements | 465.0 | 175.5 | 2.65× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 2,000.0 | 2.65× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,300.0 | 2,000.0 | 2.65× faster |
| integer operator.less equal | 1,024 elements, int64 | 934.2 | 352.3 | 2.65× faster |
| integer minimum | 3 elements, int64 | 436.6 | 164.5 | 2.65× faster |
| integer operator.greater | 1,024 elements, int64 | 915.9 | 344.7 | 2.66× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,050.0 | 1,900.0 | 2.66× faster |
| Output reuse: sign | 512 × 3, float64 | 1,570.0 | 590.0 | 2.66× faster |
| Output reuse: less equal | 512 × 3, float64 | 985.0 | 370.0 | 2.66× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 27,850.0 | 10,450.0 | 2.67× faster |
| integer operator.subtract | 3 elements, int64 | 484.9 | 181.9 | 2.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,400.0 | 900.0 | 2.67× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 22,000.0 | 8,250.0 | 2.67× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 28,000.0 | 10,500.0 | 2.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 1,800.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,400.0 | 900.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 800.0 | 300.0 | 2.67× faster |
| nanmin | 1,024 elements, finite/NaN | 3,358.5 | 1,258.5 | 2.67× faster |
| integer positive | 3 elements, int64 | 396.6 | 148.4 | 2.67× faster |
| Array method: copy | 1,024 elements | 549.0 | 205.4 | 2.67× faster |
| Output reuse: less | 512 × 3, float64 | 990.0 | 370.0 | 2.68× faster |
| positive | 3 elements | 398.4 | 148.7 | 2.68× faster |
| logical xor | 1,024 elements | 2,188.4 | 815.9 | 2.68× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,100.0 | 1,900.0 | 2.68× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,600.0 | 2.69× faster |
| shape | 3 elements | 232.5 | 86.5 | 2.69× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,900.0 | 7,400.0 | 2.69× faster |
| integer maximum | 3 elements, int64 | 438.5 | 162.9 | 2.69× faster |
| shape | 1,024 elements | 232.0 | 86.0 | 2.70× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,400.0 | 2,000.0 | 2.70× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,350.0 | 500.0 | 2.70× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,400.0 | 2,000.0 | 2.70× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,350.0 | 500.0 | 2.70× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 409.5 | 151.5 | 2.70× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,700.0 | 2.71× faster |
| operator.matmul | 1,024 elements | 1,097.0 | 405.0 | 2.71× faster |
| transpose | 1 × 3 | 444.5 | 164.0 | 2.71× faster |
| sign | 3 elements | 405.2 | 149.5 | 2.71× faster |
| inner | 1,024 elements | 1,072.5 | 395.5 | 2.71× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,900.0 | 700.0 | 2.71× faster |
| atleast 1d | 3 elements | 322.0 | 118.5 | 2.72× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,900.0 | 1,800.0 | 2.72× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 1,800.0 | 2.72× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,950.0 | 9,900.0 | 2.72× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,900.0 | 1,800.0 | 2.72× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,450.0 | 2,000.0 | 2.72× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 28,100.0 | 10,300.0 | 2.73× faster |
| indices | 32 × 32 | 4,192.0 | 1,536.5 | 2.73× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,200.0 | 1,900.0 | 2.74× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,700.0 | 1,350.0 | 2.74× faster |
| atleast 1d | 1,024 elements | 322.5 | 117.5 | 2.74× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 2,000.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,500.0 | 2,000.0 | 2.75× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.0 | 2,000.0 | 2.75× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 400.0 | 2.75× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,760.0 | 640.0 | 2.75× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,900.0 | 2,500.0 | 2.76× faster |
| unravel index | 3 elements | 890.5 | 321.5 | 2.77× faster |
| integer operator.remainder | 3 elements, int64 | 494.3 | 178.2 | 2.77× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,550.0 | 2,000.0 | 2.77× faster |
| integer absolute | 3 elements, int64 | 394.1 | 141.7 | 2.78× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,950.0 | 700.0 | 2.79× faster |
| count nonzero | 3 elements | 326.0 | 117.0 | 2.79× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,300.0 | 1,900.0 | 2.79× faster |
| Arguments: searchsorted right | 512 elements | 1,230.0 | 440.0 | 2.80× faster |
| integer abs | 3 elements, int64 | 396.2 | 141.7 | 2.80× faster |
| integer operator.power | 3 elements, int64 | 484.0 | 173.1 | 2.80× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 21,400.0 | 7,650.0 | 2.80× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 21,550.0 | 7,700.0 | 2.80× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,600.0 | 2,000.0 | 2.80× faster |
| diagonal | 32 × 32 | 753.0 | 268.0 | 2.81× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 27,600.0 | 9,800.0 | 2.82× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,550.0 | 550.0 | 2.82× faster |
| operator.xor | 3 elements | 489.4 | 173.5 | 2.82× faster |
| reshape | 3 elements | 751.0 | 266.0 | 2.82× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 1,700.0 | 2.82× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 1,700.0 | 2.82× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 27,400.0 | 9,700.0 | 2.82× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,650.0 | 2,000.0 | 2.83× faster |
| bitwise not | 1,024 elements | 1,071.9 | 378.7 | 2.83× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| bitwise invert | 1,024 elements | 1,071.7 | 377.4 | 2.84× faster |
| add | 1,024 elements | 808.0 | 284.5 | 2.84× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 27,550.0 | 9,700.0 | 2.84× faster |
| invert | 1,024 elements | 1,073.6 | 378.0 | 2.84× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,400.0 | 1,900.0 | 2.84× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,400.0 | 1,900.0 | 2.84× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,400.0 | 1,900.0 | 2.84× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,700.0 | 1,300.0 | 2.85× faster |
| in-place right shift | 1,024 elements | 2,000.0 | 700.0 | 2.86× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,150.0 | 1,800.0 | 2.86× faster |
| Array method: flatten | 1,024 elements | 725.7 | 253.4 | 2.86× faster |
| Arguments: interp period | 512 elements | 22,235.0 | 7,760.0 | 2.87× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,500.0 | 2.87× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,610.0 | 910.0 | 2.87× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,200.0 | 4,600.0 | 2.87× faster |
| integer operator.bitwise or | 3 elements, int64 | 499.4 | 174.0 | 2.87× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,150.0 | 400.0 | 2.88× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,600.0 | 1,600.0 | 2.88× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,765.0 | 960.0 | 2.88× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 980.0 | 340.0 | 2.88× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 450.0 | 2.89× faster |
| divide | 3 elements | 422.1 | 146.0 | 2.89× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,100.0 | 6,600.0 | 2.89× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,500.0 | 1,900.0 | 2.89× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.0 | 1,900.0 | 2.89× faster |
| integer operator.greater | 3 elements, int64 | 484.7 | 167.0 | 2.90× faster |
| true divide | 3 elements | 422.6 | 145.6 | 2.90× faster |
| integer operator.not equal | 3 elements, int64 | 486.5 | 167.6 | 2.90× faster |
| integer operator.equal | 3 elements, int64 | 484.1 | 166.5 | 2.91× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,500.0 | 6,700.0 | 2.91× faster |
| square | 1,024 elements | 770.5 | 264.5 | 2.91× faster |
| Output reuse: subtract | 8 × 3, float64 | 700.0 | 240.0 | 2.92× faster |
| integer operator.bitwise and | 3 elements, int64 | 502.3 | 172.1 | 2.92× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,400.0 | 1,850.0 | 2.92× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,850.0 | 2.92× faster |
| Output reuse: invert | 512 × 3, int64 | 1,260.0 | 430.0 | 2.93× faster |
| integer operator.greater equal | 3 elements, int64 | 487.2 | 166.0 | 2.93× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,700.0 | 2.94× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,000.0 | 1,700.0 | 2.94× faster |
| transpose | 16 × 64 | 446.0 | 151.5 | 2.94× faster |
| integer operator.less | 3 elements, int64 | 482.8 | 164.0 | 2.94× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,300.0 | 1,800.0 | 2.94× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,800.0 | 2.94× faster |
| sqrt | 3 elements | 392.9 | 133.1 | 2.95× faster |
| Output reuse: divide | 8 × 3, float64 | 710.0 | 240.0 | 2.96× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,850.0 | 1,300.0 | 2.96× faster |
| concatenate | 1,024 elements | 1,566.0 | 528.5 | 2.96× faster |
| integer operator.less equal | 3 elements, int64 | 495.9 | 167.1 | 2.97× faster |
| negative | 3 elements | 409.1 | 137.1 | 2.98× faster |
| empty like | 1,024 elements | 526.5 | 176.0 | 2.99× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,200.0 | 400.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,700.0 | 1,900.0 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,800.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,500.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,800.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,800.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,800.0 | 600.0 | 3.00× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 200.0 | 3.00× faster |
| in-place floor divide | 3 elements | 1,200.0 | 400.0 | 3.00× faster |
| argmin | 1,024 elements | 1,262.5 | 420.5 | 3.00× faster |
| where | 1,024 elements | 2,238.5 | 743.0 | 3.01× faster |
| Output reuse: fmin | 8 × 3, float64 | 770.0 | 255.0 | 3.02× faster |
| Output reuse: fmax | 8 × 3, float64 | 755.0 | 250.0 | 3.02× faster |
| atleast 2d | 3 elements | 643.0 | 212.5 | 3.03× faster |
| atleast 2d | 1,024 elements | 643.0 | 212.5 | 3.03× faster |
| variable-count repeat | 512 elements, int64, reversed | 16,950.0 | 5,600.0 | 3.03× faster |
| fmin.different | 3 elements | 414.0 | 136.5 | 3.03× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,430.0 | 1,460.0 | 3.03× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,457.9 | 480.2 | 3.04× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 730.0 | 240.0 | 3.04× faster |
| Output reuse: add | 8 × 3, float64 | 730.0 | 240.0 | 3.04× faster |
| Output reuse: multiply | 8 × 3, float64 | 730.0 | 240.0 | 3.04× faster |
| abs | 3 elements | 416.1 | 136.4 | 3.05× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,800.0 | 1,900.0 | 3.05× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,160.0 | 380.0 | 3.05× faster |
| variable-count repeat | 512 elements, float64, reversed | 16,200.0 | 5,300.0 | 3.06× faster |
| absolute | 3 elements | 416.3 | 136.1 | 3.06× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 5,200.0 | 1,700.0 | 3.06× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,900.0 | 1,600.0 | 3.06× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,600.0 | 1,500.0 | 3.07× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,600.0 | 1,500.0 | 3.07× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,850.0 | 600.0 | 3.08× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,950.0 | 1,600.0 | 3.09× faster |
| integer subtract | 1,024 elements, int64 | 1,200.6 | 387.8 | 3.10× faster |
| integer operator.invert | 1,024 elements, int64 | 1,111.7 | 359.0 | 3.10× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,990.0 | 1,610.0 | 3.10× faster |
| integer operator.equal | 1,024 elements, int64 | 903.9 | 291.6 | 3.10× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,550.0 | 500.0 | 3.10× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 745.0 | 240.0 | 3.10× faster |
| integer operator.not equal | 1,024 elements, int64 | 907.7 | 292.3 | 3.11× faster |
| integer operator.positive | 3 elements, int64 | 425.2 | 136.6 | 3.11× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,880.0 | 2,210.0 | 3.11× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 5,000.0 | 1,600.0 | 3.12× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 5,000.0 | 1,600.0 | 3.12× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,750.0 | 1,200.0 | 3.12× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 750.0 | 240.0 | 3.12× faster |
| integer operator.invert | 3 elements, int64 | 423.4 | 135.4 | 3.13× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,100.0 | 1,950.0 | 3.13× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,700.0 | 1,500.0 | 3.13× faster |
| integer operator.negative | 3 elements, int64 | 430.0 | 137.2 | 3.13× faster |
| Output reuse: sum | 512 × 3, float64 | 7,320.0 | 2,330.0 | 3.14× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 700.0 | 3.14× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 350.0 | 3.14× faster |
| linspace: dtype=float64 | 512 samples | 7,390.0 | 2,350.0 | 3.14× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,350.0 | 1,700.0 | 3.15× faster |
| squared distance | 1,024 elements | 2,233.9 | 708.7 | 3.15× faster |
| array equal | 3 elements | 1,430.0 | 453.5 | 3.15× faster |
| Output reuse: maximum | 8 × 3, float64 | 710.0 | 225.0 | 3.16× faster |
| vecdot | 1,024 elements | 925.0 | 293.0 | 3.16× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 1,900.0 | 3.16× faster |
| Output reuse: isposinf | 512 × 3, float64 | 3,095.0 | 980.0 | 3.16× faster |
| bool | scalar 1,024 | 278.0 | 88.0 | 3.16× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,800.0 | 5,000.0 | 3.16× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,200.0 | 4,800.0 | 3.17× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| around.decimals | 1,024 elements | 3,929.0 | 1,239.5 | 3.17× faster |
| sort | 3 elements, non-monotonic | 893.0 | 280.5 | 3.18× faster |
| flip | 1,024 elements | 497.0 | 156.0 | 3.19× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,100.0 | 1,600.0 | 3.19× faster |
| flip | 3 elements | 496.0 | 155.5 | 3.19× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,800.0 | 1,500.0 | 3.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 1,750.0 | 3.20× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,450.0 | 1,700.0 | 3.21× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,180.0 | 680.0 | 3.21× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,700.0 | 2,400.0 | 3.21× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,700.0 | 2,400.0 | 3.21× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 1,650.0 | 3.21× faster |
| array equiv | 3 elements | 1,870.0 | 582.0 | 3.21× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,500.0 | 1,400.0 | 3.21× faster |
| frombuffer.offset | 3 elements | 538.0 | 167.0 | 3.22× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,800.0 | 1,800.0 | 3.22× faster |
| frombuffer.offset | 1,024 elements | 559.5 | 173.5 | 3.22× faster |
| operator.divmod | 1,024 elements | 9,444.0 | 2,925.9 | 3.23× faster |
| Output reuse: clip | 8 × 3, float64 | 2,165.0 | 670.0 | 3.23× faster |
| copy | 1,024 elements | 905.0 | 280.0 | 3.23× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,990.0 | 3,090.0 | 3.23× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 1,700.0 | 3.24× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,500.0 | 1,700.0 | 3.24× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,500.0 | 1,700.0 | 3.24× faster |
| linspace: retstep=True | 512 samples | 6,585.0 | 2,035.0 | 3.24× faster |
| Array method: prod | 3 elements | 681.5 | 210.5 | 3.24× faster |
| bool | scalar 3 | 265.5 | 82.0 | 3.24× faster |
| integer divmod | 1,024 elements, int64 | 9,283.0 | 2,864.2 | 3.24× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,900.0 | 1,200.0 | 3.25× faster |
| Output reuse: cumprod | 512 × 3, float64 | 7,330.0 | 2,250.0 | 3.26× faster |
| bitwise xor | 1,024 elements | 1,136.6 | 348.4 | 3.26× faster |
| take | 1,024 elements | 4,459.5 | 1,363.0 | 3.27× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 550.0 | 3.27× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,900.0 | 1,800.0 | 3.28× faster |
| array equal | 1,024 elements | 2,129.0 | 649.5 | 3.28× faster |
| squeeze | 1 × 3 | 367.5 | 112.0 | 3.28× faster |
| integer operator.absolute | 3 elements, int64 | 426.3 | 129.9 | 3.28× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,400.0 | 1,950.0 | 3.28× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,600.0 | 1,400.0 | 3.29× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 1,400.0 | 3.29× faster |
| 3D vector unary plus | pre-existing rows | 438.2 | 133.1 | 3.29× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,600.0 | 1,700.0 | 3.29× faster |
| round.decimals | 1,024 elements | 4,005.0 | 1,214.0 | 3.30× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,600.0 | 2,000.0 | 3.30× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,650.0 | 500.0 | 3.30× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,590.0 | 480.0 | 3.31× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,215.0 | 970.0 | 3.31× faster |
| Array method: prod | 1,024 elements | 1,700.0 | 512.5 | 3.32× faster |
| Arguments: index range | 512 × 3, float64 | 30,290.0 | 9,130.0 | 3.32× faster |
| arange | 3 elements | 484.8 | 145.7 | 3.33× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 2,000.0 | 600.0 | 3.33× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 7,000.0 | 2,100.0 | 3.33× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,000.0 | 300.0 | 3.33× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,000.0 | 300.0 | 3.33× faster |
| Output reuse: less | 8 × 3, float64 | 700.0 | 210.0 | 3.33× faster |
| divmod | 1,024 elements | 14,713.0 | 4,404.7 | 3.34× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,440.0 | 730.0 | 3.34× faster |
| 2D vector unary plus | pre-existing rows | 438.9 | 131.2 | 3.35× faster |
| Output reuse: copysign | 8 × 3, float64 | 770.0 | 230.0 | 3.35× faster |
| Array method: all | 1,024 elements | 2,631.2 | 785.7 | 3.35× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,240.0 | 370.0 | 3.35× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 1,400.0 | 3.36× faster |
| Output reuse: minimum | 8 × 3, float64 | 740.0 | 220.0 | 3.36× faster |
| random.rand | 1,024 elements | 7,823.5 | 2,320.5 | 3.37× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,400.0 | 1,600.0 | 3.38× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,520.0 | 450.0 | 3.38× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,690.0 | 1,090.0 | 3.39× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,600.0 | 4,300.0 | 3.40× faster |
| Array method: min | 3 elements | 699.3 | 205.8 | 3.40× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,800.0 | 2,000.0 | 3.40× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,800.0 | 2,000.0 | 3.40× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| Output reuse: positive | 512 × 3, float64 | 1,020.0 | 300.0 | 3.40× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,600.0 | 470.0 | 3.40× faster |
| fromiter | 1,024 elements | 17,410.5 | 5,113.5 | 3.40× faster |
| bitwise and | 1,024 elements | 1,179.2 | 346.2 | 3.41× faster |
| linspace: dtype=int64 | 512 samples | 9,210.0 | 2,700.0 | 3.41× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,100.0 | 1,200.0 | 3.42× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,500.0 | 1,900.0 | 3.42× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,500.0 | 1,900.0 | 3.42× faster |
| eye | 32 × 32 | 1,705.5 | 498.5 | 3.42× faster |
| Arguments: fromiter count | 512 Python integers | 9,425.0 | 2,750.0 | 3.43× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,800.0 | 1,400.0 | 3.43× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,510.0 | 440.0 | 3.43× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,500.0 | 1,600.0 | 3.44× faster |
| bitwise or | 1,024 elements | 1,185.7 | 344.5 | 3.44× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,800.0 | 1,100.0 | 3.45× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,800.0 | 1,100.0 | 3.45× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,800.0 | 1,100.0 | 3.45× faster |
| array equiv | 1,024 elements | 2,606.5 | 753.0 | 3.46× faster |
| column stack | 3 elements | 2,278.5 | 657.5 | 3.47× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,200.0 | 1,500.0 | 3.47× faster |
| bincount | 1,024 elements | 1,637.5 | 472.0 | 3.47× faster |
| unique: return counts | 512 elements | 14,745.0 | 4,250.0 | 3.47× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,600.0 | 4,200.0 | 3.48× faster |
| count nonzero | 1,024 elements | 1,084.0 | 311.5 | 3.48× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,580.0 | 740.0 | 3.49× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,650.0 | 760.0 | 3.49× faster |
| moveaxis | 16 × 64 | 2,540.0 | 728.0 | 3.49× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,750.0 | 500.0 | 3.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,600.0 | 1,600.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,050.0 | 300.0 | 3.50× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,540.0 | 440.0 | 3.50× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,281.1 | 365.7 | 3.50× faster |
| integer floor divide | 1,024 elements, int64 | 8,172.8 | 2,332.3 | 3.50× faster |
| random.uniform | 1,024 elements | 9,097.0 | 2,594.0 | 3.51× faster |
| random.rand | 3 elements | 645.5 | 184.0 | 3.51× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,750.0 | 4,200.0 | 3.51× faster |
| Output reuse: greater equal | 8 × 3, float64 | 720.0 | 205.0 | 3.51× faster |
| Array method: max | 3 elements | 725.3 | 206.3 | 3.52× faster |
| moveaxis | 1 × 3 | 2,324.0 | 660.5 | 3.52× faster |
| Output reuse: equal | 8 × 3, float64 | 740.0 | 210.0 | 3.52× faster |
| operator.xor | 1,024 elements | 1,164.9 | 330.1 | 3.53× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 1,500.0 | 3.53× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 1,500.0 | 3.53× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,380.0 | 390.0 | 3.54× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,450.0 | 3,800.0 | 3.54× faster |
| operator.floordiv | 1,024 elements | 8,283.5 | 2,339.6 | 3.54× faster |
| Output reuse: cumsum | 512 × 3, float64 | 7,420.0 | 2,095.0 | 3.54× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 3,120.0 | 880.0 | 3.55× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,400.0 | 2,650.0 | 3.55× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,100.0 | 2,000.0 | 3.55× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,100.0 | 2,000.0 | 3.55× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 7,100.0 | 2,000.0 | 3.55× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,400.0 | 1,800.0 | 3.56× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,140.0 | 600.0 | 3.57× faster |
| Output reuse: not equal | 8 × 3, float64 | 750.0 | 210.0 | 3.57× faster |
| Output reuse: greater | 8 × 3, float64 | 750.0 | 210.0 | 3.57× faster |
| 2D vector addition | indexed row, tuple as right operand | 1,000.6 | 279.7 | 3.58× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,290.0 | 640.0 | 3.58× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 13,250.0 | 3,700.0 | 3.58× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 13,300.0 | 3,700.0 | 3.59× faster |
| Arguments: index range | 8 × 3, float64 | 2,445.0 | 680.0 | 3.60× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 750.0 | 3.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| Output reuse: less equal | 8 × 3, float64 | 720.0 | 200.0 | 3.60× faster |
| Array protocol: reversed | 1,024 int64 elements | 33,065.0 | 9,181.4 | 3.60× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,180.0 | 1,160.0 | 3.60× faster |
| divmod | 3 elements | 1,176.7 | 326.3 | 3.61× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,500.0 | 1,800.0 | 3.61× faster |
| fliplr | 3 elements | 430.0 | 119.0 | 3.61× faster |
| fliplr | 1,024 elements | 430.0 | 119.0 | 3.61× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,880.0 | 520.0 | 3.62× faster |
| ptp | 1,024 elements | 3,055.0 | 843.5 | 3.62× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,800.0 | 1,600.0 | 3.62× faster |
| diag | 3 elements | 1,384.0 | 381.5 | 3.63× faster |
| linspace: endpoint=False | 512 samples | 5,770.0 | 1,590.0 | 3.63× faster |
| Output reuse: round | 512 × 3, float64 | 1,640.0 | 450.0 | 3.64× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 384.5 | 105.5 | 3.64× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,500.0 | 3,700.0 | 3.65× faster |
| vstack | 3 elements | 2,682.0 | 732.5 | 3.66× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,650.0 | 450.0 | 3.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,650.0 | 450.0 | 3.67× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 300.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,100.0 | 300.0 | 3.67× faster |
| allclose | 1,024 elements | 21,922.0 | 5,978.5 | 3.67× faster |
| Array method: sum | 1,024 elements | 1,041.8 | 283.1 | 3.68× faster |
| cumsum | 1,024 elements | 4,329.0 | 1,174.0 | 3.69× faster |
| sign | 1,024 elements | 1,618.0 | 438.7 | 3.69× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,037.5 | 280.9 | 3.69× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 1,013.1 | 274.2 | 3.69× faster |
| 2D vector addition | indexed row, tuple as left operand | 987.5 | 266.9 | 3.70× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,850.0 | 500.0 | 3.70× faster |
| vstack | 1,024 elements | 3,597.0 | 972.0 | 3.70× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,550.0 | 4,200.0 | 3.70× faster |
| diag | 32 elements | 1,756.5 | 474.0 | 3.71× faster |
| linspace: dtype=bool | 512 samples | 17,605.0 | 4,745.0 | 3.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 1,007.7 | 271.0 | 3.72× faster |
| integer add | 1,024 elements, int64 | 1,242.6 | 334.0 | 3.72× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,400.0 | 1,450.0 | 3.72× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,870.0 | 770.0 | 3.73× faster |
| integer multiply | 1,024 elements, int64 | 1,226.4 | 329.0 | 3.73× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 1,500.0 | 3.73× faster |
| isclose | 1,024 elements | 21,495.0 | 5,755.0 | 3.74× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,040.3 | 278.2 | 3.74× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 1,003.8 | 268.0 | 3.75× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| Array protocol: iter | 1,024 int64 elements | 33,097.0 | 8,822.4 | 3.75× faster |
| Output reuse: right shift | 8 × 3, int64 | 790.0 | 210.0 | 3.76× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 15,450.0 | 4,100.0 | 3.77× faster |
| ix  | 1,024 elements | 2,246.1 | 595.5 | 3.77× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 989.8 | 262.2 | 3.77× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,800.0 | 1,800.0 | 3.78× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,300.0 | 1,400.0 | 3.79× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,900.0 | 4,200.0 | 3.79× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 1,012.2 | 266.8 | 3.79× faster |
| trace | 32 × 32 | 1,302.5 | 343.0 | 3.80× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,900.0 | 500.0 | 3.80× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,900.0 | 500.0 | 3.80× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 800.0 | 210.0 | 3.81× faster |
| int64 | scalar 1,024 | 320.0 | 84.0 | 3.81× faster |
| intp | scalar 1,024 | 309.5 | 81.0 | 3.82× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,300.0 | 600.0 | 3.83× faster |
| copysign | 1,024 elements | 2,786.0 | 726.0 | 3.84× faster |
| 2D vector negation | pre-existing rows | 454.1 | 118.3 | 3.84× faster |
| unique: return index | 512 elements | 17,010.0 | 4,430.0 | 3.84× faster |
| 3D vector negation | pre-existing rows | 454.8 | 118.4 | 3.84× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,750.0 | 4,100.0 | 3.84× faster |
| amin | 1,024 elements | 1,647.9 | 428.9 | 3.84× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,043.3 | 271.3 | 3.85× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 10,000.0 | 2,600.0 | 3.85× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,800.0 | 4,100.0 | 3.85× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,048.7 | 272.0 | 3.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,400.0 | 1,400.0 | 3.86× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,700.0 | 700.0 | 3.86× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,700.0 | 700.0 | 3.86× faster |
| Output reuse: hypot | 8 × 3, float64 | 810.0 | 210.0 | 3.86× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 810.0 | 210.0 | 3.86× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,710.0 | 960.0 | 3.86× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,045.5 | 270.5 | 3.87× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,043.0 | 269.6 | 3.87× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 1,003.1 | 258.4 | 3.88× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,053.6 | 271.4 | 3.88× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,600.0 | 1,700.0 | 3.88× faster |
| intp | scalar 3 | 314.5 | 81.0 | 3.88× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,770.0 | 970.0 | 3.89× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,000.0 | 1,800.0 | 3.89× faster |
| eye | 2 × 2 | 1,497.5 | 385.0 | 3.89× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,250.0 | 3,400.0 | 3.90× faster |
| flatnonzero | 3 elements | 1,220.0 | 313.0 | 3.90× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,850.0 | 3,550.0 | 3.90× faster |
| ix  | 3 elements | 2,255.6 | 578.0 | 3.90× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 10,200.0 | 2,600.0 | 3.92× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,031.6 | 262.6 | 3.93× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 1,400.0 | 3.93× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,690.0 | 430.0 | 3.93× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,900.0 | 1,500.0 | 3.93× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,600.0 | 3,200.0 | 3.94× faster |
| Arguments: take clip | 8 × 3, float64 | 1,260.0 | 320.0 | 3.94× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,280.0 | 325.0 | 3.94× faster |
| diff | 3 elements | 2,253.5 | 572.0 | 3.94× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,700.0 | 1,700.0 | 3.94× faster |
| Output reuse: left shift | 8 × 3, int64 | 790.0 | 200.0 | 3.95× faster |
| stack | 1,024 elements | 3,295.9 | 833.8 | 3.95× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,850.0 | 3,500.0 | 3.96× faster |
| arange | 1,024 elements | 857.8 | 216.5 | 3.96× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,300.0 | 580.0 | 3.97× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,300.0 | 3,600.0 | 3.97× faster |
| Array protocol: iter | 3 int64 elements | 627.8 | 157.9 | 3.98× faster |
| amax | 1,024 elements | 1,650.8 | 414.8 | 3.98× faster |
| positive | 1,024 elements | 865.2 | 217.4 | 3.98× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 1,800.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 1,800.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 750.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,800.0 | 1,700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,800.0 | 1,700.0 | 4.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,000.0 | 3,500.0 | 4.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,800.0 | 700.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,600.0 | 650.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 2,000.0 | 500.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 3,200.0 | 800.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,800.0 | 1,200.0 | 4.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,800.0 | 1,700.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,000.0 | 250.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,000.0 | 250.0 | 4.00× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,880.0 | 470.0 | 4.00× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 800.0 | 200.0 | 4.00× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,323.6 | 330.3 | 4.01× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,970.0 | 740.0 | 4.01× faster |
| 2D vector addition | existing row, tuple as right operand | 776.8 | 193.2 | 4.02× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,900.0 | 3,200.0 | 4.03× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,300.0 | 1,800.0 | 4.06× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,300.0 | 1,800.0 | 4.06× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,460.0 | 360.0 | 4.06× faster |
| Output reuse: ptp | 8 × 3, float64 | 5,240.0 | 1,290.0 | 4.06× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,100.0 | 1,500.0 | 4.07× faster |
| distance | 1,024 elements | 3,092.0 | 759.7 | 4.07× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 910.6 | 223.5 | 4.07× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 1,300.0 | 4.08× faster |
| Array method: any | 3 elements | 1,454.5 | 356.5 | 4.08× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,900.0 | 1,200.0 | 4.08× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,900.0 | 1,200.0 | 4.08× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,880.0 | 950.0 | 4.08× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,780.0 | 680.0 | 4.09× faster |
| clip | 1,024 elements | 2,985.1 | 729.2 | 4.09× faster |
| Arguments: searchsorted right | 8 elements | 1,190.0 | 290.0 | 4.10× faster |
| take | 3 elements | 1,090.0 | 265.5 | 4.11× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,285.0 | 312.8 | 4.11× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,700.0 | 2,600.0 | 4.12× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,000.0 | 1,700.0 | 4.12× faster |
| Output reuse: stack | 8 × 3, float64 | 2,925.0 | 710.0 | 4.12× faster |
| trace | 1 × 3 | 1,263.5 | 306.5 | 4.12× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,600.0 | 1,600.0 | 4.12× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,610.0 | 390.0 | 4.13× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,450.0 | 3,500.0 | 4.13× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,900.0 | 700.0 | 4.14× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,850.0 | 3,100.0 | 4.15× faster |
| 3D vector addition | existing row, tuple as right operand | 814.9 | 196.3 | 4.15× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,370.0 | 330.0 | 4.15× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,400.0 | 1,300.0 | 4.15× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,830.0 | 440.0 | 4.16× faster |
| identity | 2 × 2 | 1,782.5 | 428.5 | 4.16× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,000.0 | 1,200.0 | 4.17× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,000.0 | 1,200.0 | 4.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,250.0 | 300.0 | 4.17× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,360.0 | 326.4 | 4.17× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,100.0 | 1,700.0 | 4.18× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,100.0 | 1,700.0 | 4.18× faster |
| isneginf | 1,024 elements | 2,596.5 | 621.0 | 4.18× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,700.0 | 1,600.0 | 4.19× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,700.0 | 1,600.0 | 4.19× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,050.0 | 4.19× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 13,000.0 | 3,100.0 | 4.19× faster |
| identity | 32 × 32 | 2,287.0 | 543.5 | 4.21× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,835.0 | 3,285.0 | 4.21× faster |
| 2D vector absolute value | pre-existing rows | 554.9 | 131.6 | 4.22× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,350.0 | 320.0 | 4.22× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,800.0 | 3,500.0 | 4.23× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,750.0 | 650.0 | 4.23× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,350.0 | 1,500.0 | 4.23× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,660.0 | 1,100.0 | 4.24× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,400.0 | 330.0 | 4.24× faster |
| 2D vector subtraction | existing row, tuple as right operand | 786.7 | 185.2 | 4.25× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,775.0 | 1,830.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,400.0 | 800.0 | 4.25× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 400.0 | 4.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 400.0 | 4.25× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 400.0 | 4.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 400.0 | 4.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 400.0 | 4.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 400.0 | 4.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 400.0 | 4.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 400.0 | 4.25× faster |
| in-place left shift | 1,024 elements | 1,700.0 | 400.0 | 4.25× faster |
| ravel multi index | 3 elements | 1,117.5 | 262.5 | 4.26× faster |
| integer divide | 3 elements, int64 | 979.1 | 229.9 | 4.26× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,400.0 | 1,500.0 | 4.27× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 3,000.0 | 700.0 | 4.29× faster |
| meshgrid | two 32-element vectors | 13,771.0 | 3,211.5 | 4.29× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 780.5 | 181.6 | 4.30× faster |
| searchsorted | 1,024 elements | 15,421.0 | 3,580.0 | 4.31× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,740.0 | 1,100.0 | 4.31× faster |
| integer operator.add | 1,024 elements, int64 | 1,303.8 | 301.7 | 4.32× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,500.0 | 1,500.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 3,900.0 | 900.0 | 4.33× faster |
| integer true divide | 3 elements, int64 | 998.3 | 230.3 | 4.33× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,560.0 | 590.0 | 4.34× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 780.4 | 179.7 | 4.34× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,855.0 | 1,115.0 | 4.35× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,250.0 | 3,500.0 | 4.36× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,050.0 | 700.0 | 4.36× faster |
| Array protocol: contains | 1,024 int64 elements | 2,457.7 | 562.8 | 4.37× faster |
| integer positive | 1,024 elements, int64 | 944.1 | 216.1 | 4.37× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,300.0 | 3,500.0 | 4.37× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,705.0 | 390.0 | 4.37× faster |
| broadcast arrays | 3 elements | 1,480.0 | 338.5 | 4.37× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 772.2 | 176.6 | 4.37× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,000.0 | 1,600.0 | 4.38× faster |
| 3D vector subtraction | existing row, tuple as right operand | 832.5 | 189.8 | 4.39× faster |
| 2D vector subtraction | existing row, tuple as left operand | 784.9 | 178.8 | 4.39× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,200.0 | 500.0 | 4.40× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,400.0 | 3,500.0 | 4.40× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 4,400.0 | 1,000.0 | 4.40× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 820.8 | 186.3 | 4.41× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,600.0 | 1,725.0 | 4.41× faster |
| cross | 1,024 × 3 | 28,524.5 | 6,462.9 | 4.41× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,800.0 | 2,900.0 | 4.41× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,200.0 | 1,400.0 | 4.43× faster |
| 3D vector subtraction | existing row, tuple as left operand | 817.5 | 184.4 | 4.43× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,020.0 | 230.0 | 4.43× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 815.8 | 183.7 | 4.44× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 11,530.0 | 2,590.0 | 4.45× faster |
| degrees | 1,024 elements | 2,088.5 | 469.0 | 4.45× faster |
| vecdot | 3 elements | 810.5 | 182.0 | 4.45× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,900.0 | 1,100.0 | 4.45× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,900.0 | 1,100.0 | 4.45× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 827.3 | 185.3 | 4.46× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,700.0 | 1,500.0 | 4.47× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,700.0 | 1,500.0 | 4.47× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,950.0 | 4,900.0 | 4.48× faster |
| 2D vector addition | existing row, tuple as left operand | 799.4 | 177.8 | 4.50× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,400.0 | 1,200.0 | 4.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,500.0 | 1,000.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,150.0 | 700.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,750.0 | 1,500.0 | 4.50× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 20,700.0 | 4,600.0 | 4.50× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,890.0 | 420.0 | 4.50× faster |
| isposinf | 1,024 elements | 3,052.5 | 677.5 | 4.51× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,940.0 | 430.0 | 4.51× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,650.0 | 2,800.0 | 4.52× faster |
| diff | 1,024 elements | 3,256.0 | 720.5 | 4.52× faster |
| expand dims | 3 elements | 1,437.5 | 318.0 | 4.52× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,885.0 | 1,080.0 | 4.52× faster |
| rad2deg | 1,024 elements | 2,108.9 | 465.9 | 4.53× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,260.0 | 720.0 | 4.53× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 21,750.0 | 4,800.0 | 4.53× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,800.0 | 1,500.0 | 4.53× faster |
| 3D vector absolute value | pre-existing rows | 615.4 | 135.6 | 4.54× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,770.0 | 390.0 | 4.54× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,270.0 | 500.0 | 4.54× faster |
| expand dims | 1,024 elements | 1,503.5 | 331.0 | 4.54× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 22,300.0 | 4,900.0 | 4.55× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 21,400.0 | 4,700.0 | 4.55× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 807.4 | 177.1 | 4.56× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| rollaxis | 1 × 3 | 836.0 | 182.5 | 4.58× faster |
| Output reuse: mean | 512 × 3, float64 | 10,900.0 | 2,375.0 | 4.59× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,600.0 | 4,700.0 | 4.60× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,900.0 | 5,200.0 | 4.60× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,650.0 | 4,700.0 | 4.61× faster |
| round | 1,024 elements | 1,614.8 | 350.2 | 4.61× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 650.0 | 4.62× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 650.0 | 4.62× faster |
| 3D vector addition | existing row, tuple as left operand | 834.0 | 180.7 | 4.62× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,850.0 | 400.0 | 4.62× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,600.0 | 5,100.0 | 4.63× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,300.0 | 4,600.0 | 4.63× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 24,100.0 | 5,200.0 | 4.63× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,100.0 | 1,100.0 | 4.64× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 8,055.0 | 1,735.0 | 4.64× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 797.1 | 171.2 | 4.66× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,300.0 | 5,000.0 | 4.66× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,200.0 | 900.0 | 4.67× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,200.0 | 900.0 | 4.67× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,200.0 | 900.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,200.0 | 900.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 300.0 | 4.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,600.0 | 2,700.0 | 4.67× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,200.0 | 900.0 | 4.67× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,200.0 | 900.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,590.0 | 340.0 | 4.68× faster |
| determinant | 32 × 32 | 12,195.0 | 2,606.5 | 4.68× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 14,300.0 | 3,050.0 | 4.69× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 6,800.0 | 1,450.0 | 4.69× faster |
| Arguments: prod dtype | 512 × 3, float64 | 7,950.0 | 1,695.0 | 4.69× faster |
| around | 1,024 elements | 1,635.0 | 348.5 | 4.69× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 24,200.0 | 5,150.0 | 4.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 6,600.0 | 1,400.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,650.0 | 350.0 | 4.71× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,270.0 | 480.0 | 4.73× faster |
| full | 3 elements | 970.0 | 205.0 | 4.73× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,660.0 | 350.0 | 4.74× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 24,700.0 | 5,200.0 | 4.75× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 1,200.0 | 4.75× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,900.0 | 400.0 | 4.75× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,800.0 | 800.0 | 4.75× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,900.0 | 400.0 | 4.75× faster |
| full like | 3 elements | 1,273.5 | 268.0 | 4.75× faster |
| integer operator.positive | 1,024 elements, int64 | 975.0 | 204.6 | 4.77× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 650.0 | 4.77× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 650.0 | 4.77× faster |
| broadcast shapes | 1,024 elements | 1,365.5 | 286.0 | 4.77× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,865.0 | 600.0 | 4.78× faster |
| prod | 1,024 elements | 2,553.5 | 534.5 | 4.78× faster |
| linalg.det | 32 × 32 | 12,093.0 | 2,529.5 | 4.78× faster |
| all | 1,024 elements | 3,546.5 | 739.2 | 4.80× faster |
| interp | 3 elements | 1,047.5 | 218.0 | 4.81× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,700.0 | 1,600.0 | 4.81× faster |
| Arguments: var correction | 512 × 3, float64 | 29,505.0 | 6,130.0 | 4.81× faster |
| interp.unordered | 3 elements | 1,036.5 | 215.0 | 4.82× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,800.0 | 1,200.0 | 4.83× faster |
| matmul | 3 elements | 940.4 | 194.2 | 4.84× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,800.0 | 4,900.0 | 4.86× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,955.0 | 6,165.0 | 4.86× faster |
| Output reuse: var | 512 × 3, float64 | 29,765.0 | 6,110.0 | 4.87× faster |
| broadcast shapes | 3 elements | 1,325.5 | 272.0 | 4.87× faster |
| stack | 3 elements | 2,559.6 | 524.8 | 4.88× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,615.0 | 330.0 | 4.89× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,950.0 | 600.0 | 4.92× faster |
| Output reuse: std | 512 × 3, float64 | 30,570.0 | 6,200.0 | 4.93× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,400.0 | 1,500.0 | 4.93× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,700.0 | 4,800.0 | 4.94× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,125.0 | 430.0 | 4.94× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 13,350.0 | 2,700.0 | 4.94× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,220.0 | 650.0 | 4.95× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,830.0 | 5,985.0 | 4.98× faster |
| Output reuse: divmod | 512 × 3, float64 | 21,665.0 | 4,345.0 | 4.99× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,920.0 | 6,200.0 | 4.99× faster |
| broadcast to | 1,024 elements | 2,430.0 | 487.0 | 4.99× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,500.0 | 900.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 21,500.0 | 4,300.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 2,000.0 | 400.0 | 5.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,000.0 | 800.0 | 5.00× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 6,000.0 | 1,200.0 | 5.00× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 21,550.0 | 4,300.0 | 5.01× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 21,600.0 | 4,300.0 | 5.02× faster |
| Arguments: std correction | 512 × 3, float64 | 30,625.0 | 6,090.0 | 5.03× faster |
| int64 | scalar 3 | 417.5 | 83.0 | 5.03× faster |
| right shift | 1,024 elements | 1,964.9 | 390.3 | 5.03× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,650.0 | 4,300.0 | 5.03× faster |
| flatnonzero | 1,024 elements | 5,247.0 | 1,039.0 | 5.05× faster |
| full like | 1,024 elements | 1,607.0 | 318.0 | 5.05× faster |
| nonzero | 1,024 elements | 4,845.0 | 958.5 | 5.05× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,645.0 | 720.0 | 5.06× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,100.0 | 1,400.0 | 5.07× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,050.0 | 600.0 | 5.08× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,050.0 | 600.0 | 5.08× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,050.0 | 600.0 | 5.08× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,100.0 | 1,200.0 | 5.08× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,100.0 | 1,200.0 | 5.08× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 550.0 | 5.09× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,900.0 | 4,300.0 | 5.09× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 23,200.0 | 4,550.0 | 5.10× faster |
| outer | 1,024 elements | 16,542.0 | 3,243.5 | 5.10× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,600.0 | 900.0 | 5.11× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,200.0 | 1,600.0 | 5.12× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,100.0 | 800.0 | 5.12× faster |
| full | 1,024 elements | 1,296.5 | 252.5 | 5.13× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,600.0 | 700.0 | 5.14× faster |
| Arguments: std dtype | 512 × 3, float64 | 30,685.0 | 5,965.0 | 5.14× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,500.0 | 680.0 | 5.15× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,150.0 | 1,000.0 | 5.15× faster |
| Output reuse: round | 8 × 3, float64 | 1,030.0 | 200.0 | 5.15× faster |
| where | 3 elements | 969.1 | 188.0 | 5.15× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 10,310.0 | 1,990.0 | 5.18× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,400.0 | 1,800.0 | 5.22× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,800.0 | 1,300.0 | 5.23× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,800.0 | 1,300.0 | 5.23× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,560.0 | 680.0 | 5.24× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,950.0 | 1,900.0 | 5.24× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,980.0 | 1,905.0 | 5.24× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,150.0 | 600.0 | 5.25× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 23,100.0 | 4,400.0 | 5.25× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 2,100.0 | 400.0 | 5.25× faster |
| broadcast to | 3 elements | 2,425.0 | 461.5 | 5.25× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,600.0 | 4,300.0 | 5.26× faster |
| Output reuse: radians | 512 × 3, float64 | 2,690.0 | 510.0 | 5.27× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,500.0 | 1,800.0 | 5.28× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,900.0 | 1,300.0 | 5.31× faster |
| hstack | 1,024 elements | 2,483.8 | 467.2 | 5.32× faster |
| Array protocol: repr | 1,024 int64 elements | 34,123.5 | 6,415.6 | 5.32× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| searchsorted | 3 elements | 1,072.0 | 200.5 | 5.35× faster |
| integer operator.true divide | 3 elements, int64 | 1,064.2 | 198.3 | 5.37× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,000.0 | 1,300.0 | 5.38× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,700.0 | 500.0 | 5.40× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,500.0 | 1,200.0 | 5.42× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,500.0 | 1,200.0 | 5.42× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,250.0 | 600.0 | 5.42× faster |
| argmax | 3 elements | 989.0 | 182.5 | 5.42× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 15,200.0 | 2,800.0 | 5.43× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,515.0 | 1,200.0 | 5.43× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 15,250.0 | 2,800.0 | 5.45× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 9,645.0 | 1,770.0 | 5.45× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 6,000.0 | 1,100.0 | 5.45× faster |
| hypot | 1,024 elements | 5,471.4 | 998.2 | 5.48× faster |
| argsort | 3 elements, non-monotonic | 1,220.5 | 222.5 | 5.49× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,600.0 | 1,200.0 | 5.50× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,600.0 | 1,200.0 | 5.50× faster |
| in-place mod | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise and | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise or | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise xor | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place left shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place right shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,645.0 | 480.0 | 5.51× faster |
| Array method: mean | 1,024 elements | 2,674.0 | 485.0 | 5.51× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,535.0 | 640.0 | 5.52× faster |
| integer operator.matmul | 3 elements, int64 | 948.6 | 171.1 | 5.54× faster |
| operator.right shift | 1,024 elements | 2,114.9 | 380.6 | 5.56× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,700.0 | 1,200.0 | 5.58× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,700.0 | 1,200.0 | 5.58× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,700.0 | 1,200.0 | 5.58× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,700.0 | 1,200.0 | 5.58× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,700.0 | 1,200.0 | 5.58× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,635.0 | 2,240.0 | 5.64× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 76,085.0 | 13,480.0 | 5.64× faster |
| Arguments: take clip | 512 × 3, float64 | 6,435.0 | 1,140.0 | 5.64× faster |
| repeat | 3 elements | 1,107.5 | 195.5 | 5.66× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,800.0 | 1,200.0 | 5.67× faster |
| in-place bitwise and | 1,024 elements | 1,700.0 | 300.0 | 5.67× faster |
| in-place bitwise or | 1,024 elements | 1,700.0 | 300.0 | 5.67× faster |
| in-place bitwise xor | 1,024 elements | 1,700.0 | 300.0 | 5.67× faster |
| interp | 1,024 elements | 7,798.5 | 1,375.0 | 5.67× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,650.0 | 1,700.0 | 5.68× faster |
| argmin | 3 elements | 1,033.5 | 182.0 | 5.68× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,850.0 | 500.0 | 5.70× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 16,000.0 | 2,800.0 | 5.71× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 2,000.0 | 350.0 | 5.71× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,660.0 | 815.0 | 5.72× faster |
| sum function: out | 8 × 4 × 3, float64 | 3,095.0 | 540.0 | 5.73× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 76,190.0 | 13,255.0 | 5.75× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,405.0 | 3,200.0 | 5.75× faster |
| fabs | 1,024 elements | 2,526.5 | 438.5 | 5.76× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 16,150.0 | 2,800.0 | 5.77× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 450.0 | 5.78× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,200.0 | 2,800.0 | 5.79× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| left shift | 1,024 elements | 1,664.8 | 286.6 | 5.81× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,415.0 | 760.0 | 5.81× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,790.0 | 3,405.0 | 5.81× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,300.0 | 1,600.0 | 5.81× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,595.0 | 790.0 | 5.82× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,700.0 | 3,200.0 | 5.84× faster |
| sum | 1,024 elements | 1,740.5 | 297.0 | 5.86× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,750.0 | 1,150.0 | 5.87× faster |
| meshgrid | two 3-element vectors | 12,268.5 | 2,089.5 | 5.87× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 19,400.0 | 3,300.0 | 5.88× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 18,250.0 | 3,100.0 | 5.89× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,300.0 | 900.0 | 5.89× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 900.0 | 5.89× faster |
| Arguments: unique equal nan | 512 elements | 15,260.0 | 2,590.0 | 5.89× faster |
| random.randint | 1,024 elements | 12,176.5 | 2,048.0 | 5.95× faster |
| zeros like: dtype=bool | 8 elements | 1,250.0 | 210.0 | 5.95× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,300.0 | 1,550.0 | 6.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 16,800.0 | 2,800.0 | 6.00× faster |
| 2D vector cross product | pre-existing rows | 497.0 | 82.4 | 6.03× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 68,230.0 | 11,310.0 | 6.03× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,630.0 | 270.0 | 6.04× faster |
| split | 1,024 elements | 8,097.0 | 1,325.5 | 6.11× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,000.0 | 1,800.0 | 6.11× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,500.0 | 900.0 | 6.11× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,500.0 | 900.0 | 6.11× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,500.0 | 900.0 | 6.11× faster |
| around | 3 elements | 1,154.0 | 188.5 | 6.12× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,200.0 | 1,500.0 | 6.13× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,635.0 | 750.0 | 6.18× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,800.0 | 1,100.0 | 6.18× faster |
| Output reuse: nanmax | 512 × 3, float64 | 20,085.0 | 3,240.0 | 6.20× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 17,400.0 | 2,800.0 | 6.21× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,600.0 | 900.0 | 6.22× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 900.0 | 6.22× faster |
| operator.left shift | 1,024 elements | 1,733.3 | 277.7 | 6.24× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 71,345.0 | 11,415.0 | 6.25× faster |
| rollaxis | 16 × 64 | 1,105.0 | 176.5 | 6.26× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,400.0 | 1,500.0 | 6.27× faster |
| zeros like: dtype=int | 8 elements | 1,255.0 | 200.0 | 6.28× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,200.0 | 2,900.0 | 6.28× faster |
| Output reuse: stack | 512 × 3, float64 | 8,980.0 | 1,430.0 | 6.28× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,849.5 | 3,316.5 | 6.29× faster |
| array | 1,024 elements | 37,035.5 | 5,882.2 | 6.30× faster |
| Array method: sum | 3 elements | 723.6 | 114.6 | 6.31× faster |
| array split | 1,024 elements | 7,652.5 | 1,209.5 | 6.33× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,700.0 | 900.0 | 6.33× faster |
| zeros like: dtype=bool | 512 elements | 1,330.0 | 210.0 | 6.33× faster |
| Output reuse: hypot | 512 × 3, float64 | 7,750.0 | 1,220.0 | 6.35× faster |
| deg2rad | 1,024 elements | 2,080.3 | 326.9 | 6.36× faster |
| zeros like: dtype=float | 8 elements | 1,210.0 | 190.0 | 6.37× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 25,057.0 | 3,931.5 | 6.37× faster |
| Output reuse: copysign | 512 × 3, float64 | 4,020.0 | 630.0 | 6.38× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 7,030.0 | 1,100.0 | 6.39× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 25,000.0 | 3,900.0 | 6.41× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,600.0 | 400.0 | 6.50× faster |
| array split | 3 elements | 6,790.5 | 1,044.5 | 6.50× faster |
| zeros like: dtype=int | 512 elements | 1,435.0 | 220.0 | 6.52× faster |
| radians | 1,024 elements | 2,091.3 | 320.6 | 6.52× faster |
| Array method: all | 3 elements | 1,377.7 | 210.8 | 6.54× faster |
| Output reuse: prod | 512 × 3, float64 | 6,700.0 | 1,025.0 | 6.54× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 19,000.0 | 2,900.0 | 6.55× faster |
| ones | 1,024 elements | 1,176.6 | 179.5 | 6.55× faster |
| Array method: mean | 3 elements | 2,236.0 | 341.0 | 6.56× faster |
| split | 3 elements | 7,075.0 | 1,067.5 | 6.63× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,315.0 | 500.0 | 6.63× faster |
| zeros like: dtype=float | 512 elements | 1,460.0 | 220.0 | 6.64× faster |
| ravel multi index | 1,024 elements | 6,235.5 | 939.0 | 6.64× faster |
| Arguments: array split axis | 512 × 3, float64 | 6,630.0 | 995.0 | 6.66× faster |
| Arguments: array split axis | 8 × 3, float64 | 6,545.0 | 980.0 | 6.68× faster |
| argwhere | 1,024 elements | 7,829.8 | 1,166.6 | 6.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,400.0 | 800.0 | 6.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 6,100.0 | 900.0 | 6.78× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 21,700.0 | 3,200.0 | 6.78× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 21,050.0 | 3,100.0 | 6.79× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 30,965.0 | 4,530.0 | 6.84× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,750.0 | 400.0 | 6.88× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,520.0 | 510.0 | 6.90× faster |
| operator.matmul | 3 elements | 967.0 | 140.0 | 6.91× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,600.0 | 1,100.0 | 6.91× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,600.0 | 1,100.0 | 6.91× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 18,800.0 | 2,700.0 | 6.96× faster |
| Output reuse: sum | 8 × 3, float64 | 2,090.0 | 300.0 | 6.97× faster |
| nansum | 1,024 elements, finite/NaN | 10,250.5 | 1,468.5 | 6.98× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,555.0 | 930.0 | 7.05× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,330.0 | 470.0 | 7.09× faster |
| unique with inverse indices | 512 elements, int64, reversed | 27,650.0 | 3,900.0 | 7.09× faster |
| Output reuse: argmin | 512 × 3, float64 | 6,170.0 | 870.0 | 7.09× faster |
| unique: return index, return counts, return inverse | 512 elements | 34,850.0 | 4,910.0 | 7.10× faster |
| Output reuse: prod | 8 × 3, float64 | 2,060.0 | 290.0 | 7.10× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,295.0 | 880.0 | 7.15× faster |
| nanmax | 3 elements, finite/NaN | 2,908.5 | 406.0 | 7.16× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,030.0 | 700.0 | 7.19× faster |
| Array method: any | 1,024 elements | 2,510.5 | 349.0 | 7.19× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,590.0 | 360.0 | 7.19× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| Arguments: unique options | 512 elements | 35,500.0 | 4,885.0 | 7.27× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 4,025.0 | 550.0 | 7.32× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 2,200.0 | 300.0 | 7.33× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,700.0 | 2,000.0 | 7.35× faster |
| sin | 1,024 elements | 4,359.3 | 590.1 | 7.39× faster |
| ones like | 3 elements | 1,468.0 | 198.0 | 7.41× faster |
| cos | 1,024 elements | 4,420.8 | 595.0 | 7.43× faster |
| round | 3 elements | 1,118.6 | 150.4 | 7.44× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 328,495.0 | 43,875.0 | 7.49× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,950.0 | 260.0 | 7.50× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,350.0 | 180.0 | 7.50× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,310.0 | 440.0 | 7.52× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,105.0 | 670.0 | 7.62× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 25,150.0 | 3,300.0 | 7.62× faster |
| prod | 3 elements | 1,431.0 | 187.5 | 7.63× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,840.0 | 240.0 | 7.67× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,920.0 | 250.0 | 7.68× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,230.0 | 290.0 | 7.69× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 25,700.0 | 3,300.0 | 7.79× faster |
| isneginf | 3 elements | 1,488.5 | 191.0 | 7.79× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,565.0 | 840.0 | 7.82× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,930.0 | 630.0 | 7.83× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 25,850.0 | 3,300.0 | 7.83× faster |
| zeros like | 1,024 elements | 1,484.6 | 189.0 | 7.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,150.0 | 400.0 | 7.88× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,825.0 | 990.0 | 7.90× faster |
| inner | 3 elements | 1,006.5 | 126.5 | 7.96× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,800.0 | 600.0 | 8.00× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,800.0 | 600.0 | 8.00× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,200.0 | 1,900.0 | 8.00× faster |
| ones | 3 elements | 977.8 | 120.6 | 8.11× faster |
| cumsum | 3 elements | 1,609.0 | 198.0 | 8.13× faster |
| ones like | 1,024 elements | 1,993.5 | 244.5 | 8.15× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,900.0 | 600.0 | 8.17× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 27,000.0 | 3,300.0 | 8.18× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,130.0 | 260.0 | 8.19× faster |
| Output reuse: floor divide | 512 × 3, float64 | 24,110.0 | 2,920.0 | 8.26× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,470.0 | 420.0 | 8.26× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,470.0 | 420.0 | 8.26× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,500.0 | 900.0 | 8.33× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,285.0 | 630.0 | 8.39× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 4,200.0 | 500.0 | 8.40× faster |
| hstack | 3 elements | 1,784.9 | 211.1 | 8.46× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,950.0 | 230.0 | 8.48× faster |
| Arguments: interp period | 8 elements | 11,725.0 | 1,380.0 | 8.50× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,400.0 | 400.0 | 8.50× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 4,300.0 | 500.0 | 8.60× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 5,290.0 | 610.0 | 8.67× faster |
| zeros like | 3 elements | 1,128.5 | 130.1 | 8.67× faster |
| clip | 3 elements | 2,160.7 | 248.8 | 8.68× faster |
| Output reuse: take | 8 × 3, float64 | 2,005.0 | 230.0 | 8.72× faster |
| mean | 1,024 elements | 3,439.5 | 389.5 | 8.83× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 28,330.0 | 3,200.0 | 8.85× faster |
| random.uniform | 3 elements | 2,055.0 | 230.0 | 8.93× faster |
| any | 3 elements | 2,151.0 | 240.5 | 8.94× faster |
| repeat | 1,024 elements | 6,943.5 | 776.0 | 8.95× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,800.0 | 200.0 | 9.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,650.0 | 400.0 | 9.12× faster |
| unique: return index | 8 elements | 6,030.0 | 660.0 | 9.14× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,905.0 | 640.0 | 9.23× faster |
| dot | 3 elements | 785.8 | 84.0 | 9.35× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,735.0 | 610.0 | 9.40× faster |
| Output reuse: all | 512 × 3, float64 | 9,645.0 | 1,020.0 | 9.46× faster |
| linspace | 1,024 elements | 6,962.8 | 732.7 | 9.50× faster |
| ptp | 3 elements | 2,490.0 | 262.0 | 9.50× faster |
| outer | 3 elements | 2,257.0 | 234.5 | 9.62× faster |
| amax | 3 elements | 1,373.5 | 142.4 | 9.65× faster |
| diagflat | 32 elements | 5,392.5 | 559.0 | 9.65× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 300.0 | 9.67× faster |
| amin | 3 elements | 1,350.2 | 139.4 | 9.69× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,850.0 | 190.0 | 9.74× faster |
| linspace: dtype=int64 | 8 samples | 7,425.0 | 760.0 | 9.77× faster |
| Output reuse: take | 512 × 3, float64 | 6,280.0 | 640.0 | 9.81× faster |
| tile | 1,024 elements | 3,567.5 | 363.0 | 9.83× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,780.0 | 180.0 | 9.89× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 27,850.0 | 2,800.0 | 9.95× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 4,000.0 | 400.0 | 10.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 300.0 | 10.00× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,300.0 | 230.0 | 10.00× faster |
| 3D vector dot product | pre-existing rows | 802.5 | 79.4 | 10.11× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,890.0 | 480.0 | 10.19× faster |
| interp.periodic | 3 elements | 12,212.5 | 1,195.0 | 10.22× faster |
| 2D vector dot product | pre-existing rows | 806.2 | 78.8 | 10.23× faster |
| tan | 1,024 elements | 6,323.7 | 617.8 | 10.24× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,840.0 | 570.0 | 10.25× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 27,900.0 | 2,700.0 | 10.33× faster |
| var | 1,024 elements | 11,579.0 | 1,115.5 | 10.38× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 57,655.0 | 5,540.0 | 10.41× faster |
| sum | 3 elements | 1,388.2 | 132.9 | 10.45× faster |
| isposinf | 3 elements | 1,746.0 | 167.0 | 10.46× faster |
| std | 1,024 elements | 12,454.0 | 1,186.0 | 10.50× faster |
| diagflat | 3 elements | 4,816.0 | 453.0 | 10.63× faster |
| cumprod | 3 elements | 1,613.4 | 151.1 | 10.68× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 58,375.0 | 5,420.0 | 10.77× faster |
| arccos | 1,024 elements | 6,846.3 | 635.2 | 10.78× faster |
| linspace: dtype=float64 | 8 samples | 6,420.0 | 595.0 | 10.79× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 22,875.0 | 2,100.0 | 10.89× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 21,960.0 | 2,010.0 | 10.93× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,910.0 | 630.0 | 10.97× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,675.0 | 5,530.0 | 11.15× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 61,465.0 | 5,510.0 | 11.16× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 22,430.0 | 2,010.0 | 11.16× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 6,070.0 | 540.0 | 11.24× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,255.0 | 5,420.0 | 11.30× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,825.0 | 5,190.0 | 11.53× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,615.0 | 400.0 | 11.54× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,695.0 | 5,340.0 | 11.55× faster |
| unique: axis=0, return counts | 512 × 2 | 233,585.0 | 20,210.0 | 11.56× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 61,555.0 | 5,310.0 | 11.59× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 55,800.0 | 4,800.0 | 11.62× faster |
| 3D vector squared length | pre-existing rows | 809.0 | 69.5 | 11.64× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,330.0 | 200.0 | 11.65× faster |
| indices | 2 × 2 | 4,623.5 | 395.0 | 11.71× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 56,800.0 | 4,800.0 | 11.83× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,625.0 | 390.0 | 11.86× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,300.0 | 1,200.0 | 11.92× faster |
| squared length | 3 elements | 846.3 | 70.1 | 12.07× faster |
| linspace: dtype=bool | 8 samples | 7,040.0 | 580.0 | 12.14× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,600.0 | 1,200.0 | 12.17× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,600.0 | 1,200.0 | 12.17× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,250.0 | 1,400.0 | 12.32× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,800.0 | 1,200.0 | 12.33× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 25,400.0 | 2,050.0 | 12.39× faster |
| unravel index | 1,024 elements | 15,231.0 | 1,227.0 | 12.41× faster |
| unique with inverse indices | 512 elements, float64, reversed | 27,650.0 | 2,200.0 | 12.57× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 25,400.0 | 2,000.0 | 12.70× faster |
| nansum | 3 elements, finite/NaN | 4,532.5 | 356.5 | 12.71× faster |
| unique: axis=0, return index | 512 × 2 | 256,645.0 | 20,110.0 | 12.76× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,150.0 | 1,100.0 | 12.86× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,835.0 | 220.0 | 12.89× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 12,900.0 | 1,000.0 | 12.90× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 18,100.0 | 1,400.0 | 12.93× faster |
| 2D vector squared length | pre-existing rows | 891.5 | 68.8 | 12.96× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 274,860.0 | 20,945.0 | 13.12× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,750.0 | 1,200.0 | 13.12× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,670.0 | 580.0 | 13.22× faster |
| mean | 3 elements | 2,939.5 | 220.0 | 13.36× faster |
| linspace: retstep=True | 8 samples | 5,880.0 | 440.0 | 13.36× faster |
| Output reuse: amin | 8 × 3, float64 | 5,230.0 | 390.0 | 13.41× faster |
| Output reuse: amax | 8 × 3, float64 | 5,250.0 | 390.0 | 13.46× faster |
| any | 1,024 elements | 3,263.0 | 241.0 | 13.54× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 17,800.0 | 1,300.0 | 13.69× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 26,400.0 | 1,900.0 | 13.89× faster |
| linspace: endpoint=False | 8 samples | 5,445.0 | 390.0 | 13.96× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,600.0 | 400.0 | 14.00× faster |
| Output reuse: any | 8 × 3, float64 | 3,645.0 | 260.0 | 14.02× faster |
| Output reuse: nanmax | 8 × 3, float64 | 4,350.0 | 310.0 | 14.03× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 13,350.0 | 950.0 | 14.05× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,550.0 | 1,100.0 | 14.14× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,850.0 | 270.0 | 14.26× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 5,000.0 | 350.0 | 14.29× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,750.0 | 400.0 | 14.38× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,900.0 | 1,100.0 | 14.45× faster |
| random.seed | seed value | 1,400.0 | 95.5 | 14.66× faster |
| all | 3 elements | 2,176.6 | 147.2 | 14.79× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 17,750.0 | 1,200.0 | 14.79× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,785.0 | 4,090.0 | 15.11× faster |
| mean function: out | 512 × 4 × 3, float64 | 62,045.0 | 4,020.0 | 15.43× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,850.0 | 3,970.0 | 15.58× faster |
| tile | 3 elements | 3,109.0 | 199.0 | 15.62× faster |
| Output reuse: mean | 8 × 3, float64 | 4,880.0 | 310.0 | 15.74× faster |
| Output reuse: all | 8 × 3, float64 | 4,255.0 | 270.0 | 15.76× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,200.0 | 900.0 | 15.78× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 18,960.0 | 1,200.0 | 15.80× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 61,835.0 | 3,890.0 | 15.90× faster |
| distance | 3 elements | 2,257.1 | 141.5 | 15.95× faster |
| Output reuse: nanmin | 8 × 3, float64 | 4,960.0 | 310.0 | 16.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 300.0 | 16.33× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,000.0 | 850.0 | 16.47× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,950.0 | 300.0 | 16.50× faster |
| linalg.norm | 3 elements | 1,572.7 | 95.1 | 16.54× faster |
| 3D vector distance | pre-existing rows | 2,278.0 | 137.1 | 16.62× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,190.0 | 190.0 | 16.79× faster |
| argwhere | 3 elements | 2,674.2 | 158.7 | 16.85× faster |
| 3D vector length (norm) | pre-existing rows | 1,548.5 | 91.8 | 16.87× faster |
| linspace: array endpoints, axis=1 | 512 samples | 33,485.0 | 1,970.0 | 17.00× faster |
| random.randint | 3 elements | 4,901.0 | 285.0 | 17.20× faster |
| 2D vector distance | pre-existing rows | 2,308.2 | 134.1 | 17.21× faster |
| 2D vector length (norm) | pre-existing rows | 1,564.7 | 90.4 | 17.31× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,600.0 | 900.0 | 17.33× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,100.0 | 800.0 | 17.62× faster |
| unique | 1,024 elements | 14,568.0 | 824.2 | 17.68× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,150.0 | 800.0 | 17.69× faster |
| 3D vector squared distance | pre-existing rows | 1,511.4 | 84.7 | 17.84× faster |
| squared distance | 3 elements | 1,554.4 | 86.6 | 17.95× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,885.0 | 215.0 | 18.07× faster |
| 2D vector squared distance | pre-existing rows | 1,514.5 | 83.5 | 18.14× faster |
| in-place mod | 1,024 elements | 9,100.0 | 500.0 | 18.20× faster |
| roll | 1,024 elements | 9,514.0 | 522.0 | 18.23× faster |
| linalg.det | 3 × 3 | 3,470.1 | 188.8 | 18.38× faster |
| Output reuse: any | 512 × 3, float64 | 9,440.0 | 510.0 | 18.51× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,900.0 | 800.0 | 18.62× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,950.0 | 800.0 | 18.69× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,100.0 | 800.0 | 18.88× faster |
| determinant | 3 × 3 | 3,597.0 | 189.4 | 18.99× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 16,250.0 | 850.0 | 19.12× faster |
| Output reuse: var | 8 × 3, float64 | 13,450.0 | 700.0 | 19.21× faster |
| roll | 3 elements | 8,630.0 | 437.5 | 19.73× faster |
| unique: return counts | 8 elements | 11,125.0 | 560.0 | 19.87× faster |
| nanmin | 3 elements, finite/NaN | 3,036.5 | 151.5 | 20.04× faster |
| Output reuse: std | 8 × 3, float64 | 13,300.0 | 660.0 | 20.15× faster |
| Output reuse: nansum | 8 × 3, float64 | 6,100.0 | 300.0 | 20.33× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 76,105.0 | 3,700.0 | 20.57× faster |
| normalize | 3 elements | 2,862.1 | 138.2 | 20.71× faster |
| sum function: out | 512 × 4 × 3, float64 | 57,975.0 | 2,790.0 | 20.78× faster |
| 2D vector normalization | pre-existing rows | 2,628.8 | 125.3 | 20.98× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,700.0 | 700.0 | 21.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,600.0 | 600.0 | 21.00× faster |
| 3D vector normalization | pre-existing rows | 2,666.5 | 126.8 | 21.03× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 15,220.0 | 720.0 | 21.14× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,700.0 | 600.0 | 21.17× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,800.0 | 600.0 | 21.33× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,760.0 | 220.0 | 21.64× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 57,715.0 | 2,630.0 | 21.94× faster |
| sum method: out | 512 × 4 × 3, float64 | 57,180.0 | 2,600.0 | 21.99× faster |
| linspace | 3 elements | 5,590.6 | 252.7 | 22.12× faster |
| unique with inverse indices | 8 elements, int64, reversed | 13,400.0 | 600.0 | 22.33× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 13,450.0 | 600.0 | 22.42× faster |
| Arguments: unique equal nan | 8 elements | 10,650.0 | 470.0 | 22.66× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 76,650.0 | 3,380.0 | 22.68× faster |
| unique: return index, return counts, return inverse | 8 elements | 20,900.0 | 920.0 | 22.72× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,465.0 | 500.0 | 22.93× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 83,620.0 | 3,640.0 | 22.97× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 58,800.0 | 2,540.0 | 23.15× faster |
| Arguments: var correction | 8 × 3, float64 | 11,225.0 | 475.0 | 23.63× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 84,190.0 | 3,550.0 | 23.72× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,500.0 | 600.0 | 24.17× faster |
| Arguments: unique options | 8 elements | 20,130.0 | 800.0 | 25.16× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,800.0 | 500.0 | 25.60× faster |
| Array protocol: contains | 3 int64 elements | 1,848.1 | 71.7 | 25.78× faster |
| linspace: array endpoints, axis=1 | 8 samples | 28,290.0 | 1,090.0 | 25.95× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,945.0 | 460.0 | 25.97× faster |
| Arguments: var dtype | 8 × 3, float64 | 11,630.0 | 430.0 | 27.05× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,885.0 | 430.0 | 27.64× faster |
| Arguments: std correction | 8 × 3, float64 | 12,050.0 | 430.0 | 28.02× faster |
| unique | 3 elements | 7,700.0 | 269.3 | 28.59× faster |
| isclose | 3 elements | 16,705.5 | 457.0 | 36.55× faster |
| std | 3 elements | 10,290.0 | 220.5 | 46.67× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 46,455.0 | 980.0 | 47.40× faster |
| unique: axis=0, return index | 8 × 2 | 35,790.0 | 670.0 | 53.42× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 54,560.0 | 930.0 | 58.67× faster |
| unique: axis=0, return counts | 8 × 2 | 42,480.0 | 685.0 | 62.01× faster |
| var | 3 elements | 9,945.0 | 151.0 | 65.86× faster |
| allclose | 3 elements | 17,158.5 | 253.5 | 67.69× faster |
| cross | 3 elements | 18,168.0 | 139.5 | 130.24× faster |
| 3D vector cross product | pre-existing rows | 18,919.0 | 135.7 | 139.42× faster |
| Array protocol: repr | 3 int64 elements | 22,792.0 | 114.2 | 199.58× faster |
| coplanar | 4 points | 23,690.5 | 69.0 | 343.34× faster |
| coplanar | 1,024 points | 1,505,959.5 | 2,011.0 | 748.86× faster |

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
