# nvarray full benchmark (amd64, windows)

**2026-12-16 07:25 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1991/1997**
Median nvarray vs NumPy: **3.43× faster** · Average nvarray vs NumPy: **5.54× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| ascontiguousarray **NumPy wins** | 3 elements | 82.0 | 84.0 | 1.02× slower |
| asarray **NumPy wins** | 3 elements | 82.5 | 84.0 | 1.02× slower |
| asarray **NumPy wins** | 1,024 elements | 82.5 | 84.0 | 1.02× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 54.1 | 54.4 | 1.01× slower |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 150.0 | same speed |
| ascontiguousarray | 1,024 elements | 83.0 | 83.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 54.4 | 53.9 | 1.01× faster |
| Array method: tobytes | 1,024 elements | 238.9 | 235.8 | 1.01× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 20,380.0 | 19,440.0 | 1.05× faster |
| Output reuse: log2 | 512 × 3, float64 | 13,470.0 | 12,780.0 | 1.05× faster |
| Output reuse: log10 | 512 × 3, float64 | 8,565.0 | 8,075.0 | 1.06× faster |
| Array method: tobytes | 3 elements | 100.2 | 94.2 | 1.06× faster |
| Output reuse: log1p | 512 × 3, float64 | 10,655.0 | 10,010.0 | 1.06× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 28,200.0 | 26,450.0 | 1.07× faster |
| Output reuse: power | 512 × 3, float64 | 28,060.0 | 26,190.0 | 1.07× faster |
| Output reuse: expm1 | 512 × 3, float64 | 9,380.0 | 8,750.0 | 1.07× faster |
| Output reuse: exp | 512 × 3, float64 | 7,820.0 | 7,270.0 | 1.08× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,470.0 | 8,750.0 | 1.08× faster |
| Output reuse: sinh | 512 × 3, float64 | 12,780.0 | 11,800.0 | 1.08× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,940.0 | 9,140.0 | 1.09× faster |
| Array method: tolist | 3 elements | 131.4 | 120.1 | 1.09× faster |
| log1p | 1,024 elements | 7,852.0 | 7,146.0 | 1.10× faster |
| Output reuse: tan | 512 × 3, float64 | 6,570.0 | 5,960.0 | 1.10× faster |
| log10 | 1,024 elements | 6,072.5 | 5,504.5 | 1.10× faster |
| Output reuse: isnan | 512 × 3, float64 | 710.0 | 640.0 | 1.11× faster |
| arcsinh | 1,024 elements | 19,227.0 | 17,252.5 | 1.11× faster |
| sinh | 1,024 elements | 8,829.0 | 7,919.0 | 1.11× faster |
| exp | 1,024 elements | 5,520.5 | 4,936.5 | 1.12× faster |
| sin out | 512 elements | 3,020.0 | 2,700.0 | 1.12× faster |
| log | 1,024 elements | 5,748.5 | 5,126.0 | 1.12× faster |
| log2 | 1,024 elements | 9,446.0 | 8,423.0 | 1.12× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 93,906.0 | 83,646.0 | 1.12× faster |
| expm1 | 1,024 elements | 6,609.5 | 5,841.5 | 1.13× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| Arguments: array copy | 8 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| Arguments: array copy | 512 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| Array protocol: reversed | 3 int64 elements | 345.5 | 300.5 | 1.15× faster |
| Output reuse: log | 512 × 3, float64 | 8,605.0 | 7,455.0 | 1.15× faster |
| Array method: tolist | 1,024 elements | 16,600.0 | 14,348.0 | 1.16× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 80,455.0 | 69,500.0 | 1.16× faster |
| Output reuse: trunc | 512 × 3, float64 | 880.0 | 760.0 | 1.16× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,335.0 | 7,170.0 | 1.16× faster |
| arctan | 1,024 elements | 5,996.0 | 5,101.0 | 1.18× faster |
| arcsin | 1,024 elements | 7,238.0 | 6,157.5 | 1.18× faster |
| Array method: tolist.rows | 3 × 3 float64 | 228.0 | 193.5 | 1.18× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 57,269.5 | 48,494.0 | 1.18× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 71,591.0 | 60,619.0 | 1.18× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,796.6 | 2,365.3 | 1.18× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,250.0 | 1,900.0 | 1.18× faster |
| Array method: reshape | 1,024 elements | 204.3 | 170.5 | 1.20× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| Array method: transpose | 1,024 elements | 249.5 | 207.5 | 1.20× faster |
| Arguments: asarray copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Array method: transpose | 3 elements | 250.5 | 202.5 | 1.24× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,250.0 | 1,000.0 | 1.25× faster |
| Output reuse: cos | 512 × 3, float64 | 4,740.0 | 3,760.0 | 1.26× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| Arguments: astype copy | 8 × 3, float64 | 170.0 | 130.0 | 1.31× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,660.0 | 1,265.0 | 1.31× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,700.0 | 2,050.0 | 1.32× faster |
| vector norm: ord=3, axis=0 | 512 elements | 14,515.0 | 10,940.0 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 14,500.0 | 10,820.0 | 1.34× faster |
| Arguments: bincount weights | 512 elements | 1,250.0 | 925.0 | 1.35× faster |
| Output reuse: sin | 512 × 3, float64 | 5,140.0 | 3,790.0 | 1.36× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 950.0 | 700.0 | 1.36× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 182.0 | 134.0 | 1.36× faster |
| trunc | 1,024 elements | 812.5 | 598.0 | 1.36× faster |
| Array method: reshape | 3 elements | 219.5 | 160.5 | 1.37× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 830.0 | 600.0 | 1.38× faster |
| isnan | 1,024 elements | 645.0 | 464.5 | 1.39× faster |
| maximum | 1,024 elements | 838.2 | 599.0 | 1.40× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| floor | 1,024 elements | 763.1 | 542.0 | 1.41× faster |
| float64 | scalar 3 | 135.5 | 95.0 | 1.43× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,493.7 | 2,435.5 | 1.43× faster |
| minimum | 1,024 elements | 845.0 | 588.6 | 1.44× faster |
| iterable | 1,024 elements | 130.0 | 90.5 | 1.44× faster |
| logical not | 1,024 elements | 1,232.3 | 857.3 | 1.44× faster |
| Output reuse: ceil | 512 × 3, float64 | 850.0 | 590.0 | 1.44× faster |
| Output reuse: floor | 512 × 3, float64 | 865.0 | 600.0 | 1.44× faster |
| iterable | 3 elements | 130.0 | 90.0 | 1.44× faster |
| float64 | scalar 1,024 | 135.5 | 93.5 | 1.45× faster |
| ceil | 1,024 elements | 796.3 | 541.1 | 1.47× faster |
| pow | 3 elements | 487.5 | 330.5 | 1.48× faster |
| integer minimum | 1,024 elements, int64 | 757.1 | 508.3 | 1.49× faster |
| power | 3 elements | 483.6 | 322.6 | 1.50× faster |
| add | 3 elements | 436.3 | 286.4 | 1.52× faster |
| integer maximum | 1,024 elements, int64 | 772.9 | 505.1 | 1.53× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 3,000.0 | 1.53× faster |
| Output reuse: log2 | 8 × 3, float64 | 600.0 | 390.0 | 1.54× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,700.0 | 3,050.0 | 1.54× faster |
| sqrt | 1,024 elements | 1,195.5 | 770.0 | 1.55× faster |
| Output reuse: expm1 | 8 × 3, float64 | 540.0 | 340.0 | 1.59× faster |
| multiply | 3 elements | 425.8 | 266.2 | 1.60× faster |
| Output reuse: sinh | 8 × 3, float64 | 610.0 | 380.0 | 1.61× faster |
| Arguments: empty like shape | 8 × 3, float64 | 420.0 | 260.0 | 1.62× faster |
| Output reuse: arcsin | 8 × 3, float64 | 550.0 | 340.0 | 1.62× faster |
| Output reuse: arctan | 8 × 3, float64 | 520.0 | 320.0 | 1.62× faster |
| subtract | 3 elements | 426.6 | 262.5 | 1.63× faster |
| Output reuse: log1p | 8 × 3, float64 | 570.0 | 350.0 | 1.63× faster |
| Array method: ravel | 1,024 elements | 151.4 | 92.9 | 1.63× faster |
| sqrt out | 512 elements | 850.0 | 520.0 | 1.63× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,800.0 | 1,100.0 | 1.64× faster |
| Array method: ravel | 3 elements | 152.7 | 93.0 | 1.64× faster |
| in-place floor divide | 1,024 elements | 2,300.0 | 1,400.0 | 1.64× faster |
| Output reuse: signbit | 512 × 3, float64 | 690.0 | 420.0 | 1.64× faster |
| fmin | 1,024 elements | 893.0 | 543.5 | 1.64× faster |
| Output reuse: log10 | 8 × 3, float64 | 530.0 | 320.0 | 1.66× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,280.0 | 770.0 | 1.66× faster |
| mod | 3 elements | 473.0 | 284.5 | 1.66× faster |
| remainder | 3 elements | 467.0 | 280.5 | 1.66× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 1,800.0 | 1.67× faster |
| nvarray | 3 elements | 192.3 | 115.3 | 1.67× faster |
| fmax | 1,024 elements | 901.5 | 537.5 | 1.68× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,650.0 | 3,960.0 | 1.68× faster |
| Output reuse: divide | 512 × 3, float64 | 1,570.0 | 930.0 | 1.69× faster |
| Output reuse: exp | 8 × 3, float64 | 510.0 | 300.0 | 1.70× faster |
| Output reuse: log | 8 × 3, float64 | 530.0 | 310.0 | 1.71× faster |
| Output reuse: clip | 512 × 3, float64 | 3,065.0 | 1,790.0 | 1.71× faster |
| fmin.different | 1,024 elements | 883.0 | 515.5 | 1.71× faster |
| zeros | 3 elements | 187.9 | 109.5 | 1.72× faster |
| empty | 3 elements | 190.4 | 110.7 | 1.72× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| isfinite | 1,024 elements | 760.0 | 439.0 | 1.73× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,050.0 | 2,300.0 | 1.76× faster |
| Output reuse: negative | 512 × 3, float64 | 780.0 | 440.0 | 1.77× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| negative | 1,024 elements | 718.5 | 402.1 | 1.79× faster |
| floor divide | 3 elements | 472.8 | 264.3 | 1.79× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,900.0 | 1.79× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,900.0 | 1.79× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,428.4 | 2,468.7 | 1.79× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 6,300.0 | 3,500.0 | 1.80× faster |
| trunc | 3 elements | 426.5 | 236.5 | 1.80× faster |
| integer true divide | 1,024 elements, int64 | 2,692.9 | 1,493.2 | 1.80× faster |
| Arguments: argsort descending | 512 × 3, float64 | 13,630.0 | 7,550.0 | 1.81× faster |
| integer divide | 1,024 elements, int64 | 2,695.5 | 1,493.1 | 1.81× faster |
| remainder | 1,024 elements | 15,057.5 | 8,318.2 | 1.81× faster |
| Array protocol: pickle | 1,024 int64 elements | 7,197.2 | 3,975.7 | 1.81× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,250.0 | 4,000.0 | 1.81× faster |
| linalg.norm | 1,024 elements | 1,622.0 | 892.0 | 1.82× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,100.0 | 3,900.0 | 1.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,300.0 | 4,000.0 | 1.83× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 28,355.0 | 15,525.0 | 1.83× faster |
| divide | 1,024 elements | 1,048.7 | 573.9 | 1.83× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 28,330.0 | 15,500.0 | 1.83× faster |
| Array method: max | 1,024 elements | 935.9 | 512.0 | 1.83× faster |
| zeros | 1,024 elements | 326.5 | 178.6 | 1.83× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,400.0 | 3,500.0 | 1.83× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,400.0 | 3,500.0 | 1.83× faster |
| true divide | 1,024 elements | 1,049.8 | 573.9 | 1.83× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,850.0 | 2,100.0 | 1.83× faster |
| Output reuse: arccos | 8 × 3, float64 | 550.0 | 300.0 | 1.83× faster |
| fabs | 3 elements | 413.0 | 225.0 | 1.84× faster |
| Output reuse: power | 8 × 3, float64 | 1,160.0 | 630.0 | 1.84× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 3,900.0 | 1.85× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 2,000.0 | 1.85× faster |
| absolute | 1,024 elements | 740.1 | 399.6 | 1.85× faster |
| integer abs | 1,024 elements, int64 | 1,005.7 | 542.5 | 1.85× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,094.3 | 589.7 | 1.86× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,900.0 | 2,100.0 | 1.86× faster |
| in-place power | 1,024 elements | 1,300.0 | 700.0 | 1.86× faster |
| mod | 1,024 elements | 15,208.5 | 8,185.4 | 1.86× faster |
| size | 3 elements | 256.0 | 137.5 | 1.86× faster |
| interp.periodic | 1,024 elements | 51,435.5 | 27,593.5 | 1.86× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,800.0 | 1,500.0 | 1.87× faster |
| logical and | 1,024 elements | 1,603.7 | 859.0 | 1.87× faster |
| Output reuse: degrees | 8 × 3, float64 | 430.0 | 230.0 | 1.87× faster |
| size | 1,024 elements | 258.0 | 138.0 | 1.87× faster |
| empty like | 3 elements | 295.5 | 157.5 | 1.88× faster |
| Arguments: sort descending | 512 × 3, float64 | 14,015.0 | 7,460.0 | 1.88× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 1,650.0 | 1.88× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,700.0 | 900.0 | 1.89× faster |
| Arguments: empty like shape | 512 × 3, float64 | 510.0 | 270.0 | 1.89× faster |
| ndim | 3 elements | 214.5 | 113.5 | 1.89× faster |
| ndim | 1,024 elements | 214.5 | 113.5 | 1.89× faster |
| 3D vector addition | pre-existing rows | 476.3 | 251.9 | 1.89× faster |
| not equal | 1,024 elements | 728.1 | 383.2 | 1.90× faster |
| Array protocol: unpickle | 3 int64 elements | 3,893.9 | 2,048.5 | 1.90× faster |
| integer pow | 1,024 elements, int64 | 2,202.7 | 1,158.6 | 1.90× faster |
| isscalar | 3 elements | 659.5 | 346.5 | 1.90× faster |
| abs | 1,024 elements | 753.3 | 395.5 | 1.90× faster |
| isscalar | 1,024 elements | 645.0 | 338.5 | 1.91× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,500.0 | 5,500.0 | 1.91× faster |
| fromiter | 3 elements | 684.0 | 356.5 | 1.92× faster |
| Output reuse: tan | 8 × 3, float64 | 520.0 | 270.0 | 1.93× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 10,600.0 | 5,500.0 | 1.93× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,600.0 | 5,500.0 | 1.93× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,180.0 | 1,650.0 | 1.93× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 29,395.0 | 15,245.0 | 1.93× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,080.0 | 560.0 | 1.93× faster |
| integer absolute | 1,024 elements, int64 | 1,047.2 | 542.4 | 1.93× faster |
| Output reuse: abs | 512 × 3, float64 | 850.0 | 440.0 | 1.93× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,900.0 | 1,500.0 | 1.93× faster |
| Output reuse: rint | 512 × 3, float64 | 855.0 | 440.0 | 1.94× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,700.0 | 5,500.0 | 1.95× faster |
| arcsinh | 3 elements | 473.5 | 243.0 | 1.95× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,100.0 | 2,100.0 | 1.95× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,700.0 | 870.0 | 1.95× faster |
| frombuffer.writable | 3 elements | 260.0 | 133.0 | 1.95× faster |
| integer power | 1,024 elements, int64 | 2,238.2 | 1,140.3 | 1.96× faster |
| empty | 1,024 elements | 237.0 | 120.6 | 1.97× faster |
| integer add | 3 elements, int64 | 408.2 | 207.7 | 1.97× faster |
| integer remainder | 1,024 elements, int64 | 8,177.2 | 4,154.4 | 1.97× faster |
| less equal | 1,024 elements | 740.1 | 375.8 | 1.97× faster |
| integer mod | 1,024 elements, int64 | 8,172.5 | 4,144.6 | 1.97× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,500.0 | 760.0 | 1.97× faster |
| Output reuse: isinf | 512 × 3, float64 | 750.0 | 380.0 | 1.97× faster |
| nvarray | 1,024 elements | 335.8 | 170.1 | 1.97× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,700.1 | 1,367.4 | 1.97× faster |
| 3D vector component-wise multiplication | pre-existing rows | 478.1 | 241.4 | 1.98× faster |
| frombuffer.writable | 1,024 elements | 261.5 | 132.0 | 1.98× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,530.0 | 770.0 | 1.99× faster |
| Output reuse: remainder | 512 × 3, float64 | 23,645.0 | 11,890.0 | 1.99× faster |
| rint | 3 elements | 411.0 | 206.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,800.0 | 900.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,800.0 | 900.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| sin out | 8 elements | 440.0 | 220.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,600.0 | 1,300.0 | 2.00× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,320.0 | 660.0 | 2.00× faster |
| Output reuse: square | 8 × 3, float64 | 420.0 | 210.0 | 2.00× faster |
| signbit | 1,024 elements | 702.5 | 351.0 | 2.00× faster |
| logical xor | 3 elements | 436.9 | 217.9 | 2.01× faster |
| Array method: min | 1,024 elements | 945.5 | 470.1 | 2.01× faster |
| integer multiply | 3 elements, int64 | 450.3 | 223.5 | 2.01× faster |
| isinf | 1,024 elements | 722.5 | 358.0 | 2.02× faster |
| log1p | 3 elements | 425.0 | 210.0 | 2.02× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,547.9 | 4,221.5 | 2.02× faster |
| 2D vector component-wise multiplication | pre-existing rows | 481.5 | 237.6 | 2.03× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,300.0 | 3,100.0 | 2.03× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,100.0 | 2,500.0 | 2.04× faster |
| 3D vector subtraction | pre-existing rows | 477.3 | 233.9 | 2.04× faster |
| Output reuse: radians | 8 × 3, float64 | 450.0 | 220.0 | 2.05× faster |
| subtract | 1,024 elements | 798.6 | 390.4 | 2.05× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,520.0 | 1,230.0 | 2.05× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,900.0 | 2.05× faster |
| 2D vector subtraction | pre-existing rows | 473.2 | 230.3 | 2.05× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,700.0 | 2.06× faster |
| expm1 | 3 elements | 439.0 | 213.0 | 2.06× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,300.0 | 1,600.0 | 2.06× faster |
| arcsin | 3 elements | 443.5 | 215.0 | 2.06× faster |
| integer operator.power | 1,024 elements, int64 | 2,165.2 | 1,048.7 | 2.06× faster |
| equal | 1,024 elements | 723.8 | 350.5 | 2.07× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 1,450.0 | 2.07× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,900.0 | 1,400.0 | 2.07× faster |
| arctan | 3 elements | 423.0 | 204.0 | 2.07× faster |
| greater | 1,024 elements | 724.3 | 348.9 | 2.08× faster |
| Output reuse: isfinite | 512 × 3, float64 | 790.0 | 380.0 | 2.08× faster |
| pow | 1,024 elements | 18,766.0 | 9,023.2 | 2.08× faster |
| rint | 1,024 elements | 834.0 | 401.0 | 2.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,200.0 | 2,500.0 | 2.08× faster |
| square | 3 elements | 410.0 | 197.0 | 2.08× faster |
| Array protocol: pickle | 3 int64 elements | 6,106.2 | 2,931.8 | 2.08× faster |
| Array method: copy | 3 elements | 281.9 | 135.3 | 2.08× faster |
| power | 1,024 elements | 18,119.0 | 8,690.8 | 2.08× faster |
| sinh | 3 elements | 451.5 | 216.5 | 2.09× faster |
| exp | 3 elements | 445.5 | 213.5 | 2.09× faster |
| Output reuse: sin | 8 × 3, float64 | 480.0 | 230.0 | 2.09× faster |
| Output reuse: cos | 8 × 3, float64 | 480.0 | 230.0 | 2.09× faster |
| Arguments: stack dtype | 512 × 3, float64 | 5,270.0 | 2,525.0 | 2.09× faster |
| logical or | 3 elements | 439.4 | 210.4 | 2.09× faster |
| normalize | 1,024 elements | 3,504.4 | 1,673.2 | 2.09× faster |
| Array method: flatten | 3 elements | 272.6 | 129.4 | 2.11× faster |
| left shift | 3 elements | 435.4 | 206.6 | 2.11× faster |
| 2D vector addition | pre-existing rows | 525.0 | 248.8 | 2.11× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,395.0 | 660.0 | 2.11× faster |
| log2 | 3 elements | 450.5 | 213.0 | 2.12× faster |
| log10 | 3 elements | 438.0 | 207.0 | 2.12× faster |
| integer floor divide | 3 elements, int64 | 447.7 | 211.5 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,300.0 | 2,500.0 | 2.12× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,100.0 | 9,000.0 | 2.12× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,550.0 | 730.0 | 2.12× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,100.0 | 2,400.0 | 2.12× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 5,100.0 | 2,400.0 | 2.12× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 800.0 | 2.12× faster |
| less | 1,024 elements | 740.5 | 348.4 | 2.13× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,590.0 | 2,630.0 | 2.13× faster |
| integer subtract | 3 elements, int64 | 406.5 | 190.7 | 2.13× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,800.0 | 12,100.0 | 2.13× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,400.0 | 3,000.0 | 2.13× faster |
| greater equal | 1,024 elements | 742.7 | 348.0 | 2.13× faster |
| right shift | 3 elements | 437.8 | 204.9 | 2.14× faster |
| array | 3 elements | 412.5 | 192.6 | 2.14× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,000.0 | 2,800.0 | 2.14× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| Output reuse: square | 512 × 3, float64 | 880.0 | 410.0 | 2.15× faster |
| Output reuse: trunc | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| arctan2 | 1,024 elements | 14,184.0 | 6,590.8 | 2.15× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 990.0 | 460.0 | 2.15× faster |
| deg2rad | 3 elements | 391.4 | 181.7 | 2.15× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 461.6 | 213.5 | 2.16× faster |
| Output reuse: ptp | 512 × 3, float64 | 32,380.0 | 14,960.0 | 2.16× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,200.0 | 2,400.0 | 2.17× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,200.0 | 8,400.0 | 2.17× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,900.0 | 1,800.0 | 2.17× faster |
| Arguments: transpose axes | 512 × 3, float64 | 520.0 | 240.0 | 2.17× faster |
| argmax | 1,024 elements | 1,316.0 | 607.0 | 2.17× faster |
| log | 3 elements | 443.5 | 204.5 | 2.17× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,300.0 | 2,900.0 | 2.17× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,300.0 | 2,900.0 | 2.17× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,700.0 | 1,700.0 | 2.18× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,750.0 | 3,100.0 | 2.18× faster |
| radians | 3 elements | 394.4 | 180.8 | 2.18× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,500.0 | 1,600.0 | 2.19× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,600.0 | 2.19× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,600.0 | 2.19× faster |
| Output reuse: add | 512 × 3, float64 | 1,105.0 | 505.0 | 2.19× faster |
| integer less | 1,024 elements, int64 | 820.8 | 374.5 | 2.19× faster |
| integer greater | 1,024 elements, int64 | 762.8 | 347.9 | 2.19× faster |
| Output reuse: less equal | 512 × 3, float64 | 1,010.0 | 460.0 | 2.20× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,600.0 | 2,550.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,300.0 | 1,500.0 | 2.20× faster |
| Arguments: fromiter count | 8 Python integers | 860.0 | 390.0 | 2.21× faster |
| Arguments: astype dtype | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| arctan2 | 3 elements | 472.2 | 213.5 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,800.0 | 8,500.0 | 2.21× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,400.0 | 4,700.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,200.0 | 2,800.0 | 2.21× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 12,200.0 | 5,500.0 | 2.22× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,110.0 | 500.0 | 2.22× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,710.0 | 770.0 | 2.22× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 1,800.0 | 2.22× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 2,000.0 | 900.0 | 2.22× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,700.0 | 3,000.0 | 2.23× faster |
| integer power | 3 elements, int64 | 426.4 | 190.7 | 2.24× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,975.0 | 1,330.0 | 2.24× faster |
| Output reuse: amin | 512 × 3, float64 | 15,975.0 | 7,140.0 | 2.24× faster |
| degrees | 3 elements | 391.8 | 175.0 | 2.24× faster |
| matmul | 1,024 elements | 1,107.3 | 493.7 | 2.24× faster |
| bitwise and | 3 elements | 426.6 | 189.7 | 2.25× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,600.0 | 1,600.0 | 2.25× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 495.0 | 220.0 | 2.25× faster |
| rad2deg | 3 elements | 394.7 | 175.0 | 2.26× faster |
| where(condition): 1d | 512 elements | 2,030.0 | 900.0 | 2.26× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,950.0 | 8,400.0 | 2.26× faster |
| Output reuse: amax | 512 × 3, float64 | 16,070.0 | 7,110.0 | 2.26× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,400.0 | 4,600.0 | 2.26× faster |
| where(condition): 1d | 8 elements | 430.0 | 190.0 | 2.26× faster |
| Output reuse: sign | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| Output reuse: logical not | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| bitwise or | 3 elements | 437.9 | 193.4 | 2.26× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,800.0 | 3,000.0 | 2.27× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 1,500.0 | 2.27× faster |
| bitwise xor | 3 elements | 431.0 | 189.9 | 2.27× faster |
| integer pow | 3 elements, int64 | 429.5 | 189.1 | 2.27× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 20,500.0 | 9,000.0 | 2.28× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,100.0 | 1,800.0 | 2.28× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,100.0 | 1,800.0 | 2.28× faster |
| signbit | 3 elements | 431.0 | 189.0 | 2.28× faster |
| isinf | 3 elements | 384.5 | 168.5 | 2.28× faster |
| integer equal | 3 elements, int64 | 428.1 | 187.5 | 2.28× faster |
| frombuffer | 3 elements | 285.5 | 125.0 | 2.28× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,600.0 | 700.0 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 700.0 | 2.29× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,800.0 | 2,100.0 | 2.29× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 700.0 | 2.29× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 800.0 | 350.0 | 2.29× faster |
| integer greater equal | 1,024 elements, int64 | 777.6 | 340.1 | 2.29× faster |
| integer mod | 3 elements, int64 | 445.7 | 194.9 | 2.29× faster |
| integer less equal | 1,024 elements, int64 | 768.2 | 335.9 | 2.29× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,750.0 | 4,700.0 | 2.29× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 25,400.0 | 11,100.0 | 2.29× faster |
| integer remainder | 3 elements, int64 | 445.2 | 194.4 | 2.29× faster |
| integer less | 3 elements, int64 | 395.0 | 171.9 | 2.30× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,450.0 | 1,500.0 | 2.30× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 10,700.0 | 4,650.0 | 2.30× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,800.0 | 8,600.0 | 2.30× faster |
| integer less equal | 3 elements, int64 | 429.0 | 186.3 | 2.30× faster |
| frombuffer | 1,024 elements | 281.0 | 122.0 | 2.30× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,820.0 | 790.0 | 2.30× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 530.0 | 230.0 | 2.30× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,850.0 | 11,200.0 | 2.31× faster |
| isnan | 3 elements | 384.5 | 166.5 | 2.31× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,700.0 | 1,600.0 | 2.31× faster |
| Array method: astype | 3 elements | 379.9 | 164.2 | 2.31× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,400.0 | 1,900.0 | 2.32× faster |
| 3D vector component-wise division | pre-existing rows | 468.5 | 202.3 | 2.32× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 580.0 | 250.0 | 2.32× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,500.0 | 11,400.0 | 2.32× faster |
| where(condition): 2d | 512 × 2 | 6,650.0 | 2,860.0 | 2.33× faster |
| cumprod | 1,024 elements | 5,059.0 | 2,171.7 | 2.33× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| sqrt out | 8 elements | 420.0 | 180.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| Output reuse: positive | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| integer not equal | 3 elements, int64 | 432.5 | 185.3 | 2.33× faster |
| less | 3 elements | 440.2 | 188.5 | 2.34× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,180.0 | 505.0 | 2.34× faster |
| logical or | 1,024 elements | 1,588.2 | 678.4 | 2.34× faster |
| 2D vector component-wise division | pre-existing rows | 462.2 | 197.3 | 2.34× faster |
| Arguments: bincount weights | 8 elements | 680.0 | 290.0 | 2.34× faster |
| integer greater | 3 elements, int64 | 403.5 | 172.0 | 2.35× faster |
| integer greater equal | 3 elements, int64 | 406.2 | 173.1 | 2.35× faster |
| floor | 3 elements | 403.7 | 171.8 | 2.35× faster |
| ceil | 3 elements | 403.8 | 171.7 | 2.35× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,000.0 | 1,700.0 | 2.35× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 4,000.0 | 1,700.0 | 2.35× faster |
| greater | 3 elements | 444.8 | 188.9 | 2.35× faster |
| where(condition): 2d | 8 × 2 | 730.0 | 310.0 | 2.35× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,850.0 | 8,000.0 | 2.36× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,400.0 | 2.36× faster |
| Output reuse: greater equal | 512 × 3, float64 | 990.0 | 420.0 | 2.36× faster |
| equal | 3 elements | 442.5 | 187.5 | 2.36× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 21,500.0 | 9,100.0 | 2.36× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 25,800.0 | 10,900.0 | 2.37× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,500.0 | 1,900.0 | 2.37× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| multiply | 1,024 elements | 822.7 | 346.1 | 2.38× faster |
| hypot | 3 elements | 435.1 | 183.0 | 2.38× faster |
| floor divide | 1,024 elements | 15,193.0 | 6,388.5 | 2.38× faster |
| not equal | 3 elements | 446.2 | 187.5 | 2.38× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 620.0 | 260.0 | 2.38× faster |
| integer operator.add | 3 elements, int64 | 438.4 | 183.4 | 2.39× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,500.0 | 2,300.0 | 2.39× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,770.0 | 740.0 | 2.39× faster |
| greater equal | 3 elements | 444.7 | 185.9 | 2.39× faster |
| isfinite | 3 elements | 439.0 | 183.5 | 2.39× faster |
| add | 1,024 elements | 807.9 | 337.6 | 2.39× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 29,000.0 | 12,100.0 | 2.40× faster |
| dot | 1,024 elements | 902.5 | 376.3 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 500.0 | 2.40× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,080.0 | 450.0 | 2.40× faster |
| less equal | 3 elements | 445.4 | 185.5 | 2.40× faster |
| Output reuse: rint | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 29,100.0 | 12,050.0 | 2.41× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,600.0 | 1,900.0 | 2.42× faster |
| Output reuse: greater | 512 × 3, float64 | 1,030.0 | 425.0 | 2.42× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 26,700.0 | 11,000.0 | 2.43× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| Arguments: transpose axes | 8 × 3, float64 | 510.0 | 210.0 | 2.43× faster |
| logical and | 3 elements | 441.9 | 181.6 | 2.43× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 3,140.0 | 1,290.0 | 2.43× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 5,000.0 | 2,050.0 | 2.44× faster |
| integer operator.multiply | 3 elements, int64 | 442.5 | 181.4 | 2.44× faster |
| integer divmod | 3 elements, int64 | 1,102.6 | 452.0 | 2.44× faster |
| column stack | 1,024 elements | 3,611.5 | 1,479.0 | 2.44× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,100.0 | 450.0 | 2.44× faster |
| round.decimals | 3 elements | 2,788.0 | 1,139.5 | 2.45× faster |
| integer negative | 1,024 elements, int64 | 658.1 | 268.9 | 2.45× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,900.0 | 2,000.0 | 2.45× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,550.0 | 2.45× faster |
| operator.divmod | 3 elements | 1,165.2 | 475.0 | 2.45× faster |
| integer equal | 1,024 elements, int64 | 772.1 | 314.6 | 2.45× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,400.0 | 2,200.0 | 2.45× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,500.0 | 2.47× faster |
| copysign | 3 elements | 454.5 | 184.0 | 2.47× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,600.0 | 1,450.0 | 2.48× faster |
| squeeze | 1 × 16 × 64 | 375.0 | 151.0 | 2.48× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,250.0 | 500.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,750.0 | 1,500.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,750.0 | 700.0 | 2.50× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| in-place power | 3 elements | 500.0 | 200.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,150.0 | 1,650.0 | 2.52× faster |
| around.decimals | 3 elements | 2,727.0 | 1,084.0 | 2.52× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 12,350.0 | 4,900.0 | 2.52× faster |
| Arguments: tobytes order | 8 × 3, float64 | 430.0 | 170.0 | 2.53× faster |
| Output reuse: abs | 8 × 3, float64 | 430.0 | 170.0 | 2.53× faster |
| Output reuse: floor | 8 × 3, float64 | 430.0 | 170.0 | 2.53× faster |
| Output reuse: ceil | 8 × 3, float64 | 430.0 | 170.0 | 2.53× faster |
| Output reuse: isnan | 8 × 3, float64 | 430.0 | 170.0 | 2.53× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,500.0 | 2.53× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,500.0 | 2.53× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,500.0 | 2.53× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,500.0 | 2.53× faster |
| Array method: astype | 1,024 elements | 1,036.2 | 407.6 | 2.54× faster |
| operator.floordiv | 3 elements | 486.1 | 191.0 | 2.55× faster |
| bincount | 3 elements | 542.0 | 212.5 | 2.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,300.0 | 900.0 | 2.56× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,600.0 | 1,800.0 | 2.56× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,600.0 | 1,800.0 | 2.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,300.0 | 900.0 | 2.56× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,350.0 | 1,700.0 | 2.56× faster |
| Output reuse: negative | 8 × 3, float64 | 435.0 | 170.0 | 2.56× faster |
| arccos | 3 elements | 411.1 | 160.6 | 2.56× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,100.0 | 1,600.0 | 2.56× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,100.0 | 1,600.0 | 2.56× faster |
| Output reuse: sqrt | 8 × 3, float64 | 410.0 | 160.0 | 2.56× faster |
| minimum | 3 elements | 442.6 | 172.6 | 2.56× faster |
| operator.left shift | 3 elements | 474.7 | 184.7 | 2.57× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 700.0 | 2.57× faster |
| operator.right shift | 3 elements | 480.3 | 186.7 | 2.57× faster |
| Array method: flatten | 1,024 elements | 507.5 | 196.5 | 2.58× faster |
| result type | 1,024 elements | 221.9 | 85.8 | 2.59× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 11,900.0 | 4,600.0 | 2.59× faster |
| logical not | 3 elements | 399.5 | 154.4 | 2.59× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,700.0 | 2.59× faster |
| maximum | 3 elements | 447.0 | 172.7 | 2.59× faster |
| integer operator.less | 1,024 elements, int64 | 829.8 | 320.4 | 2.59× faster |
| Output reuse: sign | 512 × 3, float64 | 1,580.0 | 610.0 | 2.59× faster |
| concatenate | 3 elements | 772.5 | 298.0 | 2.59× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,000.0 | 2,700.0 | 2.59× faster |
| Arguments: searchsorted right | 512 elements | 1,220.0 | 470.0 | 2.60× faster |
| operator.matmul | 1,024 elements | 1,098.5 | 423.0 | 2.60× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 29,350.0 | 11,300.0 | 2.60× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,500.0 | 2.60× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,300.0 | 500.0 | 2.60× faster |
| cos | 3 elements | 393.8 | 151.2 | 2.60× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,600.0 | 2,150.0 | 2.60× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,960.0 | 1,520.0 | 2.61× faster |
| Array method: copy | 1,024 elements | 530.0 | 202.6 | 2.62× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 442.0 | 168.5 | 2.62× faster |
| Output reuse: equal | 512 × 3, float64 | 1,010.0 | 385.0 | 2.62× faster |
| copy | 3 elements | 578.5 | 220.5 | 2.62× faster |
| sin | 3 elements | 397.8 | 151.6 | 2.62× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,050.0 | 400.0 | 2.62× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,050.0 | 400.0 | 2.62× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,200.0 | 1,600.0 | 2.62× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,200.0 | 1,600.0 | 2.62× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 1,600.0 | 2.62× faster |
| Output reuse: signbit | 8 × 3, float64 | 420.0 | 160.0 | 2.62× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,000.0 | 1,900.0 | 2.63× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 1,900.0 | 2.63× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 25,550.0 | 9,700.0 | 2.63× faster |
| integer operator.subtract | 3 elements, int64 | 449.1 | 170.4 | 2.64× faster |
| tan | 3 elements | 403.1 | 152.8 | 2.64× faster |
| integer operator.greater | 1,024 elements, int64 | 855.3 | 324.2 | 2.64× faster |
| Output reuse: less | 512 × 3, float64 | 1,030.0 | 390.0 | 2.64× faster |
| bitwise invert | 3 elements | 399.2 | 151.1 | 2.64× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,850.0 | 700.0 | 2.64× faster |
| fmax | 3 elements | 477.5 | 180.5 | 2.65× faster |
| invert | 3 elements | 397.2 | 150.1 | 2.65× faster |
| Output reuse: fabs | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 2,000.0 | 2.65× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,700.0 | 2,900.0 | 2.66× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,250.0 | 1,600.0 | 2.66× faster |
| Output reuse: isinf | 8 × 3, float64 | 425.0 | 160.0 | 2.66× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,435.0 | 540.0 | 2.66× faster |
| result type | 3 elements | 228.4 | 85.9 | 2.66× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,350.0 | 7,650.0 | 2.66× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,810.0 | 680.0 | 2.66× faster |
| integer positive | 3 elements, int64 | 367.9 | 138.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,800.0 | 1,800.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,400.0 | 1,650.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 450.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 640.0 | 240.0 | 2.67× faster |
| bitwise not | 3 elements | 399.0 | 149.6 | 2.67× faster |
| fmin | 3 elements | 481.5 | 180.5 | 2.67× faster |
| integer negative | 3 elements, int64 | 372.1 | 139.4 | 2.67× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,070.0 | 400.0 | 2.68× faster |
| positive | 3 elements | 396.4 | 148.1 | 2.68× faster |
| nonzero | 3 elements | 605.0 | 226.0 | 2.68× faster |
| integer operator.greater equal | 1,024 elements, int64 | 862.2 | 322.0 | 2.68× faster |
| transpose | 1 × 3 | 437.0 | 163.0 | 2.68× faster |
| Output reuse: not equal | 512 × 3, float64 | 1,020.0 | 380.0 | 2.68× faster |
| atleast 1d | 1,024 elements | 302.0 | 112.5 | 2.68× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,300.0 | 1,600.0 | 2.69× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,300.0 | 1,600.0 | 2.69× faster |
| Output reuse: isfinite | 8 × 3, float64 | 430.0 | 160.0 | 2.69× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 25,000.0 | 9,300.0 | 2.69× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,000.0 | 2,600.0 | 2.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,300.0 | 2.69× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,640.0 | 980.0 | 2.69× faster |
| integer maximum | 3 elements, int64 | 410.3 | 152.2 | 2.70× faster |
| reshape | 1,024 elements | 794.0 | 294.5 | 2.70× faster |
| logical xor | 1,024 elements | 2,198.0 | 813.5 | 2.70× faster |
| integer operator.less equal | 1,024 elements, int64 | 867.0 | 320.3 | 2.71× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,150.0 | 6,700.0 | 2.71× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,150.0 | 1,900.0 | 2.71× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,440.0 | 900.0 | 2.71× faster |
| sign | 3 elements | 408.9 | 150.7 | 2.71× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,900.0 | 700.0 | 2.71× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 23,350.0 | 8,600.0 | 2.72× faster |
| count nonzero | 3 elements | 310.0 | 114.0 | 2.72× faster |
| integer operator.remainder | 3 elements, int64 | 460.7 | 169.4 | 2.72× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,900.0 | 1,800.0 | 2.72× faster |
| shape | 3 elements | 244.0 | 89.5 | 2.73× faster |
| atleast 1d | 3 elements | 304.5 | 111.5 | 2.73× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,500.0 | 9,700.0 | 2.73× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,100.0 | 1,500.0 | 2.73× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,500.0 | 2.73× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,100.0 | 1,500.0 | 2.73× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 21,050.0 | 7,700.0 | 2.73× faster |
| shape | 1,024 elements | 243.5 | 89.0 | 2.74× faster |
| integer operator.negative | 1,024 elements, int64 | 698.6 | 254.3 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,600.0 | 2.75× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,600.0 | 2.75× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,600.0 | 2.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,500.0 | 2,000.0 | 2.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,650.0 | 600.0 | 2.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,650.0 | 600.0 | 2.75× faster |
| unravel index | 3 elements | 919.5 | 333.5 | 2.76× faster |
| reshape | 3 elements | 764.0 | 277.0 | 2.76× faster |
| nanmax | 1,024 elements, finite/NaN | 3,486.0 | 1,262.0 | 2.76× faster |
| concatenate | 1,024 elements | 1,340.5 | 485.0 | 2.76× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,600.0 | 1,300.0 | 2.77× faster |
| transpose | 16 × 64 | 438.5 | 158.0 | 2.78× faster |
| squared length | 1,024 elements | 991.2 | 357.0 | 2.78× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 22,550.0 | 8,100.0 | 2.78× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,550.0 | 6,300.0 | 2.79× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,400.0 | 2.79× faster |
| operator.xor | 3 elements | 475.6 | 170.7 | 2.79× faster |
| Arguments: interp period | 512 elements | 22,620.0 | 8,110.0 | 2.79× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,300.0 | 1,900.0 | 2.79× faster |
| Output reuse: concatenate | 8 × 3, float64 | 1,060.0 | 380.0 | 2.79× faster |
| diagonal | 32 × 32 | 748.0 | 268.0 | 2.79× faster |
| inner | 1,024 elements | 1,159.5 | 414.5 | 2.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,400.0 | 500.0 | 2.80× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 25,200.0 | 9,000.0 | 2.80× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,400.0 | 500.0 | 2.80× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,900.0 | 7,100.0 | 2.80× faster |
| integer operator.power | 3 elements, int64 | 486.1 | 172.9 | 2.81× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,600.0 | 2.81× faster |
| Output reuse: invert | 8 × 3, int64 | 450.0 | 160.0 | 2.81× faster |
| integer minimum | 3 elements, int64 | 425.7 | 151.0 | 2.82× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,800.0 | 9,150.0 | 2.82× faster |
| integer absolute | 3 elements, int64 | 375.2 | 133.0 | 2.82× faster |
| diagonal | 1 × 3 | 718.5 | 254.5 | 2.82× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,800.0 | 1,700.0 | 2.82× faster |
| true divide | 3 elements | 414.9 | 146.9 | 2.82× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,160.0 | 410.0 | 2.83× faster |
| divide | 3 elements | 416.1 | 147.0 | 2.83× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,700.0 | 600.0 | 2.83× faster |
| integer operator.bitwise and | 3 elements, int64 | 454.9 | 160.2 | 2.84× faster |
| integer operator.equal | 3 elements, int64 | 449.4 | 157.9 | 2.85× faster |
| invert | 1,024 elements | 1,061.5 | 372.9 | 2.85× faster |
| bitwise invert | 1,024 elements | 1,063.8 | 372.9 | 2.85× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 4,000.0 | 1,400.0 | 2.86× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,150.0 | 1,800.0 | 2.86× faster |
| nanmin | 1,024 elements, finite/NaN | 3,578.5 | 1,250.5 | 2.86× faster |
| integer operator.bitwise or | 3 elements, int64 | 462.9 | 161.6 | 2.86× faster |
| integer operator.not equal | 3 elements, int64 | 456.9 | 159.4 | 2.87× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,500.0 | 2.87× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,650.0 | 6,500.0 | 2.87× faster |
| integer operator.less | 3 elements, int64 | 452.0 | 157.4 | 2.87× faster |
| integer operator.greater equal | 3 elements, int64 | 455.2 | 158.4 | 2.87× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,600.0 | 2.88× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,600.0 | 2.88× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,600.0 | 2.88× faster |
| Output reuse: invert | 512 × 3, int64 | 1,280.0 | 445.0 | 2.88× faster |
| square | 1,024 elements | 790.0 | 274.5 | 2.88× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,900.0 | 1,700.0 | 2.88× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,750.0 | 1,300.0 | 2.88× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 1,800.0 | 2.89× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 450.0 | 2.89× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 450.0 | 2.89× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 450.0 | 2.89× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 450.0 | 2.89× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,350.0 | 1,850.0 | 2.89× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,820.0 | 975.0 | 2.89× faster |
| integer abs | 3 elements, int64 | 382.7 | 132.3 | 2.89× faster |
| interp.unordered | 1,024 elements | 42,735.0 | 14,755.0 | 2.90× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,450.0 | 500.0 | 2.90× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,450.0 | 500.0 | 2.90× faster |
| bitwise not | 1,024 elements | 1,082.8 | 373.0 | 2.90× faster |
| integer operator.greater | 3 elements, int64 | 456.2 | 157.0 | 2.91× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 30,100.0 | 10,350.0 | 2.91× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,450.0 | 1,530.0 | 2.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 1,200.0 | 2.92× faster |
| integer not equal | 1,024 elements, int64 | 804.4 | 275.4 | 2.92× faster |
| integer operator.less equal | 3 elements, int64 | 458.3 | 156.9 | 2.92× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,700.0 | 1,600.0 | 2.94× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,350.0 | 800.0 | 2.94× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,700.0 | 2.94× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,700.0 | 2.94× faster |
| integer operator.not equal | 1,024 elements, int64 | 821.7 | 279.2 | 2.94× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,340.6 | 454.7 | 2.95× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,180.0 | 400.0 | 2.95× faster |
| linspace: dtype=float64 | 512 samples | 7,335.0 | 2,485.0 | 2.95× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,910.0 | 2,340.0 | 2.95× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,700.0 | 2,600.0 | 2.96× faster |
| empty like | 1,024 elements | 443.0 | 149.5 | 2.96× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,550.0 | 2.97× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,050.0 | 1,700.0 | 2.97× faster |
| where | 1,024 elements | 2,156.2 | 724.9 | 2.97× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,200.0 | 400.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,200.0 | 400.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 1,800.0 | 3.00× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 29,700.0 | 9,900.0 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 400.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 400.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 400.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 400.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 400.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,700.0 | 1,900.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 200.0 | 3.00× faster |
| Output reuse: fmax | 8 × 3, float64 | 720.0 | 240.0 | 3.00× faster |
| sqrt | 3 elements | 394.2 | 131.2 | 3.00× faster |
| abs | 3 elements | 410.7 | 136.5 | 3.01× faster |
| absolute | 3 elements | 411.1 | 136.2 | 3.02× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,150.0 | 1,700.0 | 3.03× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,030.0 | 340.0 | 3.03× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,490.0 | 1,150.0 | 3.03× faster |
| atleast 2d | 3 elements | 614.0 | 202.0 | 3.04× faster |
| Output reuse: fmin | 8 × 3, float64 | 730.0 | 240.0 | 3.04× faster |
| integer operator.equal | 1,024 elements, int64 | 828.6 | 272.4 | 3.04× faster |
| Output reuse: add | 8 × 3, float64 | 700.0 | 230.0 | 3.04× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,800.0 | 1,900.0 | 3.05× faster |
| fmin.different | 3 elements | 435.0 | 142.5 | 3.05× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,500.0 | 1,800.0 | 3.06× faster |
| Array protocol: contains | 1,024 int64 elements | 2,466.6 | 805.6 | 3.06× faster |
| operator.divmod | 1,024 elements | 9,375.5 | 3,061.6 | 3.06× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,900.0 | 1,600.0 | 3.06× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,900.0 | 1,600.0 | 3.06× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 735.0 | 240.0 | 3.06× faster |
| random.rand | 1,024 elements | 7,396.5 | 2,414.0 | 3.06× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,190.0 | 1,040.0 | 3.07× faster |
| negative | 3 elements | 412.9 | 134.6 | 3.07× faster |
| 2D vector absolute value | pre-existing rows | 405.6 | 132.2 | 3.07× faster |
| Array method: prod | 3 elements | 738.5 | 240.0 | 3.08× faster |
| indices | 32 × 32 | 4,324.0 | 1,405.0 | 3.08× faster |
| atleast 2d | 1,024 elements | 622.0 | 202.0 | 3.08× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,700.0 | 1,200.0 | 3.08× faster |
| linspace: dtype=bool | 512 samples | 8,190.0 | 2,655.0 | 3.08× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 5,100.0 | 1,650.0 | 3.09× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,020.0 | 330.0 | 3.09× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 1,450.0 | 3.10× faster |
| squared distance | 1,024 elements | 2,147.9 | 690.8 | 3.11× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 1,800.0 | 3.11× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 2,800.0 | 900.0 | 3.11× faster |
| argmin | 1,024 elements | 1,313.5 | 422.0 | 3.11× faster |
| integer operator.positive | 3 elements, int64 | 399.7 | 128.3 | 3.12× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,300.0 | 1,700.0 | 3.12× faster |
| linspace: retstep=True | 512 samples | 6,615.0 | 2,120.0 | 3.12× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 1,030.0 | 330.0 | 3.12× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 750.0 | 240.0 | 3.12× faster |
| integer operator.invert | 1,024 elements, int64 | 1,108.7 | 354.5 | 3.13× faster |
| frombuffer.offset | 3 elements | 586.5 | 187.5 | 3.13× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,700.0 | 1,500.0 | 3.13× faster |
| flip | 3 elements | 514.0 | 164.0 | 3.13× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,180.0 | 695.0 | 3.14× faster |
| bitwise or | 1,024 elements | 1,177.2 | 374.9 | 3.14× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,400.0 | 3.14× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 700.0 | 3.14× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 350.0 | 3.14× faster |
| 2D vector unary plus | pre-existing rows | 415.7 | 132.1 | 3.15× faster |
| integer operator.invert | 3 elements, int64 | 426.0 | 135.2 | 3.15× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 4,100.0 | 1,300.0 | 3.15× faster |
| flip | 1,024 elements | 515.5 | 163.0 | 3.16× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,700.0 | 1,800.0 | 3.17× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 1,800.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,400.0 | 1,700.0 | 3.18× faster |
| frombuffer.offset | 1,024 elements | 586.0 | 184.0 | 3.18× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,100.0 | 1,600.0 | 3.19× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,100.0 | 1,600.0 | 3.19× faster |
| integer operator.negative | 3 elements, int64 | 404.3 | 126.8 | 3.19× faster |
| 3D vector absolute value | pre-existing rows | 419.9 | 131.6 | 3.19× faster |
| Array method: max | 3 elements | 704.4 | 220.5 | 3.19× faster |
| squeeze | 1 × 3 | 375.5 | 117.5 | 3.20× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,800.0 | 1,500.0 | 3.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| vecdot | 1,024 elements | 986.0 | 308.0 | 3.20× faster |
| variable-count repeat | 512 elements, int64, reversed | 16,700.0 | 5,200.0 | 3.21× faster |
| integer divmod | 1,024 elements, int64 | 9,275.0 | 2,886.2 | 3.21× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,500.0 | 1,400.0 | 3.21× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,500.0 | 1,400.0 | 3.21× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,400.0 | 3.21× faster |
| copy | 1,024 elements | 932.5 | 290.0 | 3.22× faster |
| 3D vector unary plus | pre-existing rows | 416.3 | 129.4 | 3.22× faster |
| linspace: dtype=int64 | 512 samples | 8,980.0 | 2,790.0 | 3.22× faster |
| divmod | 1,024 elements | 14,501.0 | 4,502.9 | 3.22× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,770.0 | 1,170.0 | 3.22× faster |
| bool | scalar 1,024 | 285.5 | 88.5 | 3.23× faster |
| Output reuse: subtract | 8 × 3, float64 | 710.0 | 220.0 | 3.23× faster |
| Output reuse: divide | 8 × 3, float64 | 710.0 | 220.0 | 3.23× faster |
| bool | scalar 3 | 286.0 | 88.5 | 3.23× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,200.0 | 4,700.0 | 3.23× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,500.0 | 1,700.0 | 3.24× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,500.0 | 1,700.0 | 3.24× faster |
| Array method: all | 1,024 elements | 2,606.5 | 804.0 | 3.24× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 6,000.0 | 1,850.0 | 3.24× faster |
| take | 1,024 elements | 4,603.5 | 1,419.0 | 3.24× faster |
| Output reuse: isposinf | 512 × 3, float64 | 3,180.0 | 980.0 | 3.24× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,900.0 | 1,200.0 | 3.25× faster |
| in-place floor divide | 3 elements | 1,300.0 | 400.0 | 3.25× faster |
| sort | 3 elements, non-monotonic | 1,003.0 | 308.0 | 3.26× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,900.0 | 1,500.0 | 3.27× faster |
| around.decimals | 1,024 elements | 4,275.5 | 1,307.0 | 3.27× faster |
| Output reuse: multiply | 8 × 3, float64 | 720.0 | 220.0 | 3.27× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,900.0 | 1,800.0 | 3.28× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,900.0 | 1,800.0 | 3.28× faster |
| Arguments: index range | 512 × 3, float64 | 30,330.0 | 9,225.0 | 3.29× faster |
| array equiv | 3 elements | 2,013.5 | 611.0 | 3.30× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,550.0 | 470.0 | 3.30× faster |
| Output reuse: clip | 8 × 3, float64 | 2,280.0 | 690.0 | 3.30× faster |
| Array method: prod | 1,024 elements | 1,872.5 | 566.5 | 3.31× faster |
| Arguments: fromiter count | 512 Python integers | 9,475.0 | 2,865.0 | 3.31× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 1,600.0 | 3.31× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,620.0 | 790.0 | 3.32× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,144.7 | 345.0 | 3.32× faster |
| Arguments: diff order axis | 512 × 3, float64 | 10,145.0 | 3,055.0 | 3.32× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,300.0 | 4,600.0 | 3.33× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 1,500.0 | 3.33× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,000.0 | 1,800.0 | 3.33× faster |
| round.decimals | 1,024 elements | 4,290.0 | 1,287.0 | 3.33× faster |
| variable-count repeat | 512 elements, float64, reversed | 16,350.0 | 4,900.0 | 3.34× faster |
| bitwise xor | 1,024 elements | 1,152.6 | 344.7 | 3.34× faster |
| eye | 32 × 32 | 1,664.5 | 497.5 | 3.35× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,700.0 | 2,000.0 | 3.35× faster |
| integer operator.absolute | 3 elements, int64 | 427.6 | 127.6 | 3.35× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,700.0 | 1,400.0 | 3.36× faster |
| Array method: min | 3 elements | 694.6 | 206.7 | 3.36× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,700.0 | 1,100.0 | 3.36× faster |
| vstack | 1,024 elements | 3,291.5 | 977.5 | 3.37× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,400.0 | 1,600.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 1,600.0 | 3.38× faster |
| bitwise and | 1,024 elements | 1,166.3 | 344.7 | 3.38× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,100.0 | 1,800.0 | 3.39× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,100.0 | 1,800.0 | 3.39× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 3,050.0 | 900.0 | 3.39× faster |
| arange | 3 elements | 480.1 | 141.5 | 3.39× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,480.0 | 730.0 | 3.40× faster |
| array equal | 3 elements | 1,570.5 | 462.0 | 3.40× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,100.0 | 1,500.0 | 3.40× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 1,500.0 | 3.40× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,100.0 | 1,500.0 | 3.40× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| bincount | 1,024 elements | 1,682.0 | 493.5 | 3.41× faster |
| Arguments: index range | 8 × 3, float64 | 2,355.0 | 690.0 | 3.41× faster |
| Output reuse: positive | 512 × 3, float64 | 990.0 | 290.0 | 3.41× faster |
| integer subtract | 1,024 elements, int64 | 1,372.6 | 401.6 | 3.42× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,880.0 | 550.0 | 3.42× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 1,550.0 | 3.42× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,500.0 | 1,900.0 | 3.42× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,540.0 | 450.0 | 3.42× faster |
| array equal | 1,024 elements | 2,224.5 | 649.5 | 3.42× faster |
| unique: return counts | 512 elements | 14,675.0 | 4,280.0 | 3.43× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,270.0 | 370.0 | 3.43× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,700.0 | 1,950.0 | 3.44× faster |
| column stack | 3 elements | 2,336.0 | 678.5 | 3.44× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,800.0 | 1,100.0 | 3.45× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,800.0 | 1,100.0 | 3.45× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,800.0 | 1,100.0 | 3.45× faster |
| count nonzero | 1,024 elements | 1,052.0 | 304.0 | 3.46× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,200.0 | 1,500.0 | 3.47× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,700.0 | 490.0 | 3.47× faster |
| Array protocol: reversed | 1,024 int64 elements | 33,861.0 | 9,756.0 | 3.47× faster |
| random.uniform | 1,024 elements | 9,562.0 | 2,754.5 | 3.47× faster |
| Output reuse: maximum | 8 × 3, float64 | 730.0 | 210.0 | 3.48× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,000.0 | 1,150.0 | 3.48× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,090.4 | 312.4 | 3.49× faster |
| diag | 3 elements | 1,286.5 | 368.0 | 3.50× faster |
| integer floor divide | 1,024 elements, int64 | 8,175.2 | 2,337.3 | 3.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,300.0 | 1,800.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,650.0 | 1,900.0 | 3.50× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,750.0 | 500.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,050.0 | 300.0 | 3.50× faster |
| in-place right shift | 1,024 elements | 2,100.0 | 600.0 | 3.50× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 383.0 | 109.0 | 3.51× faster |
| integer multiply | 1,024 elements, int64 | 1,210.6 | 343.9 | 3.52× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,700.0 | 1,900.0 | 3.53× faster |
| isclose | 1,024 elements | 20,742.0 | 5,880.5 | 3.53× faster |
| fliplr | 3 elements | 447.0 | 126.5 | 3.53× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,380.0 | 390.0 | 3.54× faster |
| fromiter | 1,024 elements | 18,307.0 | 5,169.5 | 3.54× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| divmod | 3 elements | 1,176.3 | 331.7 | 3.55× faster |
| Array method: sum | 1,024 elements | 941.9 | 265.6 | 3.55× faster |
| vstack | 3 elements | 2,540.5 | 715.5 | 3.55× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 987.7 | 276.8 | 3.57× faster |
| operator.floordiv | 1,024 elements | 8,099.6 | 2,269.8 | 3.57× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 5,000.0 | 1,400.0 | 3.57× faster |
| Output reuse: minimum | 8 × 3, float64 | 750.0 | 210.0 | 3.57× faster |
| Output reuse: copysign | 8 × 3, float64 | 750.0 | 210.0 | 3.57× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,540.0 | 430.0 | 3.58× faster |
| Array method: any | 3 elements | 1,408.5 | 393.0 | 3.58× faster |
| 2D vector addition | indexed row, tuple as right operand | 992.0 | 276.3 | 3.59× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,950.0 | 1,100.0 | 3.59× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,580.0 | 440.0 | 3.59× faster |
| integer add | 1,024 elements, int64 | 1,092.2 | 303.5 | 3.60× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,800.0 | 500.0 | 3.60× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,800.0 | 500.0 | 3.60× faster |
| diag | 32 elements | 1,777.0 | 493.5 | 3.60× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,700.0 | 3,800.0 | 3.61× faster |
| Array protocol: iter | 1,024 int64 elements | 33,713.0 | 9,344.5 | 3.61× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,450.0 | 400.0 | 3.62× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,800.0 | 1,600.0 | 3.62× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,800.0 | 1,600.0 | 3.62× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,850.0 | 510.0 | 3.63× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,450.0 | 1,500.0 | 3.63× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 7,960.0 | 2,190.0 | 3.63× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,000.0 | 1,100.0 | 3.64× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,255.0 | 620.0 | 3.64× faster |
| moveaxis | 16 × 64 | 2,479.0 | 679.0 | 3.65× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,900.0 | 3,800.0 | 3.66× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,780.0 | 760.0 | 3.66× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,525.0 | 690.0 | 3.66× faster |
| 2D vector addition | indexed row, tuple as left operand | 997.7 | 272.4 | 3.66× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 600.0 | 3.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,500.0 | 1,500.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,100.0 | 300.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,100.0 | 300.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,100.0 | 300.0 | 3.67× faster |
| fliplr | 1,024 elements | 449.5 | 122.5 | 3.67× faster |
| random.rand | 3 elements | 718.0 | 195.5 | 3.67× faster |
| flatnonzero | 3 elements | 1,151.5 | 313.0 | 3.68× faster |
| trace | 32 × 32 | 1,253.5 | 340.5 | 3.68× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,900.0 | 1,600.0 | 3.69× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,950.0 | 800.0 | 3.69× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 1,300.0 | 3.69× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 990.1 | 267.7 | 3.70× faster |
| Output reuse: equal | 8 × 3, float64 | 740.0 | 200.0 | 3.70× faster |
| Output reuse: greater | 8 × 3, float64 | 740.0 | 200.0 | 3.70× faster |
| sign | 1,024 elements | 1,605.8 | 433.8 | 3.70× faster |
| linspace: endpoint=False | 512 samples | 5,760.0 | 1,555.0 | 3.70× faster |
| moveaxis | 1 × 3 | 2,489.5 | 672.0 | 3.70× faster |
| ptp | 1,024 elements | 3,014.0 | 811.5 | 3.71× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,600.0 | 700.0 | 3.71× faster |
| unique: return index | 512 elements | 17,030.0 | 4,575.0 | 3.72× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,160.0 | 580.0 | 3.72× faster |
| Output reuse: less | 8 × 3, float64 | 745.0 | 200.0 | 3.73× faster |
| Output reuse: round | 512 × 3, float64 | 1,715.0 | 460.0 | 3.73× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 750.0 | 3.73× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,024.7 | 273.7 | 3.74× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,500.0 | 2,000.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 400.0 | 3.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 400.0 | 3.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 400.0 | 3.75× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,037.4 | 276.4 | 3.75× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,400.0 | 3,300.0 | 3.76× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 15,800.0 | 4,200.0 | 3.76× faster |
| Output reuse: cumsum | 512 × 3, float64 | 7,410.0 | 1,965.0 | 3.77× faster |
| 3D vector negation | pre-existing rows | 440.3 | 116.5 | 3.78× faster |
| ix  | 1,024 elements | 2,253.3 | 595.5 | 3.78× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,004.4 | 265.2 | 3.79× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 15,550.0 | 4,100.0 | 3.79× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,920.0 | 1,560.0 | 3.79× faster |
| array equiv | 1,024 elements | 2,761.0 | 727.0 | 3.80× faster |
| 2D vector negation | pre-existing rows | 440.2 | 115.9 | 3.80× faster |
| Output reuse: sum | 512 × 3, float64 | 7,560.0 | 1,990.0 | 3.80× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,900.0 | 500.0 | 3.80× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,295.0 | 1,130.0 | 3.80× faster |
| eye | 2 × 2 | 1,370.0 | 359.5 | 3.81× faster |
| Arguments: searchsorted right | 8 elements | 1,145.0 | 300.0 | 3.82× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,082.1 | 283.5 | 3.82× faster |
| amax | 1,024 elements | 1,654.6 | 433.0 | 3.82× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,130.4 | 295.3 | 3.83× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 1,003.7 | 261.7 | 3.84× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 1,009.3 | 263.1 | 3.84× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 14,200.0 | 3,700.0 | 3.84× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,300.0 | 1,900.0 | 3.84× faster |
| Output reuse: less equal | 8 × 3, float64 | 730.0 | 190.0 | 3.84× faster |
| Output reuse: greater equal | 8 × 3, float64 | 730.0 | 190.0 | 3.84× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 999.6 | 260.0 | 3.84× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,046.8 | 272.2 | 3.85× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 1,300.0 | 3.85× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,700.0 | 3,300.0 | 3.85× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,270.0 | 330.0 | 3.85× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,199.4 | 311.0 | 3.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,700.0 | 700.0 | 3.86× faster |
| intp | scalar 1,024 | 340.0 | 88.0 | 3.86× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 14,300.0 | 3,700.0 | 3.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 750.0 | 3.87× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 1,500.0 | 3.87× faster |
| Output reuse: not equal | 8 × 3, float64 | 735.0 | 190.0 | 3.87× faster |
| operator.xor | 1,024 elements | 1,242.2 | 320.9 | 3.87× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,069.8 | 276.1 | 3.87× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,550.0 | 400.0 | 3.88× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,550.0 | 400.0 | 3.88× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,550.0 | 400.0 | 3.88× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,550.0 | 400.0 | 3.88× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,040.3 | 268.0 | 3.88× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,600.0 | 1,700.0 | 3.88× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,600.0 | 1,700.0 | 3.88× faster |
| cumsum | 1,024 elements | 3,997.5 | 1,028.0 | 3.89× faster |
| ix  | 3 elements | 2,240.4 | 575.3 | 3.89× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,795.0 | 460.0 | 3.90× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 800.0 | 205.0 | 3.90× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,680.0 | 430.0 | 3.91× faster |
| copysign | 1,024 elements | 2,922.5 | 748.0 | 3.91× faster |
| intp | scalar 3 | 340.0 | 87.0 | 3.91× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 1,035.9 | 264.7 | 3.91× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,450.0 | 1,900.0 | 3.92× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,500.0 | 1,400.0 | 3.93× faster |
| allclose | 1,024 elements | 22,985.0 | 5,850.5 | 3.93× faster |
| int64 | scalar 3 | 340.0 | 86.5 | 3.93× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,900.0 | 1,500.0 | 3.93× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,300.0 | 1,600.0 | 3.94× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,300.0 | 1,600.0 | 3.94× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,300.0 | 1,600.0 | 3.94× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,500.0 | 1,900.0 | 3.95× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,790.0 | 960.0 | 3.95× faster |
| Output reuse: hypot | 8 × 3, float64 | 790.0 | 200.0 | 3.95× faster |
| 2D vector addition | existing row, tuple as right operand | 765.6 | 193.8 | 3.95× faster |
| Array protocol: iter | 3 int64 elements | 634.0 | 160.4 | 3.95× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,760.0 | 950.0 | 3.96× faster |
| identity | 2 × 2 | 1,642.0 | 414.5 | 3.96× faster |
| isneginf | 1,024 elements | 2,392.5 | 602.5 | 3.97× faster |
| diff | 3 elements | 2,237.0 | 562.0 | 3.98× faster |
| positive | 1,024 elements | 862.5 | 216.5 | 3.98× faster |
| arange | 1,024 elements | 834.7 | 209.4 | 3.99× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,078.2 | 270.4 | 3.99× faster |
| integer operator.add | 1,024 elements, int64 | 1,149.3 | 288.1 | 3.99× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 1,300.0 | 4.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 1,300.0 | 4.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 1,300.0 | 4.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 300.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 300.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,800.0 | 1,200.0 | 4.00× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,760.0 | 690.0 | 4.00× faster |
| int64 | scalar 1,024 | 342.0 | 85.5 | 4.00× faster |
| amin | 1,024 elements | 1,632.3 | 406.0 | 4.02× faster |
| clip | 1,024 elements | 2,956.7 | 733.8 | 4.03× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,370.0 | 340.0 | 4.03× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,300.0 | 3,300.0 | 4.03× faster |
| Arguments: take clip | 8 × 3, float64 | 1,290.0 | 320.0 | 4.03× faster |
| distance | 1,024 elements | 3,042.6 | 751.9 | 4.05× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,500.0 | 1,600.0 | 4.06× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,500.0 | 1,600.0 | 4.06× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,600.0 | 3,100.0 | 4.06× faster |
| 3D vector addition | existing row, tuple as right operand | 795.0 | 195.5 | 4.07× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,050.0 | 3,700.0 | 4.07× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 16,700.0 | 4,100.0 | 4.07× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,300.0 | 1,300.0 | 4.08× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 15,100.0 | 3,700.0 | 4.08× faster |
| 2D vector subtraction | existing row, tuple as left operand | 762.8 | 185.8 | 4.11× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,550.0 | 3,300.0 | 4.11× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 16,700.0 | 4,050.0 | 4.12× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,600.0 | 1,600.0 | 4.12× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,650.0 | 400.0 | 4.12× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 912.2 | 221.1 | 4.13× faster |
| take | 3 elements | 1,083.5 | 262.5 | 4.13× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,400.0 | 3,000.0 | 4.13× faster |
| 2D vector subtraction | existing row, tuple as right operand | 760.3 | 183.7 | 4.14× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,900.0 | 700.0 | 4.14× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,450.0 | 350.0 | 4.14× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,050.0 | 1,700.0 | 4.15× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,700.0 | 3,300.0 | 4.15× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 13,700.0 | 3,300.0 | 4.15× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 11,335.0 | 2,730.0 | 4.15× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,950.0 | 3,600.0 | 4.15× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 650.0 | 4.15× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,620.0 | 390.0 | 4.15× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,905.0 | 940.0 | 4.15× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,050.0 | 2,900.0 | 4.16× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,500.0 | 600.0 | 4.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,500.0 | 600.0 | 4.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 600.0 | 4.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 766.8 | 183.7 | 4.17× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,800.0 | 3,300.0 | 4.18× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,200.0 | 2,200.0 | 4.18× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 754.0 | 180.2 | 4.18× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,700.0 | 1,600.0 | 4.19× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,700.0 | 1,600.0 | 4.19× faster |
| Arguments: take clip | 512 × 3, float64 | 6,460.0 | 1,540.0 | 4.19× faster |
| identity | 32 × 32 | 2,231.5 | 531.5 | 4.20× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,200.0 | 1,000.0 | 4.20× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,200.0 | 1,000.0 | 4.20× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 4,200.0 | 1,000.0 | 4.20× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,050.0 | 1,200.0 | 4.21× faster |
| stack | 1,024 elements | 3,427.2 | 813.9 | 4.21× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,310.0 | 310.0 | 4.23× faster |
| broadcast arrays | 1,024 elements | 1,482.0 | 350.5 | 4.23× faster |
| trace | 1 × 3 | 1,276.5 | 301.5 | 4.23× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,200.0 | 1,700.0 | 4.24× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,660.0 | 1,100.0 | 4.24× faster |
| broadcast arrays | 3 elements | 1,464.0 | 345.5 | 4.24× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,300.0 | 2,900.0 | 4.24× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 785.5 | 185.0 | 4.25× faster |
| Arguments: stack axis | 8 × 3, float64 | 3,100.0 | 730.0 | 4.25× faster |
| ravel multi index | 3 elements | 1,162.0 | 273.5 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| in-place left shift | 1,024 elements | 1,700.0 | 400.0 | 4.25× faster |
| 3D vector subtraction | existing row, tuple as right operand | 800.7 | 188.3 | 4.25× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 814.9 | 191.1 | 4.26× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,850.0 | 1,135.0 | 4.27× faster |
| all | 1,024 elements | 3,174.5 | 742.6 | 4.27× faster |
| 3D vector addition | existing row, tuple as left operand | 796.6 | 186.1 | 4.28× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 3D vector subtraction | existing row, tuple as left operand | 803.2 | 187.3 | 4.29× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,300.0 | 1,000.0 | 4.30× faster |
| integer true divide | 3 elements, int64 | 1,001.6 | 232.9 | 4.30× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 807.0 | 187.5 | 4.30× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 9,900.0 | 2,300.0 | 4.30× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 1,300.0 | 4.31× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 1,600.0 | 4.31× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 1,600.0 | 4.31× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,900.0 | 1,600.0 | 4.31× faster |
| rollaxis | 1 × 3 | 842.5 | 195.0 | 4.32× faster |
| integer divide | 3 elements, int64 | 998.2 | 231.0 | 4.32× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,710.0 | 1,550.0 | 4.33× faster |
| cross | 1,024 × 3 | 28,275.0 | 6,526.2 | 4.33× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,500.0 | 1,500.0 | 4.33× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,600.0 | 600.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 20,400.0 | 4,700.0 | 4.34× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,860.0 | 3,190.0 | 4.34× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,700.0 | 390.0 | 4.36× faster |
| rollaxis | 16 × 64 | 811.0 | 186.0 | 4.36× faster |
| Output reuse: right shift | 8 × 3, int64 | 830.0 | 190.0 | 4.37× faster |
| 2D vector addition | existing row, tuple as left operand | 797.0 | 182.3 | 4.37× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,000.0 | 1,600.0 | 4.38× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,400.0 | 320.0 | 4.38× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,700.0 | 1,300.0 | 4.38× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,700.0 | 1,300.0 | 4.38× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 10,220.0 | 2,330.0 | 4.39× faster |
| meshgrid | two 32-element vectors | 14,428.0 | 3,288.5 | 4.39× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,200.0 | 500.0 | 4.40× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 812.1 | 184.4 | 4.40× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,700.0 | 2,200.0 | 4.41× faster |
| integer positive | 1,024 elements, int64 | 891.6 | 201.9 | 4.42× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 1,200.0 | 4.42× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,300.0 | 1,200.0 | 4.42× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,650.0 | 600.0 | 4.42× faster |
| searchsorted | 1,024 elements | 16,092.5 | 3,634.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,480.0 | 560.0 | 4.43× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,100.0 | 700.0 | 4.43× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 16,850.0 | 3,800.0 | 4.43× faster |
| vecdot | 3 elements | 849.5 | 191.5 | 4.44× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,800.0 | 3,100.0 | 4.45× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,610.0 | 1,035.0 | 4.45× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,900.0 | 1,100.0 | 4.45× faster |
| Output reuse: cumprod | 512 × 3, float64 | 7,350.0 | 1,650.0 | 4.45× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,300.0 | 3,200.0 | 4.47× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,100.0 | 2,700.0 | 4.48× faster |
| rad2deg | 1,024 elements | 2,095.7 | 467.5 | 4.48× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,200.0 | 1,600.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,150.0 | 700.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,300.0 | 1,400.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 19,800.0 | 4,400.0 | 4.50× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 19,800.0 | 4,400.0 | 4.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,800.0 | 400.0 | 4.50× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 789.7 | 175.1 | 4.51× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,810.0 | 400.0 | 4.53× faster |
| degrees | 1,024 elements | 2,112.3 | 466.6 | 4.53× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,000.0 | 1,100.0 | 4.55× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,000.0 | 1,100.0 | 4.55× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,100.0 | 900.0 | 4.56× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 2,050.0 | 450.0 | 4.56× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 4,100.0 | 900.0 | 4.56× faster |
| around | 1,024 elements | 1,696.0 | 372.0 | 4.56× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 20,550.0 | 4,500.0 | 4.57× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,100.0 | 4,400.0 | 4.57× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,890.0 | 1,070.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,200.0 | 3,100.0 | 4.58× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,750.0 | 600.0 | 4.58× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,500.0 | 1,200.0 | 4.58× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,560.0 | 340.0 | 4.59× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,050.0 | 1,100.0 | 4.59× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,895.0 | 630.0 | 4.60× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 10,020.0 | 2,180.0 | 4.60× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 19,800.0 | 4,300.0 | 4.60× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,450.0 | 1,400.0 | 4.61× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,600.0 | 2,950.0 | 4.61× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 830.0 | 180.0 | 4.61× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 6,000.0 | 1,300.0 | 4.62× faster |
| full like | 3 elements | 1,128.0 | 244.0 | 4.62× faster |
| round | 1,024 elements | 1,614.1 | 349.1 | 4.62× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,200.0 | 4,800.0 | 4.62× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,550.0 | 1,200.0 | 4.62× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 3,700.0 | 800.0 | 4.62× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 833.3 | 180.0 | 4.63× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,270.0 | 490.0 | 4.63× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,100.0 | 1,100.0 | 4.64× faster |
| Output reuse: left shift | 8 × 3, int64 | 835.0 | 180.0 | 4.64× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 19,550.0 | 4,200.0 | 4.65× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,200.0 | 900.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,400.0 | 4,800.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,240.0 | 480.0 | 4.67× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 840.0 | 180.0 | 4.67× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 840.0 | 180.0 | 4.67× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,500.0 | 4,600.0 | 4.67× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,480.0 | 530.0 | 4.68× faster |
| expand dims | 1,024 elements | 1,579.5 | 337.5 | 4.68× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 25,300.0 | 5,400.0 | 4.69× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,300.0 | 4,750.0 | 4.69× faster |
| expand dims | 3 elements | 1,582.5 | 337.0 | 4.70× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,550.0 | 330.0 | 4.70× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,200.0 | 4,300.0 | 4.70× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,200.0 | 4,300.0 | 4.70× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 1,000.0 | 4.70× faster |
| full | 3 elements | 881.0 | 187.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,600.0 | 1,400.0 | 4.71× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,250.0 | 900.0 | 4.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 1,100.0 | 4.73× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,400.0 | 2,200.0 | 4.73× faster |
| isposinf | 1,024 elements | 3,009.0 | 636.0 | 4.73× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 25,600.0 | 5,400.0 | 4.74× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 25,600.0 | 5,400.0 | 4.74× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,300.0 | 4,700.0 | 4.74× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,900.0 | 400.0 | 4.75× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,700.0 | 1,200.0 | 4.75× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,900.0 | 4,600.0 | 4.76× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 8,100.0 | 1,700.0 | 4.76× faster |
| Output reuse: stack | 8 × 3, float64 | 3,005.0 | 630.0 | 4.77× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 25,300.0 | 5,300.0 | 4.77× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,300.0 | 900.0 | 4.78× faster |
| diff | 1,024 elements | 3,242.0 | 678.5 | 4.78× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 500.0 | 4.80× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,650.0 | 4,300.0 | 4.80× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 20,650.0 | 4,300.0 | 4.80× faster |
| full like | 1,024 elements | 1,463.5 | 304.5 | 4.81× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 20,200.0 | 4,200.0 | 4.81× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 20,200.0 | 4,200.0 | 4.81× faster |
| integer operator.positive | 1,024 elements, int64 | 946.3 | 195.8 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| determinant | 32 × 32 | 10,702.0 | 2,212.7 | 4.84× faster |
| broadcast shapes | 1,024 elements | 1,389.0 | 287.0 | 4.84× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 2,500.0 | 4.84× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 20,350.0 | 4,200.0 | 4.85× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,300.0 | 4,600.0 | 4.85× faster |
| Arguments: full like shape | 512 × 3, float64 | 2,085.0 | 430.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,450.0 | 710.0 | 4.86× faster |
| broadcast shapes | 3 elements | 1,393.0 | 286.5 | 4.86× faster |
| linalg.det | 32 × 32 | 10,843.0 | 2,225.5 | 4.87× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,900.0 | 800.0 | 4.88× faster |
| prod | 1,024 elements | 2,625.0 | 538.0 | 4.88× faster |
| Output reuse: radians | 512 × 3, float64 | 2,760.0 | 565.0 | 4.88× faster |
| matmul | 3 elements | 949.8 | 194.1 | 4.89× faster |
| interp | 3 elements | 1,080.0 | 220.0 | 4.91× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,950.0 | 600.0 | 4.92× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,950.0 | 600.0 | 4.92× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,950.0 | 600.0 | 4.92× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,200.0 | 650.0 | 4.92× faster |
| interp.unordered | 3 elements | 989.5 | 200.5 | 4.94× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,950.0 | 800.0 | 4.94× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,400.0 | 1,700.0 | 4.94× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 20,800.0 | 4,200.0 | 4.95× faster |
| stack | 3 elements | 2,625.4 | 529.7 | 4.96× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,700.0 | 1,350.0 | 4.96× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,885.0 | 1,580.0 | 4.99× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,000.0 | 1,400.0 | 5.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,500.0 | 900.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| outer | 1,024 elements | 17,231.5 | 3,436.5 | 5.01× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,600.0 | 4,500.0 | 5.02× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,050.0 | 1,400.0 | 5.04× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 20,150.0 | 4,000.0 | 5.04× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,690.0 | 730.0 | 5.05× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,250.0 | 4,400.0 | 5.06× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,075.0 | 410.0 | 5.06× faster |
| Arguments: unique equal nan | 512 elements | 14,975.0 | 2,950.0 | 5.08× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 650.0 | 5.08× faster |
| right shift | 1,024 elements | 1,982.2 | 390.1 | 5.08× faster |
| Output reuse: std | 512 × 3, float64 | 30,785.0 | 6,050.0 | 5.09× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,800.0 | 550.0 | 5.09× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,600.0 | 1,100.0 | 5.09× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,515.0 | 1,475.0 | 5.09× faster |
| nonzero | 1,024 elements | 4,780.5 | 934.5 | 5.12× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 25,100.0 | 4,900.0 | 5.12× faster |
| where | 3 elements | 948.6 | 184.8 | 5.13× faster |
| Output reuse: var | 512 × 3, float64 | 29,570.0 | 5,755.0 | 5.14× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,100.0 | 4,300.0 | 5.14× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,200.0 | 1,400.0 | 5.14× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,600.0 | 700.0 | 5.14× faster |
| Arguments: std dtype | 512 × 3, float64 | 30,940.0 | 6,010.0 | 5.15× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| broadcast to | 3 elements | 2,477.5 | 479.0 | 5.17× faster |
| full | 1,024 elements | 1,142.0 | 220.5 | 5.18× faster |
| flatnonzero | 1,024 elements | 5,275.0 | 1,018.5 | 5.18× faster |
| broadcast to | 1,024 elements | 2,475.0 | 476.5 | 5.19× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,600.0 | 500.0 | 5.20× faster |
| interp | 1,024 elements | 7,941.5 | 1,526.5 | 5.20× faster |
| Arguments: var ddof | 512 × 3, float64 | 30,090.0 | 5,775.0 | 5.21× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,300.0 | 1,400.0 | 5.21× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 14,600.0 | 2,800.0 | 5.21× faster |
| Array protocol: repr | 1,024 int64 elements | 33,598.0 | 6,425.9 | 5.23× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,800.0 | 1,300.0 | 5.23× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,785.0 | 5,690.0 | 5.23× faster |
| Arguments: std ddof | 512 × 3, float64 | 31,000.0 | 5,910.0 | 5.25× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,200.0 | 800.0 | 5.25× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,200.0 | 800.0 | 5.25× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 2,100.0 | 400.0 | 5.25× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,520.0 | 670.0 | 5.25× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,850.0 | 1,300.0 | 5.27× faster |
| Arguments: ones like shape | 512 × 3, float64 | 2,215.0 | 420.0 | 5.27× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 13,200.0 | 2,500.0 | 5.28× faster |
| Output reuse: divmod | 512 × 3, float64 | 22,285.0 | 4,210.0 | 5.29× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,660.0 | 880.0 | 5.30× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,650.0 | 500.0 | 5.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,900.0 | 1,300.0 | 5.31× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 1,300.0 | 5.31× faster |
| Arguments: prod dtype | 512 × 3, float64 | 8,310.0 | 1,560.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| in-place bitwise and | 1,024 elements | 1,600.0 | 300.0 | 5.33× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,120.0 | 210.0 | 5.33× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,750.0 | 700.0 | 5.36× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,250.0 | 1,350.0 | 5.37× faster |
| Arguments: std correction | 512 × 3, float64 | 30,780.0 | 5,730.0 | 5.37× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,000.0 | 1,300.0 | 5.38× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,000.0 | 1,300.0 | 5.38× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| integer operator.true divide | 3 elements, int64 | 999.2 | 184.4 | 5.42× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 15,200.0 | 2,800.0 | 5.43× faster |
| argmax | 3 elements | 1,050.5 | 193.0 | 5.44× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,100.0 | 1,300.0 | 5.46× faster |
| searchsorted | 3 elements | 1,158.5 | 211.5 | 5.48× faster |
| integer operator.matmul | 3 elements, int64 | 876.9 | 160.0 | 5.48× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,400.0 | 1,350.0 | 5.48× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 200.0 | 5.50× faster |
| in-place mod | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise and | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise or | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise xor | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place left shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place right shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| hypot | 1,024 elements | 5,461.7 | 992.2 | 5.50× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,690.0 | 670.0 | 5.51× faster |
| Output reuse: mean | 512 × 3, float64 | 10,815.0 | 1,960.0 | 5.52× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 1,300.0 | 5.54× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 9,860.0 | 1,780.0 | 5.54× faster |
| Arguments: var correction | 512 × 3, float64 | 29,680.0 | 5,355.0 | 5.54× faster |
| Output reuse: stack | 512 × 3, float64 | 8,040.0 | 1,450.0 | 5.54× faster |
| sum function: out | 8 × 4 × 3, float64 | 3,000.0 | 540.0 | 5.56× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 15,600.0 | 2,800.0 | 5.57× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,430.0 | 790.0 | 5.61× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,100.0 | 1,800.0 | 5.61× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,300.0 | 1,300.0 | 5.62× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,700.0 | 480.0 | 5.62× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,770.0 | 670.0 | 5.63× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,600.0 | 1,700.0 | 5.65× faster |
| fabs | 1,024 elements | 2,688.5 | 475.0 | 5.66× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,200.0 | 1,800.0 | 5.67× faster |
| in-place bitwise or | 1,024 elements | 1,700.0 | 300.0 | 5.67× faster |
| in-place bitwise xor | 1,024 elements | 1,700.0 | 300.0 | 5.67× faster |
| hstack | 1,024 elements | 2,622.3 | 462.7 | 5.67× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 26,100.0 | 4,600.0 | 5.67× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,400.0 | 1,300.0 | 5.69× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,850.0 | 500.0 | 5.70× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,700.0 | 1,000.0 | 5.70× faster |
| Output reuse: nansum | 512 × 3, float64 | 13,030.0 | 2,280.0 | 5.71× faster |
| argsort | 3 elements, non-monotonic | 1,284.0 | 224.5 | 5.72× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 10,300.0 | 1,800.0 | 5.72× faster |
| sum | 1,024 elements | 1,717.1 | 298.4 | 5.75× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,800.0 | 1,700.0 | 5.76× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,800.0 | 1,700.0 | 5.76× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,670.0 | 810.0 | 5.77× faster |
| zeros like: dtype=bool | 8 elements | 1,270.0 | 220.0 | 5.77× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 16,200.0 | 2,800.0 | 5.79× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,200.0 | 2,800.0 | 5.79× faster |
| left shift | 1,024 elements | 1,640.0 | 283.4 | 5.79× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 16,800.0 | 2,900.0 | 5.79× faster |
| random.randint | 1,024 elements | 12,672.5 | 2,185.5 | 5.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,800.0 | 1,000.0 | 5.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,890.0 | 3,425.0 | 5.81× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 16,000.0 | 2,750.0 | 5.82× faster |
| Array method: mean | 1,024 elements | 3,009.5 | 516.0 | 5.83× faster |
| repeat | 3 elements | 1,180.5 | 200.5 | 5.89× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,600.0 | 950.0 | 5.89× faster |
| Output reuse: round | 8 × 3, float64 | 1,120.0 | 190.0 | 5.89× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,900.0 | 1,000.0 | 5.90× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,950.0 | 500.0 | 5.90× faster |
| argmin | 3 elements | 1,133.0 | 191.5 | 5.92× faster |
| meshgrid | two 3-element vectors | 12,778.5 | 2,151.5 | 5.94× faster |
| 2D vector cross product | pre-existing rows | 482.7 | 81.1 | 5.95× faster |
| operator.right shift | 1,024 elements | 2,112.8 | 354.4 | 5.96× faster |
| Array method: sum | 3 elements | 649.1 | 108.8 | 5.97× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 900.0 | 6.00× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,565.0 | 260.0 | 6.02× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,900.0 | 2,800.0 | 6.04× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,700.0 | 1,600.0 | 6.06× faster |
| around | 3 elements | 1,182.0 | 194.5 | 6.08× faster |
| array | 1,024 elements | 36,935.5 | 6,069.6 | 6.09× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,050.0 | 500.0 | 6.10× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,800.0 | 950.0 | 6.11× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,800.0 | 1,600.0 | 6.13× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 17,800.0 | 2,900.0 | 6.14× faster |
| zeros like: dtype=bool | 512 elements | 1,360.0 | 220.0 | 6.18× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,620.0 | 740.0 | 6.24× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,955.0 | 3,030.0 | 6.26× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,200.0 | 2,900.0 | 6.28× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,650.0 | 900.0 | 6.28× faster |
| split | 1,024 elements | 8,208.0 | 1,303.0 | 6.30× faster |
| Output reuse: prod | 512 × 3, float64 | 6,690.0 | 1,060.0 | 6.31× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,700.0 | 900.0 | 6.33× faster |
| Array method: any | 1,024 elements | 2,392.5 | 377.5 | 6.34× faster |
| deg2rad | 1,024 elements | 2,081.5 | 328.4 | 6.34× faster |
| Arguments: array split axis | 8 × 3, float64 | 6,530.0 | 1,030.0 | 6.34× faster |
| array split | 1,024 elements | 7,555.0 | 1,186.0 | 6.37× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,250.0 | 510.0 | 6.37× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 800.0 | 6.38× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,600.0 | 1,500.0 | 6.40× faster |
| zeros like: dtype=float | 8 elements | 1,280.0 | 200.0 | 6.40× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,330.0 | 520.0 | 6.40× faster |
| Arguments: array split axis | 512 × 3, float64 | 6,665.0 | 1,040.0 | 6.41× faster |
| Output reuse: amax | 8 × 3, float64 | 2,310.0 | 360.0 | 6.42× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,800.0 | 900.0 | 6.44× faster |
| Output reuse: copysign | 512 × 3, float64 | 4,125.0 | 640.0 | 6.45× faster |
| zeros like: dtype=int | 8 elements | 1,290.0 | 200.0 | 6.45× faster |
| operator.left shift | 1,024 elements | 1,703.2 | 264.0 | 6.45× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 20,700.0 | 3,200.0 | 6.47× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,850.0 | 900.0 | 6.50× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 800.0 | 6.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 3,900.0 | 600.0 | 6.50× faster |
| Output reuse: amin | 8 × 3, float64 | 2,310.0 | 355.0 | 6.51× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,220.0 | 340.0 | 6.53× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 19,000.0 | 2,900.0 | 6.55× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 76,735.0 | 11,710.0 | 6.55× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 17,700.0 | 2,700.0 | 6.56× faster |
| radians | 1,024 elements | 2,139.3 | 326.1 | 6.56× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 75,850.0 | 11,550.0 | 6.57× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,365.0 | 510.0 | 6.60× faster |
| argwhere | 1,024 elements | 7,774.2 | 1,176.3 | 6.61× faster |
| split | 3 elements | 7,259.5 | 1,097.0 | 6.62× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,650.0 | 400.0 | 6.62× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,960.0 | 1,050.0 | 6.63× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 19,900.0 | 3,000.0 | 6.63× faster |
| Output reuse: hypot | 512 × 3, float64 | 7,975.0 | 1,200.0 | 6.65× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,735.0 | 560.0 | 6.67× faster |
| Array method: all | 3 elements | 1,417.7 | 211.8 | 6.69× faster |
| Array method: mean | 3 elements | 2,520.0 | 375.5 | 6.71× faster |
| operator.matmul | 3 elements | 985.0 | 146.5 | 6.72× faster |
| Output reuse: nanmax | 512 × 3, float64 | 20,000.0 | 2,970.0 | 6.73× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 67,305.0 | 9,945.0 | 6.77× faster |
| zeros like: dtype=int | 512 elements | 1,500.0 | 220.0 | 6.82× faster |
| array split | 3 elements | 6,723.0 | 985.0 | 6.83× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 21,250.0 | 3,100.0 | 6.85× faster |
| zeros like: dtype=float | 512 elements | 1,510.0 | 220.0 | 6.86× faster |
| ravel multi index | 1,024 elements | 6,405.5 | 932.0 | 6.87× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 71,155.0 | 10,310.0 | 6.90× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,950.0 | 1,000.0 | 6.95× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 18,800.0 | 2,700.0 | 6.96× faster |
| unique: return index, return counts, return inverse | 512 elements | 35,175.0 | 5,050.0 | 6.97× faster |
| ones | 1,024 elements | 1,306.3 | 187.4 | 6.97× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,495.0 | 930.0 | 6.98× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,750.0 | 1,100.0 | 7.05× faster |
| nansum | 1,024 elements, finite/NaN | 10,419.5 | 1,476.0 | 7.06× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 26,500.0 | 3,700.0 | 7.16× faster |
| Output reuse: argmin | 512 × 3, float64 | 6,160.0 | 860.0 | 7.16× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 29,980.0 | 4,170.0 | 7.19× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,990.0 | 690.0 | 7.23× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,510.0 | 900.0 | 7.23× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 8,700.0 | 1,200.0 | 7.25× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 322,345.0 | 44,310.0 | 7.27× faster |
| prod | 3 elements | 1,410.0 | 193.5 | 7.29× faster |
| Arguments: unique options | 512 elements | 35,725.0 | 4,900.0 | 7.29× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,400.0 | 600.0 | 7.33× faster |
| ones like | 3 elements | 1,241.5 | 169.0 | 7.35× faster |
| Output reuse: sum | 8 × 3, float64 | 2,080.0 | 280.0 | 7.43× faster |
| sin | 1,024 elements | 4,340.7 | 583.3 | 7.44× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,680.0 | 360.0 | 7.44× faster |
| unique with inverse indices | 512 elements, int64, reversed | 28,350.0 | 3,800.0 | 7.46× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,500.0 | 600.0 | 7.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| round | 3 elements | 1,138.1 | 151.1 | 7.53× faster |
| sort | 1,024 elements, non-monotonic, repeated | 21,563.5 | 2,853.5 | 7.56× faster |
| cos | 1,024 elements | 4,423.2 | 584.5 | 7.57× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,820.0 | 240.0 | 7.58× faster |
| Output reuse: prod | 8 × 3, float64 | 1,990.0 | 260.0 | 7.65× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,345.0 | 435.0 | 7.69× faster |
| zeros like | 1,024 elements | 1,394.5 | 180.6 | 7.72× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,580.0 | 850.0 | 7.74× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,195.0 | 670.0 | 7.75× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 25,000.0 | 3,200.0 | 7.81× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 25,800.0 | 3,300.0 | 7.82× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,700.0 | 600.0 | 7.83× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,480.0 | 440.0 | 7.91× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 25,784.0 | 3,258.0 | 7.91× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 26,250.0 | 3,300.0 | 7.95× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 4,000.0 | 500.0 | 8.00× faster |
| Arguments: diff order axis | 8 × 3, float64 | 5,040.0 | 630.0 | 8.00× faster |
| cumsum | 3 elements | 1,603.0 | 199.0 | 8.06× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,750.0 | 960.0 | 8.07× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,435.0 | 425.0 | 8.08× faster |
| ones like | 1,024 elements | 1,821.5 | 225.0 | 8.10× faster |
| inner | 3 elements | 1,057.5 | 129.5 | 8.17× faster |
| ones | 3 elements | 1,003.7 | 122.7 | 8.18× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 27,000.0 | 3,300.0 | 8.18× faster |
| tile | 1,024 elements | 3,693.0 | 449.0 | 8.22× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,000.0 | 1,700.0 | 8.24× faster |
| Output reuse: floor divide | 512 × 3, float64 | 24,660.0 | 2,990.0 | 8.25× faster |
| isneginf | 3 elements | 1,486.5 | 180.0 | 8.26× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,990.0 | 240.0 | 8.29× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,200.0 | 260.0 | 8.46× faster |
| Output reuse: all | 8 × 3, float64 | 2,210.0 | 260.0 | 8.50× faster |
| random.uniform | 3 elements | 2,155.5 | 252.5 | 8.54× faster |
| any | 3 elements | 2,142.5 | 250.5 | 8.55× faster |
| unique: return index | 8 elements | 5,920.0 | 690.0 | 8.58× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,245.0 | 610.0 | 8.60× faster |
| Output reuse: logical xor | 8 × 3, float64 | 2,030.0 | 235.0 | 8.64× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 5,235.0 | 600.0 | 8.72× faster |
| mean | 1,024 elements | 3,421.0 | 391.5 | 8.74× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,650.0 | 300.0 | 8.83× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,650.0 | 300.0 | 8.83× faster |
| indices | 2 × 2 | 2,989.0 | 337.0 | 8.87× faster |
| clip | 3 elements | 2,235.7 | 252.0 | 8.87× faster |
| Arguments: interp period | 8 elements | 11,990.0 | 1,350.0 | 8.88× faster |
| zeros like | 3 elements | 1,125.4 | 126.2 | 8.92× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,790.0 | 200.0 | 8.95× faster |
| repeat | 1,024 elements | 7,074.0 | 788.5 | 8.97× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| Output reuse: any | 8 × 3, float64 | 2,280.0 | 250.0 | 9.12× faster |
| hstack | 3 elements | 1,837.0 | 201.1 | 9.13× faster |
| amax | 3 elements | 1,345.1 | 147.1 | 9.14× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,750.0 | 190.0 | 9.21× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,815.0 | 630.0 | 9.23× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 31,740.0 | 3,430.0 | 9.25× faster |
| outer | 3 elements | 2,243.5 | 241.0 | 9.31× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,490.0 | 160.0 | 9.31× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 300.0 | 9.33× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,610.0 | 600.0 | 9.35× faster |
| diagflat | 32 elements | 5,184.5 | 552.0 | 9.39× faster |
| amin | 3 elements | 1,330.4 | 141.0 | 9.44× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 14,200.0 | 1,500.0 | 9.47× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,800.0 | 400.0 | 9.50× faster |
| linspace | 1,024 elements | 7,279.5 | 765.1 | 9.51× faster |
| Output reuse: logical or | 8 × 3, float64 | 2,000.0 | 210.0 | 9.52× faster |
| ptp | 3 elements | 2,449.5 | 256.5 | 9.55× faster |
| dot | 3 elements | 789.1 | 82.0 | 9.62× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 300.0 | 9.67× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 5,800.0 | 600.0 | 9.67× faster |
| Output reuse: take | 8 × 3, float64 | 2,030.0 | 210.0 | 9.67× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 26,500.0 | 2,700.0 | 9.81× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 26,500.0 | 2,700.0 | 9.81× faster |
| 3D vector dot product | pre-existing rows | 778.4 | 79.2 | 9.83× faster |
| linspace: dtype=int64 | 8 samples | 7,385.0 | 750.0 | 9.85× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,735.0 | 480.0 | 9.86× faster |
| interp.periodic | 3 elements | 12,199.5 | 1,230.5 | 9.91× faster |
| 2D vector dot product | pre-existing rows | 787.1 | 79.1 | 9.95× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 21,305.0 | 2,130.0 | 10.00× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,100.0 | 1,600.0 | 10.06× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,100.0 | 1,600.0 | 10.06× faster |
| Output reuse: all | 512 × 3, float64 | 9,670.0 | 960.0 | 10.07× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,775.0 | 570.0 | 10.13× faster |
| Output reuse: take | 512 × 3, float64 | 6,430.0 | 630.0 | 10.21× faster |
| cumprod | 3 elements | 1,482.8 | 144.9 | 10.23× faster |
| var | 1,024 elements | 11,996.5 | 1,161.0 | 10.33× faster |
| std | 1,024 elements | 12,842.0 | 1,241.0 | 10.35× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,750.0 | 550.0 | 10.45× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 4,200.0 | 400.0 | 10.50× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 8,400.0 | 800.0 | 10.50× faster |
| sum | 3 elements | 1,383.3 | 131.0 | 10.56× faster |
| arccos | 1,024 elements | 6,713.4 | 635.0 | 10.57× faster |
| linspace: dtype=float64 | 8 samples | 6,480.0 | 610.0 | 10.62× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 22,525.0 | 2,120.0 | 10.62× faster |
| tan | 1,024 elements | 6,647.7 | 625.2 | 10.63× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,705.0 | 630.0 | 10.64× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 57,280.0 | 5,360.0 | 10.69× faster |
| diagflat | 3 elements | 4,736.5 | 443.0 | 10.69× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 57,345.0 | 5,355.0 | 10.71× faster |
| isposinf | 3 elements | 1,933.5 | 180.0 | 10.74× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 21,590.0 | 1,990.0 | 10.85× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 400.0 | 11.00× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,860.0 | 5,430.0 | 11.02× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 16,600.0 | 1,500.0 | 11.07× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,580.0 | 5,540.0 | 11.12× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 16,700.0 | 1,500.0 | 11.13× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,750.0 | 5,440.0 | 11.17× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,350.0 | 210.0 | 11.19× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 60,965.0 | 5,400.0 | 11.29× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 61,690.0 | 5,455.0 | 11.31× faster |
| unique: axis=0, return counts | 512 × 2 | 233,830.0 | 20,635.0 | 11.33× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,280.0 | 200.0 | 11.40× faster |
| linspace: dtype=bool | 8 samples | 6,905.0 | 600.0 | 11.51× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,785.0 | 5,330.0 | 11.59× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 54,550.0 | 4,700.0 | 11.61× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,000.0 | 1,200.0 | 11.67× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,720.0 | 400.0 | 11.80× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 56,800.0 | 4,800.0 | 11.83× faster |
| unique with inverse indices | 512 elements, float64, reversed | 27,250.0 | 2,300.0 | 11.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 13,050.0 | 1,100.0 | 11.86× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,920.0 | 160.0 | 12.00× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,690.0 | 390.0 | 12.03× faster |
| squared length | 3 elements | 870.8 | 71.4 | 12.20× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 25,650.0 | 2,100.0 | 12.21× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,545.0 | 290.0 | 12.22× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,570.0 | 290.0 | 12.31× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,550.0 | 1,100.0 | 12.32× faster |
| unique: axis=0, return index | 512 × 2 | 253,525.0 | 20,530.0 | 12.35× faster |
| 2D vector squared length | pre-existing rows | 832.9 | 67.1 | 12.41× faster |
| 3D vector squared length | pre-existing rows | 851.2 | 68.1 | 12.50× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,750.0 | 1,100.0 | 12.50× faster |
| unravel index | 1,024 elements | 15,397.5 | 1,228.5 | 12.53× faster |
| nansum | 3 elements, finite/NaN | 4,506.0 | 359.5 | 12.53× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,850.0 | 1,100.0 | 12.59× faster |
| mean | 3 elements | 2,808.5 | 221.5 | 12.68× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,790.0 | 220.0 | 12.68× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,250.0 | 1,900.0 | 12.76× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 279,710.0 | 21,795.0 | 12.83× faster |
| any | 1,024 elements | 3,288.0 | 250.5 | 13.13× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,360.0 | 560.0 | 13.14× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,500.0 | 1,100.0 | 13.18× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 25,150.0 | 1,900.0 | 13.24× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 13,300.0 | 1,000.0 | 13.30× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 18,540.0 | 1,390.0 | 13.34× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,770.0 | 280.0 | 13.46× faster |
| linspace: endpoint=False | 8 samples | 5,255.0 | 390.0 | 13.47× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,900.0 | 1,100.0 | 13.55× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,315.0 | 4,465.0 | 13.73× faster |
| linspace: retstep=True | 8 samples | 5,840.0 | 420.0 | 13.90× faster |
| all | 3 elements | 2,115.4 | 150.3 | 14.07× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,650.0 | 400.0 | 14.12× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,650.0 | 400.0 | 14.12× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,775.0 | 4,370.0 | 14.14× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,300.0 | 1,000.0 | 14.30× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,790.0 | 4,390.0 | 14.30× faster |
| mean function: out | 512 × 4 × 3, float64 | 62,405.0 | 4,285.0 | 14.56× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,150.0 | 900.0 | 14.61× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,650.0 | 1,000.0 | 14.65× faster |
| random.seed | seed value | 1,552.5 | 105.0 | 14.79× faster |
| tile | 3 elements | 3,061.5 | 204.5 | 14.97× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 15,200.0 | 1,000.0 | 15.20× faster |
| linspace: array endpoints, axis=1 | 512 samples | 28,400.0 | 1,820.0 | 15.60× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,700.0 | 300.0 | 15.67× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,070.0 | 195.0 | 15.74× faster |
| linalg.norm | 3 elements | 1,515.8 | 95.4 | 15.89× faster |
| linalg.det | 3 × 3 | 2,831.3 | 175.5 | 16.13× faster |
| determinant | 3 × 3 | 2,871.9 | 177.7 | 16.16× faster |
| 3D vector distance | pre-existing rows | 2,177.5 | 134.5 | 16.19× faster |
| distance | 3 elements | 2,270.2 | 139.9 | 16.23× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,100.0 | 800.0 | 16.38× faster |
| Output reuse: any | 512 × 3, float64 | 9,435.0 | 570.0 | 16.55× faster |
| 3D vector length (norm) | pre-existing rows | 1,507.1 | 90.9 | 16.58× faster |
| 2D vector length (norm) | pre-existing rows | 1,510.4 | 91.0 | 16.60× faster |
| roll | 1,024 elements | 9,494.0 | 572.0 | 16.60× faster |
| 2D vector distance | pre-existing rows | 2,197.7 | 131.9 | 16.66× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 15,000.0 | 900.0 | 16.67× faster |
| argwhere | 3 elements | 2,629.6 | 157.5 | 16.70× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,235.0 | 3,480.0 | 16.73× faster |
| random.randint | 3 elements | 5,162.0 | 308.0 | 16.76× faster |
| squared distance | 3 elements | 1,480.8 | 87.8 | 16.87× faster |
| 3D vector squared distance | pre-existing rows | 1,427.8 | 84.5 | 16.90× faster |
| Output reuse: mean | 8 × 3, float64 | 4,850.0 | 280.0 | 17.32× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 5,200.0 | 300.0 | 17.33× faster |
| unique | 1,024 elements | 13,973.0 | 805.5 | 17.35× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 16,000.0 | 900.0 | 17.78× faster |
| 2D vector squared distance | pre-existing rows | 1,467.9 | 82.0 | 17.90× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,860.0 | 215.0 | 17.95× faster |
| in-place mod | 1,024 elements | 9,200.0 | 500.0 | 18.40× faster |
| Output reuse: var | 8 × 3, float64 | 11,640.0 | 630.0 | 18.48× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,850.0 | 850.0 | 18.65× faster |
| nanmin | 3 elements, finite/NaN | 3,054.0 | 160.0 | 19.09× faster |
| nanmax | 3 elements, finite/NaN | 3,070.0 | 160.0 | 19.19× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 76,220.0 | 3,970.0 | 19.20× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 13,500.0 | 700.0 | 19.29× faster |
| roll | 3 elements | 8,578.0 | 443.0 | 19.36× faster |
| Output reuse: std | 8 × 3, float64 | 11,865.0 | 610.0 | 19.45× faster |
| sum method: out | 512 × 4 × 3, float64 | 56,405.0 | 2,890.0 | 19.52× faster |
| 2D vector normalization | pre-existing rows | 2,524.0 | 129.3 | 19.52× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,800.0 | 700.0 | 19.71× faster |
| normalize | 3 elements | 2,526.3 | 127.7 | 19.78× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 57,070.0 | 2,840.0 | 20.10× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,150.0 | 700.0 | 20.21× faster |
| 3D vector normalization | pre-existing rows | 2,514.5 | 122.7 | 20.49× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,350.0 | 700.0 | 20.50× faster |
| unique: return counts | 8 elements | 11,190.0 | 540.0 | 20.72× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 83,380.0 | 3,980.0 | 20.95× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 76,760.0 | 3,630.0 | 21.15× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,700.0 | 220.0 | 21.36× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,760.0 | 550.0 | 21.38× faster |
| Output reuse: nansum | 8 × 3, float64 | 6,015.0 | 280.0 | 21.48× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 59,555.0 | 2,770.0 | 21.50× faster |
| unique with inverse indices | 8 elements, int64, reversed | 13,000.0 | 600.0 | 21.67× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 15,725.0 | 710.0 | 22.15× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 84,690.0 | 3,810.0 | 22.23× faster |
| linspace: array endpoints, axis=1 | 8 samples | 17,610.0 | 790.0 | 22.29× faster |
| unique: return index, return counts, return inverse | 8 elements | 20,965.0 | 935.0 | 22.42× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 13,550.0 | 600.0 | 22.58× faster |
| linspace | 3 elements | 5,877.6 | 254.6 | 23.09× faster |
| Arguments: unique equal nan | 8 elements | 10,660.0 | 460.0 | 23.17× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,750.0 | 500.0 | 23.50× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,200.0 | 500.0 | 24.40× faster |
| Arguments: var correction | 8 × 3, float64 | 11,245.0 | 460.0 | 24.45× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,750.0 | 600.0 | 24.58× faster |
| Arguments: unique options | 8 elements | 20,655.0 | 840.0 | 24.59× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,600.0 | 500.0 | 25.20× faster |
| Arguments: std ddof | 8 × 3, float64 | 12,200.0 | 480.0 | 25.42× faster |
| Array protocol: contains | 3 int64 elements | 1,842.5 | 71.8 | 25.66× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,720.0 | 440.0 | 26.64× faster |
| Arguments: var dtype | 8 × 3, float64 | 11,715.0 | 430.0 | 27.24× faster |
| unique | 3 elements | 7,700.0 | 272.9 | 28.22× faster |
| Arguments: std correction | 8 × 3, float64 | 12,170.0 | 430.0 | 28.30× faster |
| isclose | 3 elements | 15,943.0 | 425.5 | 37.47× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 46,540.0 | 1,020.0 | 45.63× faster |
| std | 3 elements | 10,734.5 | 223.5 | 48.03× faster |
| unique: axis=0, return index | 8 × 2 | 35,735.0 | 690.0 | 51.79× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 54,585.0 | 955.0 | 57.16× faster |
| var | 3 elements | 10,004.0 | 164.5 | 60.81× faster |
| unique: axis=0, return counts | 8 × 2 | 42,515.0 | 680.0 | 62.52× faster |
| allclose | 3 elements | 17,863.5 | 263.0 | 67.92× faster |
| cross | 3 elements | 18,120.5 | 142.4 | 127.25× faster |
| 3D vector cross product | pre-existing rows | 18,217.5 | 137.3 | 132.68× faster |
| Array protocol: repr | 3 int64 elements | 22,698.0 | 106.3 | 213.53× faster |
| coplanar | 4 points | 24,601.0 | 72.0 | 341.68× faster |
| coplanar | 1,024 points | 1,613,665.0 | 2,157.5 | 747.93× faster |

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
