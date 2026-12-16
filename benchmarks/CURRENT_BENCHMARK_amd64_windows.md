# nvarray full benchmark (amd64, windows)

**2026-12-16 08:18 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1993/1997**
Median nvarray vs NumPy: **3.45× faster** · Average nvarray vs NumPy: **5.57× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| ascontiguousarray **NumPy wins** | 3 elements | 92.0 | 95.0 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 92.0 | 94.5 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 92.5 | 94.5 | 1.02× slower |
| asarray | 3 elements | 93.0 | 93.0 | same speed |
| Array protocol: len | 3 int64 elements | 53.4 | 52.7 | 1.01× faster |
| Output reuse: log2 | 512 × 3, float64 | 12,715.0 | 12,445.0 | 1.02× faster |
| Array protocol: len | 1,024 int64 elements | 52.9 | 51.5 | 1.03× faster |
| Array method: tobytes | 3 elements | 100.6 | 95.2 | 1.06× faster |
| Output reuse: power | 512 × 3, float64 | 26,395.0 | 24,845.0 | 1.06× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,625.0 | 25,060.0 | 1.06× faster |
| Output reuse: expm1 | 512 × 3, float64 | 8,930.0 | 8,345.0 | 1.07× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 19,350.0 | 18,060.0 | 1.07× faster |
| Output reuse: log10 | 512 × 3, float64 | 8,080.0 | 7,520.0 | 1.07× faster |
| Arguments: array copy | 8 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Output reuse: log | 512 × 3, float64 | 7,600.0 | 7,020.0 | 1.08× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,030.0 | 8,265.0 | 1.09× faster |
| sin out | 512 elements | 2,820.0 | 2,570.0 | 1.10× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 91,998.0 | 83,839.0 | 1.10× faster |
| Output reuse: sinh | 512 × 3, float64 | 12,365.0 | 11,250.0 | 1.10× faster |
| Array method: tolist | 3 elements | 137.5 | 124.8 | 1.10× faster |
| expm1 | 1,024 elements | 5,978.0 | 5,422.0 | 1.10× faster |
| Output reuse: log1p | 512 × 3, float64 | 10,090.0 | 9,120.0 | 1.11× faster |
| log1p | 1,024 elements | 7,211.5 | 6,517.5 | 1.11× faster |
| log2 | 1,024 elements | 8,605.5 | 7,773.5 | 1.11× faster |
| arcsin | 1,024 elements | 6,433.0 | 5,759.5 | 1.12× faster |
| Output reuse: tan | 512 × 3, float64 | 6,135.0 | 5,490.0 | 1.12× faster |
| log10 | 1,024 elements | 5,698.5 | 5,091.5 | 1.12× faster |
| sinh | 1,024 elements | 8,190.0 | 7,312.5 | 1.12× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,565.0 | 8,490.0 | 1.13× faster |
| Output reuse: exp | 512 × 3, float64 | 7,970.0 | 7,060.0 | 1.13× faster |
| arcsinh | 1,024 elements | 17,824.0 | 15,746.5 | 1.13× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 79,370.0 | 69,686.5 | 1.14× faster |
| Array protocol: reversed | 3 int64 elements | 334.2 | 293.3 | 1.14× faster |
| Array method: tolist | 1,024 elements | 17,016.0 | 14,873.5 | 1.14× faster |
| Output reuse: arctan | 512 × 3, float64 | 7,625.0 | 6,650.0 | 1.15× faster |
| Array method: tolist.rows | 3 × 3 float64 | 217.0 | 189.0 | 1.15× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| exp | 1,024 elements | 5,298.5 | 4,561.0 | 1.16× faster |
| log | 1,024 elements | 5,573.0 | 4,749.0 | 1.17× faster |
| Output reuse: floor | 512 × 3, float64 | 790.0 | 670.0 | 1.18× faster |
| Output reuse: ceil | 512 × 3, float64 | 800.0 | 670.0 | 1.19× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| Arguments: astype copy | 8 × 3, float64 | 150.0 | 125.0 | 1.20× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 56,368.0 | 46,963.0 | 1.20× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 71,193.5 | 59,083.5 | 1.20× faster |
| Array method: transpose | 3 elements | 266.5 | 219.5 | 1.21× faster |
| Array method: transpose | 1,024 elements | 267.0 | 219.5 | 1.22× faster |
| Array method: tobytes | 1,024 elements | 279.3 | 229.4 | 1.22× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,200.0 | 1,800.0 | 1.22× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| Output reuse: cos | 512 × 3, float64 | 4,535.0 | 3,710.0 | 1.22× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Array method: reshape | 1,024 elements | 222.5 | 180.5 | 1.23× faster |
| arctan | 1,024 elements | 5,694.0 | 4,583.5 | 1.24× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,580.0 | 1,250.0 | 1.26× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| vector norm: ord=3, axis=0 | 512 elements | 13,990.0 | 10,810.0 | 1.29× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 176.0 | 135.5 | 1.30× faster |
| Output reuse: trunc | 512 × 3, float64 | 840.0 | 640.0 | 1.31× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 14,040.0 | 10,610.0 | 1.32× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 3,067.6 | 2,255.3 | 1.36× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,600.0 | 1,900.0 | 1.37× faster |
| Array method: reshape | 3 elements | 221.8 | 161.9 | 1.37× faster |
| Arguments: bincount weights | 512 elements | 1,180.0 | 860.0 | 1.37× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 770.0 | 560.0 | 1.38× faster |
| Output reuse: sin | 512 × 3, float64 | 4,885.0 | 3,520.0 | 1.39× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,293.3 | 2,324.4 | 1.42× faster |
| float64 | scalar 1,024 | 126.0 | 88.5 | 1.42× faster |
| float64 | scalar 3 | 125.5 | 88.0 | 1.43× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| minimum | 1,024 elements | 841.1 | 587.7 | 1.43× faster |
| maximum | 1,024 elements | 868.3 | 599.8 | 1.45× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,600.0 | 1,100.0 | 1.45× faster |
| Output reuse: signbit | 512 × 3, float64 | 650.0 | 440.0 | 1.48× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| power | 3 elements | 492.4 | 328.2 | 1.50× faster |
| trunc | 1,024 elements | 740.5 | 490.5 | 1.51× faster |
| add | 3 elements | 417.2 | 275.5 | 1.51× faster |
| pow | 3 elements | 491.6 | 324.2 | 1.52× faster |
| sqrt | 1,024 elements | 1,162.0 | 755.7 | 1.54× faster |
| Output reuse: log2 | 8 × 3, float64 | 570.0 | 370.0 | 1.54× faster |
| iterable | 3 elements | 131.5 | 85.0 | 1.55× faster |
| Output reuse: log1p | 8 × 3, float64 | 530.0 | 340.0 | 1.56× faster |
| in-place floor divide | 1,024 elements | 2,200.0 | 1,400.0 | 1.57× faster |
| multiply | 3 elements | 424.9 | 270.1 | 1.57× faster |
| integer maximum | 1,024 elements, int64 | 827.4 | 525.1 | 1.58× faster |
| Output reuse: sinh | 8 × 3, float64 | 570.0 | 360.0 | 1.58× faster |
| iterable | 1,024 elements | 133.5 | 84.0 | 1.59× faster |
| Output reuse: expm1 | 8 × 3, float64 | 510.0 | 320.0 | 1.59× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| fmax | 1,024 elements | 832.5 | 513.5 | 1.62× faster |
| ceil | 1,024 elements | 768.4 | 473.2 | 1.62× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 2,700.0 | 1.63× faster |
| subtract | 3 elements | 427.8 | 261.5 | 1.64× faster |
| Arguments: empty like shape | 8 × 3, float64 | 410.0 | 250.0 | 1.64× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,600.0 | 2,800.0 | 1.64× faster |
| Output reuse: divide | 512 × 3, float64 | 1,450.0 | 880.0 | 1.65× faster |
| sqrt out | 512 elements | 810.0 | 490.0 | 1.65× faster |
| Output reuse: arcsin | 8 × 3, float64 | 530.0 | 320.0 | 1.66× faster |
| Array method: ravel | 1,024 elements | 151.6 | 91.3 | 1.66× faster |
| fmin | 1,024 elements | 839.5 | 504.0 | 1.67× faster |
| Output reuse: arctan | 8 × 3, float64 | 500.0 | 300.0 | 1.67× faster |
| remainder | 3 elements | 468.0 | 280.1 | 1.67× faster |
| Array method: ravel | 3 elements | 151.9 | 90.9 | 1.67× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,220.0 | 730.0 | 1.67× faster |
| mod | 3 elements | 467.3 | 278.9 | 1.68× faster |
| Output reuse: clip | 512 × 3, float64 | 2,755.0 | 1,640.0 | 1.68× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,700.0 | 2,200.0 | 1.68× faster |
| integer absolute | 1,024 elements, int64 | 1,047.0 | 621.0 | 1.69× faster |
| zeros | 3 elements | 201.4 | 119.2 | 1.69× faster |
| Output reuse: log | 8 × 3, float64 | 490.0 | 290.0 | 1.69× faster |
| result type | 3 elements | 234.1 | 138.4 | 1.69× faster |
| empty | 3 elements | 188.5 | 111.4 | 1.69× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,000.0 | 1.70× faster |
| floor | 1,024 elements | 735.9 | 432.4 | 1.70× faster |
| Output reuse: exp | 8 × 3, float64 | 480.0 | 280.0 | 1.71× faster |
| integer abs | 1,024 elements, int64 | 1,051.8 | 608.6 | 1.73× faster |
| Array protocol: pickle | 1,024 int64 elements | 6,932.8 | 3,972.6 | 1.75× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| fmin.different | 1,024 elements | 831.5 | 474.5 | 1.75× faster |
| isfinite | 1,024 elements | 662.0 | 375.5 | 1.76× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,211.5 | 2,385.6 | 1.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,600.0 | 2,600.0 | 1.77× faster |
| integer divide | 1,024 elements, int64 | 2,650.8 | 1,493.3 | 1.78× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| true divide | 1,024 elements | 1,018.6 | 570.7 | 1.78× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 26,900.0 | 15,065.0 | 1.79× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,900.0 | 1.79× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 1,900.0 | 1.79× faster |
| trunc | 3 elements | 387.5 | 216.5 | 1.79× faster |
| floor divide | 3 elements | 466.7 | 259.7 | 1.80× faster |
| interp.periodic | 1,024 elements | 50,018.5 | 27,733.0 | 1.80× faster |
| zeros | 1,024 elements | 334.7 | 185.5 | 1.80× faster |
| divide | 1,024 elements | 1,029.9 | 570.6 | 1.80× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 27,035.0 | 14,960.0 | 1.81× faster |
| Output reuse: power | 8 × 3, float64 | 1,070.0 | 590.0 | 1.81× faster |
| 3D vector addition | pre-existing rows | 448.7 | 247.2 | 1.82× faster |
| integer true divide | 1,024 elements, int64 | 2,705.4 | 1,490.4 | 1.82× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,000.0 | 2,200.0 | 1.82× faster |
| Output reuse: arccos | 8 × 3, float64 | 520.0 | 285.0 | 1.82× faster |
| size | 3 elements | 230.0 | 126.0 | 1.83× faster |
| Output reuse: degrees | 8 × 3, float64 | 420.0 | 230.0 | 1.83× faster |
| 2D vector addition | pre-existing rows | 445.7 | 243.5 | 1.83× faster |
| logical and | 1,024 elements | 1,586.8 | 863.1 | 1.84× faster |
| negative | 1,024 elements | 706.5 | 384.2 | 1.84× faster |
| size | 1,024 elements | 233.5 | 126.5 | 1.85× faster |
| linalg.norm | 1,024 elements | 1,624.6 | 874.8 | 1.86× faster |
| fabs | 3 elements | 394.0 | 212.0 | 1.86× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,300.0 | 2,300.0 | 1.87× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,200.0 | 3,300.0 | 1.88× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,700.0 | 2,500.0 | 1.88× faster |
| Arguments: empty like shape | 512 × 3, float64 | 470.0 | 250.0 | 1.88× faster |
| ndim | 3 elements | 197.5 | 105.0 | 1.88× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 1,700.0 | 1.88× faster |
| Output reuse: rint | 512 × 3, float64 | 810.0 | 430.0 | 1.88× faster |
| nvarray | 3 elements | 233.4 | 123.8 | 1.89× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,000.0 | 530.0 | 1.89× faster |
| empty like | 3 elements | 334.0 | 176.5 | 1.89× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 1,900.0 | 1.89× faster |
| Output reuse: log10 | 8 × 3, float64 | 570.0 | 300.0 | 1.90× faster |
| absolute | 1,024 elements | 732.0 | 384.8 | 1.90× faster |
| Output reuse: tan | 8 × 3, float64 | 495.0 | 260.0 | 1.90× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,000.0 | 2,100.0 | 1.90× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,000.0 | 2,100.0 | 1.90× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,300.0 | 5,400.0 | 1.91× faster |
| integer remainder | 1,024 elements, int64 | 8,143.5 | 4,266.2 | 1.91× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,500.0 | 5,500.0 | 1.91× faster |
| 3D vector component-wise multiplication | pre-existing rows | 455.9 | 238.8 | 1.91× faster |
| ndim | 1,024 elements | 197.5 | 103.0 | 1.92× faster |
| integer mod | 1,024 elements, int64 | 8,167.5 | 4,254.7 | 1.92× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 28,560.0 | 14,845.0 | 1.92× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 10,400.0 | 5,400.0 | 1.93× faster |
| Arguments: stack dtype | 512 × 3, float64 | 4,950.0 | 2,570.0 | 1.93× faster |
| 2D vector component-wise multiplication | pre-existing rows | 451.4 | 234.2 | 1.93× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,620.0 | 840.0 | 1.93× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,201.7 | 4,251.3 | 1.93× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,275.0 | 660.0 | 1.93× faster |
| Array method: min | 1,024 elements | 954.8 | 494.0 | 1.93× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 6,200.0 | 3,200.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,850.0 | 2,500.0 | 1.94× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,600.0 | 3,400.0 | 1.94× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,730.0 | 890.0 | 1.94× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,500.0 | 5,400.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 1,800.0 | 1.94× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,800.0 | 1.94× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,800.0 | 1.94× faster |
| Output reuse: isfinite | 512 × 3, float64 | 700.0 | 360.0 | 1.94× faster |
| greater equal | 1,024 elements | 724.3 | 372.4 | 1.94× faster |
| abs | 1,024 elements | 743.5 | 382.1 | 1.95× faster |
| Output reuse: isinf | 512 × 3, float64 | 705.0 | 360.0 | 1.96× faster |
| isscalar | 3 elements | 614.5 | 313.5 | 1.96× faster |
| Array protocol: unpickle | 3 int64 elements | 3,860.7 | 1,969.4 | 1.96× faster |
| signbit | 1,024 elements | 637.0 | 324.5 | 1.96× faster |
| 3D vector subtraction | pre-existing rows | 455.7 | 231.3 | 1.97× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,550.0 | 1,800.0 | 1.97× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,767.9 | 1,402.6 | 1.97× faster |
| greater | 1,024 elements | 741.8 | 375.2 | 1.98× faster |
| mod | 1,024 elements | 15,050.0 | 7,612.2 | 1.98× faster |
| Output reuse: remainder | 512 × 3, float64 | 22,495.0 | 11,350.0 | 1.98× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,800.0 | 1,410.0 | 1.99× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,980.0 | 1,500.0 | 1.99× faster |
| equal | 1,024 elements | 741.1 | 372.9 | 1.99× faster |
| 2D vector subtraction | pre-existing rows | 452.8 | 227.5 | 1.99× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 2,000.0 | 1,000.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,900.0 | 1,450.0 | 2.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| sin out | 8 elements | 420.0 | 210.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,600.0 | 1,300.0 | 2.00× faster |
| Output reuse: radians | 8 × 3, float64 | 420.0 | 210.0 | 2.00× faster |
| Output reuse: square | 8 × 3, float64 | 400.0 | 200.0 | 2.00× faster |
| Output reuse: abs | 512 × 3, float64 | 800.0 | 400.0 | 2.00× faster |
| Output reuse: negative | 512 × 3, float64 | 780.0 | 390.0 | 2.00× faster |
| empty | 1,024 elements | 244.1 | 121.8 | 2.00× faster |
| less | 1,024 elements | 756.7 | 377.2 | 2.01× faster |
| integer add | 3 elements, int64 | 426.2 | 212.4 | 2.01× faster |
| sinh | 3 elements | 407.5 | 203.0 | 2.01× faster |
| deg2rad | 3 elements | 379.2 | 188.9 | 2.01× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,370.0 | 1,180.0 | 2.01× faster |
| remainder | 1,024 elements | 15,125.5 | 7,523.9 | 2.01× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,325.0 | 2,640.0 | 2.02× faster |
| Array method: max | 1,024 elements | 957.4 | 474.6 | 2.02× faster |
| arcsinh | 3 elements | 427.0 | 211.0 | 2.02× faster |
| logical xor | 3 elements | 430.8 | 212.0 | 2.03× faster |
| Array method: copy | 3 elements | 279.8 | 137.3 | 2.04× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,113.6 | 545.8 | 2.04× faster |
| expm1 | 3 elements | 404.5 | 198.0 | 2.04× faster |
| integer multiply | 3 elements, int64 | 429.8 | 210.2 | 2.04× faster |
| rint | 3 elements | 395.0 | 193.0 | 2.05× faster |
| radians | 3 elements | 384.0 | 186.9 | 2.05× faster |
| arctan | 3 elements | 382.5 | 186.0 | 2.06× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,700.0 | 2.06× faster |
| fromiter | 3 elements | 678.5 | 329.0 | 2.06× faster |
| frombuffer.writable | 1,024 elements | 262.0 | 127.0 | 2.06× faster |
| normalize | 1,024 elements | 3,300.3 | 1,598.8 | 2.06× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 1,550.0 | 2.06× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 446.8 | 216.4 | 2.06× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,385.0 | 670.0 | 2.07× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 2,800.0 | 2.07× faster |
| power | 1,024 elements | 17,938.5 | 8,654.3 | 2.07× faster |
| nvarray | 1,024 elements | 374.6 | 180.7 | 2.07× faster |
| isscalar | 1,024 elements | 634.5 | 306.0 | 2.07× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,600.0 | 2,700.0 | 2.07× faster |
| Array method: flatten | 3 elements | 284.9 | 137.3 | 2.08× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,400.0 | 2,600.0 | 2.08× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,400.0 | 2,600.0 | 2.08× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 540.0 | 260.0 | 2.08× faster |
| arcsin | 3 elements | 412.5 | 198.5 | 2.08× faster |
| frombuffer.writable | 3 elements | 265.0 | 127.5 | 2.08× faster |
| log1p | 3 elements | 390.0 | 187.5 | 2.08× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,500.0 | 1,200.0 | 2.08× faster |
| Arguments: fromiter count | 8 Python integers | 750.0 | 360.0 | 2.08× faster |
| subtract | 1,024 elements | 813.6 | 390.5 | 2.08× faster |
| logical or | 3 elements | 435.1 | 208.6 | 2.09× faster |
| rad2deg | 3 elements | 388.2 | 186.0 | 2.09× faster |
| Output reuse: sin | 8 × 3, float64 | 460.0 | 220.0 | 2.09× faster |
| pow | 1,024 elements | 17,975.0 | 8,574.2 | 2.10× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,900.0 | 2.11× faster |
| Output reuse: trunc | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| exp | 3 elements | 416.0 | 197.5 | 2.11× faster |
| array | 3 elements | 404.2 | 191.7 | 2.11× faster |
| right shift | 3 elements | 431.9 | 204.8 | 2.11× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,800.0 | 2.11× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 950.0 | 450.0 | 2.11× faster |
| log2 | 3 elements | 399.0 | 189.0 | 2.11× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,500.0 | 2,600.0 | 2.12× faster |
| degrees | 3 elements | 381.4 | 180.2 | 2.12× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,200.0 | 3,400.0 | 2.12× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,000.0 | 3,300.0 | 2.12× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,400.0 | 4,900.0 | 2.12× faster |
| bitwise and | 3 elements | 386.0 | 181.8 | 2.12× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| square | 3 elements | 387.5 | 182.0 | 2.13× faster |
| arctan2 | 1,024 elements | 13,545.0 | 6,353.1 | 2.13× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,200.0 | 1,500.0 | 2.13× faster |
| log10 | 3 elements | 408.0 | 191.0 | 2.14× faster |
| Output reuse: cos | 8 × 3, float64 | 470.0 | 220.0 | 2.14× faster |
| Array protocol: pickle | 3 int64 elements | 6,098.5 | 2,852.8 | 2.14× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 750.0 | 350.0 | 2.14× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 580.0 | 270.0 | 2.15× faster |
| rint | 1,024 elements | 793.0 | 369.0 | 2.15× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,440.0 | 670.0 | 2.15× faster |
| integer floor divide | 3 elements, int64 | 450.4 | 209.3 | 2.15× faster |
| integer subtract | 3 elements, int64 | 424.7 | 197.3 | 2.15× faster |
| 3D vector component-wise division | pre-existing rows | 444.1 | 206.1 | 2.15× faster |
| log | 3 elements | 392.5 | 182.0 | 2.16× faster |
| less equal | 1,024 elements | 740.3 | 342.8 | 2.16× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,600.0 | 8,600.0 | 2.16× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,580.0 | 730.0 | 2.16× faster |
| not equal | 1,024 elements | 739.3 | 341.5 | 2.16× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,410.0 | 650.0 | 2.17× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,100.0 | 2,800.0 | 2.18× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,100.0 | 2,800.0 | 2.18× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 3,300.0 | 2.18× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,650.0 | 2.18× faster |
| left shift | 3 elements | 440.8 | 202.0 | 2.18× faster |
| where(condition): 2d | 512 × 2 | 6,370.0 | 2,915.0 | 2.19× faster |
| Arguments: transpose axes | 8 × 3, float64 | 470.0 | 215.0 | 2.19× faster |
| Output reuse: square | 512 × 3, float64 | 820.0 | 375.0 | 2.19× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,600.0 | 2.19× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,500.0 | 1,600.0 | 2.19× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,100.0 | 4,600.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,100.0 | 500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,100.0 | 500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,600.0 | 3,000.0 | 2.20× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.0 | 3,000.0 | 2.20× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,500.0 | 2,950.0 | 2.20× faster |
| 2D vector component-wise division | pre-existing rows | 444.5 | 201.7 | 2.20× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,300.0 | 8,300.0 | 2.20× faster |
| arctan2 | 3 elements | 457.1 | 207.3 | 2.21× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,400.0 | 2,900.0 | 2.21× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,050.0 | 8,600.0 | 2.22× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,020.0 | 460.0 | 2.22× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,000.0 | 2,700.0 | 2.22× faster |
| sqrt out | 8 elements | 400.0 | 180.0 | 2.22× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 10,250.0 | 4,600.0 | 2.23× faster |
| nanmax | 1,024 elements, finite/NaN | 3,137.5 | 1,404.5 | 2.23× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,800.0 | 1,700.0 | 2.24× faster |
| integer power | 3 elements, int64 | 424.7 | 189.9 | 2.24× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,300.0 | 4,600.0 | 2.24× faster |
| where(condition): 1d | 512 elements | 1,930.0 | 860.0 | 2.24× faster |
| frombuffer | 3 elements | 276.5 | 123.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,500.0 | 2,000.0 | 2.25× faster |
| integer less | 1,024 elements, int64 | 813.5 | 360.1 | 2.26× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 6,100.0 | 2,700.0 | 2.26× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 6,100.0 | 2,700.0 | 2.26× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 2,300.0 | 2.26× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,200.0 | 2,300.0 | 2.26× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,700.0 | 8,700.0 | 2.26× faster |
| isinf | 1,024 elements | 665.0 | 293.5 | 2.27× faster |
| integer pow | 1,024 elements, int64 | 2,202.2 | 970.8 | 2.27× faster |
| Output reuse: add | 512 × 3, float64 | 1,045.0 | 460.0 | 2.27× faster |
| integer pow | 3 elements, int64 | 425.3 | 187.2 | 2.27× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,500.0 | 1,100.0 | 2.27× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,500.0 | 1,100.0 | 2.27× faster |
| Arguments: transpose axes | 512 × 3, float64 | 500.0 | 220.0 | 2.27× faster |
| frombuffer | 1,024 elements | 277.5 | 122.0 | 2.27× faster |
| matmul | 1,024 elements | 1,171.1 | 514.4 | 2.28× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,400.0 | 3,250.0 | 2.28× faster |
| where(condition): 1d | 8 elements | 410.0 | 180.0 | 2.28× faster |
| Output reuse: sign | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| integer power | 1,024 elements, int64 | 2,194.8 | 962.8 | 2.28× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,710.0 | 750.0 | 2.28× faster |
| integer mod | 3 elements, int64 | 443.5 | 194.4 | 2.28× faster |
| integer remainder | 3 elements, int64 | 443.7 | 194.0 | 2.29× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,030.0 | 450.0 | 2.29× faster |
| bitwise xor | 3 elements | 429.7 | 187.5 | 2.29× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,700.0 | 2.29× faster |
| Output reuse: greater equal | 512 × 3, float64 | 920.0 | 400.0 | 2.30× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,800.0 | 8,600.0 | 2.30× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 25,100.0 | 10,900.0 | 2.30× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,950.0 | 8,200.0 | 2.31× faster |
| logical or | 1,024 elements | 1,583.7 | 685.0 | 2.31× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,850.0 | 800.0 | 2.31× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,700.0 | 1,600.0 | 2.31× faster |
| integer greater | 1,024 elements, int64 | 842.4 | 363.8 | 2.32× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,400.0 | 11,400.0 | 2.32× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 26,200.0 | 11,300.0 | 2.32× faster |
| integer greater equal | 1,024 elements, int64 | 852.5 | 367.1 | 2.32× faster |
| integer not equal | 3 elements, int64 | 432.1 | 185.6 | 2.33× faster |
| integer less | 3 elements, int64 | 425.7 | 182.6 | 2.33× faster |
| bitwise or | 3 elements | 435.5 | 186.7 | 2.33× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,500.0 | 2.33× faster |
| integer greater equal | 3 elements, int64 | 433.2 | 185.6 | 2.33× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,400.0 | 11,300.0 | 2.34× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,700.0 | 8,000.0 | 2.34× faster |
| Output reuse: greater | 512 × 3, float64 | 935.0 | 400.0 | 2.34× faster |
| integer equal | 3 elements, int64 | 436.1 | 186.5 | 2.34× faster |
| integer less equal | 1,024 elements, int64 | 831.0 | 355.2 | 2.34× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,750.0 | 1,600.0 | 2.34× faster |
| Array method: astype | 3 elements | 385.4 | 164.3 | 2.35× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 11,500.0 | 4,900.0 | 2.35× faster |
| floor divide | 1,024 elements | 15,167.5 | 6,462.6 | 2.35× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 25,600.0 | 10,900.0 | 2.35× faster |
| Output reuse: logical not | 8 × 3, float64 | 400.0 | 170.0 | 2.35× faster |
| floor | 3 elements | 392.1 | 166.6 | 2.35× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,400.0 | 2.36× faster |
| cumprod | 1,024 elements | 5,119.1 | 2,171.5 | 2.36× faster |
| argmax | 1,024 elements | 1,225.5 | 519.5 | 2.36× faster |
| dot | 1,024 elements | 879.9 | 372.6 | 2.36× faster |
| integer greater | 3 elements, int64 | 433.7 | 183.4 | 2.36× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,800.0 | 10,900.0 | 2.37× faster |
| ceil | 3 elements | 391.6 | 165.4 | 2.37× faster |
| less | 3 elements | 442.3 | 186.4 | 2.37× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,600.0 | 2.38× faster |
| integer less equal | 3 elements, int64 | 431.0 | 181.4 | 2.38× faster |
| where(condition): 2d | 8 × 2 | 690.0 | 290.0 | 2.38× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,500.0 | 1,050.0 | 2.38× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,500.0 | 3,150.0 | 2.38× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 500.0 | 210.0 | 2.38× faster |
| Output reuse: ptp | 512 × 3, float64 | 30,380.0 | 12,750.0 | 2.38× faster |
| equal | 3 elements | 443.3 | 185.8 | 2.39× faster |
| integer negative | 1,024 elements, int64 | 691.6 | 289.6 | 2.39× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,800.0 | 2.39× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,800.0 | 2.39× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 1,800.0 | 2.39× faster |
| Output reuse: amin | 512 × 3, float64 | 15,250.0 | 6,380.0 | 2.39× faster |
| integer minimum | 1,024 elements, int64 | 896.1 | 374.8 | 2.39× faster |
| hypot | 3 elements | 433.8 | 181.3 | 2.39× faster |
| Output reuse: isnan | 512 × 3, float64 | 670.0 | 280.0 | 2.39× faster |
| not equal | 3 elements | 440.9 | 183.9 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 480.0 | 200.0 | 2.40× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 26,700.0 | 11,100.0 | 2.41× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,850.0 | 1,600.0 | 2.41× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,500.0 | 11,000.0 | 2.41× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,100.0 | 1,700.0 | 2.41× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,100.0 | 1,700.0 | 2.41× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,350.0 | 1,800.0 | 2.42× faster |
| logical and | 3 elements | 435.0 | 179.8 | 2.42× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,650.0 | 8,100.0 | 2.43× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| Output reuse: amax | 512 × 3, float64 | 15,185.0 | 6,250.0 | 2.43× faster |
| greater | 3 elements | 443.7 | 182.6 | 2.43× faster |
| nanmin | 1,024 elements, finite/NaN | 3,262.5 | 1,342.5 | 2.43× faster |
| less equal | 3 elements | 442.4 | 181.9 | 2.43× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,035.0 | 425.0 | 2.44× faster |
| Output reuse: equal | 512 × 3, float64 | 950.0 | 390.0 | 2.44× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,600.0 | 2.44× faster |
| Arguments: astype dtype | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| Output reuse: rint | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| Output reuse: signbit | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| Array method: astype | 1,024 elements | 1,029.7 | 422.0 | 2.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 900.0 | 2.44× faster |
| integer operator.add | 3 elements, int64 | 468.0 | 191.4 | 2.45× faster |
| multiply | 1,024 elements | 839.9 | 342.9 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 2,000.0 | 2.45× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,400.0 | 2,200.0 | 2.45× faster |
| greater equal | 3 elements | 444.5 | 181.0 | 2.46× faster |
| bincount | 3 elements | 494.5 | 201.0 | 2.46× faster |
| unravel index | 3 elements | 854.5 | 346.5 | 2.47× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 1,900.0 | 2.47× faster |
| integer operator.multiply | 3 elements, int64 | 473.9 | 191.5 | 2.47× faster |
| column stack | 1,024 elements | 3,632.0 | 1,463.0 | 2.48× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,860.0 | 1,150.0 | 2.49× faster |
| signbit | 3 elements | 377.0 | 151.0 | 2.50× faster |
| integer operator.power | 1,024 elements, int64 | 2,352.4 | 942.2 | 2.50× faster |
| copysign | 3 elements | 429.5 | 172.0 | 2.50× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,500.0 | 8,200.0 | 2.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| in-place power | 3 elements | 500.0 | 200.0 | 2.50× faster |
| Arguments: tobytes order | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| Output reuse: negative | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| Output reuse: positive | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| Output reuse: floor | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| Output reuse: ceil | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| Output reuse: isnan | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| Output reuse: isfinite | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| Output reuse: invert | 8 × 3, int64 | 400.0 | 160.0 | 2.50× faster |
| integer divmod | 3 elements, int64 | 1,114.7 | 445.0 | 2.50× faster |
| isnan | 3 elements | 381.5 | 152.0 | 2.51× faster |
| integer equal | 1,024 elements, int64 | 776.4 | 309.2 | 2.51× faster |
| copy | 3 elements | 508.0 | 202.0 | 2.51× faster |
| operator.divmod | 3 elements | 1,206.4 | 478.5 | 2.52× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,300.0 | 2,100.0 | 2.52× faster |
| reshape | 1,024 elements | 707.0 | 280.0 | 2.52× faster |
| round.decimals | 3 elements | 2,754.5 | 1,089.0 | 2.53× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,300.0 | 1,700.0 | 2.53× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,300.0 | 1,700.0 | 2.53× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,300.0 | 1,700.0 | 2.53× faster |
| minimum | 3 elements | 442.2 | 174.5 | 2.53× faster |
| maximum | 3 elements | 442.9 | 174.7 | 2.54× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,300.0 | 2.54× faster |
| transpose | 1 × 3 | 379.0 | 149.0 | 2.54× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 1,650.0 | 2.55× faster |
| tan | 3 elements | 390.7 | 153.4 | 2.55× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,100.0 | 2,000.0 | 2.55× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 1,800.0 | 2.56× faster |
| isfinite | 3 elements | 386.0 | 151.0 | 2.56× faster |
| isinf | 3 elements | 384.0 | 150.0 | 2.56× faster |
| Output reuse: abs | 8 × 3, float64 | 410.0 | 160.0 | 2.56× faster |
| arccos | 3 elements | 402.6 | 156.9 | 2.57× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,800.0 | 8,100.0 | 2.57× faster |
| Output reuse: less | 512 × 3, float64 | 925.0 | 360.0 | 2.57× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| squeeze | 1 × 16 × 64 | 360.5 | 140.0 | 2.58× faster |
| sin | 3 elements | 385.8 | 149.7 | 2.58× faster |
| operator.floordiv | 3 elements | 499.4 | 193.7 | 2.58× faster |
| operator.left shift | 3 elements | 488.9 | 189.6 | 2.58× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,900.0 | 1,900.0 | 2.58× faster |
| Output reuse: sqrt | 8 × 3, float64 | 400.0 | 155.0 | 2.58× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,550.0 | 600.0 | 2.58× faster |
| integer operator.less | 1,024 elements, int64 | 883.1 | 341.6 | 2.59× faster |
| Output reuse: concatenate | 8 × 3, float64 | 1,010.0 | 390.0 | 2.59× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 11,400.0 | 4,400.0 | 2.59× faster |
| integer not equal | 1,024 elements, int64 | 822.4 | 317.2 | 2.59× faster |
| Output reuse: sign | 512 × 3, float64 | 1,505.0 | 580.0 | 2.59× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,570.0 | 605.0 | 2.60× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,725.0 | 1,435.0 | 2.60× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,300.0 | 500.0 | 2.60× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,300.0 | 500.0 | 2.60× faster |
| Output reuse: less equal | 512 × 3, float64 | 910.0 | 350.0 | 2.60× faster |
| squared length | 1,024 elements | 964.0 | 369.9 | 2.61× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 600.0 | 230.0 | 2.61× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,800.0 | 9,500.0 | 2.61× faster |
| concatenate | 3 elements | 774.0 | 296.0 | 2.61× faster |
| integer positive | 3 elements, int64 | 390.9 | 149.4 | 2.62× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 2,100.0 | 2.62× faster |
| sign | 3 elements | 392.0 | 149.6 | 2.62× faster |
| cos | 3 elements | 386.5 | 147.4 | 2.62× faster |
| integer operator.subtract | 3 elements, int64 | 477.5 | 181.9 | 2.63× faster |
| Array method: flatten | 1,024 elements | 538.7 | 205.0 | 2.63× faster |
| logical not | 1,024 elements | 1,228.8 | 467.3 | 2.63× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 26,300.0 | 10,000.0 | 2.63× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 12,100.0 | 4,600.0 | 2.63× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 1,900.0 | 2.63× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,000.0 | 1,900.0 | 2.63× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,000.0 | 380.0 | 2.63× faster |
| bitwise not | 3 elements | 387.4 | 147.1 | 2.63× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,750.0 | 1,800.0 | 2.64× faster |
| Array method: copy | 1,024 elements | 546.4 | 206.8 | 2.64× faster |
| shape | 1,024 elements | 218.0 | 82.5 | 2.64× faster |
| Output reuse: not equal | 512 × 3, float64 | 925.0 | 350.0 | 2.64× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,200.0 | 9,900.0 | 2.65× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,700.0 | 2.65× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,700.0 | 2.65× faster |
| logical xor | 1,024 elements | 2,154.5 | 813.7 | 2.65× faster |
| operator.right shift | 3 elements | 488.8 | 184.5 | 2.65× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,280.0 | 860.0 | 2.65× faster |
| invert | 3 elements | 388.5 | 146.4 | 2.65× faster |
| Arguments: bincount weights | 8 elements | 690.0 | 260.0 | 2.65× faster |
| nonzero | 3 elements | 552.0 | 208.0 | 2.65× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,950.0 | 6,750.0 | 2.66× faster |
| around.decimals | 3 elements | 2,743.5 | 1,029.5 | 2.66× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,800.0 | 1,800.0 | 2.67× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,400.0 | 6,900.0 | 2.67× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,800.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| Arguments: searchsorted right | 512 elements | 1,120.0 | 420.0 | 2.67× faster |
| Output reuse: isinf | 8 × 3, float64 | 400.0 | 150.0 | 2.67× faster |
| shape | 3 elements | 220.5 | 82.5 | 2.67× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,310.0 | 490.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,550.0 | 1,700.0 | 2.68× faster |
| positive | 3 elements | 389.9 | 145.5 | 2.68× faster |
| fmin | 3 elements | 454.5 | 169.5 | 2.68× faster |
| operator.matmul | 1,024 elements | 1,057.0 | 394.0 | 2.68× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 1,900.0 | 2.68× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,600.0 | 2.69× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 1,600.0 | 2.69× faster |
| Output reuse: fabs | 8 × 3, float64 | 430.0 | 160.0 | 2.69× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,000.0 | 2,600.0 | 2.69× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,750.0 | 650.0 | 2.69× faster |
| atleast 1d | 3 elements | 304.5 | 113.0 | 2.69× faster |
| fmax | 3 elements | 455.5 | 169.0 | 2.70× faster |
| integer absolute | 3 elements, int64 | 390.8 | 144.9 | 2.70× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,700.0 | 1,000.0 | 2.70× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,080.0 | 400.0 | 2.70× faster |
| atleast 1d | 1,024 elements | 304.0 | 112.5 | 2.70× faster |
| integer operator.remainder | 3 elements, int64 | 485.2 | 179.5 | 2.70× faster |
| integer minimum | 3 elements, int64 | 439.1 | 162.4 | 2.70× faster |
| Arguments: interp period | 512 elements | 21,065.0 | 7,790.0 | 2.70× faster |
| integer maximum | 3 elements, int64 | 439.1 | 162.3 | 2.71× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,700.0 | 2.71× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,600.0 | 1,700.0 | 2.71× faster |
| integer operator.greater equal | 1,024 elements, int64 | 916.8 | 338.6 | 2.71× faster |
| count nonzero | 3 elements | 294.0 | 108.5 | 2.71× faster |
| integer operator.negative | 1,024 elements, int64 | 744.8 | 274.6 | 2.71× faster |
| integer abs | 3 elements, int64 | 392.5 | 144.7 | 2.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 700.0 | 2.71× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 700.0 | 2.71× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 444.0 | 163.5 | 2.72× faster |
| diagonal | 1 × 3 | 670.0 | 246.0 | 2.72× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 550.0 | 2.73× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,500.0 | 2.73× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,250.0 | 9,600.0 | 2.73× faster |
| integer operator.greater | 1,024 elements, int64 | 962.3 | 351.9 | 2.73× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,250.0 | 7,400.0 | 2.74× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,200.0 | 1,900.0 | 2.74× faster |
| inner | 1,024 elements | 1,057.5 | 385.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,600.0 | 2.75× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,750.0 | 9,700.0 | 2.76× faster |
| integer operator.power | 3 elements, int64 | 484.5 | 175.6 | 2.76× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,900.0 | 2,500.0 | 2.76× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,800.0 | 2,100.0 | 2.76× faster |
| integer negative | 3 elements, int64 | 409.1 | 148.1 | 2.76× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,700.0 | 2.76× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,300.0 | 3,000.0 | 2.77× faster |
| integer operator.less equal | 1,024 elements, int64 | 937.8 | 338.9 | 2.77× faster |
| reshape | 3 elements | 708.5 | 256.0 | 2.77× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 25,400.0 | 9,150.0 | 2.78× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,050.0 | 6,500.0 | 2.78× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,550.0 | 9,200.0 | 2.78× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,800.0 | 2.78× faster |
| bitwise invert | 3 elements | 400.0 | 144.0 | 2.78× faster |
| frombuffer.offset | 1,024 elements | 575.5 | 207.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 1,900.0 | 2.79× faster |
| isnan | 1,024 elements | 639.0 | 229.0 | 2.79× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,500.0 | 2.80× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,050.0 | 1,800.0 | 2.81× faster |
| square | 1,024 elements | 712.0 | 253.5 | 2.81× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,350.0 | 1,900.0 | 2.82× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,300.0 | 7,200.0 | 2.82× faster |
| result type | 1,024 elements | 240.5 | 85.1 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,700.0 | 600.0 | 2.83× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,250.0 | 1,500.0 | 2.83× faster |
| integer operator.bitwise and | 3 elements, int64 | 484.8 | 171.1 | 2.83× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,400.0 | 1,900.0 | 2.84× faster |
| operator.xor | 3 elements | 493.2 | 173.4 | 2.84× faster |
| add | 1,024 elements | 783.7 | 275.5 | 2.84× faster |
| integer operator.bitwise or | 3 elements, int64 | 486.4 | 170.6 | 2.85× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,250.0 | 6,400.0 | 2.85× faster |
| interp.unordered | 1,024 elements | 42,897.0 | 14,975.5 | 2.86× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,850.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,300.0 | 1,500.0 | 2.87× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,200.0 | 5,300.0 | 2.87× faster |
| transpose | 16 × 64 | 448.0 | 156.0 | 2.87× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,600.0 | 2.88× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,830.0 | 1,680.0 | 2.88× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,300.0 | 800.0 | 2.88× faster |
| true divide | 3 elements | 424.3 | 147.4 | 2.88× faster |
| integer operator.not equal | 3 elements, int64 | 481.7 | 167.2 | 2.88× faster |
| sqrt | 3 elements | 381.5 | 132.4 | 2.88× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,900.0 | 1,700.0 | 2.88× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 450.0 | 2.89× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,800.0 | 2.89× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 450.0 | 2.89× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,200.0 | 1,800.0 | 2.89× faster |
| integer subtract | 1,024 elements, int64 | 1,111.6 | 384.6 | 2.89× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,450.0 | 500.0 | 2.90× faster |
| variable-count repeat | 512 elements, float64, reversed | 18,300.0 | 6,300.0 | 2.90× faster |
| 3D vector absolute value | pre-existing rows | 381.1 | 131.1 | 2.91× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 550.0 | 2.91× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 550.0 | 2.91× faster |
| empty like | 1,024 elements | 495.5 | 170.0 | 2.91× faster |
| abs | 3 elements | 397.9 | 136.5 | 2.92× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,750.0 | 600.0 | 2.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,200.0 | 2.92× faster |
| bitwise not | 1,024 elements | 1,043.7 | 357.5 | 2.92× faster |
| integer operator.less equal | 3 elements, int64 | 482.3 | 165.1 | 2.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,700.0 | 1,950.0 | 2.92× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,100.0 | 1,400.0 | 2.93× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,055.0 | 360.0 | 2.93× faster |
| 2D vector absolute value | pre-existing rows | 381.0 | 130.0 | 2.93× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,400.0 | 1,500.0 | 2.93× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,400.0 | 9,000.0 | 2.93× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,500.0 | 2.93× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,700.0 | 1,600.0 | 2.94× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,600.0 | 2.94× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 940.0 | 320.0 | 2.94× faster |
| divide | 3 elements | 423.3 | 144.1 | 2.94× faster |
| atleast 2d | 3 elements | 612.5 | 208.5 | 2.94× faster |
| integer operator.greater | 3 elements, int64 | 496.8 | 169.1 | 2.94× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,410.0 | 820.0 | 2.94× faster |
| atleast 2d | 1,024 elements | 611.5 | 208.0 | 2.94× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 1,700.0 | 2.94× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,700.0 | 2.94× faster |
| integer operator.equal | 3 elements, int64 | 486.3 | 165.1 | 2.95× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,415.0 | 480.0 | 2.95× faster |
| integer operator.less | 3 elements, int64 | 482.8 | 163.7 | 2.95× faster |
| invert | 1,024 elements | 1,044.5 | 353.9 | 2.95× faster |
| bitwise invert | 1,024 elements | 1,042.5 | 353.1 | 2.95× faster |
| variable-count repeat | 512 elements, int64, contiguous | 16,250.0 | 5,500.0 | 2.95× faster |
| absolute | 3 elements | 401.0 | 135.5 | 2.96× faster |
| random.rand | 1,024 elements | 7,239.0 | 2,438.5 | 2.97× faster |
| linspace: dtype=float64 | 512 samples | 6,710.0 | 2,260.0 | 2.97× faster |
| variable-count repeat | 512 elements, int64, reversed | 18,300.0 | 6,150.0 | 2.98× faster |
| negative | 3 elements | 401.0 | 134.7 | 2.98× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,680.0 | 900.0 | 2.98× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,500.0 | 500.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,200.0 | 400.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,200.0 | 400.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,400.0 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,340.0 | 780.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,700.0 | 1,900.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,250.0 | 1,750.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 200.0 | 3.00× faster |
| in-place floor divide | 3 elements | 1,200.0 | 400.0 | 3.00× faster |
| in-place power | 1,024 elements | 1,200.0 | 400.0 | 3.00× faster |
| integer operator.greater equal | 3 elements, int64 | 496.9 | 165.5 | 3.00× faster |
| concatenate | 1,024 elements | 1,478.0 | 491.5 | 3.01× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,220.0 | 1,400.0 | 3.01× faster |
| Output reuse: argmin | 8 × 3, float64 | 950.0 | 315.0 | 3.02× faster |
| Array method: prod | 3 elements | 715.5 | 237.0 | 3.02× faster |
| integer operator.not equal | 1,024 elements, int64 | 895.7 | 296.6 | 3.02× faster |
| logical not | 3 elements | 388.3 | 128.5 | 3.02× faster |
| 3D vector unary plus | pre-existing rows | 403.2 | 133.3 | 3.02× faster |
| integer operator.equal | 1,024 elements, int64 | 871.3 | 287.7 | 3.03× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,150.0 | 1,700.0 | 3.03× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,650.0 | 1,200.0 | 3.04× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 700.0 | 230.0 | 3.04× faster |
| Output reuse: fmin | 8 × 3, float64 | 700.0 | 230.0 | 3.04× faster |
| fmin.different | 3 elements | 410.5 | 134.5 | 3.05× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,800.0 | 1,900.0 | 3.05× faster |
| argmin | 1,024 elements | 1,247.5 | 408.5 | 3.05× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,700.0 | 3.06× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,900.0 | 1,600.0 | 3.06× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,900.0 | 1,600.0 | 3.06× faster |
| Output reuse: sum | 512 × 3, float64 | 7,135.0 | 2,325.0 | 3.07× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,400.0 | 3.07× faster |
| Output reuse: invert | 512 × 3, int64 | 1,230.0 | 400.0 | 3.08× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,700.0 | 1,200.0 | 3.08× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 710.0 | 230.0 | 3.09× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,451.9 | 470.3 | 3.09× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,250.0 | 1,700.0 | 3.09× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 550.0 | 3.09× faster |
| Output reuse: fmax | 8 × 3, float64 | 680.0 | 220.0 | 3.09× faster |
| Output reuse: argmax | 8 × 3, float64 | 960.0 | 310.0 | 3.10× faster |
| integer operator.positive | 3 elements, int64 | 420.0 | 135.5 | 3.10× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,650.0 | 1,500.0 | 3.10× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,550.0 | 500.0 | 3.10× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,550.0 | 500.0 | 3.10× faster |
| where | 1,024 elements | 2,422.1 | 778.6 | 3.11× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,415.0 | 2,060.0 | 3.11× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 1,700.0 | 3.12× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 1,700.0 | 3.12× faster |
| copy | 1,024 elements | 818.0 | 260.5 | 3.14× faster |
| Output reuse: add | 8 × 3, float64 | 660.0 | 210.0 | 3.14× faster |
| Output reuse: subtract | 8 × 3, float64 | 660.0 | 210.0 | 3.14× faster |
| Output reuse: multiply | 8 × 3, float64 | 660.0 | 210.0 | 3.14× faster |
| Output reuse: divide | 8 × 3, float64 | 660.0 | 210.0 | 3.14× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,540.0 | 490.0 | 3.14× faster |
| array equiv | 3 elements | 1,772.0 | 563.0 | 3.15× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,025.0 | 960.0 | 3.15× faster |
| bitwise xor | 1,024 elements | 1,089.3 | 344.8 | 3.16× faster |
| flip | 1,024 elements | 466.0 | 147.5 | 3.16× faster |
| integer operator.invert | 3 elements, int64 | 409.7 | 129.6 | 3.16× faster |
| around.decimals | 1,024 elements | 4,102.5 | 1,297.0 | 3.16× faster |
| integer operator.invert | 1,024 elements, int64 | 1,055.3 | 333.5 | 3.16× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,700.0 | 1,800.0 | 3.17× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,800.0 | 1,200.0 | 3.17× faster |
| in-place right shift | 1,024 elements | 1,900.0 | 600.0 | 3.17× faster |
| diagonal | 32 × 32 | 782.5 | 247.0 | 3.17× faster |
| Array method: prod | 1,024 elements | 1,873.0 | 591.0 | 3.17× faster |
| linspace: retstep=True | 512 samples | 6,150.0 | 1,940.0 | 3.17× faster |
| 2D vector unary plus | pre-existing rows | 401.6 | 126.5 | 3.17× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,400.0 | 1,700.0 | 3.18× faster |
| sort | 3 elements, non-monotonic | 913.0 | 286.5 | 3.19× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 1,600.0 | 3.19× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 1,600.0 | 3.19× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,100.0 | 1,600.0 | 3.19× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 1,600.0 | 3.19× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,445.0 | 1,080.0 | 3.19× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,300.0 | 720.0 | 3.19× faster |
| linspace: dtype=bool | 512 samples | 7,750.0 | 2,425.0 | 3.20× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| arange | 3 elements | 464.0 | 144.9 | 3.20× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,850.0 | 1,200.0 | 3.21× faster |
| squared distance | 1,024 elements | 2,396.6 | 746.5 | 3.21× faster |
| indices | 32 × 32 | 3,960.5 | 1,233.0 | 3.21× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,500.0 | 1,400.0 | 3.21× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,400.0 | 3.21× faster |
| linspace: dtype=int64 | 512 samples | 8,390.0 | 2,610.0 | 3.21× faster |
| array equal | 3 elements | 1,439.0 | 447.5 | 3.22× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,800.0 | 1,800.0 | 3.22× faster |
| round.decimals | 1,024 elements | 4,150.0 | 1,286.0 | 3.23× faster |
| take | 1,024 elements | 4,278.0 | 1,324.5 | 3.23× faster |
| integer operator.absolute | 3 elements, int64 | 422.7 | 130.7 | 3.23× faster |
| integer operator.negative | 3 elements, int64 | 436.0 | 134.8 | 3.23× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,500.0 | 1,700.0 | 3.24× faster |
| bool | scalar 3 | 262.5 | 81.0 | 3.24× faster |
| bool | scalar 1,024 | 261.5 | 80.5 | 3.25× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,600.0 | 800.0 | 3.25× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 1,600.0 | 3.25× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,900.0 | 1,200.0 | 3.25× faster |
| frombuffer.offset | 3 elements | 591.5 | 182.0 | 3.25× faster |
| integer divmod | 1,024 elements, int64 | 9,302.3 | 2,856.8 | 3.26× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,500.0 | 460.0 | 3.26× faster |
| operator.divmod | 1,024 elements | 9,459.5 | 2,895.8 | 3.27× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,600.0 | 1,100.0 | 3.27× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,130.0 | 650.0 | 3.28× faster |
| eye | 32 × 32 | 1,650.0 | 503.0 | 3.28× faster |
| Array method: all | 1,024 elements | 2,582.5 | 787.1 | 3.28× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,208.8 | 368.4 | 3.28× faster |
| bitwise and | 1,024 elements | 1,141.4 | 347.7 | 3.28× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,300.0 | 700.0 | 3.29× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,980.0 | 1,210.0 | 3.29× faster |
| unique: return counts | 512 elements | 13,985.0 | 4,220.0 | 3.31× faster |
| flip | 3 elements | 477.5 | 144.0 | 3.32× faster |
| divmod | 1,024 elements | 14,496.0 | 4,363.1 | 3.32× faster |
| column stack | 3 elements | 2,340.0 | 704.0 | 3.32× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 450.0 | 3.33× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,000.0 | 600.0 | 3.33× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 300.0 | 3.33× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,000.0 | 300.0 | 3.33× faster |
| Arguments: index range | 512 × 3, float64 | 29,235.0 | 8,760.0 | 3.34× faster |
| isclose | 1,024 elements | 19,133.5 | 5,733.0 | 3.34× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,505.0 | 1,050.0 | 3.34× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,460.0 | 735.0 | 3.35× faster |
| Output reuse: minimum | 8 × 3, float64 | 670.0 | 200.0 | 3.35× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,700.0 | 1,400.0 | 3.36× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,700.0 | 1,100.0 | 3.36× faster |
| bitwise or | 1,024 elements | 1,148.8 | 341.5 | 3.36× faster |
| vstack | 1,024 elements | 3,417.0 | 1,015.0 | 3.37× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,400.0 | 1,900.0 | 3.37× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,350.0 | 400.0 | 3.38× faster |
| array equal | 1,024 elements | 2,012.5 | 594.5 | 3.39× faster |
| array equiv | 1,024 elements | 2,449.5 | 723.0 | 3.39× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,950.0 | 870.0 | 3.39× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,360.0 | 2,760.0 | 3.39× faster |
| Array protocol: reversed | 1,024 int64 elements | 32,159.0 | 9,461.3 | 3.40× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 1,500.0 | 3.40× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,100.0 | 1,500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 500.0 | 3.40× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,190.0 | 350.0 | 3.40× faster |
| Output reuse: maximum | 8 × 3, float64 | 680.0 | 200.0 | 3.40× faster |
| Output reuse: clip | 8 × 3, float64 | 2,040.0 | 600.0 | 3.40× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,500.0 | 1,900.0 | 3.42× faster |
| Arguments: fromiter count | 512 Python integers | 8,830.0 | 2,580.0 | 3.42× faster |
| count nonzero | 1,024 elements | 981.5 | 286.5 | 3.43× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,200.0 | 1,800.0 | 3.44× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,550.0 | 1,900.0 | 3.45× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,550.0 | 1,900.0 | 3.45× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,690.0 | 490.0 | 3.45× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,140.0 | 620.0 | 3.45× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,800.0 | 1,100.0 | 3.45× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,800.0 | 1,100.0 | 3.45× faster |
| squeeze | 1 × 3 | 366.5 | 106.0 | 3.46× faster |
| bincount | 1,024 elements | 1,583.0 | 457.5 | 3.46× faster |
| Array method: min | 3 elements | 717.1 | 207.2 | 3.46× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 1,500.0 | 3.47× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,200.0 | 1,500.0 | 3.47× faster |
| random.uniform | 1,024 elements | 9,358.5 | 2,692.5 | 3.48× faster |
| Array method: max | 3 elements | 723.9 | 208.1 | 3.48× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,430.0 | 410.0 | 3.49× faster |
| integer floor divide | 1,024 elements, int64 | 8,154.0 | 2,335.0 | 3.49× faster |
| moveaxis | 16 × 64 | 2,332.5 | 667.5 | 3.49× faster |
| random.rand | 3 elements | 678.0 | 194.0 | 3.49× faster |
| Array protocol: iter | 1,024 int64 elements | 32,031.0 | 9,152.2 | 3.50× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,900.0 | 1,400.0 | 3.50× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,900.0 | 1,400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,600.0 | 1,600.0 | 3.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,750.0 | 500.0 | 3.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 700.0 | 200.0 | 3.50× faster |
| moveaxis | 1 × 3 | 2,332.0 | 666.0 | 3.50× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,910.0 | 830.0 | 3.51× faster |
| integer multiply | 1,024 elements, int64 | 1,171.5 | 333.8 | 3.51× faster |
| linspace: endpoint=False | 512 samples | 5,230.0 | 1,490.0 | 3.51× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,700.0 | 3,900.0 | 3.51× faster |
| 2D vector negation | pre-existing rows | 409.5 | 116.3 | 3.52× faster |
| Output reuse: round | 512 × 3, float64 | 1,550.0 | 440.0 | 3.52× faster |
| Output reuse: copysign | 8 × 3, float64 | 705.0 | 200.0 | 3.52× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,000.0 | 1,700.0 | 3.53× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,600.0 | 1,300.0 | 3.54× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,800.0 | 3,900.0 | 3.54× faster |
| 3D vector negation | pre-existing rows | 413.2 | 116.7 | 3.54× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 1,350.0 | 3.56× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 450.0 | 3.56× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,460.0 | 410.0 | 3.56× faster |
| ptp | 1,024 elements | 3,013.0 | 845.0 | 3.57× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,320.0 | 370.0 | 3.57× faster |
| operator.xor | 1,024 elements | 1,179.6 | 330.5 | 3.57× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 1,400.0 | 3.57× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,500.0 | 700.0 | 3.57× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,500.0 | 420.0 | 3.57× faster |
| Arguments: index range | 8 × 3, float64 | 2,325.0 | 650.0 | 3.58× faster |
| Output reuse: not equal | 8 × 3, float64 | 680.0 | 190.0 | 3.58× faster |
| operator.floordiv | 1,024 elements | 8,311.2 | 2,320.0 | 3.58× faster |
| divmod | 3 elements | 1,159.4 | 323.5 | 3.58× faster |
| amin | 1,024 elements | 1,483.0 | 413.2 | 3.59× faster |
| vecdot | 1,024 elements | 969.0 | 269.5 | 3.60× faster |
| fromiter | 1,024 elements | 18,326.5 | 5,092.0 | 3.60× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,400.0 | 1,500.0 | 3.60× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,200.0 | 2,000.0 | 3.60× faster |
| diag | 3 elements | 1,229.5 | 341.0 | 3.61× faster |
| 2D vector addition | indexed row, tuple as right operand | 997.4 | 276.5 | 3.61× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 999.2 | 276.7 | 3.61× faster |
| integer add | 1,024 elements, int64 | 1,140.4 | 315.5 | 3.61× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 1,000.1 | 276.6 | 3.62× faster |
| fliplr | 3 elements | 422.0 | 116.5 | 3.62× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| Output reuse: positive | 512 × 3, float64 | 980.0 | 270.0 | 3.63× faster |
| Output reuse: equal | 8 × 3, float64 | 690.0 | 190.0 | 3.63× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,100.0 | 1,400.0 | 3.64× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,200.0 | 1,700.0 | 3.65× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,200.0 | 1,700.0 | 3.65× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,465.0 | 950.0 | 3.65× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,050.0 | 3,850.0 | 3.65× faster |
| fliplr | 1,024 elements | 420.0 | 115.0 | 3.65× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 380.0 | 104.0 | 3.65× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,800.0 | 3,500.0 | 3.66× faster |
| Array method: sum | 1,024 elements | 1,016.3 | 277.5 | 3.66× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,500.0 | 1,500.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,100.0 | 300.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,100.0 | 300.0 | 3.67× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 997.4 | 271.5 | 3.67× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,150.0 | 1,400.0 | 3.68× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,730.0 | 470.0 | 3.68× faster |
| sign | 1,024 elements | 1,548.2 | 420.1 | 3.69× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,810.0 | 760.0 | 3.70× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,035.6 | 279.9 | 3.70× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,700.0 | 3,700.0 | 3.70× faster |
| vstack | 3 elements | 2,522.0 | 680.0 | 3.71× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,157.0 | 311.7 | 3.71× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,300.0 | 350.0 | 3.71× faster |
| eye | 2 × 2 | 1,422.0 | 382.5 | 3.72× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,250.8 | 336.1 | 3.72× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,047.8 | 281.3 | 3.72× faster |
| diag | 32 elements | 1,648.5 | 441.5 | 3.73× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 1,003.9 | 268.8 | 3.73× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,040.4 | 278.4 | 3.74× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,095.0 | 560.0 | 3.74× faster |
| 2D vector addition | indexed row, tuple as left operand | 1,000.3 | 266.9 | 3.75× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 400.0 | 3.75× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 400.0 | 3.75× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,700.0 | 720.0 | 3.75× faster |
| ix  | 1,024 elements | 2,228.7 | 594.2 | 3.75× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,800.0 | 3,400.0 | 3.76× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 994.0 | 263.4 | 3.77× faster |
| flatnonzero | 3 elements | 1,077.5 | 285.5 | 3.77× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 1,001.0 | 265.2 | 3.77× faster |
| Output reuse: less equal | 8 × 3, float64 | 680.0 | 180.0 | 3.78× faster |
| Output reuse: greater equal | 8 × 3, float64 | 680.0 | 180.0 | 3.78× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,850.0 | 3,400.0 | 3.78× faster |
| take | 3 elements | 998.0 | 263.5 | 3.79× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.0 | 1,450.0 | 3.79× faster |
| clip | 1,024 elements | 2,866.5 | 755.2 | 3.80× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,710.0 | 450.0 | 3.80× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 760.0 | 200.0 | 3.80× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,018.0 | 267.7 | 3.80× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,041.8 | 273.9 | 3.80× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,950.0 | 3,400.0 | 3.81× faster |
| Output reuse: cumsum | 512 × 3, float64 | 6,750.0 | 1,770.0 | 3.81× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,500.0 | 1,700.0 | 3.82× faster |
| allclose | 1,024 elements | 21,281.0 | 5,560.0 | 3.83× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,500.0 | 650.0 | 3.85× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,038.9 | 269.6 | 3.85× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,049.2 | 272.2 | 3.85× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| intp | scalar 1,024 | 307.0 | 79.5 | 3.86× faster |
| intp | scalar 3 | 309.0 | 80.0 | 3.86× faster |
| trace | 32 × 32 | 1,217.5 | 315.0 | 3.87× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 750.0 | 3.87× faster |
| Output reuse: cumprod | 512 × 3, float64 | 6,860.0 | 1,770.0 | 3.88× faster |
| ix  | 3 elements | 2,230.6 | 575.5 | 3.88× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,430.0 | 1,400.0 | 3.88× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,600.0 | 1,700.0 | 3.88× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,600.0 | 3,500.0 | 3.89× faster |
| Output reuse: greater | 8 × 3, float64 | 700.0 | 180.0 | 3.89× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,450.0 | 1,400.0 | 3.89× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,400.0 | 1,900.0 | 3.89× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,000.0 | 3.90× faster |
| cumsum | 1,024 elements | 4,019.0 | 1,030.5 | 3.90× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,210.0 | 310.0 | 3.90× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,500.0 | 3,200.0 | 3.91× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,620.0 | 670.0 | 3.91× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,700.0 | 1,200.0 | 3.92× faster |
| diff | 3 elements | 2,063.0 | 526.5 | 3.92× faster |
| Arguments: searchsorted right | 8 elements | 1,100.0 | 280.0 | 3.93× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,035.2 | 263.3 | 3.93× faster |
| int64 | scalar 3 | 316.5 | 80.5 | 3.93× faster |
| Array method: any | 3 elements | 1,449.5 | 368.5 | 3.93× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,300.0 | 1,600.0 | 3.94× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,100.0 | 1,800.0 | 3.94× faster |
| Output reuse: less | 8 × 3, float64 | 710.0 | 180.0 | 3.94× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,590.0 | 910.0 | 3.95× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,300.5 | 329.1 | 3.95× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,650.0 | 3,200.0 | 3.95× faster |
| unique: return index | 512 elements | 16,290.0 | 4,115.0 | 3.96× faster |
| int64 | scalar 1,024 | 313.0 | 79.0 | 3.96× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,630.0 | 410.0 | 3.98× faster |
| integer operator.add | 1,024 elements, int64 | 1,202.4 | 302.4 | 3.98× faster |
| Array protocol: iter | 3 int64 elements | 610.5 | 153.4 | 3.98× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,585.0 | 1,150.0 | 3.99× faster |
| amax | 1,024 elements | 1,576.0 | 394.3 | 4.00× faster |
| variable-count repeat | 8 elements, int64, reversed | 2,000.0 | 500.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 1,800.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,800.0 | 1,700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,800.0 | 1,700.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,400.0 | 1,600.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,600.0 | 1,650.0 | 4.00× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,200.0 | 3,050.0 | 4.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,200.0 | 3,300.0 | 4.00× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,400.0 | 3,100.0 | 4.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,200.0 | 3,800.0 | 4.00× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,800.0 | 3,200.0 | 4.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,800.0 | 700.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,200.0 | 300.0 | 4.00× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 900.0 | 4.00× faster |
| in-place left shift | 1,024 elements | 1,600.0 | 400.0 | 4.00× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 12,820.0 | 3,205.0 | 4.00× faster |
| Output reuse: hypot | 8 × 3, float64 | 760.0 | 190.0 | 4.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,050.0 | 3,750.0 | 4.01× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,650.0 | 3,400.0 | 4.01× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,555.0 | 2,380.0 | 4.01× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,300.0 | 3,800.0 | 4.03× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,900.0 | 3,700.0 | 4.03× faster |
| distance | 1,024 elements | 3,020.2 | 749.7 | 4.03× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,100.0 | 3,000.0 | 4.03× faster |
| Arguments: take clip | 8 × 3, float64 | 1,210.0 | 300.0 | 4.03× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 849.2 | 210.5 | 4.03× faster |
| determinant | 32 × 32 | 10,942.5 | 2,699.5 | 4.05× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,300.0 | 1,800.0 | 4.06× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,340.0 | 1,070.0 | 4.06× faster |
| identity | 2 × 2 | 1,707.5 | 420.0 | 4.07× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,700.0 | 1,400.0 | 4.07× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 1,300.0 | 4.08× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,950.0 | 1,700.0 | 4.09× faster |
| arange | 1,024 elements | 862.9 | 210.5 | 4.10× faster |
| positive | 1,024 elements | 883.9 | 215.1 | 4.11× faster |
| 2D vector addition | existing row, tuple as right operand | 780.4 | 189.5 | 4.12× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,280.0 | 310.0 | 4.13× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,490.0 | 360.0 | 4.14× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 780.0 | 188.4 | 4.14× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,900.0 | 700.0 | 4.14× faster |
| searchsorted | 1,024 elements | 15,003.0 | 3,621.0 | 4.14× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 774.8 | 186.8 | 4.15× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 4,150.0 | 1,000.0 | 4.15× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,555.0 | 2,540.0 | 4.16× faster |
| identity | 32 × 32 | 2,251.0 | 541.0 | 4.16× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,000.0 | 1,200.0 | 4.17× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,000.0 | 1,200.0 | 4.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,500.0 | 600.0 | 4.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,500.0 | 600.0 | 4.17× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,590.0 | 380.0 | 4.18× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,610.0 | 860.0 | 4.20× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,450.0 | 345.0 | 4.20× faster |
| integer divide | 3 elements, int64 | 1,003.0 | 238.6 | 4.20× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,300.0 | 3,400.0 | 4.21× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,900.0 | 3,300.0 | 4.21× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,425.0 | 1,050.0 | 4.21× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,750.0 | 1,600.0 | 4.22× faster |
| Output reuse: mean | 512 × 3, float64 | 10,095.0 | 2,390.0 | 4.22× faster |
| 2D vector subtraction | existing row, tuple as right operand | 780.0 | 184.6 | 4.23× faster |
| cross | 1,024 × 3 | 27,225.5 | 6,439.9 | 4.23× faster |
| Arguments: take clip | 512 × 3, float64 | 6,095.0 | 1,440.0 | 4.23× faster |
| integer true divide | 3 elements, int64 | 1,009.5 | 238.5 | 4.23× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,400.0 | 3,400.0 | 4.24× faster |
| around | 1,024 elements | 1,599.5 | 377.5 | 4.24× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,550.0 | 600.0 | 4.25× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,230.0 | 760.0 | 4.25× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| ravel multi index | 3 elements | 1,050.5 | 247.0 | 4.25× faster |
| isneginf | 1,024 elements | 2,384.5 | 560.0 | 4.26× faster |
| meshgrid | two 32-element vectors | 13,394.5 | 3,143.5 | 4.26× faster |
| 3D vector addition | existing row, tuple as right operand | 820.3 | 192.4 | 4.26× faster |
| copysign | 1,024 elements | 2,688.0 | 630.0 | 4.27× faster |
| trace | 1 × 3 | 1,169.5 | 274.0 | 4.27× faster |
| Output reuse: right shift | 8 × 3, int64 | 790.0 | 185.0 | 4.27× faster |
| Array protocol: contains | 1,024 int64 elements | 2,453.1 | 574.2 | 4.27× faster |
| linalg.det | 32 × 32 | 11,397.5 | 2,667.8 | 4.27× faster |
| Output reuse: left shift | 8 × 3, int64 | 770.0 | 180.0 | 4.28× faster |
| broadcast arrays | 1,024 elements | 1,388.0 | 324.0 | 4.28× faster |
| rollaxis | 1 × 3 | 775.5 | 181.0 | 4.28× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,000.0 | 2,800.0 | 4.29× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 3,000.0 | 700.0 | 4.29× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 816.7 | 190.2 | 4.29× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,300.0 | 1,000.0 | 4.30× faster |
| 2D vector subtraction | existing row, tuple as left operand | 784.1 | 182.3 | 4.30× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,500.0 | 2,900.0 | 4.31× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,900.0 | 1,600.0 | 4.31× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,450.0 | 800.0 | 4.31× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,900.0 | 1,600.0 | 4.31× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,900.0 | 1,600.0 | 4.31× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,815.0 | 420.0 | 4.32× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 20,550.0 | 4,750.0 | 4.33× faster |
| 3D vector subtraction | existing row, tuple as right operand | 817.0 | 188.6 | 4.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 300.0 | 4.33× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 300.0 | 4.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 300.0 | 4.33× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,900.0 | 900.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,300.0 | 300.0 | 4.33× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,385.0 | 550.0 | 4.34× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,055.0 | 1,390.0 | 4.36× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,150.0 | 2,100.0 | 4.36× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,600.0 | 3,350.0 | 4.36× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,300.0 | 5,100.0 | 4.37× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 772.8 | 176.7 | 4.37× faster |
| 3D vector subtraction | existing row, tuple as left operand | 815.9 | 186.5 | 4.37× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,000.0 | 1,600.0 | 4.38× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,620.0 | 370.0 | 4.38× faster |
| integer positive | 1,024 elements, int64 | 932.5 | 212.7 | 4.38× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,605.0 | 1,050.0 | 4.39× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 790.0 | 180.0 | 4.39× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,950.0 | 5,000.0 | 4.39× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,600.0 | 1,500.0 | 4.40× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,600.0 | 1,500.0 | 4.40× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 250.0 | 4.40× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,100.0 | 250.0 | 4.40× faster |
| broadcast arrays | 3 elements | 1,430.5 | 325.0 | 4.40× faster |
| stack | 3 elements | 3,041.1 | 690.3 | 4.41× faster |
| diff | 1,024 elements | 2,832.5 | 642.5 | 4.41× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,650.0 | 600.0 | 4.42× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,100.0 | 5,000.0 | 4.42× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 778.9 | 176.2 | 4.42× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,835.0 | 415.0 | 4.42× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,600.0 | 3,300.0 | 4.42× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 806.7 | 182.0 | 4.43× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,100.0 | 1,150.0 | 4.43× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,000.0 | 900.0 | 4.44× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 800.0 | 180.0 | 4.44× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 800.0 | 180.0 | 4.44× faster |
| degrees | 1,024 elements | 2,032.4 | 457.2 | 4.45× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,900.0 | 4,700.0 | 4.45× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,450.0 | 1,000.0 | 4.45× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 1,550.0 | 4.45× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,380.0 | 310.0 | 4.45× faster |
| 2D vector addition | existing row, tuple as left operand | 803.8 | 180.5 | 4.45× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,900.0 | 1,100.0 | 4.45× faster |
| expand dims | 1,024 elements | 1,473.0 | 330.5 | 4.46× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,650.0 | 370.0 | 4.46× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,380.0 | 1,430.0 | 4.46× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 813.2 | 182.1 | 4.47× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,700.0 | 1,500.0 | 4.47× faster |
| Output reuse: stack | 8 × 3, float64 | 2,860.0 | 640.0 | 4.47× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,800.0 | 5,100.0 | 4.47× faster |
| rad2deg | 1,024 elements | 2,034.2 | 453.2 | 4.49× faster |
| 3D vector addition | existing row, tuple as left operand | 821.0 | 182.9 | 4.49× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 20,200.0 | 4,500.0 | 4.49× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 20,200.0 | 4,500.0 | 4.49× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,950.0 | 1,100.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,400.0 | 1,200.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,300.0 | 1,400.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,300.0 | 4,950.0 | 4.51× faster |
| stack | 1,024 elements | 4,153.1 | 918.7 | 4.52× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 2,100.0 | 4.52× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 9,500.0 | 2,100.0 | 4.52× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 21,300.0 | 4,700.0 | 4.53× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,800.0 | 1,500.0 | 4.53× faster |
| full like | 3 elements | 1,192.5 | 262.5 | 4.54× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,000.0 | 1,100.0 | 4.55× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,000.0 | 1,100.0 | 4.55× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,300.0 | 4,900.0 | 4.55× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,370.0 | 520.0 | 4.56× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,800.0 | 5,000.0 | 4.56× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,800.0 | 5,000.0 | 4.56× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,850.0 | 5,000.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,400.0 | 1,400.0 | 4.57× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 7,275.0 | 1,590.0 | 4.58× faster |
| prod | 1,024 elements | 2,590.0 | 566.0 | 4.58× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 822.9 | 179.8 | 4.58× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,750.0 | 600.0 | 4.58× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,000.0 | 4,800.0 | 4.58× faster |
| round | 1,024 elements | 1,542.0 | 336.2 | 4.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,300.0 | 500.0 | 4.60× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,700.0 | 4,500.0 | 4.60× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,550.0 | 4,900.0 | 4.60× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 650.0 | 4.62× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 650.0 | 4.62× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 20,800.0 | 4,500.0 | 4.62× faster |
| expand dims | 3 elements | 1,403.5 | 303.5 | 4.62× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,850.0 | 400.0 | 4.62× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,550.0 | 1,200.0 | 4.62× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,480.0 | 320.0 | 4.62× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,700.0 | 4,900.0 | 4.63× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,100.0 | 1,100.0 | 4.64× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 1,100.0 | 4.64× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,400.0 | 4,400.0 | 4.64× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,250.0 | 700.0 | 4.64× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,200.0 | 900.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 750.0 | 4.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,500.0 | 750.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,900.0 | 4,900.0 | 4.67× faster |
| outer | 1,024 elements | 16,024.0 | 3,421.0 | 4.68× faster |
| all | 1,024 elements | 3,183.9 | 677.8 | 4.70× faster |
| Output reuse: var | 512 × 3, float64 | 27,955.0 | 5,950.0 | 4.70× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,100.0 | 4,700.0 | 4.70× faster |
| matmul | 3 elements | 954.7 | 202.8 | 4.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 6,600.0 | 1,400.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 550.0 | 4.73× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 550.0 | 4.73× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,300.0 | 1,750.0 | 4.74× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,850.0 | 600.0 | 4.75× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 20,900.0 | 4,400.0 | 4.75× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,900.0 | 400.0 | 4.75× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,215.0 | 1,940.0 | 4.75× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,300.0 | 4,900.0 | 4.76× faster |
| full | 3 elements | 932.5 | 196.0 | 4.76× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,000.0 | 2,100.0 | 4.76× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,300.0 | 900.0 | 4.78× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,700.0 | 1,400.0 | 4.79× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,010.0 | 420.0 | 4.79× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,500.0 | 4,700.0 | 4.79× faster |
| Output reuse: divmod | 512 × 3, float64 | 20,420.0 | 4,260.0 | 4.79× faster |
| flatnonzero | 1,024 elements | 4,798.0 | 1,000.5 | 4.80× faster |
| Arguments: prod dtype | 512 × 3, float64 | 7,695.0 | 1,600.0 | 4.81× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,700.0 | 4,300.0 | 4.81× faster |
| Arguments: var correction | 512 × 3, float64 | 27,965.0 | 5,805.0 | 4.82× faster |
| interp.unordered | 3 elements | 1,116.0 | 231.5 | 4.82× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,200.0 | 4,600.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,410.0 | 5,865.0 | 4.84× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,200.0 | 660.0 | 4.85× faster |
| Output reuse: std | 512 × 3, float64 | 29,020.0 | 5,980.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,900.0 | 800.0 | 4.88× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,900.0 | 800.0 | 4.88× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,830.0 | 580.0 | 4.88× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,400.0 | 900.0 | 4.89× faster |
| broadcast shapes | 1,024 elements | 1,293.5 | 264.5 | 4.89× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,850.0 | 1,400.0 | 4.89× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,850.0 | 1,400.0 | 4.89× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,055.0 | 420.0 | 4.89× faster |
| broadcast to | 1,024 elements | 2,285.0 | 467.0 | 4.89× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 1,400.0 | 4.93× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,900.0 | 1,400.0 | 4.93× faster |
| vecdot | 3 elements | 838.0 | 170.0 | 4.93× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,200.0 | 4,300.0 | 4.93× faster |
| Arguments: std ddof | 512 × 3, float64 | 28,520.0 | 5,780.0 | 4.93× faster |
| rollaxis | 16 × 64 | 864.0 | 175.0 | 4.94× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,510.0 | 710.0 | 4.94× faster |
| interp | 3 elements | 1,113.0 | 223.5 | 4.98× faster |
| full like | 1,024 elements | 1,540.5 | 309.0 | 4.99× faster |
| integer operator.positive | 1,024 elements, int64 | 987.6 | 197.6 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,500.0 | 1,900.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,000.0 | 1,400.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 1,400.0 | 5.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,500.0 | 900.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 2,000.0 | 400.0 | 5.00× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 5,500.0 | 1,100.0 | 5.00× faster |
| in-place mod | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise and | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise or | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise or | 1,024 elements | 1,500.0 | 300.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise xor | 1,024 elements | 1,500.0 | 300.0 | 5.00× faster |
| in-place left shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,110.0 | 5,615.0 | 5.01× faster |
| broadcast to | 3 elements | 2,257.5 | 450.0 | 5.02× faster |
| nonzero | 1,024 elements | 4,470.5 | 889.5 | 5.03× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,340.0 | 1,460.0 | 5.03× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 13,600.0 | 2,700.0 | 5.04× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,275.0 | 5,800.0 | 5.05× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,100.0 | 1,400.0 | 5.07× faster |
| right shift | 1,024 elements | 1,966.9 | 387.5 | 5.08× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,050.0 | 600.0 | 5.08× faster |
| where | 3 elements | 966.4 | 189.4 | 5.10× faster |
| Output reuse: radians | 512 × 3, float64 | 2,580.0 | 505.0 | 5.11× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 8,200.0 | 1,600.0 | 5.12× faster |
| Arguments: std correction | 512 × 3, float64 | 29,370.0 | 5,725.0 | 5.13× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 21,050.0 | 4,100.0 | 5.13× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,600.0 | 700.0 | 5.14× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,100.0 | 4,100.0 | 5.15× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,030.0 | 200.0 | 5.15× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,800.0 | 1,900.0 | 5.16× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,800.0 | 1,900.0 | 5.16× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 21,200.0 | 4,100.0 | 5.17× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,700.0 | 1,100.0 | 5.18× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,700.0 | 1,100.0 | 5.18× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,800.0 | 4,200.0 | 5.19× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,750.0 | 1,300.0 | 5.19× faster |
| full | 1,024 elements | 1,251.5 | 241.0 | 5.19× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 6,945.0 | 1,335.0 | 5.20× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 14,600.0 | 2,800.0 | 5.21× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 650.0 | 5.23× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,460.0 | 660.0 | 5.24× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,200.0 | 800.0 | 5.25× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,200.0 | 800.0 | 5.25× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 2,300.0 | 5.26× faster |
| Output reuse: stack | 512 × 3, float64 | 7,530.0 | 1,430.0 | 5.27× faster |
| around | 3 elements | 1,156.5 | 218.0 | 5.31× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,900.0 | 1,300.0 | 5.31× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,900.0 | 1,300.0 | 5.31× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,900.0 | 1,300.0 | 5.31× faster |
| integer operator.true divide | 3 elements, int64 | 1,051.3 | 197.9 | 5.31× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| in-place bitwise and | 1,024 elements | 1,600.0 | 300.0 | 5.33× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,415.0 | 640.0 | 5.34× faster |
| Arguments: unique equal nan | 512 elements | 14,210.0 | 2,650.0 | 5.36× faster |
| Array protocol: repr | 1,024 int64 elements | 34,024.0 | 6,334.8 | 5.37× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,300.0 | 800.0 | 5.38× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,000.0 | 1,300.0 | 5.38× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,000.0 | 1,300.0 | 5.38× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,700.0 | 1,800.0 | 5.39× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,480.0 | 460.0 | 5.39× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 15,100.0 | 2,800.0 | 5.39× faster |
| isposinf | 1,024 elements | 3,083.5 | 571.5 | 5.40× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 9,520.0 | 1,760.0 | 5.41× faster |
| Array method: mean | 1,024 elements | 2,867.0 | 530.0 | 5.41× faster |
| hstack | 1,024 elements | 2,470.3 | 454.9 | 5.43× faster |
| integer operator.matmul | 3 elements, int64 | 935.7 | 171.7 | 5.45× faster |
| operator.right shift | 1,024 elements | 2,032.3 | 372.0 | 5.46× faster |
| 2D vector cross product | pre-existing rows | 457.6 | 83.7 | 5.47× faster |
| fabs | 1,024 elements | 2,428.0 | 443.0 | 5.48× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,500.0 | 1,000.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,100.0 | 200.0 | 5.50× faster |
| in-place right shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| hypot | 1,024 elements | 5,458.8 | 991.5 | 5.51× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,335.0 | 2,240.0 | 5.51× faster |
| searchsorted | 3 elements | 1,053.5 | 190.5 | 5.53× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 16,100.0 | 2,900.0 | 5.55× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 14,500.0 | 2,600.0 | 5.58× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,520.0 | 630.0 | 5.59× faster |
| repeat | 3 elements | 1,075.0 | 192.0 | 5.60× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,600.0 | 1,000.0 | 5.60× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 1,000.0 | 5.60× faster |
| broadcast shapes | 3 elements | 1,480.0 | 264.0 | 5.61× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,810.0 | 500.0 | 5.62× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,500.0 | 800.0 | 5.62× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 15,200.0 | 2,700.0 | 5.63× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,365.0 | 775.0 | 5.63× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,400.0 | 2,200.0 | 5.64× faster |
| argmax | 3 elements | 1,007.5 | 178.0 | 5.66× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 75,645.0 | 13,355.0 | 5.66× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,800.0 | 1,200.0 | 5.67× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,800.0 | 1,200.0 | 5.67× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,800.0 | 1,200.0 | 5.67× faster |
| left shift | 1,024 elements | 1,627.6 | 286.0 | 5.69× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,385.0 | 770.0 | 5.69× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,850.0 | 500.0 | 5.70× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,850.0 | 500.0 | 5.70× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,700.0 | 1,000.0 | 5.70× faster |
| argmin | 3 elements | 1,022.5 | 179.0 | 5.71× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 25,336.0 | 4,433.0 | 5.72× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.0 | 1,200.0 | 5.75× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 15,600.0 | 2,700.0 | 5.78× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| Output reuse: nanmin | 512 × 3, float64 | 18,880.0 | 3,230.0 | 5.85× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 15,800.0 | 2,700.0 | 5.85× faster |
| interp | 1,024 elements | 8,472.0 | 1,445.0 | 5.86× faster |
| sum | 1,024 elements | 1,871.0 | 318.4 | 5.88× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,240.0 | 720.0 | 5.89× faster |
| argsort | 3 elements, non-monotonic | 1,223.5 | 207.0 | 5.91× faster |
| random.randint | 1,024 elements | 12,831.5 | 2,162.0 | 5.94× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,320.0 | 725.0 | 5.96× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 450.0 | 6.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,400.0 | 900.0 | 6.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,800.0 | 300.0 | 6.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,400.0 | 900.0 | 6.00× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,000.0 | 3,150.0 | 6.03× faster |
| Output reuse: hypot | 512 × 3, float64 | 7,245.0 | 1,200.0 | 6.04× faster |
| zeros like: dtype=bool | 8 elements | 1,210.0 | 200.0 | 6.05× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,700.0 | 1,600.0 | 6.06× faster |
| meshgrid | two 3-element vectors | 11,837.5 | 1,951.0 | 6.07× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 64,885.0 | 10,690.0 | 6.07× faster |
| array split | 1,024 elements | 6,882.0 | 1,130.0 | 6.09× faster |
| Array method: sum | 3 elements | 695.9 | 114.2 | 6.09× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 74,800.0 | 12,270.0 | 6.10× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,800.0 | 1,600.0 | 6.13× faster |
| radians | 1,024 elements | 2,029.8 | 330.6 | 6.14× faster |
| deg2rad | 1,024 elements | 2,037.9 | 331.7 | 6.14× faster |
| zeros like: dtype=bool | 512 elements | 1,300.0 | 210.0 | 6.19× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 68,860.0 | 11,110.0 | 6.20× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,535.0 | 2,020.0 | 6.21× faster |
| Output reuse: round | 8 × 3, float64 | 1,055.0 | 170.0 | 6.21× faster |
| Output reuse: prod | 512 × 3, float64 | 6,220.0 | 1,000.0 | 6.22× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,600.0 | 900.0 | 6.22× faster |
| split | 1,024 elements | 7,758.5 | 1,243.5 | 6.24× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,000.0 | 800.0 | 6.25× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,500.0 | 400.0 | 6.25× faster |
| Output reuse: amin | 8 × 3, float64 | 2,130.0 | 340.0 | 6.26× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,343.5 | 3,244.5 | 6.27× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,200.0 | 2,900.0 | 6.28× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,510.0 | 240.0 | 6.29× faster |
| Array method: all | 3 elements | 1,352.8 | 215.0 | 6.29× faster |
| Output reuse: amax | 8 × 3, float64 | 2,140.0 | 340.0 | 6.29× faster |
| array split | 3 elements | 6,091.0 | 964.5 | 6.32× faster |
| zeros like: dtype=float | 8 elements | 1,200.0 | 190.0 | 6.32× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 17,700.0 | 2,800.0 | 6.32× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,500.0 | 1,500.0 | 6.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,700.0 | 900.0 | 6.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,900.0 | 300.0 | 6.33× faster |
| array | 1,024 elements | 37,065.0 | 5,843.6 | 6.34× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 7,160.0 | 1,120.0 | 6.39× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,400.0 | 1,000.0 | 6.40× faster |
| Output reuse: copysign | 512 × 3, float64 | 3,780.0 | 590.0 | 6.41× faster |
| Arguments: sort descending | 512 × 3, float64 | 13,065.0 | 2,030.0 | 6.44× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 18,100.0 | 2,800.0 | 6.46× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,700.0 | 1,500.0 | 6.47× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 850.0 | 6.47× faster |
| split | 3 elements | 6,729.0 | 1,039.5 | 6.47× faster |
| Arguments: array split axis | 512 × 3, float64 | 6,350.0 | 980.0 | 6.48× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,150.0 | 2,800.0 | 6.48× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 9,800.0 | 1,500.0 | 6.53× faster |
| operator.left shift | 1,024 elements | 1,772.5 | 270.9 | 6.54× faster |
| Arguments: array split axis | 8 × 3, float64 | 6,215.0 | 945.0 | 6.58× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,250.0 | 1,100.0 | 6.59× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,980.0 | 450.0 | 6.62× faster |
| operator.matmul | 3 elements | 882.5 | 133.0 | 6.64× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 2,000.0 | 300.0 | 6.67× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 27,605.0 | 4,140.0 | 6.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,350.0 | 1,100.0 | 6.68× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,700.0 | 1,900.0 | 6.68× faster |
| zeros like: dtype=int | 8 elements | 1,270.0 | 190.0 | 6.68× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 20,100.0 | 3,000.0 | 6.70× faster |
| argwhere | 1,024 elements | 7,544.9 | 1,123.0 | 6.72× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 17,885.0 | 2,650.0 | 6.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| zeros like: dtype=int | 512 elements | 1,420.0 | 210.0 | 6.76× faster |
| ravel multi index | 1,024 elements | 5,881.0 | 869.0 | 6.77× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,320.0 | 490.0 | 6.78× faster |
| zeros like: dtype=float | 512 elements | 1,425.0 | 210.0 | 6.79× faster |
| ones | 1,024 elements | 1,250.7 | 184.2 | 6.79× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 17,700.0 | 2,600.0 | 6.81× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 17,750.0 | 2,600.0 | 6.83× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,100.0 | 600.0 | 6.83× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 800.0 | 6.88× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,055.0 | 880.0 | 6.88× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,100.0 | 450.0 | 6.89× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,790.0 | 550.0 | 6.89× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,600.0 | 4,000.0 | 6.90× faster |
| Array method: mean | 3 elements | 2,451.0 | 354.0 | 6.92× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 23,400.0 | 3,350.0 | 6.99× faster |
| nansum | 1,024 elements, finite/NaN | 10,287.5 | 1,459.5 | 7.05× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,650.0 | 800.0 | 7.06× faster |
| Output reuse: argmin | 512 × 3, float64 | 5,835.0 | 825.0 | 7.07× faster |
| Output reuse: sum | 8 × 3, float64 | 1,950.0 | 275.0 | 7.09× faster |
| round | 3 elements | 1,077.4 | 151.4 | 7.12× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,850.0 | 400.0 | 7.12× faster |
| Array method: any | 1,024 elements | 2,623.0 | 368.0 | 7.13× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 350.0 | 7.14× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,200.0 | 1,000.0 | 7.20× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,470.0 | 340.0 | 7.26× faster |
| ones like | 3 elements | 1,381.5 | 189.5 | 7.29× faster |
| prod | 3 elements | 1,402.0 | 192.0 | 7.30× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,080.0 | 830.0 | 7.33× faster |
| sin | 1,024 elements | 4,207.8 | 572.1 | 7.36× faster |
| unique: return index, return counts, return inverse | 512 elements | 33,495.0 | 4,550.0 | 7.36× faster |
| Arguments: unique options | 512 elements | 32,985.0 | 4,475.0 | 7.37× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,100.0 | 420.0 | 7.38× faster |
| cos | 1,024 elements | 4,212.3 | 570.6 | 7.38× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,400.0 | 1,000.0 | 7.40× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 350.0 | 7.43× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 350.0 | 7.43× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,100.0 | 950.0 | 7.47× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| unique with inverse indices | 512 elements, int64, reversed | 30,400.0 | 4,050.0 | 7.51× faster |
| Output reuse: prod | 8 × 3, float64 | 1,890.0 | 250.0 | 7.56× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,220.0 | 820.0 | 7.59× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,060.0 | 270.0 | 7.63× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,500.0 | 1,900.0 | 7.63× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,050.0 | 660.0 | 7.65× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 24,500.0 | 3,200.0 | 7.66× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,600.0 | 600.0 | 7.67× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,620.0 | 600.0 | 7.70× faster |
| zeros like | 1,024 elements | 1,429.1 | 185.4 | 7.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 350.0 | 7.71× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 24,700.0 | 3,200.0 | 7.72× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,100.0 | 400.0 | 7.75× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,715.0 | 220.0 | 7.80× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,805.0 | 230.0 | 7.85× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,380.0 | 940.0 | 7.85× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,045.0 | 260.0 | 7.87× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 313,045.0 | 39,610.0 | 7.90× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 24,500.0 | 3,100.0 | 7.90× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,220.0 | 660.0 | 7.91× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,000.0 | 500.0 | 8.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,400.0 | 300.0 | 8.00× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,840.0 | 230.0 | 8.00× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 14,500.0 | 1,800.0 | 8.06× faster |
| ones like | 1,024 elements | 1,927.0 | 239.0 | 8.06× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,000.0 | 620.0 | 8.06× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,030.0 | 250.0 | 8.12× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,250.0 | 400.0 | 8.12× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 5,210.0 | 640.0 | 8.14× faster |
| ones | 3 elements | 973.6 | 119.0 | 8.18× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| Arguments: interp period | 8 elements | 11,035.0 | 1,330.0 | 8.30× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| Output reuse: floor divide | 512 × 3, float64 | 23,430.0 | 2,790.0 | 8.40× faster |
| indices | 2 × 2 | 2,718.0 | 320.5 | 8.48× faster |
| cumsum | 3 elements | 1,578.5 | 186.0 | 8.49× faster |
| inner | 3 elements | 985.5 | 116.0 | 8.50× faster |
| Output reuse: take | 8 × 3, float64 | 1,840.0 | 215.0 | 8.56× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,630.0 | 190.0 | 8.58× faster |
| isneginf | 3 elements | 1,347.0 | 157.0 | 8.58× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,300.0 | 500.0 | 8.60× faster |
| clip | 3 elements | 2,157.5 | 250.6 | 8.61× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,450.0 | 400.0 | 8.62× faster |
| random.uniform | 3 elements | 2,166.0 | 251.0 | 8.63× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,600.0 | 300.0 | 8.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,600.0 | 300.0 | 8.67× faster |
| ptp | 3 elements | 2,465.5 | 284.0 | 8.68× faster |
| hstack | 3 elements | 1,774.0 | 204.2 | 8.69× faster |
| mean | 1,024 elements | 3,412.0 | 390.5 | 8.74× faster |
| Output reuse: all | 8 × 3, float64 | 2,100.0 | 240.0 | 8.75× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,670.0 | 190.0 | 8.79× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,410.0 | 160.0 | 8.81× faster |
| outer | 3 elements | 2,053.0 | 232.5 | 8.83× faster |
| zeros like | 3 elements | 1,148.7 | 129.8 | 8.85× faster |
| interp.periodic | 3 elements | 10,504.5 | 1,181.0 | 8.89× faster |
| 3D vector dot product | pre-existing rows | 736.7 | 81.6 | 9.03× faster |
| 2D vector dot product | pre-existing rows | 727.4 | 79.9 | 9.10× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 4,100.0 | 450.0 | 9.11× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,840.0 | 200.0 | 9.20× faster |
| any | 3 elements | 2,226.0 | 241.0 | 9.24× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 300.0 | 9.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 300.0 | 9.33× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,555.0 | 595.0 | 9.34× faster |
| amin | 3 elements | 1,294.2 | 138.1 | 9.37× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 29,920.0 | 3,180.0 | 9.41× faster |
| dot | 3 elements | 782.3 | 83.0 | 9.43× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,485.0 | 580.0 | 9.46× faster |
| Output reuse: any | 8 × 3, float64 | 2,180.0 | 230.0 | 9.48× faster |
| unique: return index | 8 elements | 5,795.0 | 610.0 | 9.50× faster |
| repeat | 1,024 elements | 6,773.5 | 713.0 | 9.50× faster |
| amax | 3 elements | 1,298.7 | 136.2 | 9.54× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,915.0 | 620.0 | 9.54× faster |
| diagflat | 32 elements | 4,989.5 | 516.0 | 9.67× faster |
| Output reuse: take | 512 × 3, float64 | 6,010.0 | 620.0 | 9.69× faster |
| linspace: dtype=int64 | 8 samples | 6,710.0 | 690.0 | 9.72× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 25,350.0 | 2,600.0 | 9.75× faster |
| Output reuse: all | 512 × 3, float64 | 9,140.0 | 930.0 | 9.83× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 25,900.0 | 2,600.0 | 9.96× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 4,000.0 | 400.0 | 10.00× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,525.0 | 450.0 | 10.06× faster |
| cumprod | 3 elements | 1,516.1 | 150.3 | 10.09× faster |
| unique: axis=0, return counts | 512 × 2 | 225,895.0 | 22,255.0 | 10.15× faster |
| linspace: dtype=float64 | 8 samples | 5,915.0 | 580.0 | 10.20× faster |
| tile | 1,024 elements | 3,449.5 | 336.0 | 10.27× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 21,375.0 | 2,070.0 | 10.33× faster |
| tan | 1,024 elements | 6,291.1 | 607.6 | 10.35× faster |
| diagflat | 3 elements | 4,306.5 | 407.5 | 10.57× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 32,800.0 | 3,100.0 | 10.58× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,895.0 | 1,960.0 | 10.66× faster |
| sum | 3 elements | 1,485.2 | 139.3 | 10.66× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 54,935.0 | 5,130.0 | 10.71× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 56,000.0 | 5,220.0 | 10.73× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 7,205.0 | 670.0 | 10.75× faster |
| arccos | 1,024 elements | 6,547.2 | 608.4 | 10.76× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,965.0 | 1,930.0 | 10.86× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 28,300.0 | 2,600.0 | 10.88× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,180.0 | 200.0 | 10.90× faster |
| var | 1,024 elements | 11,528.5 | 1,052.0 | 10.96× faster |
| std | 1,024 elements | 12,147.0 | 1,103.0 | 11.01× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,210.0 | 200.0 | 11.05× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,770.0 | 160.0 | 11.06× faster |
| unique: axis=0, return index | 512 × 2 | 247,040.0 | 22,195.0 | 11.13× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,560.0 | 5,510.0 | 11.17× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 58,645.0 | 5,215.0 | 11.25× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,675.0 | 5,480.0 | 11.25× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 54,100.0 | 4,800.0 | 11.27× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,760.0 | 510.0 | 11.29× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 58,140.0 | 5,130.0 | 11.33× faster |
| 3D vector squared length | pre-existing rows | 804.4 | 70.8 | 11.36× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,240.0 | 285.0 | 11.37× faster |
| 2D vector squared length | pre-existing rows | 807.0 | 70.1 | 11.51× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,900.0 | 1,200.0 | 11.58× faster |
| linspace: dtype=bool | 8 samples | 6,490.0 | 560.0 | 11.59× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,410.0 | 380.0 | 11.61× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 263,375.0 | 22,690.0 | 11.61× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 60,290.0 | 5,190.0 | 11.62× faster |
| linspace | 1,024 elements | 8,850.9 | 753.7 | 11.74× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,745.0 | 5,080.0 | 11.76× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 54,450.0 | 4,600.0 | 11.84× faster |
| unique with inverse indices | 512 elements, float64, reversed | 30,800.0 | 2,600.0 | 11.85× faster |
| squared length | 3 elements | 910.0 | 76.6 | 11.88× faster |
| linspace: endpoint=False | 8 samples | 4,685.0 | 390.0 | 12.01× faster |
| isposinf | 3 elements | 1,810.0 | 149.0 | 12.15× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,300.0 | 270.0 | 12.22× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,180.0 | 260.0 | 12.23× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,900.0 | 400.0 | 12.25× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,550.0 | 1,100.0 | 12.32× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,580.0 | 370.0 | 12.38× faster |
| nansum | 3 elements, finite/NaN | 4,544.5 | 365.0 | 12.45× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,750.0 | 1,100.0 | 12.50× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,400.0 | 1,150.0 | 12.52× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 23,800.0 | 1,900.0 | 12.53× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,640.0 | 210.0 | 12.57× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 12,750.0 | 1,000.0 | 12.75× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,800.0 | 1,300.0 | 12.92× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,800.0 | 1,300.0 | 12.92× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,040.0 | 540.0 | 13.04× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 17,650.0 | 1,330.0 | 13.27× faster |
| linspace: retstep=True | 8 samples | 5,450.0 | 410.0 | 13.29× faster |
| mean | 3 elements | 2,925.5 | 219.5 | 13.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 4,000.0 | 300.0 | 13.33× faster |
| random.seed | seed value | 1,432.0 | 107.0 | 13.38× faster |
| all | 3 elements | 2,042.4 | 151.4 | 13.49× faster |
| unravel index | 1,024 elements | 15,868.0 | 1,173.5 | 13.52× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,900.0 | 1,100.0 | 13.55× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,900.0 | 1,100.0 | 13.55× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,530.0 | 260.0 | 13.58× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,600.0 | 1,800.0 | 13.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,800.0 | 350.0 | 13.71× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 12,400.0 | 900.0 | 13.78× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,550.0 | 400.0 | 13.88× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,900.0 | 1,000.0 | 13.90× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,600.0 | 400.0 | 14.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,500.0 | 1,100.0 | 14.09× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 17,100.0 | 1,200.0 | 14.25× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 81,575.0 | 5,620.0 | 14.52× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,235.0 | 4,150.0 | 14.76× faster |
| any | 1,024 elements | 3,597.0 | 240.5 | 14.96× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 300.0 | 15.00× faster |
| tile | 3 elements | 2,882.5 | 192.0 | 15.01× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,600.0 | 300.0 | 15.33× faster |
| linspace: array endpoints, axis=1 | 512 samples | 26,585.0 | 1,730.0 | 15.37× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 16,950.0 | 1,100.0 | 15.41× faster |
| distance | 3 elements | 2,210.7 | 142.4 | 15.52× faster |
| 3D vector distance | pre-existing rows | 2,117.2 | 136.1 | 15.56× faster |
| 3D vector length (norm) | pre-existing rows | 1,437.2 | 92.0 | 15.62× faster |
| 2D vector length (norm) | pre-existing rows | 1,417.5 | 90.6 | 15.65× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,000.0 | 190.0 | 15.79× faster |
| mean function: out | 512 × 4 × 3, float64 | 59,375.0 | 3,735.0 | 15.90× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,800.0 | 300.0 | 16.00× faster |
| determinant | 3 × 3 | 2,990.1 | 186.3 | 16.05× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 61,005.0 | 3,800.0 | 16.05× faster |
| linspace | 3 elements | 5,400.0 | 335.1 | 16.11× faster |
| 3D vector squared distance | pre-existing rows | 1,399.7 | 86.8 | 16.13× faster |
| 2D vector distance | pre-existing rows | 2,114.6 | 131.0 | 16.14× faster |
| linalg.norm | 3 elements | 1,512.1 | 93.6 | 16.15× faster |
| Output reuse: mean | 8 × 3, float64 | 4,365.0 | 270.0 | 16.17× faster |
| 2D vector squared distance | pre-existing rows | 1,380.7 | 84.8 | 16.28× faster |
| linalg.det | 3 × 3 | 3,036.9 | 186.0 | 16.33× faster |
| mean method: out | 512 × 4 × 3, float64 | 60,980.0 | 3,730.0 | 16.35× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,200.0 | 800.0 | 16.50× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,300.0 | 800.0 | 16.62× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,350.0 | 800.0 | 16.69× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,500.0 | 800.0 | 16.88× faster |
| in-place mod | 1,024 elements | 8,600.0 | 500.0 | 17.20× faster |
| argwhere | 3 elements | 2,759.0 | 160.0 | 17.24× faster |
| roll | 1,024 elements | 9,552.5 | 553.5 | 17.26× faster |
| Output reuse: var | 8 × 3, float64 | 10,780.0 | 620.0 | 17.39× faster |
| random.randint | 3 elements | 5,142.5 | 294.5 | 17.46× faster |
| squared distance | 3 elements | 1,629.5 | 93.1 | 17.50× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,150.0 | 800.0 | 17.69× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,200.0 | 800.0 | 17.75× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,250.0 | 800.0 | 17.81× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,700.0 | 800.0 | 18.38× faster |
| 3D vector normalization | pre-existing rows | 2,432.1 | 131.5 | 18.50× faster |
| Output reuse: any | 512 × 3, float64 | 8,985.0 | 480.0 | 18.72× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,750.0 | 200.0 | 18.75× faster |
| 2D vector normalization | pre-existing rows | 2,428.6 | 128.7 | 18.87× faster |
| nanmin | 3 elements, finite/NaN | 2,781.5 | 145.5 | 19.12× faster |
| nanmax | 3 elements, finite/NaN | 2,771.0 | 144.5 | 19.18× faster |
| unique | 1,024 elements | 15,442.0 | 801.5 | 19.27× faster |
| Output reuse: std | 8 × 3, float64 | 11,410.0 | 590.0 | 19.34× faster |
| unique: return counts | 8 elements | 10,660.0 | 540.0 | 19.74× faster |
| sum function: out | 512 × 4 × 3, float64 | 56,355.0 | 2,850.0 | 19.77× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,000.0 | 600.0 | 20.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,000.0 | 600.0 | 20.00× faster |
| roll | 3 elements | 8,496.0 | 424.5 | 20.01× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 71,895.0 | 3,555.0 | 20.22× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 14,300.0 | 700.0 | 20.43× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,690.0 | 270.0 | 21.07× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 14,560.0 | 690.0 | 21.10× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,700.0 | 600.0 | 21.17× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,450.0 | 210.0 | 21.19× faster |
| normalize | 3 elements | 2,715.1 | 126.7 | 21.43× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 83,495.0 | 3,800.0 | 21.97× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,895.0 | 495.0 | 22.01× faster |
| linspace: array endpoints, axis=1 | 8 samples | 16,530.0 | 750.0 | 22.04× faster |
| sum method: out | 512 × 4 × 3, float64 | 55,145.0 | 2,480.0 | 22.24× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 74,675.0 | 3,320.0 | 22.49× faster |
| Arguments: unique equal nan | 8 elements | 10,210.0 | 450.0 | 22.69× faster |
| Arguments: var correction | 8 × 3, float64 | 10,460.0 | 460.0 | 22.74× faster |
| unique: return index, return counts, return inverse | 8 elements | 20,035.0 | 880.0 | 22.77× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 55,875.0 | 2,450.0 | 22.81× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 16,100.0 | 700.0 | 23.00× faster |
| unique with inverse indices | 8 elements, float64, reversed | 16,300.0 | 700.0 | 23.29× faster |
| unique with inverse indices | 8 elements, int64, reversed | 14,300.0 | 600.0 | 23.83× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 57,435.0 | 2,370.0 | 24.23× faster |
| Arguments: unique options | 8 elements | 18,595.0 | 760.0 | 24.47× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,400.0 | 500.0 | 24.80× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,315.0 | 450.0 | 25.14× faster |
| Array protocol: contains | 3 int64 elements | 1,751.4 | 68.8 | 25.46× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,855.0 | 415.0 | 26.16× faster |
| Arguments: std correction | 8 × 3, float64 | 11,150.0 | 410.0 | 27.20× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,270.0 | 410.0 | 27.49× faster |
| unique | 3 elements | 9,500.0 | 310.9 | 30.56× faster |
| isclose | 3 elements | 15,343.5 | 408.5 | 37.56× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 43,220.0 | 955.0 | 45.26× faster |
| std | 3 elements | 10,026.0 | 200.5 | 50.00× faster |
| unique: axis=0, return index | 8 × 2 | 34,495.0 | 640.0 | 53.90× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 52,050.0 | 900.0 | 57.83× faster |
| unique: axis=0, return counts | 8 × 2 | 41,530.0 | 660.0 | 62.92× faster |
| var | 3 elements | 9,969.5 | 154.5 | 64.53× faster |
| allclose | 3 elements | 16,858.0 | 242.0 | 69.66× faster |
| 3D vector cross product | pre-existing rows | 17,401.5 | 144.1 | 120.76× faster |
| cross | 3 elements | 18,163.5 | 143.6 | 126.49× faster |
| Array protocol: repr | 3 int64 elements | 22,552.0 | 106.8 | 211.16× faster |
| coplanar | 4 points | 24,846.0 | 72.0 | 345.08× faster |
| coplanar | 1,024 points | 1,528,824.5 | 2,087.5 | 732.37× faster |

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
