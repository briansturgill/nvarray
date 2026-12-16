# nvarray full benchmark (amd64, windows)

**2026-12-16 07:32 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1990/1997**
Median nvarray vs NumPy: **3.44× faster** · Average nvarray vs NumPy: **5.46× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 3 elements | 82.0 | 85.5 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 82.0 | 85.0 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 82.0 | 84.5 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 82.5 | 83.5 | 1.01× slower |
| Output reuse: tan **NumPy wins** | 512 × 3, float64 | 6,115.0 | 6,150.0 | 1.01× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 54.2 | 54.3 | 1.00× slower |
| Array protocol: len | 1,024 int64 elements | 53.8 | 53.8 | same speed |
| Array method: tobytes | 1,024 elements | 245.5 | 242.9 | 1.01× faster |
| Array method: tobytes | 3 elements | 96.4 | 93.0 | 1.04× faster |
| Output reuse: power | 512 × 3, float64 | 26,195.0 | 24,815.0 | 1.06× faster |
| Output reuse: expm1 | 512 × 3, float64 | 8,640.0 | 8,180.0 | 1.06× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 19,040.0 | 17,785.0 | 1.07× faster |
| Arguments: asarray copy | 512 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,485.0 | 24,525.0 | 1.08× faster |
| Output reuse: log1p | 512 × 3, float64 | 9,850.0 | 9,100.0 | 1.08× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,470.0 | 8,740.0 | 1.08× faster |
| Output reuse: sinh | 512 × 3, float64 | 11,930.0 | 10,990.0 | 1.09× faster |
| Output reuse: log | 512 × 3, float64 | 7,630.0 | 7,000.0 | 1.09× faster |
| Output reuse: log2 | 512 × 3, float64 | 13,075.0 | 11,900.0 | 1.10× faster |
| log1p | 1,024 elements | 7,895.5 | 7,172.5 | 1.10× faster |
| arcsinh | 1,024 elements | 19,096.5 | 17,314.0 | 1.10× faster |
| Output reuse: log10 | 512 × 3, float64 | 8,090.0 | 7,330.0 | 1.10× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 135.0 | 1.11× faster |
| Array method: tolist | 3 elements | 130.9 | 117.5 | 1.11× faster |
| arcsin | 1,024 elements | 6,932.0 | 6,206.0 | 1.12× faster |
| log10 | 1,024 elements | 6,138.0 | 5,489.5 | 1.12× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 92,102.0 | 82,048.5 | 1.12× faster |
| Output reuse: exp | 512 × 3, float64 | 7,600.0 | 6,730.0 | 1.13× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,240.0 | 8,170.0 | 1.13× faster |
| sin out | 512 elements | 3,010.0 | 2,640.0 | 1.14× faster |
| log2 | 1,024 elements | 9,603.5 | 8,411.0 | 1.14× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| Array protocol: reversed | 3 int64 elements | 344.9 | 301.5 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 79,071.5 | 69,053.5 | 1.15× faster |
| Array method: transpose | 3 elements | 249.5 | 217.0 | 1.15× faster |
| sinh | 1,024 elements | 9,132.0 | 7,918.5 | 1.15× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,200.0 | 1,900.0 | 1.16× faster |
| Arguments: array copy | 8 × 3, float64 | 140.0 | 120.0 | 1.17× faster |
| Arguments: asarray copy | 8 × 3, float64 | 140.0 | 120.0 | 1.17× faster |
| Array method: tolist | 1,024 elements | 16,374.0 | 13,989.0 | 1.17× faster |
| Output reuse: arctan | 512 × 3, float64 | 7,835.0 | 6,670.0 | 1.17× faster |
| log | 1,024 elements | 6,044.0 | 5,138.5 | 1.18× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,771.7 | 2,346.4 | 1.18× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 70,767.0 | 59,571.0 | 1.19× faster |
| arctan | 1,024 elements | 5,970.5 | 5,016.0 | 1.19× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 56,742.5 | 47,406.5 | 1.20× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| expm1 | 1,024 elements | 7,127.5 | 5,907.0 | 1.21× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| Array method: tolist.rows | 3 × 3 float64 | 222.0 | 180.0 | 1.23× faster |
| Output reuse: cos | 512 × 3, float64 | 4,465.0 | 3,600.0 | 1.24× faster |
| Array method: reshape | 1,024 elements | 209.6 | 168.8 | 1.24× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| Arguments: astype copy | 8 × 3, float64 | 150.0 | 120.0 | 1.25× faster |
| Array method: transpose | 1,024 elements | 257.0 | 203.5 | 1.26× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,580.0 | 1,250.0 | 1.26× faster |
| Output reuse: trunc | 512 × 3, float64 | 820.0 | 640.0 | 1.28× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| vector norm: ord=3, axis=0 | 512 elements | 14,320.0 | 11,090.0 | 1.29× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 14,260.0 | 10,870.0 | 1.31× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 177.0 | 134.0 | 1.32× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 120.0 | 1.33× faster |
| Array method: reshape | 3 elements | 207.8 | 151.3 | 1.37× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| Output reuse: sin | 512 × 3, float64 | 4,740.0 | 3,420.0 | 1.39× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 780.0 | 560.0 | 1.39× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,800.0 | 2,000.0 | 1.40× faster |
| exp | 1,024 elements | 6,885.0 | 4,904.0 | 1.40× faster |
| float64 | scalar 3 | 135.0 | 95.5 | 1.41× faster |
| Arguments: bincount weights | 512 elements | 1,100.0 | 770.0 | 1.43× faster |
| float64 | scalar 1,024 | 135.0 | 94.0 | 1.44× faster |
| Output reuse: floor | 512 × 3, float64 | 790.0 | 550.0 | 1.44× faster |
| minimum | 1,024 elements | 833.5 | 573.2 | 1.45× faster |
| maximum | 1,024 elements | 838.5 | 574.3 | 1.46× faster |
| Output reuse: ceil | 512 × 3, float64 | 800.0 | 540.0 | 1.48× faster |
| sqrt out | 512 elements | 820.0 | 550.0 | 1.49× faster |
| power | 3 elements | 472.5 | 316.1 | 1.49× faster |
| pow | 3 elements | 472.9 | 315.0 | 1.50× faster |
| trunc | 1,024 elements | 817.5 | 543.5 | 1.50× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,627.3 | 2,409.0 | 1.51× faster |
| iterable | 3 elements | 138.0 | 91.5 | 1.51× faster |
| Output reuse: log2 | 8 × 3, float64 | 560.0 | 370.0 | 1.51× faster |
| ceil | 1,024 elements | 748.1 | 489.1 | 1.53× faster |
| add | 3 elements | 437.4 | 284.2 | 1.54× faster |
| sqrt | 1,024 elements | 1,188.4 | 770.0 | 1.54× faster |
| Output reuse: sinh | 8 × 3, float64 | 560.0 | 360.0 | 1.56× faster |
| integer minimum | 1,024 elements, int64 | 806.4 | 514.0 | 1.57× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,900.0 | 3,690.0 | 1.60× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| multiply | 3 elements | 427.4 | 265.3 | 1.61× faster |
| Output reuse: signbit | 512 × 3, float64 | 630.0 | 390.0 | 1.62× faster |
| Output reuse: log1p | 8 × 3, float64 | 550.0 | 340.0 | 1.62× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,150.0 | 710.0 | 1.62× faster |
| Output reuse: expm1 | 8 × 3, float64 | 520.0 | 320.0 | 1.62× faster |
| integer maximum | 1,024 elements, int64 | 826.5 | 506.6 | 1.63× faster |
| Output reuse: degrees | 8 × 3, float64 | 410.0 | 250.0 | 1.64× faster |
| subtract | 3 elements | 417.5 | 253.0 | 1.65× faster |
| mod | 3 elements | 450.4 | 272.7 | 1.65× faster |
| floor | 1,024 elements | 746.2 | 451.6 | 1.65× faster |
| Array method: ravel | 1,024 elements | 144.1 | 87.2 | 1.65× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 2,900.0 | 1.66× faster |
| Array method: ravel | 3 elements | 143.4 | 86.6 | 1.66× faster |
| Output reuse: arcsin | 8 × 3, float64 | 530.0 | 320.0 | 1.66× faster |
| Output reuse: isinf | 512 × 3, float64 | 680.0 | 410.0 | 1.66× faster |
| 3D vector addition | pre-existing rows | 446.5 | 268.4 | 1.66× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,360.2 | 2,596.1 | 1.68× faster |
| Arguments: empty like shape | 8 × 3, float64 | 420.0 | 250.0 | 1.68× faster |
| empty | 3 elements | 185.6 | 110.2 | 1.68× faster |
| Output reuse: divide | 512 × 3, float64 | 1,470.0 | 870.0 | 1.69× faster |
| in-place floor divide | 1,024 elements | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D vector addition | pre-existing rows | 449.0 | 264.6 | 1.70× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,700.0 | 7,480.0 | 1.70× faster |
| remainder | 3 elements | 464.8 | 273.7 | 1.70× faster |
| Output reuse: clip | 512 × 3, float64 | 2,770.0 | 1,630.0 | 1.70× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,700.0 | 1,000.0 | 1.70× faster |
| nvarray | 3 elements | 187.2 | 110.0 | 1.70× faster |
| zeros | 3 elements | 191.5 | 112.5 | 1.70× faster |
| 3D vector component-wise multiplication | pre-existing rows | 444.2 | 260.8 | 1.70× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,900.0 | 1,100.0 | 1.73× faster |
| Arguments: empty like shape | 512 × 3, float64 | 450.0 | 260.0 | 1.73× faster |
| fmin | 1,024 elements | 945.5 | 545.5 | 1.73× faster |
| Output reuse: log10 | 8 × 3, float64 | 520.0 | 300.0 | 1.73× faster |
| Array protocol: pickle | 1,024 int64 elements | 6,989.7 | 4,026.0 | 1.74× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,900.0 | 1.74× faster |
| linalg.norm | 1,024 elements | 1,483.5 | 852.8 | 1.74× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,100.0 | 3,500.0 | 1.74× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,900.0 | 2,800.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D vector component-wise multiplication | pre-existing rows | 446.1 | 254.7 | 1.75× faster |
| Output reuse: log | 8 × 3, float64 | 510.0 | 290.0 | 1.76× faster |
| Output reuse: power | 8 × 3, float64 | 1,020.0 | 580.0 | 1.76× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 27,935.0 | 15,820.0 | 1.77× faster |
| fmax | 1,024 elements | 967.5 | 547.5 | 1.77× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,800.0 | 2,150.0 | 1.77× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,765.0 | 7,190.0 | 1.78× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| 3D vector subtraction | pre-existing rows | 445.3 | 250.0 | 1.78× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.0 | 3,700.0 | 1.78× faster |
| Output reuse: exp | 8 × 3, float64 | 500.0 | 280.0 | 1.79× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 1,900.0 | 1.79× faster |
| Output reuse: arctan | 8 × 3, float64 | 520.0 | 290.0 | 1.79× faster |
| negative | 1,024 elements | 721.9 | 401.4 | 1.80× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 27,940.0 | 15,535.0 | 1.80× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 27,915.0 | 15,515.0 | 1.80× faster |
| fmin.different | 1,024 elements | 912.5 | 506.5 | 1.80× faster |
| integer absolute | 1,024 elements, int64 | 1,074.9 | 596.2 | 1.80× faster |
| isfinite | 1,024 elements | 772.5 | 427.0 | 1.81× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,800.0 | 2,100.0 | 1.81× faster |
| trunc | 3 elements | 437.5 | 241.5 | 1.81× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,000.0 | 5,500.0 | 1.82× faster |
| true divide | 1,024 elements | 1,020.4 | 559.5 | 1.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,300.0 | 4,000.0 | 1.83× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,642.3 | 1,444.5 | 1.83× faster |
| 2D vector subtraction | pre-existing rows | 449.4 | 245.5 | 1.83× faster |
| Arguments: fromiter count | 8 Python integers | 715.0 | 390.0 | 1.83× faster |
| divide | 1,024 elements | 1,049.3 | 572.2 | 1.83× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,900.0 | 5,900.0 | 1.85× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,400.0 | 4,000.0 | 1.85× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,400.0 | 4,000.0 | 1.85× faster |
| Array protocol: unpickle | 3 int64 elements | 3,844.2 | 2,070.7 | 1.86× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,600.0 | 1,400.0 | 1.86× faster |
| Output reuse: arccos | 8 × 3, float64 | 520.0 | 280.0 | 1.86× faster |
| integer true divide | 1,024 elements, int64 | 2,595.4 | 1,396.6 | 1.86× faster |
| abs | 1,024 elements | 740.5 | 398.1 | 1.86× faster |
| absolute | 1,024 elements | 741.0 | 397.9 | 1.86× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 10,250.0 | 5,500.0 | 1.86× faster |
| fromiter | 3 elements | 664.0 | 356.0 | 1.87× faster |
| Output reuse: floor divide | 8 × 3, float64 | 970.0 | 520.0 | 1.87× faster |
| integer divide | 1,024 elements, int64 | 2,609.2 | 1,396.1 | 1.87× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,300.0 | 2,300.0 | 1.87× faster |
| empty like | 3 elements | 294.0 | 157.0 | 1.87× faster |
| fabs | 3 elements | 421.5 | 224.5 | 1.88× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 11,100.0 | 5,900.0 | 1.88× faster |
| ndim | 3 elements | 214.5 | 114.0 | 1.88× faster |
| ndim | 1,024 elements | 214.5 | 114.0 | 1.88× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,200.0 | 1,700.0 | 1.88× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 6,400.0 | 3,400.0 | 1.88× faster |
| integer mod | 1,024 elements, int64 | 8,009.4 | 4,253.4 | 1.88× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,500.0 | 3,450.0 | 1.88× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,700.0 | 900.0 | 1.89× faster |
| Output reuse: isfinite | 512 × 3, float64 | 680.0 | 360.0 | 1.89× faster |
| integer abs | 1,024 elements, int64 | 1,041.1 | 550.8 | 1.89× faster |
| logical and | 1,024 elements | 1,584.7 | 838.2 | 1.89× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,800.0 | 1,480.0 | 1.89× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,600.0 | 1,900.0 | 1.89× faster |
| zeros | 1,024 elements | 343.8 | 181.2 | 1.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,900.0 | 1,000.0 | 1.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 2,000.0 | 1.90× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,900.0 | 1,000.0 | 1.90× faster |
| Array method: max | 1,024 elements | 879.2 | 462.0 | 1.90× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,200.0 | 2,200.0 | 1.91× faster |
| arcsinh | 3 elements | 473.5 | 248.0 | 1.91× faster |
| size | 3 elements | 259.0 | 135.5 | 1.91× faster |
| interp.periodic | 1,024 elements | 51,885.0 | 27,121.5 | 1.91× faster |
| size | 1,024 elements | 258.5 | 134.5 | 1.92× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,500.0 | 3,900.0 | 1.92× faster |
| Output reuse: tan | 8 × 3, float64 | 500.0 | 260.0 | 1.92× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,800.0 | 3,500.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 2,000.0 | 1.95× faster |
| isscalar | 1,024 elements | 656.5 | 335.0 | 1.96× faster |
| integer add | 3 elements, int64 | 427.0 | 217.7 | 1.96× faster |
| integer power | 1,024 elements, int64 | 2,113.2 | 1,077.2 | 1.96× faster |
| array | 3 elements | 370.1 | 188.6 | 1.96× faster |
| integer pow | 1,024 elements, int64 | 2,118.4 | 1,078.8 | 1.96× faster |
| nvarray | 1,024 elements | 323.0 | 164.4 | 1.96× faster |
| Output reuse: negative | 512 × 3, float64 | 750.0 | 380.0 | 1.97× faster |
| isscalar | 3 elements | 659.5 | 333.5 | 1.98× faster |
| frombuffer.writable | 1,024 elements | 255.5 | 129.0 | 1.98× faster |
| normalize | 1,024 elements | 3,169.6 | 1,600.3 | 1.98× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,250.0 | 630.0 | 1.98× faster |
| frombuffer.writable | 3 elements | 256.0 | 129.0 | 1.98× faster |
| not equal | 1,024 elements | 724.9 | 364.5 | 1.99× faster |
| empty | 1,024 elements | 232.2 | 116.7 | 1.99× faster |
| Array method: astype | 1,024 elements | 1,079.3 | 542.0 | 1.99× faster |
| less equal | 1,024 elements | 721.8 | 361.7 | 2.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,900.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 350.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,600.0 | 1,300.0 | 2.00× faster |
| in-place power | 1,024 elements | 1,200.0 | 600.0 | 2.00× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 920.0 | 460.0 | 2.00× faster |
| Array method: min | 1,024 elements | 890.3 | 444.8 | 2.00× faster |
| floor divide | 3 elements | 474.2 | 235.7 | 2.01× faster |
| logical xor | 3 elements | 417.7 | 206.8 | 2.02× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,095.6 | 541.6 | 2.02× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,250.0 | 1,600.0 | 2.03× faster |
| logical or | 3 elements | 432.5 | 212.5 | 2.04× faster |
| pow | 1,024 elements | 17,562.0 | 8,609.7 | 2.04× faster |
| arctan | 3 elements | 427.5 | 209.5 | 2.04× faster |
| integer operator.power | 1,024 elements, int64 | 2,182.6 | 1,069.4 | 2.04× faster |
| expm1 | 3 elements | 440.0 | 215.5 | 2.04× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,240.0 | 2,560.0 | 2.05× faster |
| mod | 1,024 elements | 14,688.5 | 7,172.1 | 2.05× faster |
| less | 1,024 elements | 690.7 | 337.1 | 2.05× faster |
| Output reuse: square | 8 × 3, float64 | 400.0 | 195.0 | 2.05× faster |
| log | 3 elements | 451.5 | 220.0 | 2.05× faster |
| integer multiply | 3 elements, int64 | 406.6 | 197.8 | 2.06× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,380.0 | 1,155.0 | 2.06× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,650.0 | 800.0 | 2.06× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,715.0 | 830.0 | 2.07× faster |
| Output reuse: remainder | 512 × 3, float64 | 22,965.0 | 11,100.0 | 2.07× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 2,900.0 | 2.07× faster |
| remainder | 1,024 elements | 14,837.5 | 7,166.7 | 2.07× faster |
| rint | 3 elements | 425.5 | 205.5 | 2.07× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 540.0 | 260.0 | 2.08× faster |
| power | 1,024 elements | 17,597.0 | 8,464.7 | 2.08× faster |
| Output reuse: abs | 512 × 3, float64 | 790.0 | 380.0 | 2.08× faster |
| log1p | 3 elements | 423.0 | 203.0 | 2.08× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,800.0 | 2,300.0 | 2.09× faster |
| sin out | 8 elements | 460.0 | 220.0 | 2.09× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,360.0 | 650.0 | 2.09× faster |
| equal | 1,024 elements | 728.7 | 347.7 | 2.10× faster |
| left shift | 3 elements | 416.6 | 198.7 | 2.10× faster |
| Output reuse: radians | 8 × 3, float64 | 420.0 | 200.0 | 2.10× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,410.0 | 670.0 | 2.10× faster |
| Output reuse: trunc | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| subtract | 1,024 elements | 811.8 | 385.0 | 2.11× faster |
| deg2rad | 3 elements | 388.7 | 184.2 | 2.11× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,800.0 | 2.11× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,800.0 | 2.11× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,800.0 | 2.11× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 570.0 | 270.0 | 2.11× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,850.0 | 9,400.0 | 2.11× faster |
| arctan2 | 1,024 elements | 13,918.0 | 6,590.3 | 2.11× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 1,700.0 | 2.12× faster |
| 3D vector component-wise division | pre-existing rows | 438.7 | 207.1 | 2.12× faster |
| Output reuse: less equal | 512 × 3, float64 | 890.0 | 420.0 | 2.12× faster |
| signbit | 1,024 elements | 748.5 | 353.0 | 2.12× faster |
| arcsin | 3 elements | 452.0 | 213.0 | 2.12× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,000.0 | 8,950.0 | 2.12× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,700.0 | 800.0 | 2.12× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| greater equal | 1,024 elements | 707.5 | 332.8 | 2.13× faster |
| exp | 3 elements | 433.0 | 203.5 | 2.13× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,470.0 | 690.0 | 2.13× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,400.0 | 3,000.0 | 2.13× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,400.0 | 3,000.0 | 2.13× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,600.0 | 750.0 | 2.13× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 447.8 | 209.6 | 2.14× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,118.7 | 3,795.5 | 2.14× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,350.0 | 2,500.0 | 2.14× faster |
| Array method: copy | 3 elements | 275.2 | 128.5 | 2.14× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 10,300.0 | 4,800.0 | 2.15× faster |
| rad2deg | 3 elements | 384.2 | 178.8 | 2.15× faster |
| sinh | 3 elements | 462.0 | 215.0 | 2.15× faster |
| log2 | 3 elements | 453.5 | 211.0 | 2.15× faster |
| right shift | 3 elements | 417.2 | 194.1 | 2.15× faster |
| log10 | 3 elements | 435.0 | 202.0 | 2.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,600.0 | 2,600.0 | 2.15× faster |
| Array protocol: pickle | 3 int64 elements | 6,171.8 | 2,864.9 | 2.15× faster |
| square | 3 elements | 410.5 | 190.5 | 2.15× faster |
| integer floor divide | 3 elements, int64 | 424.8 | 196.9 | 2.16× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 4,100.0 | 1,900.0 | 2.16× faster |
| Output reuse: rint | 512 × 3, float64 | 820.0 | 380.0 | 2.16× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,700.0 | 3,100.0 | 2.16× faster |
| radians | 3 elements | 398.6 | 184.0 | 2.17× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,850.0 | 2,700.0 | 2.17× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,300.0 | 600.0 | 2.17× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 20,400.0 | 9,400.0 | 2.17× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,900.0 | 8,700.0 | 2.17× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,000.0 | 4,600.0 | 2.17× faster |
| multiply | 1,024 elements | 844.2 | 388.0 | 2.18× faster |
| Arguments: transpose axes | 512 × 3, float64 | 480.0 | 220.0 | 2.18× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 480.0 | 220.0 | 2.18× faster |
| argmax | 1,024 elements | 1,309.5 | 600.0 | 2.18× faster |
| degrees | 3 elements | 391.6 | 179.4 | 2.18× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,750.0 | 800.0 | 2.19× faster |
| greater | 1,024 elements | 726.7 | 332.2 | 2.19× faster |
| Output reuse: sin | 8 × 3, float64 | 460.0 | 210.0 | 2.19× faster |
| Output reuse: cos | 8 × 3, float64 | 460.0 | 210.0 | 2.19× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,490.0 | 680.0 | 2.19× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 26,800.0 | 12,200.0 | 2.20× faster |
| Array method: flatten | 3 elements | 285.0 | 129.7 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,100.0 | 500.0 | 2.20× faster |
| Output reuse: greater equal | 512 × 3, float64 | 880.0 | 400.0 | 2.20× faster |
| integer subtract | 3 elements, int64 | 404.6 | 183.8 | 2.20× faster |
| 2D vector component-wise division | pre-existing rows | 445.9 | 202.5 | 2.20× faster |
| arctan2 | 3 elements | 469.2 | 212.6 | 2.21× faster |
| where(condition): 1d | 8 elements | 420.0 | 190.0 | 2.21× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,950.0 | 9,000.0 | 2.22× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 27,500.0 | 12,400.0 | 2.22× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,100.0 | 5,000.0 | 2.22× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 11,100.0 | 5,000.0 | 2.22× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 900.0 | 2.22× faster |
| Output reuse: sign | 8 × 3, float64 | 400.0 | 180.0 | 2.22× faster |
| integer power | 3 elements, int64 | 403.1 | 181.0 | 2.23× faster |
| Output reuse: ptp | 512 × 3, float64 | 30,910.0 | 13,870.0 | 2.23× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,750.0 | 2.23× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,700.0 | 3,000.0 | 2.23× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,900.0 | 8,900.0 | 2.24× faster |
| Arguments: transpose axes | 8 × 3, float64 | 470.0 | 210.0 | 2.24× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 470.0 | 210.0 | 2.24× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 2,000.0 | 2.25× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 4,050.0 | 1,800.0 | 2.25× faster |
| bitwise and | 3 elements | 424.8 | 188.6 | 2.25× faster |
| integer pow | 3 elements, int64 | 405.6 | 180.0 | 2.25× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 28,200.0 | 12,500.0 | 2.26× faster |
| integer remainder | 3 elements, int64 | 448.2 | 198.5 | 2.26× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,500.0 | 1,550.0 | 2.26× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,470.0 | 650.0 | 2.26× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,600.0 | 9,100.0 | 2.26× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,850.0 | 1,700.0 | 2.26× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,400.0 | 1,500.0 | 2.27× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 1,500.0 | 2.27× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,500.0 | 1,100.0 | 2.27× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,600.0 | 11,700.0 | 2.27× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,990.0 | 1,315.0 | 2.27× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 28,200.0 | 12,400.0 | 2.27× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 27,300.0 | 12,000.0 | 2.27× faster |
| integer greater | 1,024 elements, int64 | 772.2 | 339.3 | 2.28× faster |
| Arguments: stack dtype | 512 × 3, float64 | 5,030.0 | 2,210.0 | 2.28× faster |
| Output reuse: logical not | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,750.0 | 9,100.0 | 2.28× faster |
| integer mod | 3 elements, int64 | 419.8 | 184.1 | 2.28× faster |
| bitwise xor | 3 elements | 425.9 | 186.6 | 2.28× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,800.0 | 2,100.0 | 2.29× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,600.0 | 700.0 | 2.29× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,800.0 | 2,100.0 | 2.29× faster |
| Output reuse: isnan | 512 × 3, float64 | 640.0 | 280.0 | 2.29× faster |
| Output reuse: square | 512 × 3, float64 | 800.0 | 350.0 | 2.29× faster |
| empty like | 1,024 elements | 343.0 | 150.0 | 2.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,950.0 | 2,600.0 | 2.29× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,900.0 | 1,700.0 | 2.29× faster |
| integer less equal | 1,024 elements, int64 | 796.7 | 347.1 | 2.30× faster |
| isinf | 1,024 elements | 768.0 | 334.5 | 2.30× faster |
| frombuffer | 3 elements | 278.5 | 121.0 | 2.30× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 6,000.0 | 2,600.0 | 2.31× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 1,600.0 | 2.31× faster |
| bincount | 3 elements | 481.5 | 207.5 | 2.32× faster |
| rint | 1,024 elements | 805.5 | 347.0 | 2.32× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,660.0 | 715.0 | 2.32× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,650.0 | 710.0 | 2.32× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,600.0 | 2,400.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,100.0 | 900.0 | 2.33× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| sqrt out | 8 elements | 420.0 | 180.0 | 2.33× faster |
| Output reuse: greater | 512 × 3, float64 | 910.0 | 390.0 | 2.33× faster |
| integer greater equal | 1,024 elements, int64 | 793.0 | 339.5 | 2.34× faster |
| integer remainder | 1,024 elements, int64 | 8,706.5 | 3,727.0 | 2.34× faster |
| Output reuse: add | 512 × 3, float64 | 1,030.0 | 440.0 | 2.34× faster |
| matmul | 1,024 elements | 1,097.3 | 468.6 | 2.34× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 27,450.0 | 11,700.0 | 2.35× faster |
| Arguments: bincount weights | 8 elements | 610.0 | 260.0 | 2.35× faster |
| floor | 3 elements | 401.5 | 170.9 | 2.35× faster |
| integer less | 3 elements, int64 | 433.0 | 184.1 | 2.35× faster |
| bitwise or | 3 elements | 442.0 | 187.5 | 2.36× faster |
| ceil | 3 elements | 402.8 | 170.8 | 2.36× faster |
| where(condition): 2d | 8 × 2 | 720.0 | 305.0 | 2.36× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,650.0 | 2.36× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,300.0 | 550.0 | 2.36× faster |
| Output reuse: amax | 512 × 3, float64 | 15,110.0 | 6,385.0 | 2.37× faster |
| squeeze | 1 × 16 × 64 | 380.0 | 160.5 | 2.37× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,900.0 | 2.37× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,900.0 | 2.37× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,600.0 | 2.38× faster |
| integer greater equal | 3 elements, int64 | 410.7 | 172.9 | 2.38× faster |
| around.decimals | 3 elements | 2,645.0 | 1,112.5 | 2.38× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,760.0 | 740.0 | 2.38× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,850.0 | 3,300.0 | 2.38× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 12,850.0 | 5,400.0 | 2.38× faster |
| where(condition): 1d | 512 elements | 2,120.0 | 890.0 | 2.38× faster |
| integer negative | 1,024 elements, int64 | 643.1 | 269.9 | 2.38× faster |
| dot | 1,024 elements | 868.7 | 363.5 | 2.39× faster |
| frombuffer | 1,024 elements | 280.0 | 117.0 | 2.39× faster |
| integer greater | 3 elements, int64 | 408.8 | 170.7 | 2.39× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 28,300.0 | 11,800.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| floor divide | 1,024 elements | 14,561.0 | 6,064.5 | 2.40× faster |
| less equal | 3 elements | 430.7 | 179.0 | 2.41× faster |
| Output reuse: amin | 512 × 3, float64 | 15,340.0 | 6,365.0 | 2.41× faster |
| logical and | 3 elements | 427.0 | 177.1 | 2.41× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 7,000.0 | 2,900.0 | 2.41× faster |
| hypot | 3 elements | 428.8 | 177.4 | 2.42× faster |
| integer less | 1,024 elements, int64 | 809.6 | 334.6 | 2.42× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 21,800.0 | 9,000.0 | 2.42× faster |
| Arguments: astype dtype | 8 × 3, float64 | 400.0 | 165.0 | 2.42× faster |
| integer less equal | 3 elements, int64 | 413.5 | 170.5 | 2.43× faster |
| cumprod | 1,024 elements | 5,276.1 | 2,173.7 | 2.43× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 5,100.0 | 2,100.0 | 2.43× faster |
| integer not equal | 3 elements, int64 | 411.7 | 169.3 | 2.43× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,070.0 | 440.0 | 2.43× faster |
| column stack | 1,024 elements | 3,574.5 | 1,467.5 | 2.44× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,600.0 | 2.44× faster |
| Output reuse: rint | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| iterable | 1,024 elements | 227.0 | 93.0 | 2.44× faster |
| integer equal | 3 elements, int64 | 416.5 | 170.6 | 2.44× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,075.0 | 440.0 | 2.44× faster |
| Output reuse: concatenate | 8 × 3, float64 | 930.0 | 380.0 | 2.45× faster |
| add | 1,024 elements | 822.5 | 335.8 | 2.45× faster |
| copy | 3 elements | 541.5 | 221.0 | 2.45× faster |
| greater | 3 elements | 429.1 | 175.1 | 2.45× faster |
| greater equal | 3 elements | 429.2 | 175.1 | 2.45× faster |
| integer operator.multiply | 3 elements, int64 | 444.9 | 181.4 | 2.45× faster |
| round.decimals | 3 elements | 2,669.0 | 1,088.0 | 2.45× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,900.0 | 8,100.0 | 2.46× faster |
| copysign | 3 elements | 452.5 | 184.0 | 2.46× faster |
| Output reuse: positive | 8 × 3, float64 | 395.0 | 160.0 | 2.47× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,700.0 | 2.47× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,700.0 | 2.47× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,700.0 | 2.47× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,700.0 | 1,900.0 | 2.47× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,700.0 | 1,900.0 | 2.47× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 1,900.0 | 2.47× faster |
| equal | 3 elements | 456.1 | 184.3 | 2.47× faster |
| not equal | 3 elements | 442.0 | 178.5 | 2.48× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,040.0 | 420.0 | 2.48× faster |
| integer operator.add | 3 elements, int64 | 484.6 | 195.6 | 2.48× faster |
| less | 3 elements | 432.8 | 174.3 | 2.48× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,230.0 | 1,300.0 | 2.48× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,800.0 | 7,950.0 | 2.49× faster |
| integer not equal | 1,024 elements, int64 | 782.4 | 313.6 | 2.49× faster |
| Array method: astype | 3 elements | 377.8 | 151.4 | 2.50× faster |
| signbit | 3 elements | 442.0 | 177.0 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 21,750.0 | 8,700.0 | 2.50× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 200.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 500.0 | 200.0 | 2.50× faster |
| in-place power | 3 elements | 500.0 | 200.0 | 2.50× faster |
| Output reuse: sqrt | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| Output reuse: floor | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| Output reuse: isnan | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| isnan | 3 elements | 437.0 | 174.5 | 2.50× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,300.0 | 2,900.0 | 2.52× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,800.0 | 1,900.0 | 2.53× faster |
| isinf | 3 elements | 436.5 | 172.5 | 2.53× faster |
| isfinite | 3 elements | 438.0 | 172.5 | 2.54× faster |
| operator.left shift | 3 elements | 479.0 | 188.0 | 2.55× faster |
| minimum | 3 elements | 429.0 | 168.3 | 2.55× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 5,100.0 | 2,000.0 | 2.55× faster |
| logical or | 1,024 elements | 1,637.7 | 641.1 | 2.55× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 28,100.0 | 11,000.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,600.0 | 1,800.0 | 2.56× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,800.0 | 2.56× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,600.0 | 2.56× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,600.0 | 2.56× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 4,100.0 | 1,600.0 | 2.56× faster |
| Output reuse: abs | 8 × 3, float64 | 410.0 | 160.0 | 2.56× faster |
| Output reuse: invert | 8 × 3, int64 | 410.0 | 160.0 | 2.56× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 27,950.0 | 10,900.0 | 2.56× faster |
| operator.floordiv | 3 elements | 500.1 | 195.0 | 2.56× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,800.0 | 2,650.0 | 2.57× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,800.0 | 8,100.0 | 2.57× faster |
| operator.right shift | 3 elements | 479.4 | 186.6 | 2.57× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,400.0 | 2,100.0 | 2.57× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,500.0 | 1,750.0 | 2.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 700.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,800.0 | 700.0 | 2.57× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 900.0 | 350.0 | 2.57× faster |
| reshape | 1,024 elements | 754.0 | 293.0 | 2.57× faster |
| logical not | 1,024 elements | 1,225.3 | 476.0 | 2.57× faster |
| maximum | 3 elements | 429.0 | 166.5 | 2.58× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 28,100.0 | 10,900.0 | 2.58× faster |
| Output reuse: remainder | 8 × 3, float64 | 980.0 | 380.0 | 2.58× faster |
| interp.unordered | 1,024 elements | 39,156.5 | 15,182.5 | 2.58× faster |
| arccos | 3 elements | 409.6 | 158.8 | 2.58× faster |
| operator.matmul | 1,024 elements | 1,113.0 | 431.5 | 2.58× faster |
| transpose | 16 × 64 | 418.5 | 162.0 | 2.58× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 11,900.0 | 4,600.0 | 2.59× faster |
| positive | 3 elements | 389.7 | 150.6 | 2.59× faster |
| tan | 3 elements | 397.8 | 153.2 | 2.60× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,600.0 | 1,000.0 | 2.60× faster |
| Output reuse: not equal | 512 × 3, float64 | 910.0 | 350.0 | 2.60× faster |
| sin | 3 elements | 390.7 | 150.0 | 2.60× faster |
| integer operator.subtract | 3 elements, int64 | 450.9 | 172.9 | 2.61× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 21,150.0 | 8,100.0 | 2.61× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 1,800.0 | 2.61× faster |
| nanmax | 1,024 elements, finite/NaN | 3,348.5 | 1,281.5 | 2.61× faster |
| bitwise not | 3 elements | 392.2 | 149.8 | 2.62× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,500.0 | 2,100.0 | 2.62× faster |
| integer operator.less | 1,024 elements, int64 | 837.7 | 319.7 | 2.62× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 27,000.0 | 10,300.0 | 2.62× faster |
| integer equal | 1,024 elements, int64 | 759.8 | 289.6 | 2.62× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 4,200.0 | 1,600.0 | 2.62× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 2,100.0 | 800.0 | 2.62× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,600.0 | 2.62× faster |
| Output reuse: negative | 8 × 3, float64 | 420.0 | 160.0 | 2.62× faster |
| Output reuse: ceil | 8 × 3, float64 | 420.0 | 160.0 | 2.62× faster |
| nanmin | 1,024 elements, finite/NaN | 3,415.0 | 1,300.0 | 2.63× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 27,850.0 | 10,600.0 | 2.63× faster |
| linspace: dtype=float64 | 512 samples | 6,610.0 | 2,515.0 | 2.63× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,945.0 | 1,500.0 | 2.63× faster |
| fmax | 3 elements | 484.5 | 184.0 | 2.63× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,850.0 | 700.0 | 2.64× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,700.0 | 2.65× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,300.0 | 2,000.0 | 2.65× faster |
| invert | 3 elements | 392.8 | 148.1 | 2.65× faster |
| inner | 1,024 elements | 1,138.5 | 429.0 | 2.65× faster |
| bitwise invert | 3 elements | 394.4 | 148.6 | 2.65× faster |
| Output reuse: sign | 512 × 3, float64 | 1,460.0 | 550.0 | 2.65× faster |
| squared length | 1,024 elements | 923.2 | 347.6 | 2.66× faster |
| nonzero | 3 elements | 608.0 | 228.5 | 2.66× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,350.0 | 9,900.0 | 2.66× faster |
| shape | 1,024 elements | 233.0 | 87.5 | 2.66× faster |
| sign | 3 elements | 400.6 | 150.3 | 2.67× faster |
| where(condition): 2d | 512 × 2 | 6,785.0 | 2,545.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,800.0 | 1,800.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 2,100.0 | 2.67× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 27,200.0 | 10,200.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 1,800.0 | 2.67× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 1,800.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| Output reuse: isinf | 8 × 3, float64 | 400.0 | 150.0 | 2.67× faster |
| Output reuse: isfinite | 8 × 3, float64 | 400.0 | 150.0 | 2.67× faster |
| Output reuse: signbit | 8 × 3, float64 | 400.0 | 150.0 | 2.67× faster |
| cos | 3 elements | 403.3 | 151.2 | 2.67× faster |
| concatenate | 1,024 elements | 1,356.5 | 508.5 | 2.67× faster |
| operator.divmod | 3 elements | 1,275.4 | 477.0 | 2.67× faster |
| Arguments: searchsorted right | 512 elements | 1,070.0 | 400.0 | 2.68× faster |
| 2D vector absolute value | pre-existing rows | 375.7 | 140.3 | 2.68× faster |
| logical xor | 1,024 elements | 2,115.3 | 789.4 | 2.68× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 12,600.0 | 4,700.0 | 2.68× faster |
| atleast 1d | 3 elements | 295.0 | 110.0 | 2.68× faster |
| fmin | 3 elements | 481.5 | 179.5 | 2.68× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,100.0 | 1,900.0 | 2.68× faster |
| transpose | 1 × 3 | 435.0 | 162.0 | 2.69× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 4,300.0 | 1,600.0 | 2.69× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 4,300.0 | 1,600.0 | 2.69× faster |
| concatenate | 3 elements | 794.5 | 295.0 | 2.69× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,000.0 | 7,050.0 | 2.70× faster |
| integer operator.power | 3 elements, int64 | 444.4 | 164.4 | 2.70× faster |
| integer operator.greater | 1,024 elements, int64 | 872.2 | 322.6 | 2.70× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,600.0 | 1,700.0 | 2.71× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,600.0 | 1,700.0 | 2.71× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,700.0 | 2.71× faster |
| atleast 1d | 1,024 elements | 295.0 | 109.0 | 2.71× faster |
| integer divmod | 3 elements, int64 | 1,139.6 | 420.6 | 2.71× faster |
| result type | 3 elements | 214.9 | 79.2 | 2.71× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 700.0 | 2.71× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 700.0 | 2.71× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,375.0 | 875.0 | 2.71× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,900.0 | 700.0 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,900.0 | 700.0 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,900.0 | 700.0 | 2.71× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,800.0 | 1,400.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,900.0 | 700.0 | 2.71× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,600.0 | 6,850.0 | 2.72× faster |
| integer operator.less equal | 1,024 elements, int64 | 876.0 | 321.8 | 2.72× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,900.0 | 1,800.0 | 2.72× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,900.0 | 1,800.0 | 2.72× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 640.0 | 235.0 | 2.72× faster |
| result type | 1,024 elements | 216.0 | 79.2 | 2.73× faster |
| integer operator.negative | 1,024 elements, int64 | 708.0 | 259.2 | 2.73× faster |
| Arguments: tobytes order | 8 × 3, float64 | 410.0 | 150.0 | 2.73× faster |
| Output reuse: equal | 512 × 3, float64 | 930.0 | 340.0 | 2.74× faster |
| Output reuse: less | 512 × 3, float64 | 930.0 | 340.0 | 2.74× faster |
| atleast 2d | 1,024 elements | 543.0 | 198.5 | 2.74× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,200.0 | 1,900.0 | 2.74× faster |
| integer operator.remainder | 3 elements, int64 | 464.7 | 169.2 | 2.75× faster |
| count nonzero | 3 elements | 310.5 | 113.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,950.0 | 1,800.0 | 2.75× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 2,200.0 | 800.0 | 2.75× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 550.0 | 200.0 | 2.75× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 550.0 | 200.0 | 2.75× faster |
| in-place floor divide | 3 elements | 1,100.0 | 400.0 | 2.75× faster |
| integer minimum | 3 elements, int64 | 419.8 | 152.5 | 2.75× faster |
| atleast 2d | 3 elements | 546.5 | 198.5 | 2.75× faster |
| diagonal | 32 × 32 | 731.0 | 265.5 | 2.75× faster |
| integer operator.greater equal | 1,024 elements, int64 | 885.3 | 321.0 | 2.76× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,900.0 | 2,500.0 | 2.76× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,800.0 | 2,100.0 | 2.76× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 1,700.0 | 2.76× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,500.0 | 5,600.0 | 2.77× faster |
| operator.xor | 3 elements | 481.5 | 173.5 | 2.78× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 27,200.0 | 9,800.0 | 2.78× faster |
| 3D vector absolute value | pre-existing rows | 388.0 | 139.7 | 2.78× faster |
| Arguments: interp period | 512 elements | 20,525.0 | 7,390.0 | 2.78× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,500.0 | 900.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,900.0 | 3,200.0 | 2.78× faster |
| shape | 3 elements | 245.0 | 88.0 | 2.78× faster |
| Array method: copy | 1,024 elements | 535.5 | 192.3 | 2.78× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,900.0 | 1,400.0 | 2.79× faster |
| isnan | 1,024 elements | 741.5 | 265.5 | 2.79× faster |
| integer abs | 3 elements, int64 | 374.0 | 133.8 | 2.80× faster |
| integer operator.bitwise or | 3 elements, int64 | 465.1 | 166.3 | 2.80× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,600.0 | 2,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 2,000.0 | 2.80× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 2,100.0 | 750.0 | 2.80× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 2,100.0 | 750.0 | 2.80× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,400.0 | 500.0 | 2.80× faster |
| integer positive | 3 elements, int64 | 388.7 | 138.8 | 2.80× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 448.0 | 158.5 | 2.83× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,800.0 | 2,050.0 | 2.83× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,700.0 | 600.0 | 2.83× faster |
| diagonal | 1 × 3 | 754.0 | 265.5 | 2.84× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,400.0 | 1,900.0 | 2.84× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,900.0 | 2.84× faster |
| integer maximum | 3 elements, int64 | 428.4 | 150.5 | 2.85× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 1,650.0 | 2.85× faster |
| integer negative | 3 elements, int64 | 396.1 | 139.0 | 2.85× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,700.0 | 2,000.0 | 2.85× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,700.0 | 2,000.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 2,000.0 | 700.0 | 2.86× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 6,000.0 | 2,100.0 | 2.86× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,920.0 | 1,720.0 | 2.86× faster |
| integer operator.bitwise and | 3 elements, int64 | 460.1 | 160.8 | 2.86× faster |
| Output reuse: fabs | 8 × 3, float64 | 430.0 | 150.0 | 2.87× faster |
| unravel index | 3 elements | 970.0 | 338.0 | 2.87× faster |
| reshape | 3 elements | 768.0 | 267.5 | 2.87× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,750.0 | 2,000.0 | 2.88× faster |
| absolute | 3 elements | 404.7 | 140.7 | 2.88× faster |
| abs | 3 elements | 405.4 | 140.9 | 2.88× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,765.0 | 960.0 | 2.88× faster |
| invert | 1,024 elements | 1,072.6 | 372.2 | 2.88× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,900.0 | 1,700.0 | 2.88× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,900.0 | 1,700.0 | 2.88× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,750.0 | 1,300.0 | 2.88× faster |
| Array method: flatten | 1,024 elements | 555.3 | 192.4 | 2.89× faster |
| squared distance | 1,024 elements | 1,959.9 | 677.9 | 2.89× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,500.0 | 1,900.0 | 2.89× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,500.0 | 1,900.0 | 2.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,450.0 | 500.0 | 2.90× faster |
| bitwise invert | 1,024 elements | 1,073.9 | 369.3 | 2.91× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 550.0 | 2.91× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,900.0 | 650.0 | 2.92× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,900.0 | 650.0 | 2.92× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,900.0 | 650.0 | 2.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,800.0 | 1,300.0 | 2.92× faster |
| Output reuse: invert | 512 × 3, int64 | 1,170.0 | 400.0 | 2.92× faster |
| linspace: retstep=True | 512 samples | 6,045.0 | 2,065.0 | 2.93× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,050.0 | 700.0 | 2.93× faster |
| sqrt | 3 elements | 384.3 | 131.2 | 2.93× faster |
| 3D vector unary plus | pre-existing rows | 395.8 | 134.5 | 2.94× faster |
| divide | 3 elements | 418.2 | 142.1 | 2.94× faster |
| 2D vector unary plus | pre-existing rows | 395.6 | 134.4 | 2.94× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,800.0 | 2.94× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,185.0 | 1,420.0 | 2.95× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,600.0 | 1,900.0 | 2.95× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,600.0 | 1,900.0 | 2.95× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,600.0 | 1,900.0 | 2.95× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,600.0 | 1,900.0 | 2.95× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,600.0 | 1,900.0 | 2.95× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,180.0 | 400.0 | 2.95× faster |
| integer operator.not equal | 3 elements, int64 | 452.0 | 152.9 | 2.96× faster |
| integer operator.less equal | 3 elements, int64 | 452.6 | 153.0 | 2.96× faster |
| linspace: dtype=int64 | 512 samples | 8,320.0 | 2,810.0 | 2.96× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,850.0 | 1,300.0 | 2.96× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,400.0 | 2,160.0 | 2.96× faster |
| integer operator.not equal | 1,024 elements, int64 | 825.0 | 278.0 | 2.97× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 950.0 | 320.0 | 2.97× faster |
| linspace: dtype=bool | 512 samples | 7,875.0 | 2,650.0 | 2.97× faster |
| integer operator.less | 3 elements, int64 | 453.3 | 152.5 | 2.97× faster |
| Array protocol: contains | 1,024 int64 elements | 2,395.2 | 805.3 | 2.97× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,800.0 | 4,300.0 | 2.98× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 685.0 | 230.0 | 2.98× faster |
| integer operator.greater | 3 elements, int64 | 455.7 | 153.0 | 2.98× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,300.0 | 4,800.0 | 2.98× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,750.0 | 2,600.0 | 2.98× faster |
| true divide | 3 elements | 409.7 | 137.4 | 2.98× faster |
| variable-count repeat | 512 elements, float64, reversed | 17,000.0 | 5,700.0 | 2.98× faster |
| bitwise not | 1,024 elements | 1,107.4 | 371.0 | 2.98× faster |
| variable-count repeat | 512 elements, int64, reversed | 17,400.0 | 5,800.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,200.0 | 400.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,200.0 | 400.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,200.0 | 400.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,200.0 | 400.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,700.0 | 1,900.0 | 3.00× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,400.0 | 4,800.0 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,500.0 | 3.00× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 600.0 | 3.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,100.0 | 700.0 | 3.00× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| Output reuse: fmax | 8 × 3, float64 | 660.0 | 220.0 | 3.00× faster |
| integer subtract | 1,024 elements, int64 | 1,088.1 | 360.3 | 3.02× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,000.0 | 4,300.0 | 3.02× faster |
| Output reuse: divide | 8 × 3, float64 | 635.0 | 210.0 | 3.02× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,480.0 | 820.0 | 3.02× faster |
| variable-count repeat | 512 elements, int64, contiguous | 16,100.0 | 5,300.0 | 3.04× faster |
| integer operator.equal | 3 elements, int64 | 462.8 | 152.3 | 3.04× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,600.0 | 2,500.0 | 3.04× faster |
| random.rand | 1,024 elements | 7,437.0 | 2,437.0 | 3.05× faster |
| integer operator.greater equal | 3 elements, int64 | 466.5 | 152.8 | 3.05× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,810.0 | 920.0 | 3.05× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,500.0 | 1,800.0 | 3.06× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.0 | 1,800.0 | 3.06× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,400.0 | 4,700.0 | 3.06× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 1,500.0 | 3.07× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,600.0 | 1,500.0 | 3.07× faster |
| flip | 3 elements | 509.5 | 166.0 | 3.07× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,300.0 | 1,400.0 | 3.07× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,450.0 | 4,700.0 | 3.07× faster |
| logical not | 3 elements | 392.9 | 127.7 | 3.08× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 4,000.0 | 1,300.0 | 3.08× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,220.0 | 720.0 | 3.08× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,700.0 | 1,200.0 | 3.08× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,480.0 | 480.0 | 3.08× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 550.0 | 3.09× faster |
| Output reuse: add | 8 × 3, float64 | 650.0 | 210.0 | 3.10× faster |
| fmin.different | 3 elements | 441.5 | 142.5 | 3.10× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,550.0 | 500.0 | 3.10× faster |
| negative | 3 elements | 420.3 | 135.2 | 3.11× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,300.0 | 1,700.0 | 3.12× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,700.0 | 3.12× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,340.0 | 750.0 | 3.12× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,500.0 | 800.0 | 3.12× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,750.0 | 1,200.0 | 3.12× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,700.0 | 1,500.0 | 3.13× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 690.0 | 220.0 | 3.14× faster |
| unique: return counts | 512 elements | 14,525.0 | 4,630.0 | 3.14× faster |
| array equal | 3 elements | 1,443.5 | 460.0 | 3.14× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,130.0 | 360.0 | 3.14× faster |
| flip | 1,024 elements | 508.5 | 162.0 | 3.14× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,409.3 | 448.6 | 3.14× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,400.0 | 1,400.0 | 3.14× faster |
| Output reuse: clip | 8 × 3, float64 | 1,980.0 | 630.0 | 3.14× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,300.0 | 2,000.0 | 3.15× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 4,100.0 | 1,300.0 | 3.15× faster |
| integer operator.invert | 3 elements, int64 | 397.3 | 125.9 | 3.16× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,050.0 | 1,600.0 | 3.16× faster |
| argmin | 1,024 elements | 1,345.0 | 426.0 | 3.16× faster |
| integer operator.equal | 1,024 elements, int64 | 854.4 | 270.6 | 3.16× faster |
| Output reuse: fmin | 8 × 3, float64 | 695.0 | 220.0 | 3.16× faster |
| fliplr | 3 elements | 424.0 | 134.0 | 3.16× faster |
| integer operator.positive | 3 elements, int64 | 427.4 | 135.0 | 3.17× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 1,800.0 | 3.17× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,750.0 | 1,500.0 | 3.17× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,700.0 | 1,800.0 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 13,000.0 | 4,100.0 | 3.17× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,400.0 | 1,700.0 | 3.18× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,700.0 | 3.18× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,700.0 | 3.18× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,050.0 | 4,100.0 | 3.18× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,515.0 | 790.0 | 3.18× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 5,100.0 | 1,600.0 | 3.19× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,265.0 | 710.0 | 3.19× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,000.0 | 4,700.0 | 3.19× faster |
| Output reuse: argmax | 8 × 3, float64 | 990.0 | 310.0 | 3.19× faster |
| Array method: prod | 3 elements | 757.0 | 237.0 | 3.19× faster |
| frombuffer.offset | 1,024 elements | 591.5 | 185.0 | 3.20× faster |
| frombuffer.offset | 3 elements | 579.0 | 181.0 | 3.20× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 500.0 | 3.20× faster |
| round.decimals | 1,024 elements | 4,230.5 | 1,321.0 | 3.20× faster |
| indices | 32 × 32 | 4,251.0 | 1,326.5 | 3.20× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,450.0 | 1,700.0 | 3.21× faster |
| squeeze | 1 × 3 | 376.0 | 117.0 | 3.21× faster |
| integer operator.invert | 1,024 elements, int64 | 1,071.6 | 333.2 | 3.22× faster |
| bitwise and | 1,024 elements | 1,102.5 | 342.4 | 3.22× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 1,800.0 | 3.22× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,800.0 | 1,800.0 | 3.22× faster |
| Arguments: index range | 512 × 3, float64 | 28,500.0 | 8,835.0 | 3.23× faster |
| column stack | 3 elements | 2,218.0 | 687.0 | 3.23× faster |
| bool | scalar 1,024 | 289.0 | 89.5 | 3.23× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,300.0 | 3.23× faster |
| where | 1,024 elements | 2,374.4 | 733.8 | 3.24× faster |
| bool | scalar 3 | 288.5 | 89.0 | 3.24× faster |
| diag | 3 elements | 1,200.0 | 370.0 | 3.24× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 5,200.0 | 1,600.0 | 3.25× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,850.0 | 1,800.0 | 3.25× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,900.0 | 1,200.0 | 3.25× faster |
| Output reuse: subtract | 8 × 3, float64 | 650.0 | 200.0 | 3.25× faster |
| Output reuse: multiply | 8 × 3, float64 | 650.0 | 200.0 | 3.25× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,200.0 | 1,900.0 | 3.26× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 6,200.0 | 1,900.0 | 3.26× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,210.0 | 1,290.0 | 3.26× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,900.0 | 1,500.0 | 3.27× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,900.0 | 1,500.0 | 3.27× faster |
| Output reuse: argmin | 8 × 3, float64 | 980.0 | 300.0 | 3.27× faster |
| fliplr | 1,024 elements | 422.0 | 129.0 | 3.27× faster |
| integer operator.absolute | 3 elements, int64 | 396.7 | 121.0 | 3.28× faster |
| bitwise xor | 1,024 elements | 1,124.9 | 343.0 | 3.28× faster |
| integer operator.negative | 3 elements, int64 | 417.5 | 127.3 | 3.28× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 5,250.0 | 1,600.0 | 3.28× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,300.0 | 700.0 | 3.29× faster |
| random.rand | 3 elements | 708.5 | 215.5 | 3.29× faster |
| divmod | 1,024 elements | 14,761.0 | 4,488.4 | 3.29× faster |
| array equal | 1,024 elements | 2,173.5 | 660.5 | 3.29× faster |
| integer divmod | 1,024 elements, int64 | 9,019.8 | 2,738.3 | 3.29× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 1,700.0 | 3.29× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,600.0 | 1,700.0 | 3.29× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,600.0 | 1,700.0 | 3.29× faster |
| copy | 1,024 elements | 947.5 | 287.5 | 3.30× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,500.0 | 4,700.0 | 3.30× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,600.0 | 2,000.0 | 3.30× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,650.0 | 500.0 | 3.30× faster |
| array equiv | 3 elements | 1,893.0 | 573.0 | 3.30× faster |
| operator.divmod | 1,024 elements | 8,814.9 | 2,664.6 | 3.31× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,675.0 | 1,110.0 | 3.31× faster |
| bincount | 1,024 elements | 1,616.0 | 487.5 | 3.31× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 6,300.0 | 1,900.0 | 3.32× faster |
| linspace: endpoint=False | 512 samples | 5,240.0 | 1,580.0 | 3.32× faster |
| take | 1,024 elements | 4,731.0 | 1,424.0 | 3.32× faster |
| 3D vector negation | pre-existing rows | 409.7 | 123.3 | 3.32× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,650.0 | 1,700.0 | 3.32× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,300.0 | 4,600.0 | 3.33× faster |
| square | 1,024 elements | 890.0 | 267.5 | 3.33× faster |
| vstack | 1,024 elements | 3,253.0 | 976.5 | 3.33× faster |
| around.decimals | 1,024 elements | 4,277.5 | 1,283.5 | 3.33× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 450.0 | 3.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 2,000.0 | 600.0 | 3.33× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 450.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 6,000.0 | 1,800.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 2,000.0 | 600.0 | 3.33× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 2,000.0 | 600.0 | 3.33× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,700.0 | 2,000.0 | 3.35× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,700.0 | 2,000.0 | 3.35× faster |
| Output reuse: copysign | 8 × 3, float64 | 670.0 | 200.0 | 3.35× faster |
| isclose | 1,024 elements | 19,950.5 | 5,943.0 | 3.36× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 1,400.0 | 3.36× faster |
| 2D vector negation | pre-existing rows | 412.9 | 122.7 | 3.37× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,150.0 | 4,200.0 | 3.37× faster |
| diag | 32 elements | 1,630.0 | 483.5 | 3.37× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,400.0 | 1,600.0 | 3.38× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,100.0 | 2,100.0 | 3.38× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,420.0 | 420.0 | 3.38× faster |
| vstack | 3 elements | 2,400.0 | 709.5 | 3.38× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,455.0 | 430.0 | 3.38× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,100.0 | 1,800.0 | 3.39× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,250.0 | 4,200.0 | 3.39× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,535.0 | 2,810.0 | 3.39× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,900.0 | 3,800.0 | 3.39× faster |
| Array protocol: reversed | 1,024 int64 elements | 33,687.0 | 9,921.2 | 3.40× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,100.0 | 1,500.0 | 3.40× faster |
| Output reuse: maximum | 8 × 3, float64 | 680.0 | 200.0 | 3.40× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,430.0 | 420.0 | 3.40× faster |
| Array method: prod | 1,024 elements | 1,913.0 | 561.5 | 3.41× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,510.0 | 1,030.0 | 3.41× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,350.0 | 4,500.0 | 3.41× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,800.0 | 1,700.0 | 3.41× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,100.0 | 1,200.0 | 3.42× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 4,100.0 | 1,200.0 | 3.42× faster |
| Array method: min | 3 elements | 649.3 | 190.0 | 3.42× faster |
| moveaxis | 16 × 64 | 2,480.5 | 725.5 | 3.42× faster |
| Array method: max | 3 elements | 658.9 | 192.7 | 3.42× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,800.0 | 1,400.0 | 3.43× faster |
| bitwise or | 1,024 elements | 1,189.0 | 346.3 | 3.43× faster |
| Arguments: fromiter count | 512 Python integers | 8,710.0 | 2,535.0 | 3.44× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,100.0 | 4,100.0 | 3.44× faster |
| moveaxis | 1 × 3 | 2,396.5 | 696.5 | 3.44× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,480.0 | 720.0 | 3.44× faster |
| sort | 3 elements, non-monotonic | 1,073.0 | 311.5 | 3.44× faster |
| arange | 3 elements | 467.1 | 135.5 | 3.45× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,450.0 | 420.0 | 3.45× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,280.0 | 370.0 | 3.46× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,150.0 | 3,800.0 | 3.46× faster |
| random.uniform | 1,024 elements | 9,452.5 | 2,731.0 | 3.46× faster |
| Array method: all | 1,024 elements | 2,522.3 | 728.5 | 3.46× faster |
| count nonzero | 1,024 elements | 1,051.0 | 303.5 | 3.46× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,600.0 | 1,900.0 | 3.47× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,600.0 | 1,900.0 | 3.47× faster |
| Arguments: index range | 8 × 3, float64 | 2,295.0 | 660.0 | 3.48× faster |
| integer floor divide | 1,024 elements, int64 | 7,731.2 | 2,220.0 | 3.48× faster |
| eye | 32 × 32 | 1,610.0 | 462.0 | 3.48× faster |
| Array protocol: iter | 1,024 int64 elements | 33,688.0 | 9,649.1 | 3.49× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,199.1 | 342.8 | 3.50× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,600.0 | 1,600.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,000.0 | 2,000.0 | 3.50× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,600.0 | 3,600.0 | 3.50× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 400.0 | 3.50× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,100.0 | 600.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D vector addition | indexed row, tuple as right operand | 998.5 | 285.2 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,400.0 | 2,100.0 | 3.52× faster |
| Output reuse: minimum | 8 × 3, float64 | 670.0 | 190.0 | 3.53× faster |
| integer multiply | 1,024 elements, int64 | 1,114.5 | 316.0 | 3.53× faster |
| diff | 3 elements | 2,007.5 | 569.0 | 3.53× faster |
| fromiter | 1,024 elements | 18,053.5 | 5,112.0 | 3.53× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,500.0 | 4,100.0 | 3.54× faster |
| Output reuse: positive | 512 × 3, float64 | 920.0 | 260.0 | 3.54× faster |
| isneginf | 1,024 elements | 2,176.0 | 614.5 | 3.54× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,245.0 | 350.0 | 3.56× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,300.0 | 2,050.0 | 3.56× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 988.6 | 277.2 | 3.57× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 387.0 | 108.5 | 3.57× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 13,200.0 | 3,700.0 | 3.57× faster |
| vecdot | 1,024 elements | 1,077.5 | 302.0 | 3.57× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,850.0 | 3,600.0 | 3.57× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,850.0 | 3,600.0 | 3.57× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,000.0 | 1,400.0 | 3.57× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,645.0 | 1,020.0 | 3.57× faster |
| operator.floordiv | 1,024 elements | 8,303.0 | 2,320.3 | 3.58× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,800.0 | 1,900.0 | 3.58× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 2,150.0 | 600.0 | 3.58× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,058.8 | 295.2 | 3.59× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,042.2 | 290.3 | 3.59× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,910.0 | 810.0 | 3.59× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 7,610.0 | 2,115.0 | 3.60× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,800.0 | 500.0 | 3.60× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 500.0 | 3.60× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,310.0 | 640.0 | 3.61× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 1,010.5 | 279.9 | 3.61× faster |
| ix  | 1,024 elements | 2,118.5 | 586.2 | 3.61× faster |
| 2D vector addition | indexed row, tuple as left operand | 998.9 | 276.1 | 3.62× faster |
| Array method: sum | 1,024 elements | 951.7 | 262.6 | 3.62× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,160.0 | 320.0 | 3.62× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 1,003.5 | 275.7 | 3.64× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 982.9 | 269.7 | 3.64× faster |
| Output reuse: sum | 512 × 3, float64 | 6,850.0 | 1,875.0 | 3.65× faster |
| ptp | 1,024 elements | 2,964.0 | 810.0 | 3.66× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,600.0 | 1,800.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,600.0 | 1,800.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,031.9 | 281.3 | 3.67× faster |
| trace | 32 × 32 | 1,269.0 | 345.0 | 3.68× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 700.0 | 190.0 | 3.68× faster |
| array equiv | 1,024 elements | 2,681.5 | 727.5 | 3.69× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,900.0 | 1,600.0 | 3.69× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,770.0 | 480.0 | 3.69× faster |
| integer absolute | 3 elements, int64 | 493.1 | 133.7 | 3.69× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,140.0 | 3,560.0 | 3.69× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 981.3 | 265.5 | 3.70× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 1,014.3 | 274.2 | 3.70× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,850.0 | 500.0 | 3.70× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,051.0 | 284.0 | 3.70× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,012.2 | 273.5 | 3.70× faster |
| intp | scalar 1,024 | 324.5 | 87.5 | 3.71× faster |
| cumsum | 1,024 elements | 4,369.5 | 1,176.5 | 3.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,600.0 | 4,200.0 | 3.71× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,037.2 | 279.2 | 3.71× faster |
| broadcast arrays | 1,024 elements | 1,345.5 | 362.0 | 3.72× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,022.0 | 274.9 | 3.72× faster |
| int64 | scalar 3 | 327.5 | 88.0 | 3.72× faster |
| Output reuse: not equal | 8 × 3, float64 | 670.0 | 180.0 | 3.72× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 4,100.0 | 1,100.0 | 3.73× faster |
| distance | 1,024 elements | 2,721.6 | 730.0 | 3.73× faster |
| allclose | 1,024 elements | 22,332.0 | 5,987.5 | 3.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,600.0 | 1,500.0 | 3.73× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,050.2 | 280.6 | 3.74× faster |
| clip | 1,024 elements | 2,753.4 | 734.5 | 3.75× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,500.0 | 400.0 | 3.75× faster |
| in-place left shift | 1,024 elements | 1,500.0 | 400.0 | 3.75× faster |
| broadcast arrays | 3 elements | 1,320.5 | 351.5 | 3.76× faster |
| intp | scalar 3 | 325.5 | 86.5 | 3.76× faster |
| sign | 1,024 elements | 1,636.6 | 434.7 | 3.76× faster |
| flatnonzero | 3 elements | 1,197.5 | 317.5 | 3.77× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,660.0 | 970.0 | 3.77× faster |
| Output reuse: equal | 8 × 3, float64 | 680.0 | 180.0 | 3.78× faster |
| Output reuse: less equal | 8 × 3, float64 | 680.0 | 180.0 | 3.78× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,500.0 | 4,100.0 | 3.78× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,815.0 | 480.0 | 3.78× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 3,255.0 | 860.0 | 3.78× faster |
| int64 | scalar 1,024 | 327.5 | 86.5 | 3.79× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,500.0 | 1,450.0 | 3.79× faster |
| rollaxis | 1 × 3 | 749.5 | 197.5 | 3.79× faster |
| eye | 2 × 2 | 1,343.0 | 353.5 | 3.80× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,900.0 | 500.0 | 3.80× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,900.0 | 500.0 | 3.80× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,900.0 | 500.0 | 3.80× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,700.0 | 1,500.0 | 3.80× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,900.0 | 500.0 | 3.80× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,900.0 | 500.0 | 3.80× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,900.0 | 500.0 | 3.80× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,900.0 | 500.0 | 3.80× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,900.0 | 500.0 | 3.80× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,900.0 | 500.0 | 3.80× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,900.0 | 500.0 | 3.80× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,900.0 | 500.0 | 3.80× faster |
| in-place right shift | 1,024 elements | 1,900.0 | 500.0 | 3.80× faster |
| integer add | 1,024 elements, int64 | 1,222.3 | 321.5 | 3.80× faster |
| Arguments: searchsorted right | 8 elements | 1,065.0 | 280.0 | 3.80× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,670.0 | 700.0 | 3.81× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,500.0 | 1,700.0 | 3.82× faster |
| Output reuse: greater | 8 × 3, float64 | 670.0 | 175.0 | 3.83× faster |
| Output reuse: greater equal | 8 × 3, float64 | 670.0 | 175.0 | 3.83× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,203.0 | 313.9 | 3.83× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 16,100.0 | 4,200.0 | 3.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 2,300.0 | 600.0 | 3.83× faster |
| Output reuse: less | 8 × 3, float64 | 690.0 | 180.0 | 3.83× faster |
| rollaxis | 16 × 64 | 753.0 | 196.0 | 3.84× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 1,300.0 | 3.85× faster |
| divmod | 3 elements | 1,270.5 | 329.8 | 3.85× faster |
| amax | 1,024 elements | 1,614.0 | 418.5 | 3.86× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,700.0 | 700.0 | 3.86× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,700.0 | 700.0 | 3.86× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,700.0 | 700.0 | 3.86× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 1,500.0 | 3.87× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,725.0 | 2,515.0 | 3.87× faster |
| ix  | 3 elements | 2,198.2 | 567.5 | 3.87× faster |
| arange | 1,024 elements | 788.3 | 203.5 | 3.87× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 3,100.0 | 800.0 | 3.88× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,200.0 | 1,600.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,000.0 | 1,800.0 | 3.89× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,400.0 | 1,900.0 | 3.89× faster |
| determinant | 32 × 32 | 10,529.5 | 2,700.0 | 3.90× faster |
| Output reuse: cumsum | 512 × 3, float64 | 6,760.0 | 1,730.0 | 3.91× faster |
| copysign | 1,024 elements | 2,879.0 | 736.5 | 3.91× faster |
| Array protocol: iter | 3 int64 elements | 613.0 | 156.8 | 3.91× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,700.0 | 1,200.0 | 3.92× faster |
| Arguments: take clip | 8 × 3, float64 | 1,175.0 | 300.0 | 3.92× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,585.0 | 660.0 | 3.92× faster |
| unique: return index | 512 elements | 16,915.0 | 4,310.0 | 3.92× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,500.0 | 1,400.0 | 3.93× faster |
| take | 3 elements | 1,053.5 | 268.0 | 3.93× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,600.0 | 3,200.0 | 3.94× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,700.0 | 1,700.0 | 3.94× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,225.9 | 310.8 | 3.94× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,775.0 | 450.0 | 3.94× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 710.0 | 180.0 | 3.94× faster |
| Output reuse: left shift | 8 × 3, int64 | 710.0 | 180.0 | 3.94× faster |
| 2D vector addition | existing row, tuple as right operand | 779.6 | 197.5 | 3.95× faster |
| positive | 1,024 elements | 855.8 | 216.8 | 3.95× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,350.0 | 1,100.0 | 3.95× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 12,700.0 | 3,200.0 | 3.97× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,700.0 | 1,430.0 | 3.99× faster |
| identity | 2 × 2 | 1,594.5 | 399.5 | 3.99× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,600.0 | 1,900.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 1,400.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,800.0 | 700.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,600.0 | 400.0 | 4.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,800.0 | 450.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,200.0 | 300.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,200.0 | 300.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,200.0 | 300.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,200.0 | 300.0 | 4.00× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,200.0 | 300.0 | 4.00× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 776.8 | 193.8 | 4.01× faster |
| operator.xor | 1,024 elements | 1,316.4 | 328.1 | 4.01× faster |
| stack | 1,024 elements | 3,187.3 | 793.3 | 4.02× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 20,900.0 | 5,200.0 | 4.02× faster |
| amin | 1,024 elements | 1,596.2 | 396.9 | 4.02× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 7,650.0 | 1,900.0 | 4.03× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,250.0 | 310.0 | 4.03× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,190.4 | 295.2 | 4.03× faster |
| 3D vector addition | existing row, tuple as right operand | 810.8 | 200.8 | 4.04× faster |
| trace | 1 × 3 | 1,242.5 | 307.0 | 4.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,700.0 | 1,900.0 | 4.05× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,700.0 | 1,900.0 | 4.05× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,300.0 | 1,800.0 | 4.06× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,900.0 | 1,700.0 | 4.06× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,100.0 | 1,500.0 | 4.07× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,850.0 | 700.0 | 4.07× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,300.0 | 1,300.0 | 4.08× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,300.0 | 1,300.0 | 4.08× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,300.0 | 1,300.0 | 4.08× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,750.0 | 1,900.0 | 4.08× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,350.0 | 1,800.0 | 4.08× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,400.0 | 2,300.0 | 4.09× faster |
| diff | 1,024 elements | 2,935.0 | 717.5 | 4.09× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 8,600.0 | 2,100.0 | 4.10× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 810.5 | 197.9 | 4.10× faster |
| Output reuse: round | 512 × 3, float64 | 1,600.0 | 390.0 | 4.10× faster |
| Output reuse: hypot | 8 × 3, float64 | 740.0 | 180.0 | 4.11× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,385.0 | 580.0 | 4.11× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,000.0 | 1,700.0 | 4.12× faster |
| integer operator.add | 1,024 elements, int64 | 1,158.4 | 281.2 | 4.12× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,340.0 | 810.0 | 4.12× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,600.0 | 1,600.0 | 4.12× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,200.0 | 3,200.0 | 4.12× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,650.0 | 400.0 | 4.12× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,700.0 | 3,800.0 | 4.13× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 772.1 | 186.6 | 4.14× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 21,950.0 | 5,300.0 | 4.14× faster |
| 2D vector addition | existing row, tuple as left operand | 775.8 | 187.3 | 4.14× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| identity | 32 × 32 | 2,109.5 | 509.0 | 4.14× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,700.0 | 5,200.0 | 4.17× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,700.0 | 5,200.0 | 4.17× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,415.0 | 2,255.0 | 4.18× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,340.0 | 320.0 | 4.19× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,800.0 | 5,200.0 | 4.19× faster |
| Output reuse: stack | 8 × 3, float64 | 2,600.0 | 620.0 | 4.19× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,470.0 | 350.0 | 4.20× faster |
| meshgrid | two 32-element vectors | 13,676.5 | 3,243.0 | 4.22× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 21,950.0 | 5,200.0 | 4.22× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,710.0 | 405.0 | 4.22× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 760.0 | 180.0 | 4.22× faster |
| Output reuse: right shift | 8 × 3, int64 | 760.0 | 180.0 | 4.22× faster |
| linalg.det | 32 × 32 | 10,770.0 | 2,545.7 | 4.23× faster |
| Array method: any | 3 elements | 1,557.0 | 368.0 | 4.23× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,200.0 | 1,700.0 | 4.24× faster |
| 3D vector addition | existing row, tuple as left operand | 812.6 | 191.4 | 4.25× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 400.0 | 4.25× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 400.0 | 4.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 400.0 | 4.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 400.0 | 4.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 400.0 | 4.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 400.0 | 4.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 400.0 | 4.25× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 400.0 | 4.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 400.0 | 4.25× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,700.0 | 400.0 | 4.25× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,890.0 | 1,150.0 | 4.25× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 811.2 | 190.7 | 4.25× faster |
| 3D vector subtraction | existing row, tuple as left operand | 813.9 | 191.2 | 4.26× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,320.0 | 310.0 | 4.26× faster |
| Arguments: prod dtype | 512 × 3, float64 | 7,690.0 | 1,800.0 | 4.27× faster |
| full | 3 elements | 810.5 | 189.5 | 4.28× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 770.0 | 180.0 | 4.28× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 5,010.0 | 1,170.0 | 4.28× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 350.0 | 4.29× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,500.0 | 350.0 | 4.29× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,850.0 | 1,130.0 | 4.29× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,300.0 | 1,700.0 | 4.29× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,300.0 | 1,700.0 | 4.29× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,300.0 | 1,000.0 | 4.30× faster |
| Output reuse: cumprod | 512 × 3, float64 | 6,840.0 | 1,590.0 | 4.30× faster |
| Arguments: take clip | 512 × 3, float64 | 6,090.0 | 1,410.0 | 4.32× faster |
| 2D vector subtraction | existing row, tuple as right operand | 814.7 | 188.5 | 4.32× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,350.0 | 1,700.0 | 4.32× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,300.0 | 300.0 | 4.33× faster |
| expand dims | 1,024 elements | 1,486.5 | 343.0 | 4.33× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 21,700.0 | 5,000.0 | 4.34× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,050.0 | 700.0 | 4.36× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 3,050.0 | 700.0 | 4.36× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,570.0 | 360.0 | 4.36× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 7,000.0 | 1,600.0 | 4.38× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 7,000.0 | 1,600.0 | 4.38× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,490.0 | 340.0 | 4.38× faster |
| integer divide | 3 elements, int64 | 979.6 | 223.2 | 4.39× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 805.0 | 183.4 | 4.39× faster |
| 2D vector subtraction | existing row, tuple as left operand | 821.9 | 186.6 | 4.40× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 808.4 | 183.2 | 4.41× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 22,100.0 | 5,000.0 | 4.42× faster |
| full like | 3 elements | 1,048.0 | 237.0 | 4.42× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 3,100.0 | 700.0 | 4.43× faster |
| cross | 1,024 × 3 | 27,664.5 | 6,213.6 | 4.45× faster |
| 3D vector subtraction | existing row, tuple as right operand | 858.6 | 192.6 | 4.46× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,800.0 | 1,300.0 | 4.46× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,700.0 | 1,500.0 | 4.47× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,700.0 | 1,500.0 | 4.47× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 986.7 | 219.7 | 4.49× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,500.0 | 1,000.0 | 4.50× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,500.0 | 1,000.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,750.0 | 1,500.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,150.0 | 700.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 400.0 | 4.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 400.0 | 4.50× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 400.0 | 4.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 400.0 | 4.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,800.0 | 400.0 | 4.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,800.0 | 400.0 | 4.50× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 800.0 | 4.50× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,800.0 | 400.0 | 4.50× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,800.0 | 400.0 | 4.50× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 847.2 | 188.1 | 4.50× faster |
| ravel multi index | 3 elements | 1,261.5 | 279.0 | 4.52× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,200.0 | 1,150.0 | 4.52× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 10,400.0 | 2,300.0 | 4.52× faster |
| degrees | 1,024 elements | 2,082.6 | 460.0 | 4.53× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,800.0 | 1,500.0 | 4.53× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,400.0 | 750.0 | 4.53× faster |
| integer true divide | 3 elements, int64 | 992.2 | 218.7 | 4.54× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,000.0 | 1,100.0 | 4.55× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 10,000.0 | 2,200.0 | 4.55× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,230.0 | 1,370.0 | 4.55× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,200.0 | 5,100.0 | 4.55× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 811.2 | 178.2 | 4.55× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,800.0 | 5,000.0 | 4.56× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 5,110.0 | 1,120.0 | 4.56× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,100.0 | 460.0 | 4.57× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,850.0 | 5,000.0 | 4.57× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,400.0 | 1,400.0 | 4.57× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 6,400.0 | 1,400.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,200.0 | 700.0 | 4.57× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 3,200.0 | 700.0 | 4.57× faster |
| rad2deg | 1,024 elements | 2,095.1 | 457.4 | 4.58× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,500.0 | 1,200.0 | 4.58× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,350.0 | 1,600.0 | 4.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,300.0 | 500.0 | 4.60× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,900.0 | 1,500.0 | 4.60× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,750.0 | 1,900.0 | 4.61× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,950.0 | 640.0 | 4.61× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 4,200.0 | 910.0 | 4.62× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,400.0 | 1,600.0 | 4.62× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,665.0 | 360.0 | 4.62× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 23,600.0 | 5,100.0 | 4.63× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,400.0 | 950.0 | 4.63× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 1,100.0 | 4.64× faster |
| expand dims | 3 elements | 1,555.5 | 335.5 | 4.64× faster |
| isposinf | 1,024 elements | 2,997.0 | 646.0 | 4.64× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,750.0 | 5,100.0 | 4.66× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,200.0 | 900.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,200.0 | 900.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,850.0 | 5,100.0 | 4.68× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,060.0 | 440.0 | 4.68× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 24,350.0 | 5,200.0 | 4.68× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,900.0 | 5,100.0 | 4.69× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 24,150.0 | 5,150.0 | 4.69× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,100.0 | 1,300.0 | 4.69× faster |
| broadcast to | 3 elements | 2,311.0 | 491.5 | 4.70× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,600.0 | 1,400.0 | 4.71× faster |
| stack | 3 elements | 2,381.9 | 505.2 | 4.71× faster |
| interp.unordered | 3 elements | 962.0 | 204.0 | 4.72× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,460.0 | 520.0 | 4.73× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,100.0 | 1,500.0 | 4.73× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,100.0 | 1,500.0 | 4.73× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,450.0 | 4,950.0 | 4.74× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,800.0 | 800.0 | 4.75× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,850.0 | 600.0 | 4.75× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,750.0 | 1,000.0 | 4.75× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,900.0 | 400.0 | 4.75× faster |
| in-place left shift | 3 elements | 950.0 | 200.0 | 4.75× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,350.0 | 4,900.0 | 4.77× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,250.0 | 1,100.0 | 4.77× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,300.0 | 900.0 | 4.78× faster |
| all | 1,024 elements | 3,379.7 | 706.0 | 4.79× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,900.0 | 1,650.0 | 4.79× faster |
| broadcast shapes | 3 elements | 1,401.5 | 291.5 | 4.81× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,950.0 | 1,650.0 | 4.82× faster |
| searchsorted | 1,024 elements | 15,856.5 | 3,290.5 | 4.82× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,600.0 | 745.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,900.0 | 2,250.0 | 4.84× faster |
| interp | 3 elements | 1,085.0 | 223.5 | 4.85× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,800.0 | 1,400.0 | 4.86× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 24,300.0 | 5,000.0 | 4.86× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,950.0 | 400.0 | 4.88× faster |
| broadcast shapes | 1,024 elements | 1,424.5 | 292.0 | 4.88× faster |
| broadcast to | 1,024 elements | 2,397.0 | 491.0 | 4.88× faster |
| prod | 1,024 elements | 2,616.5 | 535.5 | 4.89× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,950.0 | 4,900.0 | 4.89× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 4,400.0 | 900.0 | 4.89× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,900.0 | 1,200.0 | 4.92× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,900.0 | 1,200.0 | 4.92× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 5,900.0 | 1,200.0 | 4.92× faster |
| searchsorted | 3 elements | 1,061.0 | 215.5 | 4.92× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,900.0 | 1,400.0 | 4.93× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,900.0 | 1,400.0 | 4.93× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,400.0 | 1,500.0 | 4.93× faster |
| vecdot | 3 elements | 933.5 | 189.0 | 4.94× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,270.0 | 660.0 | 4.95× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,400.0 | 2,500.0 | 4.96× faster |
| integer positive | 1,024 elements, int64 | 1,010.2 | 203.3 | 4.97× faster |
| repeat | 3 elements | 1,022.5 | 205.5 | 4.98× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,400.0 | 4,700.0 | 4.98× faster |
| Output reuse: std | 512 × 3, float64 | 28,760.0 | 5,770.0 | 4.98× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,500.0 | 1,300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,500.0 | 900.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 300.0 | 5.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,000.0 | 800.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 3,500.0 | 700.0 | 5.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 200.0 | 5.00× faster |
| in-place mod | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise and | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise and | 1,024 elements | 1,500.0 | 300.0 | 5.00× faster |
| in-place bitwise or | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise or | 1,024 elements | 1,500.0 | 300.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise xor | 1,024 elements | 1,500.0 | 300.0 | 5.00× faster |
| in-place right shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| full | 1,024 elements | 1,139.0 | 227.0 | 5.02× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 24,350.0 | 4,850.0 | 5.02× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 22,600.0 | 4,500.0 | 5.02× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,700.0 | 4,500.0 | 5.04× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,485.0 | 690.0 | 5.05× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,550.0 | 900.0 | 5.06× faster |
| matmul | 3 elements | 955.2 | 188.7 | 5.06× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,100.0 | 1,400.0 | 5.07× faster |
| nonzero | 1,024 elements | 4,855.0 | 957.0 | 5.07× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,600.0 | 1,300.0 | 5.08× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,430.0 | 1,460.0 | 5.09× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,200.0 | 2,000.0 | 5.10× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 14,300.0 | 2,800.0 | 5.11× faster |
| Output reuse: var | 512 × 3, float64 | 27,485.0 | 5,375.0 | 5.11× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 13,300.0 | 2,600.0 | 5.12× faster |
| around | 1,024 elements | 1,714.0 | 335.0 | 5.12× faster |
| full like | 1,024 elements | 1,467.5 | 286.5 | 5.12× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| Array method: mean | 1,024 elements | 2,741.0 | 532.5 | 5.15× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,200.0 | 1,200.0 | 5.17× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,775.0 | 2,080.0 | 5.18× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,700.0 | 1,100.0 | 5.18× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,525.0 | 680.0 | 5.18× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,200.0 | 1,000.0 | 5.20× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,600.0 | 500.0 | 5.20× faster |
| flatnonzero | 1,024 elements | 5,340.0 | 1,026.5 | 5.20× faster |
| meshgrid | two 3-element vectors | 11,864.0 | 2,280.5 | 5.20× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,300.0 | 1,400.0 | 5.21× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 900.0 | 5.22× faster |
| Array protocol: repr | 1,024 int64 elements | 33,631.5 | 6,435.1 | 5.23× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,800.0 | 1,300.0 | 5.23× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,550.0 | 4,500.0 | 5.23× faster |
| Output reuse: stack | 512 × 3, float64 | 7,190.0 | 1,370.0 | 5.25× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,150.0 | 600.0 | 5.25× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,150.0 | 600.0 | 5.25× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 550.0 | 5.27× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 550.0 | 5.27× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,400.0 | 1,400.0 | 5.29× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.0 | 1,300.0 | 5.31× faster |
| 2D vector cross product | pre-existing rows | 453.0 | 85.3 | 5.31× faster |
| outer | 1,024 elements | 17,694.0 | 3,331.0 | 5.31× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 300.0 | 5.33× faster |
| hypot | 1,024 elements | 5,336.5 | 997.3 | 5.35× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,510.0 | 5,510.0 | 5.36× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,330.0 | 5,470.0 | 5.36× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,900.0 | 1,100.0 | 5.36× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,030.0 | 1,305.0 | 5.39× faster |
| hstack | 1,024 elements | 2,440.3 | 452.6 | 5.39× faster |
| Output reuse: radians | 512 × 3, float64 | 2,590.0 | 480.0 | 5.40× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,400.0 | 1,000.0 | 5.40× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,200.0 | 4,100.0 | 5.41× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,300.0 | 1,900.0 | 5.42× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,800.0 | 700.0 | 5.43× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,800.0 | 1,250.0 | 5.44× faster |
| Arguments: std correction | 512 × 3, float64 | 29,240.0 | 5,360.0 | 5.46× faster |
| round | 1,024 elements | 1,651.7 | 301.4 | 5.48× faster |
| fabs | 1,024 elements | 2,610.5 | 475.0 | 5.50× faster |
| Output reuse: mean | 512 × 3, float64 | 10,250.0 | 1,865.0 | 5.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,750.0 | 500.0 | 5.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,590.0 | 5,175.0 | 5.52× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 22,100.0 | 4,000.0 | 5.53× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 22,100.0 | 4,000.0 | 5.53× faster |
| integer operator.positive | 1,024 elements, int64 | 1,111.4 | 200.9 | 5.53× faster |
| where | 3 elements | 1,050.0 | 189.8 | 5.53× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 15,500.0 | 2,800.0 | 5.54× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,700.0 | 4,100.0 | 5.54× faster |
| Arguments: var correction | 512 × 3, float64 | 28,470.0 | 5,140.0 | 5.54× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 16,100.0 | 2,900.0 | 5.55× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 5,000.0 | 900.0 | 5.56× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,405.0 | 5,110.0 | 5.56× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,900.0 | 700.0 | 5.57× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,300.0 | 4,000.0 | 5.58× faster |
| integer operator.true divide | 3 elements, int64 | 1,046.0 | 187.4 | 5.58× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 22,950.0 | 4,100.0 | 5.60× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,165.0 | 2,170.0 | 5.61× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 15,700.0 | 2,800.0 | 5.61× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,300.0 | 2,900.0 | 5.62× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 9,455.0 | 1,680.0 | 5.63× faster |
| Arguments: unique equal nan | 512 elements | 13,535.0 | 2,400.0 | 5.64× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,540.0 | 800.0 | 5.67× faster |
| array | 1,024 elements | 36,217.0 | 6,375.5 | 5.68× faster |
| Array method: sum | 3 elements | 613.8 | 107.8 | 5.69× faster |
| argmin | 3 elements | 1,114.0 | 195.5 | 5.70× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,850.0 | 500.0 | 5.70× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,650.0 | 640.0 | 5.70× faster |
| right shift | 1,024 elements | 1,892.4 | 331.7 | 5.71× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,700.0 | 1,700.0 | 5.71× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,700.0 | 1,700.0 | 5.71× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,740.0 | 830.0 | 5.71× faster |
| random.randint | 1,024 elements | 12,576.5 | 2,201.0 | 5.71× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,300.0 | 1,800.0 | 5.72× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,690.0 | 470.0 | 5.72× faster |
| sum function: out | 8 × 4 × 3, float64 | 3,210.0 | 560.0 | 5.73× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,680.0 | 990.0 | 5.74× faster |
| split | 1,024 elements | 7,596.5 | 1,322.5 | 5.74× faster |
| interp | 1,024 elements | 8,091.0 | 1,407.0 | 5.75× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,800.0 | 1,700.0 | 5.76× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 16,200.0 | 2,800.0 | 5.79× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,800.0 | 1,000.0 | 5.80× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,160.0 | 200.0 | 5.80× faster |
| integer operator.matmul | 3 elements, int64 | 941.8 | 162.0 | 5.81× faster |
| Output reuse: prod | 512 × 3, float64 | 6,180.0 | 1,060.0 | 5.83× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,500.0 | 600.0 | 5.83× faster |
| argsort | 3 elements, non-monotonic | 1,308.0 | 224.0 | 5.84× faster |
| around | 3 elements | 1,158.0 | 198.0 | 5.85× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,850.0 | 1,000.0 | 5.85× faster |
| array split | 1,024 elements | 6,949.5 | 1,186.0 | 5.86× faster |
| left shift | 1,024 elements | 1,614.2 | 274.7 | 5.88× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 17,100.0 | 2,900.0 | 5.90× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,900.0 | 1,000.0 | 5.90× faster |
| argmax | 3 elements | 1,108.0 | 187.0 | 5.93× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 17,200.0 | 2,900.0 | 5.93× faster |
| array split | 3 elements | 5,950.5 | 1,003.0 | 5.93× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,600.0 | 775.0 | 5.94× faster |
| split | 3 elements | 6,766.5 | 1,139.5 | 5.94× faster |
| Output reuse: copysign | 512 × 3, float64 | 3,565.0 | 600.0 | 5.94× faster |
| sum | 1,024 elements | 1,716.1 | 287.3 | 5.97× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 600.0 | 6.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,200.0 | 200.0 | 6.00× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 75,995.0 | 12,650.0 | 6.01× faster |
| Output reuse: nanmin | 512 × 3, float64 | 18,975.0 | 3,140.0 | 6.04× faster |
| zeros like: dtype=bool | 8 elements | 1,270.0 | 210.0 | 6.05× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,300.0 | 1,700.0 | 6.06× faster |
| Output reuse: round | 8 × 3, float64 | 1,030.0 | 170.0 | 6.06× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,400.0 | 1,550.0 | 6.06× faster |
| Output reuse: divmod | 512 × 3, float64 | 21,505.0 | 3,540.0 | 6.07× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,500.0 | 900.0 | 6.11× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,500.0 | 900.0 | 6.11× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,810.0 | 950.0 | 6.12× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,700.0 | 600.0 | 6.17× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,960.0 | 480.0 | 6.17× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 76,510.0 | 12,390.0 | 6.18× faster |
| Output reuse: hypot | 512 × 3, float64 | 7,430.0 | 1,200.0 | 6.19× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 900.0 | 6.22× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,300.0 | 850.0 | 6.24× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,200.0 | 2,900.0 | 6.28× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,720.0 | 750.0 | 6.29× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,155.0 | 500.0 | 6.31× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,900.0 | 300.0 | 6.33× faster |
| ravel multi index | 1,024 elements | 6,417.5 | 1,012.0 | 6.34× faster |
| zeros like: dtype=int | 8 elements | 1,270.0 | 200.0 | 6.35× faster |
| radians | 1,024 elements | 2,093.3 | 328.0 | 6.38× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| deg2rad | 1,024 elements | 2,093.4 | 327.0 | 6.40× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 69,275.0 | 10,770.0 | 6.43× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,800.0 | 900.0 | 6.44× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,700.0 | 2,900.0 | 6.45× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,975.0 | 1,080.0 | 6.46× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,000.0 | 1,700.0 | 6.47× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,600.0 | 2,100.0 | 6.48× faster |
| operator.left shift | 1,024 elements | 1,766.1 | 271.5 | 6.50× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 70,950.0 | 10,885.0 | 6.52× faster |
| zeros like: dtype=bool | 512 elements | 1,370.0 | 210.0 | 6.52× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 19,600.0 | 3,000.0 | 6.53× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,200.0 | 1,100.0 | 6.55× faster |
| zeros like: dtype=float | 8 elements | 1,310.0 | 200.0 | 6.55× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 17,805.0 | 2,710.0 | 6.57× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,300.0 | 500.0 | 6.60× faster |
| operator.right shift | 1,024 elements | 2,190.2 | 331.7 | 6.60× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,910.0 | 440.0 | 6.61× faster |
| Array method: mean | 3 elements | 2,379.0 | 359.5 | 6.62× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 19,200.0 | 2,900.0 | 6.62× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 20,550.0 | 3,100.0 | 6.63× faster |
| argwhere | 1,024 elements | 7,305.4 | 1,101.6 | 6.63× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,810.0 | 870.0 | 6.68× faster |
| Output reuse: amax | 8 × 3, float64 | 2,210.0 | 330.0 | 6.70× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 18,100.0 | 2,700.0 | 6.70× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 25,500.0 | 3,800.0 | 6.71× faster |
| zeros like: dtype=int | 512 elements | 1,550.0 | 230.0 | 6.74× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,700.0 | 400.0 | 6.75× faster |
| Output reuse: nanmax | 512 × 3, float64 | 18,770.0 | 2,770.0 | 6.78× faster |
| Output reuse: amin | 8 × 3, float64 | 2,250.0 | 330.0 | 6.82× faster |
| operator.matmul | 3 elements | 1,064.0 | 156.0 | 6.82× faster |
| nansum | 1,024 elements, finite/NaN | 10,201.0 | 1,488.0 | 6.86× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 18,600.0 | 2,700.0 | 6.89× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 28,020.0 | 4,060.0 | 6.90× faster |
| ones like | 3 elements | 1,151.0 | 166.5 | 6.91× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,595.0 | 230.0 | 6.93× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 21,500.0 | 3,100.0 | 6.94× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,545.0 | 510.0 | 6.95× faster |
| zeros like: dtype=float | 512 elements | 1,535.0 | 220.0 | 6.98× faster |
| ones like | 1,024 elements | 1,564.0 | 224.0 | 6.98× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,980.0 | 570.0 | 6.98× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,700.0 | 1,100.0 | 7.00× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,175.0 | 880.0 | 7.02× faster |
| Output reuse: argmin | 512 × 3, float64 | 5,620.0 | 800.0 | 7.02× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,060.0 | 720.0 | 7.03× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,995.0 | 710.0 | 7.04× faster |
| unique: return index, return counts, return inverse | 512 elements | 34,490.0 | 4,900.0 | 7.04× faster |
| ones | 1,024 elements | 1,264.4 | 179.3 | 7.05× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,410.0 | 340.0 | 7.09× faster |
| Array method: all | 3 elements | 1,375.2 | 193.9 | 7.09× faster |
| inner | 3 elements | 958.5 | 134.5 | 7.13× faster |
| Output reuse: floor divide | 512 × 3, float64 | 23,155.0 | 3,230.0 | 7.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| unique with inverse indices | 512 elements, int64, reversed | 27,650.0 | 3,800.0 | 7.28× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,300.0 | 1,000.0 | 7.30× faster |
| Arguments: unique options | 512 elements | 33,085.0 | 4,515.0 | 7.33× faster |
| Array method: any | 1,024 elements | 2,877.5 | 387.0 | 7.44× faster |
| prod | 3 elements | 1,420.5 | 191.0 | 7.44× faster |
| sin | 1,024 elements | 4,297.9 | 575.7 | 7.47× faster |
| ones | 3 elements | 913.3 | 122.3 | 7.47× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,500.0 | 600.0 | 7.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,500.0 | 600.0 | 7.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,800.0 | 240.0 | 7.50× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,060.0 | 670.0 | 7.55× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,480.0 | 990.0 | 7.56× faster |
| cos | 1,024 elements | 4,389.1 | 578.6 | 7.59× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,115.0 | 805.0 | 7.60× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 26,234.5 | 3,432.5 | 7.64× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,600.0 | 600.0 | 7.67× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 24,600.0 | 3,200.0 | 7.69× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,040.0 | 265.0 | 7.70× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 350.0 | 7.71× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 26,300.0 | 3,400.0 | 7.74× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| Output reuse: sum | 8 × 3, float64 | 2,020.0 | 260.0 | 7.77× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 300,770.0 | 38,675.0 | 7.78× faster |
| indices | 2 × 2 | 2,740.5 | 351.0 | 7.81× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,620.0 | 590.0 | 7.83× faster |
| mean | 1,024 elements | 3,137.5 | 400.0 | 7.84× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 26,000.0 | 3,300.0 | 7.88× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,900.0 | 240.0 | 7.92× faster |
| sort | 1,024 elements, non-monotonic, repeated | 21,854.0 | 2,753.5 | 7.94× faster |
| Arguments: interp period | 8 elements | 10,520.0 | 1,320.0 | 7.97× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 27,200.0 | 3,400.0 | 8.00× faster |
| Output reuse: prod | 8 × 3, float64 | 1,960.0 | 245.0 | 8.00× faster |
| zeros like | 1,024 elements | 1,489.2 | 185.8 | 8.02× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,340.0 | 415.0 | 8.05× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,940.0 | 240.0 | 8.08× faster |
| cumsum | 3 elements | 1,611.5 | 198.0 | 8.14× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 4,100.0 | 500.0 | 8.20× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 4,100.0 | 500.0 | 8.20× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,230.0 | 390.0 | 8.28× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 5,160.0 | 620.0 | 8.32× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 30,620.0 | 3,670.0 | 8.34× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,920.0 | 230.0 | 8.35× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,350.0 | 400.0 | 8.38× faster |
| unique: return index | 8 elements | 5,875.0 | 700.0 | 8.39× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,350.0 | 160.0 | 8.44× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,730.0 | 205.0 | 8.44× faster |
| linspace | 1,024 elements | 6,096.9 | 717.0 | 8.50× faster |
| clip | 3 elements | 2,077.5 | 243.4 | 8.54× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,300.0 | 500.0 | 8.60× faster |
| random.uniform | 3 elements | 2,157.0 | 250.5 | 8.61× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,615.0 | 650.0 | 8.64× faster |
| hstack | 3 elements | 1,706.5 | 197.2 | 8.65× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D vector dot product | pre-existing rows | 737.7 | 84.6 | 8.72× faster |
| repeat | 1,024 elements | 7,044.0 | 806.5 | 8.73× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,300.0 | 1,750.0 | 8.74× faster |
| Output reuse: take | 8 × 3, float64 | 1,750.0 | 200.0 | 8.75× faster |
| tile | 1,024 elements | 3,339.0 | 381.5 | 8.75× faster |
| dot | 3 elements | 732.3 | 83.4 | 8.78× faster |
| 3D vector dot product | pre-existing rows | 745.2 | 84.6 | 8.81× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,970.0 | 220.0 | 8.95× faster |
| zeros like | 3 elements | 1,165.3 | 129.5 | 9.00× faster |
| any | 3 elements | 2,230.0 | 247.5 | 9.01× faster |
| diagflat | 32 elements | 5,071.0 | 561.5 | 9.03× faster |
| Output reuse: all | 8 × 3, float64 | 2,170.0 | 240.0 | 9.04× faster |
| linspace: dtype=int64 | 8 samples | 6,835.0 | 750.0 | 9.11× faster |
| isneginf | 3 elements | 1,349.0 | 147.5 | 9.15× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,690.0 | 620.0 | 9.18× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 300.0 | 9.33× faster |
| outer | 3 elements | 2,320.0 | 247.5 | 9.37× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 25,400.0 | 2,700.0 | 9.41× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,600.0 | 595.0 | 9.41× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,795.0 | 190.0 | 9.45× faster |
| amin | 3 elements | 1,314.6 | 138.8 | 9.47× faster |
| Output reuse: take | 512 × 3, float64 | 5,785.0 | 610.0 | 9.48× faster |
| ptp | 3 elements | 2,436.5 | 256.5 | 9.50× faster |
| amax | 3 elements | 1,325.5 | 139.5 | 9.50× faster |
| linspace: dtype=float64 | 8 samples | 5,835.0 | 610.0 | 9.57× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,400.0 | 1,600.0 | 9.62× faster |
| diagflat | 3 elements | 4,385.0 | 446.5 | 9.82× faster |
| interp.periodic | 3 elements | 11,924.5 | 1,214.0 | 9.82× faster |
| Output reuse: any | 8 × 3, float64 | 2,260.0 | 230.0 | 9.83× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 26,600.0 | 2,700.0 | 9.85× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,585.0 | 565.0 | 9.88× faster |
| cumprod | 3 elements | 1,492.8 | 149.8 | 9.97× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 300.0 | 10.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,000.0 | 1,400.0 | 10.00× faster |
| tan | 1,024 elements | 6,360.4 | 625.0 | 10.18× faster |
| Output reuse: all | 512 × 3, float64 | 9,290.0 | 910.0 | 10.21× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,550.0 | 1,700.0 | 10.32× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 22,255.0 | 2,140.0 | 10.40× faster |
| var | 1,024 elements | 12,049.0 | 1,156.5 | 10.42× faster |
| unique: axis=0, return counts | 512 × 2 | 234,225.0 | 22,480.0 | 10.42× faster |
| std | 1,024 elements | 12,678.0 | 1,211.5 | 10.46× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,700.0 | 640.0 | 10.47× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,850.0 | 1,700.0 | 10.50× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,100.0 | 200.0 | 10.50× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 55,800.0 | 5,300.0 | 10.53× faster |
| linspace: dtype=bool | 8 samples | 6,330.0 | 600.0 | 10.55× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 58,170.0 | 5,500.0 | 10.58× faster |
| sum | 3 elements | 1,376.9 | 129.6 | 10.62× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 18,100.0 | 1,700.0 | 10.65× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,850.0 | 1,300.0 | 10.65× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 21,690.0 | 2,030.0 | 10.68× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 57,820.0 | 5,400.0 | 10.71× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,830.0 | 450.0 | 10.73× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 17,200.0 | 1,600.0 | 10.75× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 21,820.0 | 2,020.0 | 10.80× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,730.0 | 160.0 | 10.81× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,100.0 | 1,300.0 | 10.85× faster |
| arccos | 1,024 elements | 6,778.0 | 622.0 | 10.90× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,420.0 | 400.0 | 11.05× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,470.0 | 5,550.0 | 11.08× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 55,500.0 | 5,000.0 | 11.10× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 60,845.0 | 5,430.0 | 11.21× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,245.0 | 200.0 | 11.22× faster |
| unique: axis=0, return index | 512 × 2 | 254,760.0 | 22,500.0 | 11.32× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,430.0 | 390.0 | 11.36× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,940.0 | 5,350.0 | 11.39× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,795.0 | 5,235.0 | 11.42× faster |
| squared length | 3 elements | 800.2 | 69.7 | 11.48× faster |
| 3D vector squared length | pre-existing rows | 838.3 | 72.7 | 11.53× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,380.0 | 5,275.0 | 11.64× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,200.0 | 1,300.0 | 11.69× faster |
| 2D vector squared length | pre-existing rows | 848.5 | 72.1 | 11.77× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,300.0 | 1,300.0 | 11.77× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 61,560.0 | 5,230.0 | 11.77× faster |
| nansum | 3 elements, finite/NaN | 4,290.5 | 363.0 | 11.82× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,200.0 | 1,200.0 | 11.83× faster |
| mean | 3 elements | 2,666.0 | 225.0 | 11.85× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 280,400.0 | 23,465.0 | 11.95× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,400.0 | 1,200.0 | 12.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 13,200.0 | 1,100.0 | 12.00× faster |
| linspace: endpoint=False | 8 samples | 4,830.0 | 400.0 | 12.07× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 23,100.0 | 1,900.0 | 12.16× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,200.0 | 1,250.0 | 12.16× faster |
| isposinf | 3 elements | 2,049.0 | 168.0 | 12.20× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,700.0 | 300.0 | 12.33× faster |
| unique with inverse indices | 512 elements, float64, reversed | 28,400.0 | 2,300.0 | 12.35× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 25,950.0 | 2,100.0 | 12.36× faster |
| linspace: retstep=True | 8 samples | 5,320.0 | 430.0 | 12.37× faster |
| unravel index | 1,024 elements | 15,905.5 | 1,264.5 | 12.58× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 17,970.0 | 1,410.0 | 12.74× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,450.0 | 270.0 | 12.78× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,850.0 | 220.0 | 12.95× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,500.0 | 270.0 | 12.96× faster |
| round | 3 elements | 2,069.0 | 159.0 | 13.01× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,680.0 | 590.0 | 13.02× faster |
| tile | 3 elements | 2,744.5 | 208.0 | 13.19× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,300.0 | 400.0 | 13.25× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 25,300.0 | 1,900.0 | 13.32× faster |
| random.seed | seed value | 1,465.0 | 108.0 | 13.56× faster |
| 2D vector distance | pre-existing rows | 1,904.8 | 138.9 | 13.71× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 13,200.0 | 950.0 | 13.89× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,580.0 | 250.0 | 14.32× faster |
| roll | 1,024 elements | 8,590.5 | 599.5 | 14.33× faster |
| 3D vector distance | pre-existing rows | 2,030.1 | 141.4 | 14.36× faster |
| linspace: array endpoints, axis=1 | 512 samples | 26,900.0 | 1,860.0 | 14.46× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,800.0 | 400.0 | 14.50× faster |
| distance | 3 elements | 2,027.2 | 139.3 | 14.55× faster |
| any | 1,024 elements | 3,638.0 | 247.0 | 14.73× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,965.0 | 200.0 | 14.83× faster |
| 3D vector squared distance | pre-existing rows | 1,378.7 | 92.9 | 14.84× faster |
| squared distance | 3 elements | 1,321.7 | 87.5 | 15.11× faster |
| 2D vector length (norm) | pre-existing rows | 1,389.7 | 92.0 | 15.11× faster |
| all | 3 elements | 2,186.4 | 144.4 | 15.14× faster |
| 3D vector length (norm) | pre-existing rows | 1,409.5 | 93.0 | 15.16× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 62,470.0 | 4,090.0 | 15.27× faster |
| linalg.norm | 3 elements | 1,369.5 | 89.6 | 15.28× faster |
| argwhere | 3 elements | 2,311.3 | 151.1 | 15.30× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 61,885.0 | 4,000.0 | 15.47× faster |
| mean method: out | 512 × 4 × 3, float64 | 62,250.0 | 4,015.0 | 15.50× faster |
| mean function: out | 512 × 4 × 3, float64 | 61,765.0 | 3,965.0 | 15.58× faster |
| Output reuse: mean | 8 × 3, float64 | 4,395.0 | 280.0 | 15.70× faster |
| random.randint | 3 elements | 4,853.0 | 308.5 | 15.73× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,400.0 | 900.0 | 16.00× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,800.0 | 300.0 | 16.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 300.0 | 16.00× faster |
| 2D vector squared distance | pre-existing rows | 1,414.5 | 87.6 | 16.15× faster |
| linalg.det | 3 × 3 | 2,850.9 | 176.0 | 16.20× faster |
| determinant | 3 × 3 | 2,864.6 | 175.6 | 16.31× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,700.0 | 900.0 | 16.33× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,900.0 | 300.0 | 16.33× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,600.0 | 220.0 | 16.36× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,800.0 | 900.0 | 16.44× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,100.0 | 850.0 | 16.59× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 15,000.0 | 900.0 | 16.67× faster |
| roll | 3 elements | 7,533.5 | 439.0 | 17.16× faster |
| in-place mod | 1,024 elements | 8,600.0 | 500.0 | 17.20× faster |
| Output reuse: var | 8 × 3, float64 | 10,445.0 | 605.0 | 17.26× faster |
| Output reuse: any | 512 × 3, float64 | 8,990.0 | 520.0 | 17.29× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,700.0 | 900.0 | 17.44× faster |
| normalize | 3 elements | 2,216.5 | 126.7 | 17.49× faster |
| unique | 1,024 elements | 14,076.5 | 796.9 | 17.66× faster |
| 3D vector normalization | pre-existing rows | 2,384.6 | 129.9 | 18.36× faster |
| nanmax | 3 elements, finite/NaN | 2,955.0 | 159.5 | 18.53× faster |
| 2D vector normalization | pre-existing rows | 2,416.1 | 129.5 | 18.66× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 15,300.0 | 800.0 | 19.12× faster |
| unique: return counts | 8 elements | 10,645.0 | 555.0 | 19.18× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,700.0 | 800.0 | 19.62× faster |
| nanmin | 3 elements, finite/NaN | 3,086.0 | 156.0 | 19.78× faster |
| Output reuse: std | 8 × 3, float64 | 11,330.0 | 570.0 | 19.88× faster |
| sum function: out | 512 × 4 × 3, float64 | 57,795.0 | 2,880.0 | 20.07× faster |
| linspace | 3 elements | 4,911.3 | 244.2 | 20.11× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 75,940.0 | 3,710.0 | 20.47× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 14,160.0 | 690.0 | 20.52× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,400.0 | 700.0 | 20.57× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 77,030.0 | 3,720.0 | 20.71× faster |
| linspace: array endpoints, axis=1 | 8 samples | 16,520.0 | 790.0 | 20.91× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,445.0 | 260.0 | 20.94× faster |
| unique: return index, return counts, return inverse | 8 elements | 19,605.0 | 935.0 | 20.97× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,700.0 | 700.0 | 21.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,600.0 | 600.0 | 21.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,800.0 | 600.0 | 21.33× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,800.0 | 600.0 | 21.33× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,900.0 | 600.0 | 21.50× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,840.0 | 490.0 | 22.12× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 13,350.0 | 600.0 | 22.25× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,675.0 | 210.0 | 22.26× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 58,220.0 | 2,610.0 | 22.31× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 83,405.0 | 3,730.0 | 22.36× faster |
| Arguments: unique equal nan | 8 elements | 9,620.0 | 430.0 | 22.37× faster |
| sum method: out | 512 × 4 × 3, float64 | 57,425.0 | 2,560.0 | 22.43× faster |
| Arguments: var correction | 8 × 3, float64 | 10,600.0 | 460.0 | 23.04× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 58,715.0 | 2,510.0 | 23.39× faster |
| Array protocol: contains | 3 int64 elements | 1,694.6 | 72.2 | 23.47× faster |
| unique with inverse indices | 8 elements, int64, reversed | 14,100.0 | 600.0 | 23.50× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 84,000.0 | 3,550.0 | 23.66× faster |
| Arguments: unique options | 8 elements | 18,580.0 | 760.0 | 24.45× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,715.0 | 430.0 | 24.92× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,420.0 | 450.0 | 25.38× faster |
| Arguments: std correction | 8 × 3, float64 | 10,950.0 | 400.0 | 27.38× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,495.0 | 410.0 | 28.04× faster |
| unique | 3 elements | 7,800.0 | 273.1 | 28.56× faster |
| isclose | 3 elements | 15,425.0 | 429.5 | 35.91× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 41,920.0 | 940.0 | 44.60× faster |
| std | 3 elements | 10,522.5 | 216.5 | 48.60× faster |
| unique: axis=0, return index | 8 × 2 | 33,635.0 | 675.0 | 49.83× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 52,090.0 | 960.0 | 54.26× faster |
| unique: axis=0, return counts | 8 × 2 | 40,350.0 | 690.0 | 58.48× faster |
| var | 3 elements | 10,134.5 | 168.5 | 60.15× faster |
| allclose | 3 elements | 17,435.5 | 263.0 | 66.29× faster |
| 3D vector cross product | pre-existing rows | 17,314.0 | 140.4 | 123.32× faster |
| cross | 3 elements | 18,148.0 | 142.2 | 127.62× faster |
| Array protocol: repr | 3 int64 elements | 22,701.0 | 108.0 | 210.19× faster |
| coplanar | 4 points | 24,079.5 | 73.0 | 329.86× faster |
| coplanar | 1,024 points | 1,467,065.0 | 2,262.0 | 648.57× faster |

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
