# nvarray full benchmark (amd64, windows)

**2026-12-16 08:05 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1993/1997**
Median nvarray vs NumPy: **3.40× faster** · Average nvarray vs NumPy: **5.61× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 3 elements | 92.0 | 97.5 | 1.06× slower |
| asarray **NumPy wins** | 1,024 elements | 91.5 | 96.5 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 92.0 | 95.5 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 92.5 | 95.0 | 1.03× slower |
| Array protocol: len | 3 int64 elements | 53.1 | 53.0 | 1.00× faster |
| Array protocol: len | 1,024 int64 elements | 53.9 | 52.7 | 1.02× faster |
| arcsinh | 1,024 elements | 18,840.5 | 18,026.0 | 1.05× faster |
| expm1 | 1,024 elements | 6,402.5 | 6,105.0 | 1.05× faster |
| Output reuse: power | 512 × 3, float64 | 26,910.0 | 25,490.0 | 1.06× faster |
| Output reuse: log1p | 512 × 3, float64 | 10,420.0 | 9,800.0 | 1.06× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 20,350.0 | 19,110.0 | 1.06× faster |
| Array method: tobytes | 3 elements | 104.6 | 98.2 | 1.07× faster |
| Output reuse: log | 512 × 3, float64 | 8,050.0 | 7,540.0 | 1.07× faster |
| Array method: tobytes | 1,024 elements | 265.8 | 248.1 | 1.07× faster |
| Output reuse: sinh | 512 × 3, float64 | 12,515.0 | 11,670.0 | 1.07× faster |
| Output reuse: expm1 | 512 × 3, float64 | 9,390.0 | 8,660.0 | 1.08× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 28,065.0 | 25,670.0 | 1.09× faster |
| Array method: tolist | 1,024 elements | 17,819.5 | 16,250.0 | 1.10× faster |
| Output reuse: log10 | 512 × 3, float64 | 8,645.0 | 7,870.0 | 1.10× faster |
| Output reuse: log2 | 512 × 3, float64 | 13,690.0 | 12,460.0 | 1.10× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,955.0 | 9,020.0 | 1.10× faster |
| Array method: tolist | 3 elements | 139.0 | 125.4 | 1.11× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,470.0 | 8,540.0 | 1.11× faster |
| sinh | 1,024 elements | 9,059.0 | 8,131.0 | 1.11× faster |
| log1p | 1,024 elements | 7,990.0 | 7,152.5 | 1.12× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 90,183.5 | 80,153.5 | 1.13× faster |
| log10 | 1,024 elements | 6,035.5 | 5,348.5 | 1.13× faster |
| exp | 1,024 elements | 5,422.0 | 4,803.5 | 1.13× faster |
| Output reuse: tan | 512 × 3, float64 | 6,470.0 | 5,720.0 | 1.13× faster |
| arcsin | 1,024 elements | 6,801.0 | 5,984.0 | 1.14× faster |
| log2 | 1,024 elements | 9,449.5 | 8,294.0 | 1.14× faster |
| Array protocol: reversed | 3 int64 elements | 329.3 | 288.6 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 76,639.0 | 67,117.5 | 1.14× faster |
| Arguments: array copy | 512 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| log | 1,024 elements | 5,904.5 | 5,123.0 | 1.15× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,050.0 | 1,750.0 | 1.17× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,165.0 | 6,960.0 | 1.17× faster |
| Array method: transpose | 1,024 elements | 253.0 | 215.0 | 1.18× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,666.0 | 2,253.3 | 1.18× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 69,294.0 | 58,278.5 | 1.19× faster |
| Array method: tolist.rows | 3 × 3 float64 | 211.5 | 177.5 | 1.19× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 55,813.0 | 46,772.0 | 1.19× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| Array method: reshape | 1,024 elements | 219.3 | 180.1 | 1.22× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| sin out | 512 elements | 3,100.0 | 2,520.0 | 1.23× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| arctan | 1,024 elements | 6,161.0 | 4,998.0 | 1.23× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| Output reuse: exp | 512 × 3, float64 | 9,040.0 | 7,220.0 | 1.25× faster |
| Output reuse: cos | 512 × 3, float64 | 4,840.0 | 3,825.0 | 1.27× faster |
| Array method: transpose | 3 elements | 259.0 | 204.5 | 1.27× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,620.0 | 1,275.0 | 1.27× faster |
| vector norm: ord=3, axis=0 | 512 elements | 13,915.0 | 10,925.0 | 1.27× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,300.0 | 1.31× faster |
| Arguments: asarray copy | 512 × 3, float64 | 170.0 | 130.0 | 1.31× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 172.5 | 129.5 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| Output reuse: sin | 512 × 3, float64 | 5,060.0 | 3,745.0 | 1.35× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 950.0 | 700.0 | 1.36× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 950.0 | 700.0 | 1.36× faster |
| Array method: reshape | 3 elements | 219.4 | 160.9 | 1.36× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 14,120.0 | 10,350.0 | 1.36× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 830.0 | 600.0 | 1.38× faster |
| Output reuse: signbit | 512 × 3, float64 | 640.0 | 460.0 | 1.39× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,800.0 | 2,000.0 | 1.40× faster |
| maximum | 1,024 elements | 821.1 | 585.6 | 1.40× faster |
| minimum | 1,024 elements | 833.4 | 586.3 | 1.42× faster |
| float64 | scalar 1,024 | 131.5 | 92.0 | 1.43× faster |
| float64 | scalar 3 | 132.5 | 92.0 | 1.44× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,327.7 | 2,309.9 | 1.44× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 3,100.0 | 1.45× faster |
| iterable | 1,024 elements | 134.5 | 92.5 | 1.45× faster |
| iterable | 3 elements | 136.0 | 93.0 | 1.46× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| sqrt | 1,024 elements | 1,175.0 | 768.4 | 1.53× faster |
| Arguments: bincount weights | 512 elements | 1,270.0 | 820.0 | 1.55× faster |
| power | 3 elements | 496.2 | 320.2 | 1.55× faster |
| Output reuse: floor | 512 × 3, float64 | 930.0 | 600.0 | 1.55× faster |
| pow | 3 elements | 496.0 | 319.3 | 1.55× faster |
| Output reuse: log2 | 8 × 3, float64 | 600.0 | 385.0 | 1.56× faster |
| add | 3 elements | 432.3 | 275.0 | 1.57× faster |
| trunc | 1,024 elements | 822.5 | 523.0 | 1.57× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,750.0 | 3,000.0 | 1.58× faster |
| Output reuse: log1p | 8 × 3, float64 | 570.0 | 360.0 | 1.58× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,710.0 | 4,230.0 | 1.59× faster |
| Output reuse: sinh | 8 × 3, float64 | 590.0 | 370.0 | 1.59× faster |
| Output reuse: ceil | 512 × 3, float64 | 900.0 | 560.0 | 1.61× faster |
| integer minimum | 1,024 elements, int64 | 823.8 | 511.8 | 1.61× faster |
| Output reuse: trunc | 512 × 3, float64 | 1,040.0 | 645.0 | 1.61× faster |
| Arguments: empty like shape | 8 × 3, float64 | 420.0 | 260.0 | 1.62× faster |
| multiply | 3 elements | 427.3 | 262.2 | 1.63× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,210.0 | 740.0 | 1.64× faster |
| subtract | 3 elements | 427.7 | 260.6 | 1.64× faster |
| Array method: ravel | 3 elements | 151.6 | 92.3 | 1.64× faster |
| in-place floor divide | 1,024 elements | 2,300.0 | 1,400.0 | 1.64× faster |
| Array method: ravel | 1,024 elements | 151.7 | 92.3 | 1.64× faster |
| Output reuse: log | 8 × 3, float64 | 510.0 | 310.0 | 1.65× faster |
| Output reuse: arcsin | 8 × 3, float64 | 560.0 | 340.0 | 1.65× faster |
| sqrt out | 512 elements | 810.0 | 490.0 | 1.65× faster |
| floor | 1,024 elements | 735.6 | 442.3 | 1.66× faster |
| ceil | 1,024 elements | 725.2 | 435.8 | 1.66× faster |
| Output reuse: divide | 512 × 3, float64 | 1,520.0 | 910.0 | 1.67× faster |
| Output reuse: expm1 | 8 × 3, float64 | 540.0 | 320.0 | 1.69× faster |
| Array protocol: pickle | 1,024 int64 elements | 7,297.9 | 4,307.4 | 1.69× faster |
| fmin | 1,024 elements | 895.0 | 528.0 | 1.70× faster |
| fmax | 1,024 elements | 918.0 | 539.0 | 1.70× faster |
| Output reuse: log10 | 8 × 3, float64 | 530.0 | 310.0 | 1.71× faster |
| fabs | 3 elements | 401.5 | 234.5 | 1.71× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,270.0 | 740.0 | 1.72× faster |
| zeros | 3 elements | 191.3 | 111.2 | 1.72× faster |
| integer absolute | 1,024 elements, int64 | 1,050.6 | 610.0 | 1.72× faster |
| Arguments: argsort descending | 512 × 3, float64 | 13,390.0 | 7,770.0 | 1.72× faster |
| nvarray | 3 elements | 191.6 | 110.9 | 1.73× faster |
| empty | 3 elements | 199.6 | 115.5 | 1.73× faster |
| fmin.different | 1,024 elements | 867.0 | 500.0 | 1.73× faster |
| mod | 3 elements | 480.1 | 275.6 | 1.74× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,362.6 | 2,486.2 | 1.75× faster |
| integer abs | 1,024 elements, int64 | 1,070.4 | 609.8 | 1.76× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,800.0 | 3,300.0 | 1.76× faster |
| Output reuse: exp | 8 × 3, float64 | 510.0 | 290.0 | 1.76× faster |
| divide | 1,024 elements | 1,017.9 | 574.7 | 1.77× faster |
| trunc | 3 elements | 431.0 | 243.0 | 1.77× faster |
| Output reuse: arctan | 8 × 3, float64 | 550.0 | 310.0 | 1.77× faster |
| true divide | 1,024 elements | 1,013.7 | 570.4 | 1.78× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| remainder | 3 elements | 490.4 | 275.2 | 1.78× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,900.0 | 1.79× faster |
| integer true divide | 1,024 elements, int64 | 2,613.3 | 1,458.7 | 1.79× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,800.0 | 1,000.0 | 1.80× faster |
| negative | 1,024 elements | 711.3 | 395.1 | 1.80× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,080.5 | 597.2 | 1.81× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,800.0 | 2,100.0 | 1.81× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,450.0 | 800.0 | 1.81× faster |
| Arguments: empty like shape | 512 × 3, float64 | 490.0 | 270.0 | 1.81× faster |
| zeros | 1,024 elements | 335.6 | 184.1 | 1.82× faster |
| isfinite | 1,024 elements | 731.5 | 400.5 | 1.83× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,850.0 | 3,200.0 | 1.83× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,800.0 | 1.83× faster |
| 3D vector addition | pre-existing rows | 463.8 | 251.8 | 1.84× faster |
| Output reuse: power | 8 × 3, float64 | 1,110.0 | 600.0 | 1.85× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 10,000.0 | 5,400.0 | 1.85× faster |
| logical and | 1,024 elements | 1,590.8 | 858.4 | 1.85× faster |
| 2D vector addition | pre-existing rows | 463.0 | 249.5 | 1.86× faster |
| absolute | 1,024 elements | 713.0 | 383.2 | 1.86× faster |
| Output reuse: arccos | 8 × 3, float64 | 540.0 | 290.0 | 1.86× faster |
| Arguments: sort descending | 512 × 3, float64 | 13,780.0 | 7,400.0 | 1.86× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 26,725.0 | 14,320.0 | 1.87× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,100.0 | 5,400.0 | 1.87× faster |
| Arguments: stack dtype | 512 × 3, float64 | 5,245.0 | 2,800.0 | 1.87× faster |
| Output reuse: remainder | 512 × 3, float64 | 23,770.0 | 12,685.0 | 1.87× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,050.0 | 560.0 | 1.88× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,100.0 | 3,250.0 | 1.88× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 26,485.0 | 14,085.0 | 1.88× faster |
| empty like | 3 elements | 330.5 | 175.5 | 1.88× faster |
| interp.periodic | 1,024 elements | 51,644.0 | 27,393.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,000.0 | 5,300.0 | 1.89× faster |
| floor divide | 3 elements | 486.7 | 257.8 | 1.89× faster |
| abs | 1,024 elements | 718.9 | 380.7 | 1.89× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| Output reuse: clip | 512 × 3, float64 | 3,070.0 | 1,625.0 | 1.89× faster |
| size | 3 elements | 258.0 | 136.5 | 1.89× faster |
| size | 1,024 elements | 258.5 | 136.5 | 1.89× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 1,900.0 | 1.89× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 1,900.0 | 1.89× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,600.0 | 1,900.0 | 1.89× faster |
| Output reuse: isinf | 512 × 3, float64 | 720.0 | 380.0 | 1.89× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,713.6 | 1,431.2 | 1.90× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,800.0 | 2,000.0 | 1.90× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,000.0 | 2,100.0 | 1.90× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,100.0 | 5,300.0 | 1.91× faster |
| ndim | 1,024 elements | 225.0 | 118.0 | 1.91× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,300.0 | 3,300.0 | 1.91× faster |
| arcsinh | 3 elements | 461.0 | 241.0 | 1.91× faster |
| Output reuse: degrees | 8 × 3, float64 | 440.0 | 230.0 | 1.91× faster |
| integer mod | 1,024 elements, int64 | 8,150.4 | 4,254.5 | 1.92× faster |
| integer remainder | 1,024 elements, int64 | 8,138.7 | 4,243.1 | 1.92× faster |
| Output reuse: isfinite | 512 × 3, float64 | 710.0 | 370.0 | 1.92× faster |
| ndim | 3 elements | 227.5 | 118.5 | 1.92× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,549.6 | 4,451.3 | 1.92× faster |
| greater | 1,024 elements | 713.3 | 368.5 | 1.94× faster |
| frombuffer.writable | 3 elements | 258.5 | 133.5 | 1.94× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,705.0 | 880.0 | 1.94× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,800.0 | 1.94× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,800.0 | 1.94× faster |
| isscalar | 3 elements | 658.5 | 338.5 | 1.95× faster |
| Output reuse: negative | 512 × 3, float64 | 780.0 | 400.0 | 1.95× faster |
| 3D vector component-wise multiplication | pre-existing rows | 471.4 | 241.0 | 1.96× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 27,525.0 | 14,065.0 | 1.96× faster |
| Array method: min | 1,024 elements | 960.9 | 488.3 | 1.97× faster |
| 2D vector component-wise multiplication | pre-existing rows | 468.9 | 237.5 | 1.97× faster |
| Array protocol: unpickle | 3 int64 elements | 3,943.4 | 1,995.6 | 1.98× faster |
| sin out | 8 elements | 415.0 | 210.0 | 1.98× faster |
| Output reuse: square | 8 × 3, float64 | 415.0 | 210.0 | 1.98× faster |
| greater equal | 1,024 elements | 735.1 | 370.2 | 1.99× faster |
| multiply | 1,024 elements | 794.8 | 397.7 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,800.0 | 900.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,800.0 | 900.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,600.0 | 1,300.0 | 2.00× faster |
| Output reuse: tan | 8 × 3, float64 | 520.0 | 260.0 | 2.00× faster |
| Array method: astype | 1,024 elements | 1,006.7 | 503.3 | 2.00× faster |
| Array method: max | 1,024 elements | 967.9 | 483.9 | 2.00× faster |
| equal | 1,024 elements | 743.9 | 371.6 | 2.00× faster |
| isscalar | 1,024 elements | 659.5 | 329.0 | 2.00× faster |
| arctan | 3 elements | 436.5 | 217.5 | 2.01× faster |
| remainder | 1,024 elements | 15,008.0 | 7,467.0 | 2.01× faster |
| Output reuse: rint | 512 × 3, float64 | 810.0 | 400.0 | 2.02× faster |
| mod | 1,024 elements | 15,007.5 | 7,408.9 | 2.03× faster |
| sinh | 3 elements | 445.5 | 219.5 | 2.03× faster |
| log1p | 3 elements | 411.0 | 202.5 | 2.03× faster |
| integer add | 3 elements, int64 | 428.0 | 210.6 | 2.03× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,770.0 | 870.0 | 2.03× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,200.0 | 2,550.0 | 2.04× faster |
| 2D vector subtraction | pre-existing rows | 468.9 | 229.8 | 2.04× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,490.0 | 730.0 | 2.04× faster |
| rint | 3 elements | 412.5 | 202.0 | 2.04× faster |
| frombuffer.writable | 1,024 elements | 258.5 | 126.5 | 2.04× faster |
| less | 1,024 elements | 752.7 | 368.2 | 2.04× faster |
| normalize | 1,024 elements | 3,737.0 | 1,825.2 | 2.05× faster |
| arcsin | 3 elements | 428.5 | 209.0 | 2.05× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,770.0 | 1,350.0 | 2.05× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,510.0 | 735.0 | 2.05× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,350.0 | 8,900.0 | 2.06× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,600.0 | 2.06× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,400.0 | 3,100.0 | 2.06× faster |
| signbit | 1,024 elements | 734.0 | 355.5 | 2.06× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| fromiter | 3 elements | 675.0 | 326.0 | 2.07× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,590.0 | 1,250.0 | 2.07× faster |
| Output reuse: abs | 512 × 3, float64 | 850.0 | 410.0 | 2.07× faster |
| exp | 3 elements | 429.5 | 207.0 | 2.07× faster |
| integer multiply | 3 elements, int64 | 429.8 | 206.0 | 2.09× faster |
| Arguments: transpose axes | 512 × 3, float64 | 480.0 | 230.0 | 2.09× faster |
| Array method: flatten | 3 elements | 284.3 | 136.2 | 2.09× faster |
| Array method: copy | 3 elements | 283.5 | 135.5 | 2.09× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 2,100.0 | 2.10× faster |
| Output reuse: radians | 8 × 3, float64 | 440.0 | 210.0 | 2.10× faster |
| subtract | 1,024 elements | 813.0 | 387.9 | 2.10× faster |
| less equal | 1,024 elements | 711.6 | 339.4 | 2.10× faster |
| pow | 1,024 elements | 17,908.0 | 8,540.7 | 2.10× faster |
| matmul | 1,024 elements | 1,182.7 | 563.7 | 2.10× faster |
| Output reuse: trunc | 8 × 3, float64 | 420.0 | 200.0 | 2.10× faster |
| expm1 | 3 elements | 430.0 | 204.5 | 2.10× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 610.0 | 290.0 | 2.10× faster |
| log2 | 3 elements | 437.0 | 207.5 | 2.11× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,900.0 | 2,800.0 | 2.11× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,370.0 | 650.0 | 2.11× faster |
| logical xor | 3 elements | 446.3 | 211.7 | 2.11× faster |
| nvarray | 1,024 elements | 370.8 | 175.8 | 2.11× faster |
| right shift | 3 elements | 424.4 | 201.1 | 2.11× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 900.0 | 2.11× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 570.0 | 270.0 | 2.11× faster |
| radians | 3 elements | 391.3 | 185.0 | 2.12× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,150.0 | 2,900.0 | 2.12× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,000.0 | 3,300.0 | 2.12× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,900.0 | 3,250.0 | 2.12× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| empty | 1,024 elements | 249.5 | 117.4 | 2.13× faster |
| power | 1,024 elements | 18,227.0 | 8,569.5 | 2.13× faster |
| arctan2 | 1,024 elements | 13,923.0 | 6,544.3 | 2.13× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,000.0 | 4,700.0 | 2.13× faster |
| square | 3 elements | 411.0 | 193.0 | 2.13× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,800.0 | 4,600.0 | 2.13× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,900.0 | 2,300.0 | 2.13× faster |
| Arguments: fromiter count | 8 Python integers | 810.0 | 380.0 | 2.13× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,500.0 | 2.13× faster |
| log10 | 3 elements | 423.5 | 198.5 | 2.13× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,200.0 | 2,900.0 | 2.14× faster |
| around.decimals | 3 elements | 2,707.0 | 1,266.0 | 2.14× faster |
| deg2rad | 3 elements | 385.1 | 180.1 | 2.14× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,400.0 | 8,600.0 | 2.14× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,500.0 | 700.0 | 2.14× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,530.0 | 2,580.0 | 2.14× faster |
| not equal | 1,024 elements | 725.6 | 338.0 | 2.15× faster |
| integer maximum | 1,024 elements, int64 | 783.7 | 364.6 | 2.15× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 9,900.0 | 4,600.0 | 2.15× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 990.0 | 460.0 | 2.15× faster |
| left shift | 3 elements | 436.4 | 202.6 | 2.15× faster |
| array | 3 elements | 413.3 | 191.5 | 2.16× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,050.0 | 4,650.0 | 2.16× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 441.6 | 204.0 | 2.16× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| frombuffer | 1,024 elements | 272.5 | 125.5 | 2.17× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,300.0 | 2,900.0 | 2.17× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,000.0 | 2,300.0 | 2.17× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,700.0 | 1,700.0 | 2.18× faster |
| Output reuse: cos | 8 × 3, float64 | 490.0 | 225.0 | 2.18× faster |
| integer floor divide | 3 elements, int64 | 450.3 | 206.5 | 2.18× faster |
| Array protocol: pickle | 3 int64 elements | 6,230.4 | 2,857.0 | 2.18× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 3,300.0 | 2.18× faster |
| Output reuse: sin | 8 × 3, float64 | 480.0 | 220.0 | 2.18× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,000.0 | 3,200.0 | 2.19× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,600.0 | 2.19× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,600.0 | 2.19× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,600.0 | 2.19× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,500.0 | 1,600.0 | 2.19× faster |
| integer pow | 3 elements, int64 | 424.7 | 194.1 | 2.19× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,600.0 | 8,950.0 | 2.19× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,600.0 | 2,100.0 | 2.19× faster |
| 3D vector subtraction | pre-existing rows | 507.4 | 231.6 | 2.19× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,700.0 | 2,600.0 | 2.19× faster |
| integer power | 3 elements, int64 | 425.7 | 194.0 | 2.19× faster |
| argmax | 1,024 elements | 1,264.5 | 575.0 | 2.20× faster |
| log | 3 elements | 430.0 | 195.5 | 2.20× faster |
| logical or | 3 elements | 448.5 | 203.9 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,500.0 | 2,500.0 | 2.20× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.0 | 3,000.0 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 1,500.0 | 2.20× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,475.0 | 670.0 | 2.20× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,400.0 | 2,900.0 | 2.21× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,590.0 | 720.0 | 2.21× faster |
| degrees | 3 elements | 388.2 | 175.7 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,750.0 | 2,600.0 | 2.21× faster |
| rad2deg | 3 elements | 391.3 | 176.9 | 2.21× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,900.0 | 11,700.0 | 2.21× faster |
| Output reuse: square | 512 × 3, float64 | 820.0 | 370.0 | 2.22× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 900.0 | 2.22× faster |
| frombuffer | 3 elements | 273.5 | 123.0 | 2.22× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,760.0 | 790.0 | 2.23× faster |
| integer subtract | 3 elements, int64 | 434.9 | 195.1 | 2.23× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,650.0 | 8,800.0 | 2.23× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,700.0 | 3,000.0 | 2.23× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,105.0 | 1,390.0 | 2.23× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,000.0 | 8,500.0 | 2.24× faster |
| isinf | 1,024 elements | 711.0 | 317.5 | 2.24× faster |
| arctan2 | 3 elements | 466.5 | 208.3 | 2.24× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,600.0 | 2,500.0 | 2.24× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,920.0 | 1,300.0 | 2.25× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,500.0 | 2,000.0 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,500.0 | 2,000.0 | 2.25× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,550.0 | 2.26× faster |
| bitwise xor | 3 elements | 423.7 | 187.6 | 2.26× faster |
| Output reuse: logical not | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 1,500.0 | 2.27× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 1,500.0 | 2.27× faster |
| empty like | 1,024 elements | 381.0 | 168.0 | 2.27× faster |
| Output reuse: sign | 8 × 3, float64 | 420.0 | 185.0 | 2.27× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,500.0 | 1,100.0 | 2.27× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,100.0 | 8,400.0 | 2.27× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 26,500.0 | 11,650.0 | 2.27× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,100.0 | 1,800.0 | 2.28× faster |
| where(condition): 1d | 8 elements | 410.0 | 180.0 | 2.28× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,000.0 | 11,400.0 | 2.28× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,800.0 | 2,100.0 | 2.29× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| bitwise and | 3 elements | 426.2 | 186.3 | 2.29× faster |
| integer greater | 1,024 elements, int64 | 786.5 | 343.7 | 2.29× faster |
| integer less equal | 1,024 elements, int64 | 795.6 | 347.1 | 2.29× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,500.0 | 8,500.0 | 2.29× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,400.0 | 11,500.0 | 2.30× faster |
| where(condition): 1d | 512 elements | 1,940.0 | 845.0 | 2.30× faster |
| integer greater equal | 1,024 elements, int64 | 799.4 | 348.1 | 2.30× faster |
| integer negative | 1,024 elements, int64 | 639.8 | 278.4 | 2.30× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,300.0 | 1,000.0 | 2.30× faster |
| where(condition): 2d | 8 × 2 | 690.0 | 300.0 | 2.30× faster |
| integer mod | 3 elements, int64 | 442.0 | 191.2 | 2.31× faster |
| floor divide | 1,024 elements | 15,037.5 | 6,504.1 | 2.31× faster |
| Array method: astype | 3 elements | 375.7 | 162.4 | 2.31× faster |
| integer pow | 1,024 elements, int64 | 2,197.3 | 949.7 | 2.31× faster |
| integer power | 1,024 elements, int64 | 2,188.7 | 945.5 | 2.31× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,400.0 | 1,900.0 | 2.32× faster |
| integer less | 1,024 elements, int64 | 797.3 | 344.1 | 2.32× faster |
| Arguments: transpose axes | 8 × 3, float64 | 510.0 | 220.0 | 2.32× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 510.0 | 220.0 | 2.32× faster |
| integer remainder | 3 elements, int64 | 443.3 | 191.2 | 2.32× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 1,550.0 | 2.32× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 25,900.0 | 11,150.0 | 2.32× faster |
| rint | 1,024 elements | 791.0 | 340.5 | 2.32× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,420.0 | 610.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 300.0 | 2.33× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 490.0 | 210.0 | 2.33× faster |
| copysign | 3 elements | 448.0 | 192.0 | 2.33× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,150.0 | 8,200.0 | 2.34× faster |
| integer equal | 3 elements, int64 | 434.9 | 186.2 | 2.34× faster |
| Output reuse: ptp | 512 × 3, float64 | 32,070.0 | 13,695.0 | 2.34× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 26,700.0 | 11,400.0 | 2.34× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,750.0 | 1,600.0 | 2.34× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 1,450.0 | 2.34× faster |
| Output reuse: isnan | 512 × 3, float64 | 680.0 | 290.0 | 2.34× faster |
| bitwise or | 3 elements | 436.2 | 185.8 | 2.35× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,700.0 | 2,000.0 | 2.35× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 12,000.0 | 5,100.0 | 2.35× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 850.0 | 2.35× faster |
| Output reuse: equal | 512 × 3, float64 | 965.0 | 410.0 | 2.35× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,650.0 | 700.0 | 2.36× faster |
| nanmax | 1,024 elements, finite/NaN | 3,407.0 | 1,442.0 | 2.36× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 24,900.0 | 10,500.0 | 2.37× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 26,850.0 | 11,300.0 | 2.38× faster |
| integer greater equal | 3 elements, int64 | 424.9 | 178.7 | 2.38× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,070.0 | 450.0 | 2.38× faster |
| dot | 1,024 elements | 950.8 | 399.0 | 2.38× faster |
| cumprod | 1,024 elements | 5,168.3 | 2,168.5 | 2.38× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,800.0 | 2.39× faster |
| floor | 3 elements | 402.5 | 167.9 | 2.40× faster |
| integer greater | 3 elements, int64 | 423.0 | 176.4 | 2.40× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 2,000.0 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 500.0 | 2.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,400.0 | 1,000.0 | 2.40× faster |
| integer not equal | 3 elements, int64 | 420.7 | 175.2 | 2.40× faster |
| hypot | 3 elements | 431.3 | 179.6 | 2.40× faster |
| Output reuse: add | 512 × 3, float64 | 1,130.0 | 470.0 | 2.40× faster |
| ceil | 3 elements | 394.3 | 163.9 | 2.41× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,850.0 | 1,600.0 | 2.41× faster |
| nanmin | 1,024 elements, finite/NaN | 3,465.0 | 1,438.0 | 2.41× faster |
| sqrt out | 8 elements | 410.0 | 170.0 | 2.41× faster |
| Arguments: astype dtype | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| Output reuse: rint | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| integer less equal | 3 elements, int64 | 421.7 | 174.8 | 2.41× faster |
| integer operator.add | 3 elements, int64 | 463.0 | 191.9 | 2.41× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,110.0 | 460.0 | 2.41× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,790.0 | 740.0 | 2.42× faster |
| 3D vector component-wise division | pre-existing rows | 475.8 | 196.5 | 2.42× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| copy | 3 elements | 549.0 | 226.0 | 2.43× faster |
| integer less | 3 elements, int64 | 423.7 | 174.4 | 2.43× faster |
| equal | 3 elements | 445.8 | 183.1 | 2.43× faster |
| 2D vector component-wise division | pre-existing rows | 461.2 | 189.4 | 2.44× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| not equal | 3 elements | 443.3 | 181.5 | 2.44× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,100.0 | 450.0 | 2.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 900.0 | 2.44× faster |
| Output reuse: greater equal | 512 × 3, float64 | 1,010.0 | 410.0 | 2.46× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,700.0 | 2.47× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,700.0 | 2.47× faster |
| Output reuse: positive | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| Output reuse: floor | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| Output reuse: ceil | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| Output reuse: amin | 512 × 3, float64 | 16,380.0 | 6,630.0 | 2.47× faster |
| column stack | 1,024 elements | 3,594.0 | 1,453.5 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,700.0 | 1,900.0 | 2.47× faster |
| squeeze | 1 × 16 × 64 | 381.5 | 154.0 | 2.48× faster |
| Output reuse: greater | 512 × 3, float64 | 1,020.0 | 410.0 | 2.49× faster |
| less equal | 3 elements | 443.3 | 178.1 | 2.49× faster |
| integer divmod | 3 elements, int64 | 1,086.1 | 436.0 | 2.49× faster |
| integer operator.power | 1,024 elements, int64 | 2,326.4 | 932.1 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 2,000.0 | 2.50× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,250.0 | 500.0 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 750.0 | 300.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 750.0 | 300.0 | 2.50× faster |
| in-place power | 3 elements | 500.0 | 200.0 | 2.50× faster |
| Output reuse: abs | 8 × 3, float64 | 425.0 | 170.0 | 2.50× faster |
| logical or | 1,024 elements | 1,589.7 | 634.7 | 2.50× faster |
| Output reuse: sign | 512 × 3, float64 | 1,480.0 | 590.0 | 2.51× faster |
| Output reuse: amax | 512 × 3, float64 | 16,445.0 | 6,555.0 | 2.51× faster |
| operator.divmod | 3 elements | 1,180.6 | 468.8 | 2.52× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 630.0 | 250.0 | 2.52× faster |
| integer operator.multiply | 3 elements, int64 | 476.3 | 189.0 | 2.52× faster |
| isnan | 3 elements | 384.0 | 152.0 | 2.53× faster |
| operator.right shift | 3 elements | 475.0 | 188.0 | 2.53× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 1,700.0 | 2.53× faster |
| Output reuse: negative | 8 × 3, float64 | 430.0 | 170.0 | 2.53× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,165.0 | 460.0 | 2.53× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 11,400.0 | 4,500.0 | 2.53× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,500.0 | 2.53× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 25,850.0 | 10,200.0 | 2.53× faster |
| reshape | 1,024 elements | 756.5 | 298.5 | 2.53× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,300.0 | 2.54× faster |
| greater equal | 3 elements | 458.9 | 180.7 | 2.54× faster |
| operator.left shift | 3 elements | 475.6 | 187.2 | 2.54× faster |
| signbit | 3 elements | 410.5 | 161.5 | 2.54× faster |
| Array method: copy | 1,024 elements | 500.1 | 196.6 | 2.54× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 550.0 | 2.55× faster |
| integer operator.greater | 1,024 elements, int64 | 827.9 | 325.0 | 2.55× faster |
| isfinite | 3 elements | 418.0 | 164.0 | 2.55× faster |
| logical and | 3 elements | 451.7 | 176.8 | 2.55× faster |
| greater | 3 elements | 457.9 | 179.2 | 2.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,300.0 | 900.0 | 2.56× faster |
| isinf | 3 elements | 392.0 | 153.0 | 2.56× faster |
| where(condition): 2d | 512 × 2 | 6,415.0 | 2,500.0 | 2.57× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,900.0 | 9,700.0 | 2.57× faster |
| arccos | 3 elements | 396.8 | 154.5 | 2.57× faster |
| tan | 3 elements | 396.3 | 154.3 | 2.57× faster |
| cos | 3 elements | 383.3 | 149.2 | 2.57× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,700.0 | 1,440.0 | 2.57× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,500.0 | 1,750.0 | 2.57× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,800.0 | 700.0 | 2.57× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,800.0 | 700.0 | 2.57× faster |
| Arguments: bincount weights | 8 elements | 720.0 | 280.0 | 2.57× faster |
| minimum | 3 elements | 442.3 | 171.7 | 2.58× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,700.0 | 2,600.0 | 2.58× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,350.0 | 1,300.0 | 2.58× faster |
| operator.floordiv | 3 elements | 495.9 | 192.2 | 2.58× faster |
| round.decimals | 3 elements | 2,731.5 | 1,058.5 | 2.58× faster |
| less | 3 elements | 460.7 | 178.4 | 2.58× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,550.0 | 600.0 | 2.58× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,900.0 | 7,700.0 | 2.58× faster |
| maximum | 3 elements | 444.8 | 172.1 | 2.58× faster |
| integer not equal | 1,024 elements, int64 | 779.7 | 300.9 | 2.59× faster |
| Output reuse: less equal | 512 × 3, float64 | 960.0 | 370.0 | 2.59× faster |
| Array method: flatten | 1,024 elements | 540.0 | 208.1 | 2.59× faster |
| sin | 3 elements | 393.9 | 151.7 | 2.60× faster |
| concatenate | 3 elements | 775.5 | 298.5 | 2.60× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,200.0 | 2,000.0 | 2.60× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,300.0 | 500.0 | 2.60× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,300.0 | 500.0 | 2.60× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,700.0 | 7,950.0 | 2.60× faster |
| operator.matmul | 1,024 elements | 1,041.0 | 399.5 | 2.61× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 1,800.0 | 2.61× faster |
| integer operator.less | 1,024 elements, int64 | 916.2 | 350.1 | 2.62× faster |
| shape | 3 elements | 250.0 | 95.5 | 2.62× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,700.0 | 7,900.0 | 2.62× faster |
| logical not | 1,024 elements | 1,231.4 | 469.9 | 2.62× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,050.0 | 400.0 | 2.62× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,200.0 | 1,600.0 | 2.62× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,600.0 | 2.62× faster |
| Arguments: tobytes order | 8 × 3, float64 | 420.0 | 160.0 | 2.62× faster |
| Output reuse: sqrt | 8 × 3, float64 | 420.0 | 160.0 | 2.62× faster |
| Output reuse: isnan | 8 × 3, float64 | 420.0 | 160.0 | 2.62× faster |
| Output reuse: signbit | 8 × 3, float64 | 420.0 | 160.0 | 2.62× faster |
| shape | 1,024 elements | 249.5 | 95.0 | 2.63× faster |
| fmax | 3 elements | 469.0 | 178.0 | 2.63× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,600.0 | 2,500.0 | 2.64× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,300.0 | 1,250.0 | 2.64× faster |
| invert | 3 elements | 392.4 | 148.4 | 2.64× faster |
| integer operator.negative | 1,024 elements, int64 | 724.5 | 273.9 | 2.65× faster |
| fmin | 3 elements | 481.5 | 182.0 | 2.65× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,500.0 | 1,700.0 | 2.65× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,700.0 | 2.65× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,700.0 | 2.65× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,700.0 | 2.65× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,700.0 | 2.65× faster |
| Output reuse: not equal | 512 × 3, float64 | 980.0 | 370.0 | 2.65× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,300.0 | 2,000.0 | 2.65× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,060.0 | 400.0 | 2.65× faster |
| bincount | 3 elements | 565.0 | 212.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 1,800.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| Output reuse: concatenate | 8 × 3, float64 | 1,040.0 | 390.0 | 2.67× faster |
| integer equal | 1,024 elements, int64 | 788.3 | 295.5 | 2.67× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,300.0 | 860.0 | 2.67× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,350.0 | 2,000.0 | 2.68× faster |
| unravel index | 3 elements | 907.0 | 339.0 | 2.68× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,550.0 | 1,700.0 | 2.68× faster |
| integer operator.greater equal | 1,024 elements, int64 | 896.3 | 334.5 | 2.68× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,700.0 | 2,500.0 | 2.68× faster |
| bitwise invert | 3 elements | 384.6 | 143.4 | 2.68× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,750.0 | 9,600.0 | 2.68× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,100.0 | 1,900.0 | 2.68× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,100.0 | 1,900.0 | 2.68× faster |
| logical xor | 1,024 elements | 2,156.2 | 802.5 | 2.69× faster |
| sign | 3 elements | 399.6 | 148.7 | 2.69× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,600.0 | 2.69× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,600.0 | 2.69× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,600.0 | 2.69× faster |
| Output reuse: isinf | 8 × 3, float64 | 430.0 | 160.0 | 2.69× faster |
| Output reuse: isfinite | 8 × 3, float64 | 430.0 | 160.0 | 2.69× faster |
| Output reuse: invert | 8 × 3, int64 | 430.0 | 160.0 | 2.69× faster |
| integer operator.subtract | 3 elements, int64 | 481.6 | 179.1 | 2.69× faster |
| integer operator.remainder | 3 elements, int64 | 484.3 | 180.0 | 2.69× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,300.0 | 2.69× faster |
| Arguments: searchsorted right | 512 elements | 1,200.0 | 445.0 | 2.70× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 2,000.0 | 2.70× faster |
| atleast 1d | 3 elements | 302.5 | 112.0 | 2.70× faster |
| atleast 1d | 1,024 elements | 302.5 | 112.0 | 2.70× faster |
| integer positive | 3 elements, int64 | 388.1 | 143.5 | 2.70× faster |
| integer operator.less equal | 1,024 elements, int64 | 885.0 | 327.1 | 2.71× faster |
| integer maximum | 3 elements, int64 | 427.0 | 157.8 | 2.71× faster |
| bitwise not | 3 elements | 382.4 | 141.2 | 2.71× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 12,200.0 | 4,500.0 | 2.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 700.0 | 2.71× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 700.0 | 2.71× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,200.0 | 6,700.0 | 2.72× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,400.0 | 9,700.0 | 2.72× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,700.0 | 6,500.0 | 2.72× faster |
| transpose | 1 × 3 | 447.0 | 164.0 | 2.73× faster |
| operator.xor | 3 elements | 475.6 | 174.3 | 2.73× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,550.0 | 1,300.0 | 2.73× faster |
| inner | 1,024 elements | 1,127.0 | 412.5 | 2.73× faster |
| positive | 3 elements | 396.7 | 145.0 | 2.74× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,200.0 | 1,900.0 | 2.74× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 27,100.0 | 9,900.0 | 2.74× faster |
| integer minimum | 3 elements, int64 | 430.6 | 157.3 | 2.74× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,150.0 | 420.0 | 2.74× faster |
| squared length | 1,024 elements | 988.6 | 361.0 | 2.74× faster |
| nonzero | 3 elements | 606.0 | 221.0 | 2.74× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,600.0 | 9,700.0 | 2.74× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,600.0 | 9,700.0 | 2.74× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,900.0 | 7,600.0 | 2.75× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,500.0 | 2,000.0 | 2.75× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,500.0 | 2,000.0 | 2.75× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,500.0 | 2,000.0 | 2.75× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,500.0 | 2,000.0 | 2.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,650.0 | 600.0 | 2.75× faster |
| Output reuse: fabs | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| Arguments: interp period | 512 elements | 21,475.0 | 7,800.0 | 2.75× faster |
| count nonzero | 3 elements | 311.5 | 113.0 | 2.76× faster |
| transpose | 16 × 64 | 450.0 | 163.0 | 2.76× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,800.0 | 2,100.0 | 2.76× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,250.0 | 1,900.0 | 2.76× faster |
| interp.unordered | 1,024 elements | 42,742.0 | 15,442.0 | 2.77× faster |
| integer negative | 3 elements, int64 | 395.3 | 142.8 | 2.77× faster |
| reshape | 3 elements | 785.0 | 283.5 | 2.77× faster |
| result type | 1,024 elements | 221.8 | 80.0 | 2.77× faster |
| diagonal | 32 × 32 | 713.5 | 257.0 | 2.78× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,500.0 | 900.0 | 2.78× faster |
| Output reuse: less | 512 × 3, float64 | 1,000.0 | 360.0 | 2.78× faster |
| isnan | 1,024 elements | 636.5 | 229.0 | 2.78× faster |
| result type | 3 elements | 221.8 | 79.7 | 2.78× faster |
| diagonal | 1 × 3 | 718.5 | 258.0 | 2.78× faster |
| linalg.norm | 1,024 elements | 2,623.2 | 941.5 | 2.79× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,900.0 | 2.79× faster |
| add | 1,024 elements | 804.0 | 288.0 | 2.79× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,500.0 | 2.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 27,150.0 | 9,650.0 | 2.81× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 463.0 | 164.0 | 2.82× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,200.0 | 6,800.0 | 2.82× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,800.0 | 1,700.0 | 2.82× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,800.0 | 2,050.0 | 2.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| integer absolute | 3 elements, int64 | 393.0 | 138.3 | 2.84× faster |
| integer operator.bitwise and | 3 elements, int64 | 481.7 | 169.4 | 2.84× faster |
| integer abs | 3 elements, int64 | 393.7 | 138.2 | 2.85× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,830.0 | 1,690.0 | 2.86× faster |
| integer operator.power | 3 elements, int64 | 487.3 | 170.0 | 2.87× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,600.0 | 2.88× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,300.0 | 800.0 | 2.88× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,600.0 | 1,250.0 | 2.88× faster |
| bitwise not | 1,024 elements | 1,026.5 | 356.3 | 2.88× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,900.0 | 1,700.0 | 2.88× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,750.0 | 6,500.0 | 2.88× faster |
| true divide | 3 elements | 418.6 | 145.1 | 2.88× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 450.0 | 2.89× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 450.0 | 2.89× faster |
| bitwise invert | 1,024 elements | 1,030.2 | 356.6 | 2.89× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,745.0 | 950.0 | 2.89× faster |
| integer operator.less | 3 elements, int64 | 483.3 | 167.1 | 2.89× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,090.0 | 375.0 | 2.91× faster |
| invert | 1,024 elements | 1,058.5 | 363.7 | 2.91× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 990.0 | 340.0 | 2.91× faster |
| concatenate | 1,024 elements | 1,497.0 | 514.0 | 2.91× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,750.0 | 2.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,750.0 | 600.0 | 2.92× faster |
| integer operator.greater equal | 3 elements, int64 | 472.4 | 161.9 | 2.92× faster |
| integer operator.not equal | 3 elements, int64 | 469.3 | 160.8 | 2.92× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,100.0 | 1,400.0 | 2.93× faster |
| divide | 3 elements | 420.0 | 143.3 | 2.93× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 1,600.0 | 2.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,000.0 | 1,700.0 | 2.94× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,700.0 | 2.94× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 1,800.0 | 2.94× faster |
| sqrt | 3 elements | 391.2 | 132.7 | 2.95× faster |
| integer operator.less equal | 3 elements, int64 | 467.4 | 158.5 | 2.95× faster |
| Output reuse: invert | 512 × 3, int64 | 1,240.0 | 420.0 | 2.95× faster |
| linspace: dtype=float64 | 512 samples | 6,815.0 | 2,300.0 | 2.96× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,150.0 | 1,400.0 | 2.96× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,150.0 | 1,400.0 | 2.96× faster |
| integer operator.not equal | 1,024 elements, int64 | 840.8 | 283.4 | 2.97× faster |
| where | 1,024 elements | 2,229.0 | 751.1 | 2.97× faster |
| integer operator.greater | 3 elements, int64 | 470.4 | 158.5 | 2.97× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,750.0 | 1,600.0 | 2.97× faster |
| integer operator.equal | 3 elements, int64 | 469.1 | 157.9 | 2.97× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,750.0 | 2.97× faster |
| square | 1,024 elements | 777.5 | 261.0 | 2.98× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,730.0 | 2,250.0 | 2.99× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 400.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 400.0 | 3.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,500.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,500.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,200.0 | 400.0 | 3.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,100.0 | 700.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 200.0 | 3.00× faster |
| in-place floor divide | 3 elements | 1,200.0 | 400.0 | 3.00× faster |
| in-place power | 1,024 elements | 1,200.0 | 400.0 | 3.00× faster |
| argmin | 1,024 elements | 1,306.5 | 435.5 | 3.00× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,401.5 | 466.3 | 3.01× faster |
| random.rand | 1,024 elements | 7,262.5 | 2,416.0 | 3.01× faster |
| atleast 2d | 1,024 elements | 611.5 | 202.5 | 3.02× faster |
| integer divide | 1,024 elements, int64 | 5,215.6 | 1,725.9 | 3.02× faster |
| integer subtract | 1,024 elements, int64 | 1,164.1 | 383.5 | 3.04× faster |
| atleast 2d | 3 elements | 615.0 | 202.5 | 3.04× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 730.0 | 240.0 | 3.04× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,400.0 | 2,100.0 | 3.05× faster |
| absolute | 3 elements | 404.5 | 132.7 | 3.05× faster |
| integer operator.equal | 1,024 elements, int64 | 855.9 | 280.7 | 3.05× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,370.0 | 1,430.0 | 3.06× faster |
| variable-count repeat | 512 elements, float64, reversed | 16,200.0 | 5,300.0 | 3.06× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,600.0 | 1,500.0 | 3.07× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 1,500.0 | 3.07× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,400.0 | 3.07× faster |
| negative | 3 elements | 413.0 | 134.4 | 3.07× faster |
| 2D vector absolute value | pre-existing rows | 406.9 | 132.3 | 3.08× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,300.0 | 3.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,850.0 | 1,900.0 | 3.08× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,700.0 | 1,850.0 | 3.08× faster |
| abs | 3 elements | 410.2 | 133.1 | 3.08× faster |
| frombuffer.offset | 3 elements | 559.5 | 181.5 | 3.08× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,700.0 | 1,200.0 | 3.08× faster |
| variable-count repeat | 512 elements, int64, reversed | 16,350.0 | 5,300.0 | 3.08× faster |
| squeeze | 1 × 3 | 379.5 | 123.0 | 3.09× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,400.0 | 1,750.0 | 3.09× faster |
| integer operator.invert | 1,024 elements, int64 | 1,077.3 | 348.8 | 3.09× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 550.0 | 3.09× faster |
| squared distance | 1,024 elements | 2,125.1 | 687.4 | 3.09× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,500.0 | 2,100.0 | 3.10× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,500.0 | 5,000.0 | 3.10× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,550.0 | 500.0 | 3.10× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,550.0 | 500.0 | 3.10× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,550.0 | 500.0 | 3.10× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,550.0 | 500.0 | 3.10× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,550.0 | 500.0 | 3.10× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,550.0 | 500.0 | 3.10× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,650.0 | 4,400.0 | 3.10× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,360.0 | 760.0 | 3.11× faster |
| logical not | 3 elements | 397.8 | 127.9 | 3.11× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 1,800.0 | 3.11× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 450.0 | 3.11× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,600.0 | 1,800.0 | 3.11× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,300.0 | 1,700.0 | 3.12× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 1,700.0 | 3.12× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,300.0 | 1,700.0 | 3.12× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,300.0 | 1,700.0 | 3.12× faster |
| fmin.different | 3 elements | 432.0 | 138.5 | 3.12× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,250.0 | 400.0 | 3.12× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,250.0 | 400.0 | 3.12× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,700.0 | 1,500.0 | 3.13× faster |
| Output reuse: divide | 8 × 3, float64 | 690.0 | 220.0 | 3.14× faster |
| bitwise or | 1,024 elements | 1,062.5 | 338.5 | 3.14× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,250.0 | 3,900.0 | 3.14× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,400.0 | 3.14× faster |
| 3D vector absolute value | pre-existing rows | 417.3 | 132.7 | 3.14× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,100.0 | 1,300.0 | 3.15× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,010.0 | 320.0 | 3.16× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,525.0 | 800.0 | 3.16× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,400.0 | 760.0 | 3.16× faster |
| indices | 32 × 32 | 4,228.0 | 1,338.5 | 3.16× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,700.0 | 1,800.0 | 3.17× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,800.0 | 1,200.0 | 3.17× faster |
| copy | 1,024 elements | 918.0 | 289.5 | 3.17× faster |
| Output reuse: fmax | 8 × 3, float64 | 730.0 | 230.0 | 3.17× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,400.0 | 1,700.0 | 3.18× faster |
| sort | 3 elements, non-monotonic | 940.5 | 296.0 | 3.18× faster |
| frombuffer.offset | 1,024 elements | 571.0 | 179.5 | 3.18× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 1,600.0 | 3.19× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,100.0 | 1,600.0 | 3.19× faster |
| integer operator.positive | 3 elements, int64 | 420.7 | 131.9 | 3.19× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,700.0 | 2,100.0 | 3.19× faster |
| bitwise xor | 1,024 elements | 1,094.3 | 342.9 | 3.19× faster |
| integer operator.invert | 3 elements, int64 | 417.8 | 130.8 | 3.19× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,100.0 | 4,100.0 | 3.20× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,975.0 | 930.0 | 3.20× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,110.0 | 970.0 | 3.21× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,150.0 | 4,100.0 | 3.21× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,110.0 | 2,840.0 | 3.21× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,660.0 | 1,140.0 | 3.21× faster |
| integer operator.negative | 3 elements, int64 | 426.5 | 132.8 | 3.21× faster |
| array equiv | 3 elements | 1,883.5 | 586.0 | 3.21× faster |
| flip | 3 elements | 519.5 | 161.5 | 3.22× faster |
| Output reuse: fmin | 8 × 3, float64 | 740.0 | 230.0 | 3.22× faster |
| operator.divmod | 1,024 elements | 9,325.9 | 2,894.1 | 3.22× faster |
| unique: return counts | 512 elements | 14,335.0 | 4,445.0 | 3.22× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,000.0 | 310.0 | 3.23× faster |
| Output reuse: add | 8 × 3, float64 | 710.0 | 220.0 | 3.23× faster |
| Output reuse: subtract | 8 × 3, float64 | 710.0 | 220.0 | 3.23× faster |
| flip | 1,024 elements | 523.0 | 162.0 | 3.23× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,950.0 | 3,700.0 | 3.23× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,600.0 | 3,900.0 | 3.23× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,500.0 | 1,700.0 | 3.24× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 1,700.0 | 3.24× faster |
| Arguments: index range | 512 × 3, float64 | 29,775.0 | 9,200.0 | 3.24× faster |
| linspace: retstep=True | 512 samples | 6,285.0 | 1,940.0 | 3.24× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,950.0 | 4,300.0 | 3.24× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,250.0 | 4,700.0 | 3.24× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,110.0 | 650.0 | 3.25× faster |
| Array method: max | 3 elements | 699.2 | 215.3 | 3.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,300.0 | 400.0 | 3.25× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,550.0 | 1,400.0 | 3.25× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 1,600.0 | 3.25× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 1,600.0 | 3.25× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,300.0 | 400.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,300.0 | 400.0 | 3.25× faster |
| in-place right shift | 1,024 elements | 1,950.0 | 600.0 | 3.25× faster |
| linspace: dtype=int64 | 512 samples | 8,370.0 | 2,570.0 | 3.26× faster |
| integer divmod | 1,024 elements, int64 | 9,776.0 | 2,999.3 | 3.26× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 750.0 | 230.0 | 3.26× faster |
| around.decimals | 1,024 elements | 4,250.0 | 1,303.0 | 3.26× faster |
| 2D vector unary plus | pre-existing rows | 423.8 | 129.9 | 3.26× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,200.0 | 1,900.0 | 3.26× faster |
| 3D vector unary plus | pre-existing rows | 422.6 | 129.4 | 3.27× faster |
| take | 1,024 elements | 4,567.5 | 1,398.5 | 3.27× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,900.0 | 1,500.0 | 3.27× faster |
| linspace: dtype=bool | 512 samples | 7,885.0 | 2,410.0 | 3.27× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,600.0 | 1,100.0 | 3.27× faster |
| integer operator.bitwise or | 3 elements, int64 | 505.7 | 154.3 | 3.28× faster |
| divmod | 1,024 elements | 14,579.0 | 4,446.0 | 3.28× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,250.0 | 1,600.0 | 3.28× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,510.0 | 460.0 | 3.28× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,600.0 | 1,400.0 | 3.29× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,600.0 | 1,400.0 | 3.29× faster |
| Array method: all | 1,024 elements | 2,586.5 | 786.7 | 3.29× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,600.0 | 1,700.0 | 3.29× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,200.0 | 3,700.0 | 3.30× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,600.0 | 2,000.0 | 3.30× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,650.0 | 500.0 | 3.30× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,800.0 | 1,150.0 | 3.30× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,800.0 | 1,150.0 | 3.30× faster |
| Array method: prod | 1,024 elements | 1,889.5 | 570.0 | 3.31× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,300.0 | 1,900.0 | 3.32× faster |
| Output reuse: sum | 512 × 3, float64 | 7,745.0 | 2,335.0 | 3.32× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,000.0 | 1,500.0 | 3.33× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 300.0 | 3.33× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,000.0 | 300.0 | 3.33× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,000.0 | 300.0 | 3.33× faster |
| bool | scalar 1,024 | 288.5 | 86.5 | 3.34× faster |
| array equal | 1,024 elements | 2,170.0 | 650.5 | 3.34× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,700.0 | 4,400.0 | 3.34× faster |
| integer operator.absolute | 3 elements, int64 | 422.7 | 126.5 | 3.34× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,620.0 | 1,080.0 | 3.35× faster |
| ix  | 3 elements | 2,307.8 | 688.0 | 3.35× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,510.0 | 450.0 | 3.36× faster |
| bitwise and | 1,024 elements | 1,132.2 | 337.3 | 3.36× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 1,400.0 | 3.36× faster |
| bool | scalar 3 | 291.0 | 86.5 | 3.36× faster |
| round.decimals | 1,024 elements | 4,212.0 | 1,251.0 | 3.37× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,400.0 | 1,900.0 | 3.37× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,400.0 | 1,900.0 | 3.37× faster |
| Array protocol: reversed | 1,024 int64 elements | 31,611.0 | 9,370.2 | 3.37× faster |
| array equiv | 1,024 elements | 2,658.5 | 787.5 | 3.38× faster |
| integer multiply | 1,024 elements, int64 | 1,107.1 | 327.6 | 3.38× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,200.0 | 4,200.0 | 3.38× faster |
| Output reuse: multiply | 8 × 3, float64 | 710.0 | 210.0 | 3.38× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,245.1 | 367.5 | 3.39× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,560.0 | 460.0 | 3.39× faster |
| Arguments: fromiter count | 512 Python integers | 9,215.0 | 2,715.0 | 3.39× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,800.0 | 2,000.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,700.0 | 500.0 | 3.40× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 500.0 | 3.40× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,260.0 | 370.0 | 3.41× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,050.0 | 600.0 | 3.42× faster |
| arange | 3 elements | 478.2 | 139.9 | 3.42× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,400.0 | 4,200.0 | 3.43× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,800.0 | 1,400.0 | 3.43× faster |
| eye | 32 × 32 | 1,654.0 | 482.0 | 3.43× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,540.0 | 740.0 | 3.43× faster |
| Output reuse: clip | 8 × 3, float64 | 2,140.0 | 620.0 | 3.45× faster |
| Array method: prod | 3 elements | 783.0 | 226.0 | 3.46× faster |
| moveaxis | 1 × 3 | 2,594.5 | 748.0 | 3.47× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,355.0 | 390.0 | 3.47× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,600.0 | 460.0 | 3.48× faster |
| count nonzero | 1,024 elements | 1,056.0 | 303.5 | 3.48× faster |
| isclose | 1,024 elements | 20,208.0 | 5,797.0 | 3.49× faster |
| integer add | 1,024 elements, int64 | 1,104.1 | 316.7 | 3.49× faster |
| column stack | 3 elements | 2,308.5 | 662.0 | 3.49× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,000.0 | 2,000.0 | 3.50× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,000.0 | 4,000.0 | 3.50× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,750.0 | 500.0 | 3.50× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,750.0 | 500.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,100.0 | 600.0 | 3.50× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,500.0 | 1,000.0 | 3.50× faster |
| integer floor divide | 1,024 elements, int64 | 8,165.9 | 2,332.8 | 3.50× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,030.0 | 1,150.0 | 3.50× faster |
| Array method: min | 3 elements | 716.3 | 204.3 | 3.51× faster |
| random.uniform | 1,024 elements | 9,376.0 | 2,670.0 | 3.51× faster |
| linspace: endpoint=False | 512 samples | 5,340.0 | 1,520.0 | 3.51× faster |
| vecdot | 1,024 elements | 1,012.5 | 287.5 | 3.52× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,280.0 | 930.0 | 3.53× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 372.5 | 105.5 | 3.53× faster |
| bincount | 1,024 elements | 1,667.0 | 472.0 | 3.53× faster |
| divmod | 3 elements | 1,157.4 | 327.7 | 3.53× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,050.0 | 580.0 | 3.53× faster |
| moveaxis | 16 × 64 | 2,598.5 | 734.0 | 3.54× faster |
| operator.xor | 1,024 elements | 1,154.5 | 326.1 | 3.54× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| Output reuse: copysign | 8 × 3, float64 | 745.0 | 210.0 | 3.55× faster |
| identity | 2 × 2 | 1,618.5 | 456.0 | 3.55× faster |
| Array protocol: iter | 1,024 int64 elements | 31,736.0 | 8,940.0 | 3.55× faster |
| Output reuse: maximum | 8 × 3, float64 | 710.0 | 200.0 | 3.55× faster |
| 2D vector addition | indexed row, tuple as right operand | 990.8 | 278.8 | 3.55× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,400.0 | 1,800.0 | 3.56× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,350.0 | 1,500.0 | 3.57× faster |
| operator.floordiv | 1,024 elements | 8,275.0 | 2,320.0 | 3.57× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,820.0 | 510.0 | 3.57× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,750.0 | 490.0 | 3.57× faster |
| Output reuse: positive | 512 × 3, float64 | 1,000.0 | 280.0 | 3.57× faster |
| diag | 3 elements | 1,304.5 | 364.5 | 3.58× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,540.0 | 430.0 | 3.58× faster |
| fromiter | 1,024 elements | 18,099.5 | 5,046.5 | 3.59× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,117.3 | 311.5 | 3.59× faster |
| Array method: sum | 1,024 elements | 996.1 | 277.5 | 3.59× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,950.0 | 3,600.0 | 3.60× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,400.0 | 1,500.0 | 3.60× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 1,500.0 | 3.60× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,600.0 | 3,500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,800.0 | 3,550.0 | 3.61× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,900.0 | 3,300.0 | 3.61× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,000.0 | 3,600.0 | 3.61× faster |
| array equal | 3 elements | 1,597.5 | 441.5 | 3.62× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,500.0 | 4,000.0 | 3.62× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,450.0 | 400.0 | 3.62× faster |
| diag | 32 elements | 1,724.5 | 474.5 | 3.63× faster |
| flatnonzero | 3 elements | 1,121.5 | 308.0 | 3.64× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 1,400.0 | 3.64× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 991.4 | 272.1 | 3.64× faster |
| random.rand | 3 elements | 680.5 | 186.5 | 3.65× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,600.0 | 4,000.0 | 3.65× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,600.0 | 4,000.0 | 3.65× faster |
| ptp | 1,024 elements | 3,023.5 | 828.0 | 3.65× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,150.0 | 3,600.0 | 3.65× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,183.5 | 323.5 | 3.66× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,500.0 | 1,500.0 | 3.67× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,400.0 | 1,200.0 | 3.67× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 1,001.2 | 272.7 | 3.67× faster |
| 3D vector negation | pre-existing rows | 434.3 | 118.2 | 3.67× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,029.0 | 279.9 | 3.68× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,250.0 | 1,700.0 | 3.68× faster |
| fliplr | 1,024 elements | 461.5 | 125.5 | 3.68× faster |
| fliplr | 3 elements | 464.0 | 126.0 | 3.68× faster |
| sign | 1,024 elements | 1,571.7 | 426.7 | 3.68× faster |
| vstack | 1,024 elements | 3,569.0 | 967.0 | 3.69× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,450.0 | 3,900.0 | 3.71× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 990.1 | 266.6 | 3.71× faster |
| 2D vector negation | pre-existing rows | 437.4 | 117.6 | 3.72× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,830.0 | 490.0 | 3.73× faster |
| trace | 32 × 32 | 1,244.0 | 333.0 | 3.74× faster |
| Arguments: index range | 8 × 3, float64 | 2,470.0 | 660.0 | 3.74× faster |
| cumsum | 1,024 elements | 3,849.5 | 1,028.5 | 3.74× faster |
| 2D vector addition | indexed row, tuple as left operand | 993.6 | 265.2 | 3.75× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,020.7 | 272.3 | 3.75× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 400.0 | 3.75× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 400.0 | 3.75× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| Output reuse: minimum | 8 × 3, float64 | 750.0 | 200.0 | 3.75× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,510.0 | 935.0 | 3.75× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 1,014.9 | 270.0 | 3.76× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 790.0 | 210.0 | 3.76× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 1,006.1 | 266.9 | 3.77× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,600.0 | 1,750.0 | 3.77× faster |
| isneginf | 1,024 elements | 2,317.0 | 612.5 | 3.78× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 1,400.0 | 3.79× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,043.2 | 275.5 | 3.79× faster |
| vstack | 3 elements | 2,572.0 | 679.0 | 3.79× faster |
| Output reuse: isposinf | 512 × 3, float64 | 3,145.0 | 830.0 | 3.79× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,400.0 | 1,950.0 | 3.79× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,700.0 | 1,500.0 | 3.80× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,450.0 | 380.0 | 3.82× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,300.0 | 1,650.0 | 3.82× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,260.0 | 330.0 | 3.82× faster |
| unique: return index | 512 elements | 16,585.0 | 4,335.0 | 3.83× faster |
| amin | 1,024 elements | 1,616.2 | 422.0 | 3.83× faster |
| Array method: any | 3 elements | 1,445.0 | 376.5 | 3.84× faster |
| Output reuse: equal | 8 × 3, float64 | 730.0 | 190.0 | 3.84× faster |
| clip | 1,024 elements | 2,896.8 | 753.1 | 3.85× faster |
| copysign | 1,024 elements | 2,843.5 | 739.0 | 3.85× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,035.0 | 268.6 | 3.85× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,400.0 | 1,400.0 | 3.86× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,700.0 | 700.0 | 3.86× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,700.0 | 700.0 | 3.86× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,042.6 | 270.1 | 3.86× faster |
| eye | 2 × 2 | 1,418.5 | 367.0 | 3.87× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 1,005.0 | 259.8 | 3.87× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| ix  | 1,024 elements | 2,429.5 | 626.8 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,600.0 | 1,700.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.0 | 1,700.0 | 3.88× faster |
| allclose | 1,024 elements | 22,248.0 | 5,730.5 | 3.88× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,000.0 | 1,800.0 | 3.89× faster |
| Output reuse: not equal | 8 × 3, float64 | 740.0 | 190.0 | 3.89× faster |
| Output reuse: less | 8 × 3, float64 | 740.0 | 190.0 | 3.89× faster |
| Output reuse: less equal | 8 × 3, float64 | 740.0 | 190.0 | 3.89× faster |
| int64 | scalar 3 | 333.0 | 85.5 | 3.89× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,054.7 | 270.2 | 3.90× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,640.0 | 675.0 | 3.91× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,022.8 | 261.4 | 3.91× faster |
| distance | 1,024 elements | 3,467.2 | 884.4 | 3.92× faster |
| Arguments: searchsorted right | 8 elements | 1,140.0 | 290.0 | 3.93× faster |
| determinant | 32 × 32 | 11,016.5 | 2,798.3 | 3.94× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,700.0 | 1,700.0 | 3.94× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,300.0 | 1,850.0 | 3.95× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,052.4 | 266.6 | 3.95× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,227.5 | 310.8 | 3.95× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,150.0 | 5,100.0 | 3.95× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,660.0 | 420.0 | 3.95× faster |
| arange | 1,024 elements | 826.3 | 209.0 | 3.95× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,890.0 | 730.0 | 3.96× faster |
| intp | scalar 1,024 | 342.5 | 86.5 | 3.96× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,050.0 | 3,800.0 | 3.96× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,700.0 | 3,200.0 | 3.97× faster |
| int64 | scalar 1,024 | 333.5 | 84.0 | 3.97× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,940.0 | 740.0 | 3.97× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,500.0 | 3,900.0 | 3.97× faster |
| linalg.det | 32 × 32 | 11,326.0 | 2,842.5 | 3.98× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,980.0 | 2,500.0 | 3.99× faster |
| positive | 1,024 elements | 847.3 | 211.9 | 4.00× faster |
| integer operator.add | 1,024 elements, int64 | 1,184.1 | 296.1 | 4.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,000.0 | 500.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 1,800.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,800.0 | 1,700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 750.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,600.0 | 3,900.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 1,400.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,200.0 | 300.0 | 4.00× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,400.0 | 1,600.0 | 4.00× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 900.0 | 4.00× faster |
| Arguments: take clip | 8 × 3, float64 | 1,280.0 | 320.0 | 4.00× faster |
| diff | 3 elements | 2,210.0 | 551.5 | 4.01× faster |
| intp | scalar 3 | 341.0 | 85.0 | 4.01× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,620.0 | 1,150.0 | 4.02× faster |
| amax | 1,024 elements | 1,641.4 | 408.1 | 4.02× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,390.0 | 1,090.0 | 4.03× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 23,000.0 | 5,700.0 | 4.04× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 22,650.0 | 5,600.0 | 4.04× faster |
| take | 3 elements | 1,082.5 | 267.5 | 4.05× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 20,250.0 | 5,000.0 | 4.05× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,800.0 | 3,900.0 | 4.05× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,300.0 | 1,800.0 | 4.06× faster |
| Output reuse: greater | 8 × 3, float64 | 730.0 | 180.0 | 4.06× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,900.0 | 1,700.0 | 4.06× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,700.0 | 1,400.0 | 4.07× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,700.0 | 1,400.0 | 4.07× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,900.0 | 1,200.0 | 4.08× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 19,600.0 | 4,800.0 | 4.08× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,950.0 | 1,700.0 | 4.09× faster |
| stack | 1,024 elements | 3,366.3 | 822.2 | 4.09× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,500.0 | 5,000.0 | 4.10× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 867.0 | 211.1 | 4.11× faster |
| Output reuse: greater equal | 8 × 3, float64 | 740.0 | 180.0 | 4.11× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,400.0 | 1,070.0 | 4.11× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,420.0 | 3,260.0 | 4.12× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,360.0 | 330.0 | 4.12× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,570.0 | 380.0 | 4.13× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,125.0 | 1,480.0 | 4.14× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,250.0 | 3,200.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,900.0 | 700.0 | 4.14× faster |
| ravel multi index | 3 elements | 1,128.0 | 271.5 | 4.15× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,250.0 | 300.0 | 4.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,500.0 | 600.0 | 4.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,500.0 | 600.0 | 4.17× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,250.0 | 300.0 | 4.17× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,250.0 | 300.0 | 4.17× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,100.0 | 1,700.0 | 4.18× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,595.0 | 860.0 | 4.18× faster |
| Output reuse: cumprod | 512 × 3, float64 | 7,380.0 | 1,765.0 | 4.18× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,700.0 | 1,600.0 | 4.19× faster |
| Arguments: take clip | 512 × 3, float64 | 6,015.0 | 1,430.0 | 4.21× faster |
| Output reuse: hypot | 8 × 3, float64 | 800.0 | 190.0 | 4.21× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,335.0 | 2,215.0 | 4.21× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,750.0 | 1,600.0 | 4.22× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,350.0 | 320.0 | 4.22× faster |
| Output reuse: round | 512 × 3, float64 | 1,730.0 | 410.0 | 4.22× faster |
| integer true divide | 3 elements, int64 | 981.7 | 232.1 | 4.23× faster |
| 2D vector addition | existing row, tuple as right operand | 785.5 | 185.0 | 4.25× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,400.0 | 800.0 | 4.25× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| in-place left shift | 1,024 elements | 1,700.0 | 400.0 | 4.25× faster |
| meshgrid | two 32-element vectors | 14,392.5 | 3,366.5 | 4.28× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,000.0 | 2,100.0 | 4.29× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 3,000.0 | 700.0 | 4.29× faster |
| rollaxis | 16 × 64 | 821.5 | 191.0 | 4.30× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,335.0 | 310.0 | 4.31× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,900.0 | 1,600.0 | 4.31× faster |
| cross | 1,024 × 3 | 27,386.0 | 6,347.6 | 4.31× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,600.0 | 1,065.0 | 4.32× faster |
| identity | 32 × 32 | 2,260.5 | 523.0 | 4.32× faster |
| Array protocol: contains | 1,024 int64 elements | 2,374.2 | 548.2 | 4.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,500.0 | 1,500.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 300.0 | 4.33× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 300.0 | 4.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 300.0 | 4.33× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,300.0 | 530.0 | 4.34× faster |
| rollaxis | 1 × 3 | 829.0 | 191.0 | 4.34× faster |
| trace | 1 × 3 | 1,263.0 | 290.5 | 4.35× faster |
| broadcast arrays | 1,024 elements | 1,539.0 | 353.5 | 4.35× faster |
| integer divide | 3 elements, int64 | 1,014.6 | 232.6 | 4.36× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,800.0 | 1,100.0 | 4.36× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 787.7 | 180.3 | 4.37× faster |
| 2D vector subtraction | existing row, tuple as right operand | 782.6 | 179.1 | 4.37× faster |
| broadcast arrays | 3 elements | 1,552.5 | 355.0 | 4.37× faster |
| 3D vector addition | existing row, tuple as right operand | 818.9 | 186.3 | 4.40× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,600.0 | 1,500.0 | 4.40× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,600.0 | 1,500.0 | 4.40× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 6,360.0 | 1,445.0 | 4.40× faster |
| 2D vector subtraction | existing row, tuple as left operand | 784.1 | 178.1 | 4.40× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,850.0 | 420.0 | 4.40× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,850.0 | 1,100.0 | 4.41× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 9,700.0 | 2,200.0 | 4.41× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 20,300.0 | 4,600.0 | 4.41× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,680.0 | 380.0 | 4.42× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 784.4 | 177.3 | 4.42× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,500.0 | 565.0 | 4.42× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 775.4 | 175.1 | 4.43× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 3,550.0 | 800.0 | 4.44× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 820.7 | 184.9 | 4.44× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,730.0 | 615.0 | 4.44× faster |
| Output reuse: left shift | 8 × 3, int64 | 800.0 | 180.0 | 4.44× faster |
| integer positive | 1,024 elements, int64 | 927.9 | 208.6 | 4.45× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,735.0 | 390.0 | 4.45× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,900.0 | 1,100.0 | 4.45× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,900.0 | 1,100.0 | 4.45× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,900.0 | 1,100.0 | 4.45× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,900.0 | 1,100.0 | 4.45× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,700.0 | 1,500.0 | 4.47× faster |
| Output reuse: right shift | 8 × 3, int64 | 850.0 | 190.0 | 4.47× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,550.0 | 4,800.0 | 4.49× faster |
| Output reuse: cumsum | 512 × 3, float64 | 7,505.0 | 1,670.0 | 4.49× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,150.0 | 700.0 | 4.50× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,750.0 | 1,500.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,200.0 | 1,600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,150.0 | 700.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,000.0 | 4.50× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,800.0 | 400.0 | 4.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,350.0 | 300.0 | 4.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,800.0 | 400.0 | 4.50× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,070.0 | 460.0 | 4.50× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,890.0 | 420.0 | 4.50× faster |
| 2D vector addition | existing row, tuple as left operand | 790.1 | 175.2 | 4.51× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,150.0 | 4,900.0 | 4.52× faster |
| degrees | 1,024 elements | 2,064.7 | 456.5 | 4.52× faster |
| Array protocol: iter | 3 int64 elements | 626.0 | 138.4 | 4.52× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 2,100.0 | 4.52× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 819.6 | 181.0 | 4.53× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,800.0 | 1,500.0 | 4.53× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,950.0 | 650.0 | 4.54× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,950.0 | 650.0 | 4.54× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 840.0 | 185.0 | 4.54× faster |
| 3D vector subtraction | existing row, tuple as left operand | 823.8 | 181.4 | 4.54× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,000.0 | 1,100.0 | 4.55× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,000.0 | 1,100.0 | 4.55× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,000.0 | 1,100.0 | 4.55× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,100.0 | 900.0 | 4.56× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,100.0 | 900.0 | 4.56× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,100.0 | 900.0 | 4.56× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,100.0 | 900.0 | 4.56× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,100.0 | 900.0 | 4.56× faster |
| diff | 1,024 elements | 3,123.5 | 684.5 | 4.56× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,450.0 | 4,700.0 | 4.56× faster |
| searchsorted | 1,024 elements | 15,642.5 | 3,426.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,400.0 | 4,900.0 | 4.57× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 350.0 | 4.57× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 774.0 | 169.3 | 4.57× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 817.2 | 178.6 | 4.58× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,900.0 | 5,000.0 | 4.58× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,750.0 | 600.0 | 4.58× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,750.0 | 600.0 | 4.58× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,500.0 | 1,200.0 | 4.58× faster |
| interp | 3 elements | 1,045.0 | 228.0 | 4.58× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,100.0 | 4,800.0 | 4.60× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,200.0 | 4,600.0 | 4.61× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 23,100.0 | 5,000.0 | 4.62× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,100.0 | 5,000.0 | 4.62× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,700.0 | 800.0 | 4.62× faster |
| rad2deg | 1,024 elements | 2,091.3 | 451.8 | 4.63× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,100.0 | 1,100.0 | 4.64× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,200.0 | 5,000.0 | 4.64× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,200.0 | 5,000.0 | 4.64× faster |
| Output reuse: stack | 8 × 3, float64 | 2,970.0 | 640.0 | 4.64× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,500.0 | 1,400.0 | 4.64× faster |
| 3D vector subtraction | existing row, tuple as right operand | 844.1 | 181.8 | 4.64× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,900.0 | 1,700.0 | 4.65× faster |
| all | 1,024 elements | 3,346.4 | 719.9 | 4.65× faster |
| isposinf | 1,024 elements | 2,883.0 | 620.0 | 4.65× faster |
| prod | 1,024 elements | 2,657.0 | 571.0 | 4.65× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 812.5 | 174.6 | 4.65× faster |
| vecdot | 3 elements | 850.5 | 182.5 | 4.66× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,850.0 | 4,900.0 | 4.66× faster |
| outer | 1,024 elements | 16,975.0 | 3,640.0 | 4.66× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,200.0 | 900.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 1,200.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,800.0 | 600.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 840.0 | 180.0 | 4.67× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,200.0 | 4,750.0 | 4.67× faster |
| broadcast to | 3 elements | 2,609.5 | 557.5 | 4.68× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,545.0 | 330.0 | 4.68× faster |
| expand dims | 3 elements | 1,633.5 | 348.5 | 4.69× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,800.0 | 1,450.0 | 4.69× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,100.0 | 1,300.0 | 4.69× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 6,100.0 | 1,300.0 | 4.69× faster |
| 3D vector addition | existing row, tuple as left operand | 841.0 | 178.6 | 4.71× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,600.0 | 1,400.0 | 4.71× faster |
| expand dims | 1,024 elements | 1,642.5 | 347.5 | 4.73× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,900.0 | 400.0 | 4.75× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,300.0 | 4,900.0 | 4.76× faster |
| full like | 3 elements | 1,215.5 | 255.0 | 4.77× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,300.0 | 900.0 | 4.78× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 860.0 | 180.0 | 4.78× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,700.0 | 1,400.0 | 4.79× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,700.0 | 1,400.0 | 4.79× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,700.0 | 1,400.0 | 4.79× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,535.0 | 320.0 | 4.80× faster |
| Arguments: prod dtype | 512 × 3, float64 | 8,305.0 | 1,720.0 | 4.83× faster |
| full | 3 elements | 917.5 | 190.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,800.0 | 1,200.0 | 4.83× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 5,800.0 | 1,200.0 | 4.83× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 7,795.0 | 1,610.0 | 4.84× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,300.0 | 4,600.0 | 4.85× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,920.0 | 6,165.0 | 4.85× faster |
| flatnonzero | 1,024 elements | 5,072.5 | 1,044.5 | 4.86× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,800.0 | 1,400.0 | 4.86× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,200.0 | 2,100.0 | 4.86× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 4,230.0 | 870.0 | 4.86× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,900.0 | 800.0 | 4.88× faster |
| Arguments: var correction | 512 × 3, float64 | 29,690.0 | 6,090.0 | 4.88× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,600.0 | 1,350.0 | 4.89× faster |
| interp.unordered | 3 elements | 990.5 | 202.5 | 4.89× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,000.0 | 4,700.0 | 4.89× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,300.0 | 1,900.0 | 4.89× faster |
| Output reuse: mean | 512 × 3, float64 | 11,170.0 | 2,280.0 | 4.90× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,850.0 | 1,600.0 | 4.91× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 21,600.0 | 4,400.0 | 4.91× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,950.0 | 600.0 | 4.92× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,950.0 | 600.0 | 4.92× faster |
| integer operator.positive | 1,024 elements, int64 | 959.0 | 194.4 | 4.93× faster |
| Output reuse: var | 512 × 3, float64 | 30,430.0 | 6,165.0 | 4.94× faster |
| broadcast to | 1,024 elements | 2,558.5 | 518.0 | 4.94× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,400.0 | 1,900.0 | 4.95× faster |
| stack | 3 elements | 2,550.3 | 515.1 | 4.95× faster |
| nonzero | 1,024 elements | 4,630.5 | 930.5 | 4.98× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,900.0 | 4,400.0 | 4.98× faster |
| around | 1,024 elements | 1,699.5 | 341.0 | 4.98× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,240.0 | 650.0 | 4.98× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,500.0 | 900.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,000.0 | 1,400.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,000.0 | 4,600.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,000.0 | 200.0 | 5.00× faster |
| in-place mod | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| Arguments: var dtype | 512 × 3, float64 | 30,170.0 | 6,030.0 | 5.00× faster |
| full like | 1,024 elements | 1,529.0 | 305.0 | 5.01× faster |
| broadcast shapes | 3 elements | 1,456.0 | 290.0 | 5.02× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,210.0 | 440.0 | 5.02× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,285.0 | 6,025.0 | 5.03× faster |
| matmul | 3 elements | 1,013.3 | 201.4 | 5.03× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 13,600.0 | 2,700.0 | 5.04× faster |
| where | 3 elements | 972.2 | 192.7 | 5.05× faster |
| broadcast shapes | 1,024 elements | 1,468.5 | 290.0 | 5.06× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,600.0 | 1,300.0 | 5.08× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,535.0 | 695.0 | 5.09× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,240.0 | 440.0 | 5.09× faster |
| Output reuse: std | 512 × 3, float64 | 31,750.0 | 6,215.0 | 5.11× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,200.0 | 1,800.0 | 5.11× faster |
| Arguments: std dtype | 512 × 3, float64 | 30,430.0 | 5,950.0 | 5.11× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,150.0 | 615.0 | 5.12× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,100.0 | 800.0 | 5.12× faster |
| Arguments: index memoryview | 512 × 3, float64 | 8,070.0 | 1,570.0 | 5.14× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,700.0 | 1,300.0 | 5.15× faster |
| Arguments: std correction | 512 × 3, float64 | 30,765.0 | 5,965.0 | 5.16× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,300.0 | 1,800.0 | 5.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| repeat | 3 elements | 1,077.0 | 207.5 | 5.19× faster |
| hstack | 1,024 elements | 2,492.0 | 480.0 | 5.19× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 11,535.0 | 2,220.0 | 5.20× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,600.0 | 500.0 | 5.20× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,500.0 | 2,400.0 | 5.21× faster |
| round | 1,024 elements | 1,582.9 | 303.0 | 5.22× faster |
| full | 1,024 elements | 1,235.5 | 236.0 | 5.24× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,100.0 | 210.0 | 5.24× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 2,300.0 | 5.26× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,800.0 | 1,100.0 | 5.27× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,800.0 | 1,100.0 | 5.27× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,700.0 | 700.0 | 5.29× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,340.0 | 630.0 | 5.30× faster |
| fabs | 1,024 elements | 2,610.0 | 492.0 | 5.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.0 | 1,300.0 | 5.31× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| in-place bitwise xor | 1,024 elements | 1,600.0 | 300.0 | 5.33× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 20,900.0 | 3,900.0 | 5.36× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 20,900.0 | 3,900.0 | 5.36× faster |
| Array protocol: repr | 1,024 int64 elements | 33,100.5 | 6,176.2 | 5.36× faster |
| integer operator.true divide | 3 elements, int64 | 1,051.6 | 196.0 | 5.37× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 20,950.0 | 3,900.0 | 5.37× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 20,500.0 | 3,800.0 | 5.39× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,400.0 | 1,000.0 | 5.40× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,400.0 | 1,000.0 | 5.40× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,600.0 | 850.0 | 5.41× faster |
| integer operator.matmul | 3 elements, int64 | 910.4 | 168.1 | 5.42× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,290.0 | 1,345.0 | 5.42× faster |
| argmax | 3 elements | 997.5 | 184.0 | 5.42× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 10,030.0 | 1,850.0 | 5.42× faster |
| hypot | 1,024 elements | 5,424.7 | 995.5 | 5.45× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 23,500.0 | 4,300.0 | 5.47× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,750.0 | 500.0 | 5.50× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,400.0 | 800.0 | 5.50× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 23,650.0 | 4,300.0 | 5.50× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 15,400.0 | 2,800.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise and | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise or | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise xor | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place right shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 14,900.0 | 2,700.0 | 5.52× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 14,900.0 | 2,700.0 | 5.52× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,480.0 | 630.0 | 5.52× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 75,730.0 | 13,690.0 | 5.53× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,500.0 | 450.0 | 5.56× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,500.0 | 450.0 | 5.56× faster |
| Output reuse: stack | 512 × 3, float64 | 7,755.0 | 1,390.0 | 5.58× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,700.0 | 1,200.0 | 5.58× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,600.0 | 1,000.0 | 5.60× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| searchsorted | 3 elements | 1,112.5 | 198.5 | 5.60× faster |
| Array method: sum | 3 elements | 652.1 | 116.1 | 5.62× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,750.0 | 1,200.0 | 5.62× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,390.0 | 780.0 | 5.63× faster |
| Output reuse: divmod | 512 × 3, float64 | 20,520.0 | 3,640.0 | 5.64× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,600.0 | 460.0 | 5.65× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,800.0 | 1,200.0 | 5.67× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,800.0 | 1,200.0 | 5.67× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,800.0 | 1,200.0 | 5.67× faster |
| in-place bitwise and | 1,024 elements | 1,700.0 | 300.0 | 5.67× faster |
| in-place bitwise or | 1,024 elements | 1,700.0 | 300.0 | 5.67× faster |
| right shift | 1,024 elements | 1,956.4 | 343.3 | 5.70× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,850.0 | 1,200.0 | 5.71× faster |
| random.randint | 1,024 elements | 12,674.0 | 2,214.5 | 5.72× faster |
| left shift | 1,024 elements | 1,622.9 | 283.4 | 5.73× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 14,900.0 | 2,600.0 | 5.73× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,930.0 | 510.0 | 5.75× faster |
| in-place left shift | 3 elements | 1,150.0 | 200.0 | 5.75× faster |
| Array method: mean | 1,024 elements | 2,957.0 | 513.5 | 5.76× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,415.0 | 3,190.0 | 5.77× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,200.0 | 2,800.0 | 5.79× faster |
| argsort | 3 elements, non-monotonic | 1,264.5 | 218.5 | 5.79× faster |
| sum | 1,024 elements | 1,716.7 | 296.1 | 5.80× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,600.0 | 1,650.0 | 5.82× faster |
| Output reuse: radians | 512 × 3, float64 | 2,910.0 | 500.0 | 5.82× faster |
| Arguments: unique equal nan | 512 elements | 14,910.0 | 2,560.0 | 5.82× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 63,895.0 | 10,945.0 | 5.84× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,380.0 | 750.0 | 5.84× faster |
| 2D vector cross product | pre-existing rows | 483.1 | 82.7 | 5.84× faster |
| argmin | 3 elements | 1,090.5 | 186.5 | 5.85× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 15,800.0 | 2,700.0 | 5.85× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,400.0 | 1,600.0 | 5.88× faster |
| interp | 1,024 elements | 8,072.0 | 1,372.5 | 5.88× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,650.0 | 450.0 | 5.89× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,650.0 | 450.0 | 5.89× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,260.0 | 720.0 | 5.92× faster |
| meshgrid | two 3-element vectors | 12,877.0 | 2,172.5 | 5.93× faster |
| around | 3 elements | 1,167.5 | 196.0 | 5.96× faster |
| Output reuse: nansum | 512 × 3, float64 | 13,355.0 | 2,240.0 | 5.96× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 74,560.0 | 12,505.0 | 5.96× faster |
| Output reuse: copysign | 512 × 3, float64 | 3,830.0 | 640.0 | 5.98× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,400.0 | 900.0 | 6.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,400.0 | 900.0 | 6.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,800.0 | 300.0 | 6.00× faster |
| zeros like: dtype=bool | 8 elements | 1,210.0 | 200.0 | 6.05× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 16,400.0 | 2,700.0 | 6.07× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,500.0 | 900.0 | 6.11× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 900.0 | 6.11× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,500.0 | 900.0 | 6.11× faster |
| Output reuse: round | 8 × 3, float64 | 1,100.0 | 180.0 | 6.11× faster |
| Output reuse: nanmin | 512 × 3, float64 | 20,425.0 | 3,340.0 | 6.12× faster |
| array | 1,024 elements | 37,064.5 | 6,052.4 | 6.12× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,500.0 | 1,550.0 | 6.13× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,850.0 | 300.0 | 6.17× faster |
| operator.right shift | 1,024 elements | 2,033.6 | 329.7 | 6.17× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,400.0 | 710.0 | 6.20× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 900.0 | 6.22× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 7,225.0 | 1,160.0 | 6.23× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,350.0 | 1,500.0 | 6.23× faster |
| sort | 1,024 elements, non-monotonic, repeated | 21,064.5 | 3,377.0 | 6.24× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 18,100.0 | 2,900.0 | 6.24× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,000.0 | 800.0 | 6.25× faster |
| Output reuse: nanmax | 512 × 3, float64 | 20,270.0 | 3,230.0 | 6.28× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 26,199.0 | 4,172.0 | 6.28× faster |
| ravel multi index | 1,024 elements | 6,210.0 | 987.0 | 6.29× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 68,740.0 | 10,900.0 | 6.31× faster |
| deg2rad | 1,024 elements | 2,035.8 | 322.8 | 6.31× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 10,100.0 | 1,600.0 | 6.31× faster |
| zeros like: dtype=float | 8 elements | 1,200.0 | 190.0 | 6.32× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 17,800.0 | 2,800.0 | 6.36× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,590.0 | 250.0 | 6.36× faster |
| zeros like: dtype=int | 8 elements | 1,210.0 | 190.0 | 6.37× faster |
| array split | 1,024 elements | 7,533.0 | 1,181.0 | 6.38× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| Output reuse: amin | 8 × 3, float64 | 2,245.0 | 350.0 | 6.41× faster |
| Array method: all | 3 elements | 1,364.7 | 211.9 | 6.44× faster |
| operator.left shift | 1,024 elements | 1,745.2 | 270.3 | 6.46× faster |
| Output reuse: hypot | 512 × 3, float64 | 7,760.0 | 1,200.0 | 6.47× faster |
| array split | 3 elements | 6,559.5 | 1,013.0 | 6.48× faster |
| Arguments: array split axis | 512 × 3, float64 | 6,605.0 | 1,020.0 | 6.48× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 19,800.0 | 3,050.0 | 6.49× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 400.0 | 6.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 400.0 | 6.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,150.0 | 1,100.0 | 6.50× faster |
| split | 1,024 elements | 8,247.5 | 1,268.5 | 6.50× faster |
| split | 3 elements | 7,152.0 | 1,096.5 | 6.52× faster |
| zeros like: dtype=bool | 512 elements | 1,310.0 | 200.0 | 6.55× faster |
| radians | 1,024 elements | 2,072.8 | 315.5 | 6.57× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 17,800.0 | 2,700.0 | 6.59× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,170.0 | 480.0 | 6.60× faster |
| zeros like: dtype=float | 512 elements | 1,420.0 | 215.0 | 6.60× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 800.0 | 6.62× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,650.0 | 400.0 | 6.62× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,260.0 | 490.0 | 6.65× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 20,000.0 | 3,000.0 | 6.67× faster |
| Arguments: array split axis | 8 × 3, float64 | 6,550.0 | 980.0 | 6.68× faster |
| Output reuse: amax | 8 × 3, float64 | 2,250.0 | 335.0 | 6.72× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 24,900.0 | 3,700.0 | 6.73× faster |
| Array method: any | 1,024 elements | 2,486.0 | 369.0 | 6.74× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 17,550.0 | 2,600.0 | 6.75× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,700.0 | 400.0 | 6.75× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 17,700.0 | 2,600.0 | 6.81× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,200.0 | 470.0 | 6.81× faster |
| zeros like: dtype=int | 512 elements | 1,430.0 | 210.0 | 6.81× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,500.0 | 800.0 | 6.88× faster |
| operator.matmul | 3 elements | 966.0 | 140.0 | 6.90× faster |
| Output reuse: prod | 512 × 3, float64 | 6,770.0 | 980.0 | 6.91× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,835.0 | 550.0 | 6.97× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,900.0 | 2,700.0 | 7.00× faster |
| Output reuse: floor divide | 512 × 3, float64 | 24,060.0 | 3,430.0 | 7.01× faster |
| prod | 3 elements | 1,393.0 | 197.0 | 7.07× faster |
| unique with inverse indices | 512 elements, int64, reversed | 27,600.0 | 3,900.0 | 7.08× faster |
| unique: return index, return counts, return inverse | 512 elements | 34,340.0 | 4,845.0 | 7.09× faster |
| nansum | 1,024 elements, finite/NaN | 10,331.5 | 1,455.5 | 7.10× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,100.0 | 1,000.0 | 7.10× faster |
| Array method: mean | 3 elements | 2,502.5 | 351.5 | 7.12× faster |
| Arguments: unique options | 512 elements | 34,660.0 | 4,865.0 | 7.12× faster |
| argwhere | 1,024 elements | 7,638.5 | 1,068.1 | 7.15× faster |
| ones | 1,024 elements | 1,340.3 | 187.1 | 7.16× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,200.0 | 1,000.0 | 7.20× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 30,590.0 | 4,240.0 | 7.21× faster |
| cos | 1,024 elements | 4,087.8 | 564.6 | 7.24× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,250.0 | 1,000.0 | 7.25× faster |
| Output reuse: argmin | 512 × 3, float64 | 6,310.0 | 870.0 | 7.25× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,400.0 | 600.0 | 7.33× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 23,500.0 | 3,200.0 | 7.34× faster |
| ones like | 1,024 elements | 1,735.0 | 235.0 | 7.38× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,660.0 | 360.0 | 7.39× faster |
| round | 3 elements | 1,124.9 | 150.4 | 7.48× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,000.0 | 400.0 | 7.50× faster |
| sin | 1,024 elements | 4,317.2 | 574.0 | 7.52× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,350.0 | 1,900.0 | 7.55× faster |
| Output reuse: sum | 8 × 3, float64 | 2,040.0 | 270.0 | 7.56× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,350.0 | 840.0 | 7.56× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,340.0 | 970.0 | 7.57× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,840.0 | 900.0 | 7.60× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,190.0 | 680.0 | 7.63× faster |
| zeros like | 1,024 elements | 1,411.2 | 184.8 | 7.64× faster |
| ones like | 3 elements | 1,425.0 | 186.5 | 7.64× faster |
| Output reuse: prod | 8 × 3, float64 | 1,990.0 | 260.0 | 7.65× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,600.0 | 600.0 | 7.67× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 2,300.0 | 300.0 | 7.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,700.0 | 1,000.0 | 7.70× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 316,995.0 | 41,155.0 | 7.70× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,325.0 | 430.0 | 7.73× faster |
| cumsum | 3 elements | 1,370.0 | 177.0 | 7.74× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 25,700.0 | 3,300.0 | 7.79× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,140.0 | 660.0 | 7.79× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,800.0 | 2,000.0 | 7.90× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,950.0 | 500.0 | 7.90× faster |
| inner | 3 elements | 998.0 | 126.0 | 7.92× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 24,700.0 | 3,100.0 | 7.97× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,700.0 | 840.0 | 7.98× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,200.0 | 400.0 | 8.00× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,885.0 | 610.0 | 8.01× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,940.0 | 240.0 | 8.08× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,955.0 | 610.0 | 8.12× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,495.0 | 430.0 | 8.13× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 25,200.0 | 3,100.0 | 8.13× faster |
| ones | 3 elements | 1,046.6 | 127.9 | 8.18× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 400.0 | 8.25× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,230.0 | 270.0 | 8.26× faster |
| Arguments: interp period | 8 elements | 11,500.0 | 1,390.0 | 8.27× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,910.0 | 230.0 | 8.30× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 5,300.0 | 630.0 | 8.41× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,460.0 | 410.0 | 8.44× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,110.0 | 250.0 | 8.44× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,640.0 | 190.0 | 8.63× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| diagflat | 32 elements | 5,178.0 | 592.0 | 8.75× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 400.0 | 8.75× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,925.0 | 220.0 | 8.75× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,400.0 | 500.0 | 8.80× faster |
| random.uniform | 3 elements | 2,134.0 | 241.0 | 8.85× faster |
| indices | 2 × 2 | 3,020.5 | 340.0 | 8.88× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,885.0 | 660.0 | 8.92× faster |
| clip | 3 elements | 2,177.6 | 242.8 | 8.97× faster |
| zeros like | 3 elements | 1,142.0 | 127.1 | 8.99× faster |
| repeat | 1,024 elements | 6,954.5 | 773.0 | 9.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,700.0 | 300.0 | 9.00× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,440.0 | 160.0 | 9.00× faster |
| Output reuse: all | 8 × 3, float64 | 2,210.0 | 245.0 | 9.02× faster |
| hstack | 3 elements | 1,785.5 | 197.4 | 9.05× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 30,035.0 | 3,320.0 | 9.05× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,720.0 | 190.0 | 9.05× faster |
| mean | 1,024 elements | 3,526.5 | 389.0 | 9.07× faster |
| isneginf | 3 elements | 1,421.5 | 156.5 | 9.08× faster |
| Output reuse: take | 8 × 3, float64 | 1,920.0 | 210.0 | 9.14× faster |
| any | 3 elements | 2,231.5 | 242.5 | 9.20× faster |
| Output reuse: any | 8 × 3, float64 | 2,210.0 | 240.0 | 9.21× faster |
| unique: return index | 8 elements | 5,895.0 | 640.0 | 9.21× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,935.0 | 210.0 | 9.21× faster |
| ptp | 3 elements | 2,506.0 | 270.0 | 9.28× faster |
| 3D vector dot product | pre-existing rows | 757.5 | 80.5 | 9.41× faster |
| amax | 3 elements | 1,347.8 | 142.9 | 9.43× faster |
| 2D vector dot product | pre-existing rows | 760.3 | 80.4 | 9.46× faster |
| amin | 3 elements | 1,343.0 | 141.3 | 9.50× faster |
| dot | 3 elements | 834.5 | 87.6 | 9.53× faster |
| linspace | 1,024 elements | 7,496.0 | 786.3 | 9.53× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,660.0 | 590.0 | 9.59× faster |
| tile | 1,024 elements | 3,302.0 | 343.5 | 9.61× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 300.0 | 9.67× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,900.0 | 400.0 | 9.75× faster |
| Output reuse: take | 512 × 3, float64 | 6,150.0 | 630.0 | 9.76× faster |
| linspace: dtype=int64 | 8 samples | 6,955.0 | 710.0 | 9.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,950.0 | 300.0 | 9.83× faster |
| Output reuse: all | 512 × 3, float64 | 10,080.0 | 1,020.0 | 9.88× faster |
| interp.periodic | 3 elements | 12,095.5 | 1,220.0 | 9.91× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 25,200.0 | 2,500.0 | 10.08× faster |
| tan | 1,024 elements | 6,404.7 | 621.7 | 10.30× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 25,300.0 | 2,450.0 | 10.33× faster |
| cumprod | 3 elements | 1,524.0 | 146.9 | 10.37× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,285.0 | 220.0 | 10.39× faster |
| diagflat | 3 elements | 4,506.5 | 428.5 | 10.52× faster |
| sum | 3 elements | 1,413.4 | 134.1 | 10.54× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,080.0 | 195.0 | 10.67× faster |
| Output reuse: logical and | 512 × 3, float64 | 5,015.0 | 470.0 | 10.67× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 21,260.0 | 1,990.0 | 10.68× faster |
| arccos | 1,024 elements | 6,524.7 | 610.5 | 10.69× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,860.0 | 1,950.0 | 10.70× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 55,740.0 | 5,165.0 | 10.79× faster |
| std | 1,024 elements | 12,730.5 | 1,178.5 | 10.80× faster |
| outer | 3 elements | 2,736.5 | 253.0 | 10.82× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 24,900.0 | 2,300.0 | 10.83× faster |
| linspace: dtype=float64 | 8 samples | 6,175.0 | 570.0 | 10.83× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,750.0 | 530.0 | 10.85× faster |
| var | 1,024 elements | 12,187.5 | 1,123.0 | 10.85× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 55,740.0 | 5,120.0 | 10.89× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,930.0 | 1,920.0 | 10.90× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 7,270.0 | 660.0 | 11.02× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,490.0 | 5,525.0 | 11.13× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,765.0 | 5,335.0 | 11.20× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,630.0 | 5,500.0 | 11.21× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,005.0 | 5,345.0 | 11.23× faster |
| unique with inverse indices | 512 elements, float64, reversed | 28,100.0 | 2,500.0 | 11.24× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 60,945.0 | 5,420.0 | 11.24× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 59,920.0 | 5,285.0 | 11.34× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 53,300.0 | 4,700.0 | 11.34× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,470.0 | 390.0 | 11.46× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,800.0 | 1,200.0 | 11.50× faster |
| isposinf | 3 elements | 1,892.0 | 163.5 | 11.57× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,410.0 | 380.0 | 11.61× faster |
| squared length | 3 elements | 847.3 | 72.7 | 11.65× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,875.0 | 160.0 | 11.72× faster |
| unique: axis=0, return counts | 512 × 2 | 224,135.0 | 19,065.0 | 11.76× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 54,500.0 | 4,600.0 | 11.85× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,100.0 | 1,100.0 | 11.91× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,455.0 | 290.0 | 11.91× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,480.0 | 290.0 | 12.00× faster |
| 3D vector squared length | pre-existing rows | 844.1 | 70.3 | 12.01× faster |
| linspace: dtype=bool | 8 samples | 6,670.0 | 555.0 | 12.02× faster |
| 2D vector squared length | pre-existing rows | 839.3 | 69.5 | 12.08× faster |
| unravel index | 1,024 elements | 15,375.5 | 1,260.5 | 12.20× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,500.0 | 1,100.0 | 12.27× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 12,400.0 | 1,000.0 | 12.40× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,650.0 | 1,100.0 | 12.41× faster |
| unique: axis=0, return index | 512 × 2 | 237,080.0 | 19,075.0 | 12.43× faster |
| nansum | 3 elements, finite/NaN | 4,427.5 | 354.5 | 12.49× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,750.0 | 300.0 | 12.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,000.0 | 400.0 | 12.50× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,400.0 | 1,300.0 | 12.62× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,670.0 | 210.0 | 12.71× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 261,990.0 | 20,470.0 | 12.80× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 23,200.0 | 1,800.0 | 12.89× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,200.0 | 400.0 | 13.00× faster |
| mean function: out | 8 × 4 × 3, float64 | 7,475.0 | 570.0 | 13.11× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,550.0 | 1,100.0 | 13.23× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,200.0 | 1,300.0 | 13.23× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,600.0 | 1,100.0 | 13.27× faster |
| linspace: retstep=True | 8 samples | 5,450.0 | 410.0 | 13.29× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 17,575.0 | 1,320.0 | 13.31× faster |
| mean | 3 elements | 2,917.5 | 218.5 | 13.35× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,350.0 | 400.0 | 13.38× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 81,595.0 | 6,085.0 | 13.41× faster |
| linspace: endpoint=False | 8 samples | 4,975.0 | 370.0 | 13.45× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,400.0 | 400.0 | 13.50× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,305.0 | 540.0 | 13.53× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,500.0 | 1,800.0 | 13.61× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,700.0 | 1,000.0 | 13.70× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,500.0 | 1,050.0 | 13.81× faster |
| all | 3 elements | 2,071.0 | 149.5 | 13.85× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,740.0 | 260.0 | 14.38× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 12,950.0 | 900.0 | 14.39× faster |
| any | 1,024 elements | 3,472.0 | 241.0 | 14.41× faster |
| random.seed | seed value | 1,443.0 | 99.0 | 14.58× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 300.0 | 14.67× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 16,900.0 | 1,150.0 | 14.70× faster |
| mean method: out | 512 × 4 × 3, float64 | 60,465.0 | 4,110.0 | 14.71× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,295.0 | 4,165.0 | 14.72× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 61,000.0 | 4,100.0 | 14.88× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 16,600.0 | 1,100.0 | 15.09× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 300.0 | 15.33× faster |
| linspace: array endpoints, axis=1 | 512 samples | 26,825.0 | 1,740.0 | 15.42× faster |
| distance | 3 elements | 2,180.1 | 140.6 | 15.51× faster |
| mean function: out | 512 × 4 × 3, float64 | 60,415.0 | 3,850.0 | 15.69× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,040.0 | 190.0 | 16.00× faster |
| 3D vector distance | pre-existing rows | 2,202.2 | 136.9 | 16.09× faster |
| 3D vector length (norm) | pre-existing rows | 1,467.9 | 90.7 | 16.18× faster |
| determinant | 3 × 3 | 3,060.2 | 188.0 | 16.28× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,650.0 | 900.0 | 16.28× faster |
| linalg.det | 3 × 3 | 3,079.3 | 188.1 | 16.37× faster |
| Output reuse: mean | 8 × 3, float64 | 4,785.0 | 290.0 | 16.50× faster |
| linalg.norm | 3 elements | 1,622.9 | 98.3 | 16.51× faster |
| 2D vector length (norm) | pre-existing rows | 1,468.2 | 88.9 | 16.52× faster |
| random.randint | 3 elements | 4,947.0 | 297.5 | 16.63× faster |
| tile | 3 elements | 3,073.0 | 182.5 | 16.84× faster |
| argwhere | 3 elements | 2,600.3 | 153.3 | 16.96× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,600.0 | 800.0 | 17.00× faster |
| 2D vector distance | pre-existing rows | 2,299.1 | 134.8 | 17.06× faster |
| 3D vector squared distance | pre-existing rows | 1,494.0 | 87.3 | 17.11× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,800.0 | 800.0 | 17.25× faster |
| 2D vector squared distance | pre-existing rows | 1,478.0 | 84.7 | 17.45× faster |
| squared distance | 3 elements | 1,561.2 | 89.3 | 17.48× faster |
| Output reuse: var | 8 × 3, float64 | 11,115.0 | 630.0 | 17.64× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,300.0 | 800.0 | 17.88× faster |
| unique | 1,024 elements | 14,714.0 | 817.0 | 18.01× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,795.0 | 210.0 | 18.07× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,650.0 | 800.0 | 18.31× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 67,155.0 | 3,660.0 | 18.35× faster |
| in-place mod | 1,024 elements | 9,200.0 | 500.0 | 18.40× faster |
| nanmax | 3 elements, finite/NaN | 2,974.5 | 159.0 | 18.71× faster |
| roll | 3 elements | 8,565.5 | 455.0 | 18.83× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 5,700.0 | 300.0 | 19.00× faster |
| Output reuse: any | 512 × 3, float64 | 9,725.0 | 510.0 | 19.07× faster |
| nanmin | 3 elements, finite/NaN | 2,988.0 | 156.0 | 19.15× faster |
| Output reuse: std | 8 × 3, float64 | 11,755.0 | 610.0 | 19.27× faster |
| roll | 1,024 elements | 9,680.0 | 501.0 | 19.32× faster |
| sum function: out | 512 × 4 × 3, float64 | 55,800.0 | 2,865.0 | 19.48× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,650.0 | 800.0 | 19.56× faster |
| sum method: out | 512 × 4 × 3, float64 | 54,395.0 | 2,780.0 | 19.57× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 15,750.0 | 800.0 | 19.69× faster |
| 3D vector normalization | pre-existing rows | 2,510.9 | 126.8 | 19.80× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,900.0 | 600.0 | 19.83× faster |
| unique: return counts | 8 elements | 10,995.0 | 550.0 | 19.99× faster |
| 2D vector normalization | pre-existing rows | 2,530.5 | 124.3 | 20.36× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,750.0 | 280.0 | 20.54× faster |
| normalize | 3 elements | 2,846.7 | 137.1 | 20.76× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,700.0 | 600.0 | 21.17× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,800.0 | 600.0 | 21.33× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,900.0 | 600.0 | 21.50× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 15,575.0 | 720.0 | 21.63× faster |
| unique with inverse indices | 8 elements, int64, reversed | 13,100.0 | 600.0 | 21.83× faster |
| linspace: array endpoints, axis=1 | 8 samples | 16,410.0 | 750.0 | 21.88× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,850.0 | 220.0 | 22.05× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 74,945.0 | 3,390.0 | 22.11× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 16,650.0 | 750.0 | 22.20× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 54,425.0 | 2,450.0 | 22.21× faster |
| unique: return index, return counts, return inverse | 8 elements | 20,490.0 | 910.0 | 22.52× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,545.0 | 510.0 | 22.64× faster |
| linspace | 3 elements | 6,019.7 | 265.2 | 22.70× faster |
| Arguments: var correction | 8 × 3, float64 | 11,265.0 | 490.0 | 22.99× faster |
| unique with inverse indices | 8 elements, float64, reversed | 13,900.0 | 600.0 | 23.17× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 56,645.0 | 2,430.0 | 23.31× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,300.0 | 600.0 | 23.83× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 83,725.0 | 3,470.0 | 24.13× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,250.0 | 500.0 | 24.50× faster |
| Arguments: unique equal nan | 8 elements | 10,915.0 | 445.0 | 24.53× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,950.0 | 480.0 | 24.90× faster |
| Arguments: unique options | 8 elements | 20,325.0 | 800.0 | 25.41× faster |
| Array protocol: contains | 3 int64 elements | 1,803.1 | 69.4 | 25.98× faster |
| Arguments: var dtype | 8 × 3, float64 | 11,540.0 | 440.0 | 26.23× faster |
| Arguments: std correction | 8 × 3, float64 | 11,805.0 | 430.0 | 27.45× faster |
| unique | 3 elements | 7,900.0 | 287.0 | 27.53× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,970.0 | 430.0 | 27.84× faster |
| isclose | 3 elements | 15,689.5 | 432.0 | 36.32× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 45,610.0 | 970.0 | 47.02× faster |
| std | 3 elements | 10,856.5 | 212.0 | 51.21× faster |
| unique: axis=0, return index | 8 × 2 | 33,285.0 | 620.0 | 53.69× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 51,295.0 | 900.0 | 56.99× faster |
| unique: axis=0, return counts | 8 × 2 | 39,690.0 | 630.0 | 63.00× faster |
| var | 3 elements | 10,823.0 | 170.0 | 63.66× faster |
| allclose | 3 elements | 17,557.5 | 268.0 | 65.51× faster |
| cross | 3 elements | 17,864.0 | 139.1 | 128.43× faster |
| 3D vector cross product | pre-existing rows | 19,067.0 | 134.5 | 141.76× faster |
| Array protocol: repr | 3 int64 elements | 20,821.0 | 101.8 | 204.53× faster |
| coplanar | 4 points | 24,352.0 | 72.5 | 335.89× faster |
| coplanar | 1,024 points | 1,584,113.5 | 2,012.0 | 787.33× faster |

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
