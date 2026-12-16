# nvarray full benchmark (amd64, windows)

**2026-12-16 05:56 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1991/1997**
Median nvarray vs NumPy: **3.38× faster** · Average nvarray vs NumPy: **5.45× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: log1p **NumPy wins** | 512 × 3, float64 | 10,140.0 | 10,870.0 | 1.07× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 91.5 | 95.0 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 92.5 | 95.0 | 1.03× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 53.9 | 54.6 | 1.01× slower |
| asarray **NumPy wins** | 3 elements | 95.0 | 96.0 | 1.01× slower |
| asarray **NumPy wins** | 1,024 elements | 95.0 | 95.5 | 1.01× slower |
| Output reuse: arcsinh | 512 × 3, float64 | 26,620.0 | 26,550.0 | 1.00× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 19,410.0 | 19,310.0 | 1.01× faster |
| Output reuse: log10 | 512 × 3, float64 | 8,110.0 | 7,910.0 | 1.03× faster |
| Output reuse: log2 | 512 × 3, float64 | 13,180.0 | 12,790.0 | 1.03× faster |
| Array method: tobytes | 3 elements | 98.5 | 95.3 | 1.03× faster |
| Output reuse: sinh | 512 × 3, float64 | 12,270.0 | 11,790.0 | 1.04× faster |
| Output reuse: expm1 | 512 × 3, float64 | 9,130.0 | 8,770.0 | 1.04× faster |
| Array protocol: len | 3 int64 elements | 56.7 | 54.4 | 1.04× faster |
| Output reuse: exp | 512 × 3, float64 | 7,645.0 | 7,270.0 | 1.05× faster |
| divide | 3 elements | 424.6 | 402.4 | 1.06× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,560.0 | 9,030.0 | 1.06× faster |
| Output reuse: log | 512 × 3, float64 | 7,645.0 | 7,220.0 | 1.06× faster |
| Array protocol: reversed | 3 int64 elements | 348.7 | 327.8 | 1.06× faster |
| Output reuse: power | 512 × 3, float64 | 27,740.0 | 26,010.0 | 1.07× faster |
| Array method: tobytes | 1,024 elements | 251.1 | 234.3 | 1.07× faster |
| Arguments: asarray copy | 8 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Array method: tolist | 3 elements | 132.5 | 121.6 | 1.09× faster |
| Output reuse: tan | 512 × 3, float64 | 6,260.0 | 5,730.0 | 1.09× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,250.0 | 8,455.0 | 1.09× faster |
| expm1 | 1,024 elements | 6,187.5 | 5,589.0 | 1.11× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| arcsinh | 1,024 elements | 18,074.0 | 16,230.5 | 1.11× faster |
| sinh | 1,024 elements | 8,463.0 | 7,571.5 | 1.12× faster |
| log1p | 1,024 elements | 7,686.0 | 6,851.0 | 1.12× faster |
| log10 | 1,024 elements | 5,725.0 | 5,095.5 | 1.12× faster |
| log2 | 1,024 elements | 8,870.0 | 7,892.5 | 1.12× faster |
| log | 1,024 elements | 5,502.0 | 4,870.5 | 1.13× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 88,962.0 | 78,658.5 | 1.13× faster |
| Array method: tolist | 1,024 elements | 17,178.0 | 15,187.0 | 1.13× faster |
| Output reuse: arctan | 512 × 3, float64 | 7,900.0 | 6,970.0 | 1.13× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,050.0 | 1.14× faster |
| sin out | 512 elements | 3,100.0 | 2,710.0 | 1.14× faster |
| arcsin | 1,024 elements | 6,676.0 | 5,824.5 | 1.15× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,670.7 | 2,319.0 | 1.15× faster |
| Array method: reshape | 1,024 elements | 211.3 | 183.4 | 1.15× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 77,396.5 | 66,369.0 | 1.17× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 68,967.5 | 58,994.0 | 1.17× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 54,998.0 | 46,423.0 | 1.18× faster |
| Array method: tolist.rows | 3 × 3 float64 | 209.0 | 175.0 | 1.19× faster |
| Array method: transpose | 3 elements | 243.0 | 203.0 | 1.20× faster |
| Arguments: astype copy | 8 × 3, float64 | 150.0 | 125.0 | 1.20× faster |
| Output reuse: cos | 512 × 3, float64 | 4,535.0 | 3,760.0 | 1.21× faster |
| exp | 1,024 elements | 5,713.5 | 4,678.5 | 1.22× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,590.0 | 1,300.0 | 1.22× faster |
| Array method: transpose | 1,024 elements | 241.0 | 196.0 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,100.0 | 1,700.0 | 1.24× faster |
| arctan | 1,024 elements | 5,901.5 | 4,760.0 | 1.24× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 170.5 | 133.0 | 1.28× faster |
| Output reuse: trunc | 512 × 3, float64 | 860.0 | 670.0 | 1.28× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,600.0 | 2,000.0 | 1.30× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 1,000.0 | 1.30× faster |
| Output reuse: sin | 512 × 3, float64 | 4,890.0 | 3,750.0 | 1.30× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 14,485.0 | 11,070.0 | 1.31× faster |
| Output reuse: floor | 512 × 3, float64 | 810.0 | 610.0 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 790.0 | 585.0 | 1.35× faster |
| Array method: reshape | 3 elements | 209.5 | 154.8 | 1.35× faster |
| sign | 1,024 elements | 1,576.6 | 1,157.6 | 1.36× faster |
| integer not equal | 3 elements, int64 | 431.6 | 313.1 | 1.38× faster |
| Output reuse: ceil | 512 × 3, float64 | 830.0 | 600.0 | 1.38× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,365.9 | 2,425.5 | 1.39× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| maximum | 1,024 elements | 834.6 | 595.3 | 1.40× faster |
| column stack | 1,024 elements | 3,877.5 | 2,756.0 | 1.41× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,800.0 | 2,700.0 | 1.41× faster |
| minimum | 1,024 elements | 827.1 | 584.7 | 1.41× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,340.0 | 1,630.0 | 1.44× faster |
| Output reuse: log2 | 8 × 3, float64 | 560.0 | 390.0 | 1.44× faster |
| float64 | scalar 3 | 126.5 | 88.0 | 1.44× faster |
| float64 | scalar 1,024 | 130.0 | 90.0 | 1.44× faster |
| true divide | 1,024 elements | 1,045.1 | 717.9 | 1.46× faster |
| logical not | 1,024 elements | 1,239.5 | 847.7 | 1.46× faster |
| iterable | 3 elements | 125.5 | 85.5 | 1.47× faster |
| isnan | 1,024 elements | 796.5 | 542.0 | 1.47× faster |
| iterable | 1,024 elements | 126.5 | 85.5 | 1.48× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,700.0 | 2,500.0 | 1.48× faster |
| Output reuse: log1p | 8 × 3, float64 | 550.0 | 370.0 | 1.49× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| Output reuse: sinh | 8 × 3, float64 | 560.0 | 370.0 | 1.51× faster |
| add | 3 elements | 434.7 | 287.1 | 1.51× faster |
| power | 3 elements | 489.5 | 322.5 | 1.52× faster |
| pow | 3 elements | 489.7 | 322.1 | 1.52× faster |
| sqrt | 1,024 elements | 1,174.2 | 770.0 | 1.52× faster |
| vector norm: ord=3, axis=0 | 512 elements | 28,440.0 | 18,610.0 | 1.53× faster |
| in-place floor divide | 1,024 elements | 2,300.0 | 1,500.0 | 1.53× faster |
| Output reuse: signbit | 512 × 3, float64 | 680.0 | 440.0 | 1.55× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 2,900.0 | 1.55× faster |
| Arguments: bincount weights | 512 elements | 1,230.0 | 790.0 | 1.56× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,150.0 | 3,300.0 | 1.56× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 3,250.0 | 1.57× faster |
| Output reuse: divide | 512 × 3, float64 | 1,430.0 | 910.0 | 1.57× faster |
| Output reuse: expm1 | 8 × 3, float64 | 520.0 | 330.0 | 1.58× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,900.0 | 1,840.0 | 1.58× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 3,100.0 | 1.58× faster |
| Array method: ravel | 1,024 elements | 144.9 | 91.6 | 1.58× faster |
| multiply | 3 elements | 431.7 | 272.4 | 1.58× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,205.0 | 760.0 | 1.59× faster |
| trunc | 1,024 elements | 763.5 | 479.5 | 1.59× faster |
| integer minimum | 1,024 elements, int64 | 861.0 | 538.9 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| Output reuse: isnan | 512 × 3, float64 | 675.0 | 420.0 | 1.61× faster |
| integer maximum | 1,024 elements, int64 | 873.2 | 542.8 | 1.61× faster |
| Output reuse: log10 | 8 × 3, float64 | 500.0 | 310.0 | 1.61× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,440.0 | 890.0 | 1.62× faster |
| Output reuse: arcsin | 8 × 3, float64 | 535.0 | 330.0 | 1.62× faster |
| ceil | 1,024 elements | 734.4 | 452.3 | 1.62× faster |
| sqrt out | 512 elements | 830.0 | 510.0 | 1.63× faster |
| subtract | 3 elements | 431.1 | 264.7 | 1.63× faster |
| Output reuse: exp | 8 × 3, float64 | 490.0 | 300.0 | 1.63× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,500.0 | 3,970.0 | 1.64× faster |
| Arguments: empty like shape | 8 × 3, float64 | 410.0 | 250.0 | 1.64× faster |
| floor | 1,024 elements | 747.2 | 454.3 | 1.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 3,200.0 | 1.66× faster |
| Array method: ravel | 3 elements | 151.5 | 91.3 | 1.66× faster |
| remainder | 3 elements | 469.9 | 283.0 | 1.66× faster |
| fmin | 1,024 elements | 886.0 | 532.0 | 1.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,500.0 | 3,300.0 | 1.67× faster |
| Output reuse: log | 8 × 3, float64 | 500.0 | 300.0 | 1.67× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,690.0 | 1,010.0 | 1.67× faster |
| Arguments: transpose axes | 8 × 3, float64 | 490.0 | 290.0 | 1.69× faster |
| nvarray | 3 elements | 191.9 | 113.5 | 1.69× faster |
| divide | 1,024 elements | 1,159.9 | 685.0 | 1.69× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 6,100.0 | 3,600.0 | 1.69× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,100.0 | 3,600.0 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,600.0 | 3,300.0 | 1.70× faster |
| mod | 3 elements | 472.7 | 278.5 | 1.70× faster |
| Output reuse: arctan | 8 × 3, float64 | 510.0 | 300.0 | 1.70× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,188.8 | 2,455.3 | 1.71× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,150.0 | 3,600.0 | 1.71× faster |
| fmax | 1,024 elements | 872.5 | 510.5 | 1.71× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,800.0 | 1,050.0 | 1.71× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,810.0 | 7,440.0 | 1.72× faster |
| isscalar | 1,024 elements | 629.5 | 365.0 | 1.72× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,800.0 | 2,200.0 | 1.73× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,900.0 | 3,400.0 | 1.74× faster |
| isscalar | 3 elements | 630.0 | 362.0 | 1.74× faster |
| Output reuse: power | 8 × 3, float64 | 1,080.0 | 620.0 | 1.74× faster |
| fmin.different | 1,024 elements | 830.5 | 475.5 | 1.75× faster |
| isfinite | 1,024 elements | 820.5 | 469.5 | 1.75× faster |
| where(condition): 1d | 8 elements | 420.0 | 240.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| integer absolute | 1,024 elements, int64 | 1,099.6 | 628.2 | 1.75× faster |
| zeros | 3 elements | 183.3 | 104.7 | 1.75× faster |
| integer abs | 1,024 elements, int64 | 1,100.7 | 628.1 | 1.75× faster |
| empty | 3 elements | 189.2 | 107.6 | 1.76× faster |
| Arguments: transpose axes | 512 × 3, float64 | 510.0 | 290.0 | 1.76× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 2,100.0 | 1.76× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,000.0 | 3,400.0 | 1.76× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 27,570.0 | 15,570.0 | 1.77× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 27,805.0 | 15,695.0 | 1.77× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,900.0 | 2,200.0 | 1.77× faster |
| fmin | 3 elements | 463.0 | 261.0 | 1.77× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 3,100.0 | 1.77× faster |
| Output reuse: square | 512 × 3, float64 | 810.0 | 455.0 | 1.78× faster |
| Output reuse: rint | 512 × 3, float64 | 785.0 | 440.0 | 1.78× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 2,800.0 | 1.79× faster |
| Output reuse: negative | 512 × 3, float64 | 750.0 | 420.0 | 1.79× faster |
| 3D vector addition | pre-existing rows | 475.3 | 265.8 | 1.79× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 28,275.0 | 15,735.0 | 1.80× faster |
| 2D vector addition | pre-existing rows | 475.0 | 264.0 | 1.80× faster |
| Arguments: sort descending | 512 × 3, float64 | 13,065.0 | 7,260.0 | 1.80× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,200.0 | 4,000.0 | 1.80× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,600.0 | 2,000.0 | 1.80× faster |
| zeros | 1,024 elements | 320.2 | 177.5 | 1.80× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,700.0 | 2,600.0 | 1.81× faster |
| Arguments: empty like shape | 512 × 3, float64 | 470.0 | 260.0 | 1.81× faster |
| trunc | 3 elements | 399.0 | 220.5 | 1.81× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,900.0 | 3,800.0 | 1.82× faster |
| fabs | 3 elements | 444.5 | 244.5 | 1.82× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,000.0 | 12,650.0 | 1.82× faster |
| negative | 1,024 elements | 735.2 | 404.3 | 1.82× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,020.0 | 560.0 | 1.82× faster |
| Output reuse: degrees | 8 × 3, float64 | 420.0 | 230.0 | 1.83× faster |
| integer divide | 1,024 elements, int64 | 2,588.0 | 1,416.6 | 1.83× faster |
| Output reuse: arccos | 8 × 3, float64 | 530.0 | 290.0 | 1.83× faster |
| integer true divide | 1,024 elements, int64 | 2,585.1 | 1,412.9 | 1.83× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,800.0 | 1.83× faster |
| Output reuse: tan | 8 × 3, float64 | 495.0 | 270.0 | 1.83× faster |
| Output reuse: clip | 512 × 3, float64 | 3,080.0 | 1,680.0 | 1.83× faster |
| Array protocol: pickle | 1,024 int64 elements | 7,391.2 | 4,030.8 | 1.83× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,250.0 | 680.0 | 1.84× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,900.0 | 1.84× faster |
| floor divide | 3 elements | 471.6 | 255.6 | 1.85× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 6,100.0 | 3,300.0 | 1.85× faster |
| linalg.norm | 1,024 elements | 1,623.1 | 877.7 | 1.85× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 2,000.0 | 1.85× faster |
| fmax | 3 elements | 461.0 | 249.0 | 1.85× faster |
| abs | 1,024 elements | 744.5 | 401.6 | 1.85× faster |
| absolute | 1,024 elements | 742.5 | 400.5 | 1.85× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 11,500.0 | 6,200.0 | 1.85× faster |
| true divide | 3 elements | 423.6 | 228.3 | 1.86× faster |
| integer mod | 1,024 elements, int64 | 7,842.6 | 4,225.1 | 1.86× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 11,700.0 | 6,300.0 | 1.86× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 11,550.0 | 6,200.0 | 1.86× faster |
| ndim | 1,024 elements | 205.0 | 110.0 | 1.86× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,800.0 | 1,500.0 | 1.87× faster |
| size | 3 elements | 242.0 | 129.5 | 1.87× faster |
| 3D vector component-wise multiplication | pre-existing rows | 479.9 | 256.7 | 1.87× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,800.0 | 3,100.0 | 1.87× faster |
| ndim | 3 elements | 206.0 | 110.0 | 1.87× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,620.0 | 865.0 | 1.87× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,067.4 | 569.9 | 1.87× faster |
| signbit | 1,024 elements | 782.0 | 417.5 | 1.87× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 23,800.0 | 12,700.0 | 1.87× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| size | 1,024 elements | 244.0 | 130.0 | 1.88× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,950.0 | 2,100.0 | 1.88× faster |
| logical and | 1,024 elements | 1,624.1 | 862.0 | 1.88× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,762.7 | 1,463.2 | 1.89× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,700.0 | 900.0 | 1.89× faster |
| 2D vector component-wise multiplication | pre-existing rows | 477.1 | 252.2 | 1.89× faster |
| interp.periodic | 1,024 elements | 48,369.5 | 25,518.0 | 1.90× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,950.0 | 12,100.0 | 1.90× faster |
| Array protocol: unpickle | 3 int64 elements | 3,833.7 | 2,019.9 | 1.90× faster |
| integer remainder | 1,024 elements, int64 | 8,109.9 | 4,272.3 | 1.90× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 2,000.0 | 1.90× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,700.0 | 3,000.0 | 1.90× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,800.0 | 2,000.0 | 1.90× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,800.0 | 2,000.0 | 1.90× faster |
| empty like | 3 elements | 336.5 | 177.0 | 1.90× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,900.0 | 3,100.0 | 1.90× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,000.0 | 2,100.0 | 1.90× faster |
| Output reuse: abs | 512 × 3, float64 | 800.0 | 420.0 | 1.90× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,100.0 | 2,150.0 | 1.91× faster |
| Array method: max | 1,024 elements | 905.5 | 474.5 | 1.91× faster |
| Output reuse: radians | 8 × 3, float64 | 420.0 | 220.0 | 1.91× faster |
| where(condition): 2d | 8 × 2 | 730.0 | 380.0 | 1.92× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 12,150.0 | 6,300.0 | 1.93× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,650.0 | 12,250.0 | 1.93× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,200.0 | 12,000.0 | 1.93× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,224.0 | 4,248.3 | 1.94× faster |
| Output reuse: remainder | 512 × 3, float64 | 22,685.0 | 11,710.0 | 1.94× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 1,800.0 | 1.94× faster |
| Output reuse: isinf | 512 × 3, float64 | 720.0 | 370.0 | 1.95× faster |
| Output reuse: isfinite | 512 × 3, float64 | 720.0 | 370.0 | 1.95× faster |
| nvarray | 1,024 elements | 338.3 | 173.8 | 1.95× faster |
| 3D vector subtraction | pre-existing rows | 488.8 | 251.0 | 1.95× faster |
| not equal | 1,024 elements | 733.3 | 376.4 | 1.95× faster |
| Array method: min | 1,024 elements | 952.7 | 488.4 | 1.95× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,300.0 | 2,200.0 | 1.95× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,500.0 | 12,000.0 | 1.96× faster |
| square | 3 elements | 456.5 | 233.0 | 1.96× faster |
| Arguments: stack dtype | 512 × 3, float64 | 4,960.0 | 2,530.0 | 1.96× faster |
| 2D vector subtraction | pre-existing rows | 487.9 | 248.5 | 1.96× faster |
| less equal | 1,024 elements | 736.0 | 374.1 | 1.97× faster |
| var | 1,024 elements | 12,020.0 | 6,100.5 | 1.97× faster |
| mod | 1,024 elements | 14,982.5 | 7,567.0 | 1.98× faster |
| remainder | 1,024 elements | 14,990.0 | 7,566.9 | 1.98× faster |
| subtract | 1,024 elements | 796.8 | 402.0 | 1.98× faster |
| multiply | 1,024 elements | 813.4 | 409.2 | 1.99× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,150.0 | 11,600.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 2,000.0 | 1,000.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,600.0 | 2,300.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 900.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 2,900.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,800.0 | 900.0 | 2.00× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| in-place power | 1,024 elements | 1,200.0 | 600.0 | 2.00× faster |
| Output reuse: cos | 8 × 3, float64 | 460.0 | 230.0 | 2.00× faster |
| Output reuse: trunc | 8 × 3, float64 | 400.0 | 200.0 | 2.00× faster |
| Output reuse: square | 8 × 3, float64 | 400.0 | 200.0 | 2.00× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 950.0 | 475.0 | 2.00× faster |
| left shift | 3 elements | 426.3 | 213.1 | 2.00× faster |
| frombuffer.writable | 1,024 elements | 250.5 | 125.0 | 2.00× faster |
| fmin.different | 3 elements | 427.0 | 212.5 | 2.01× faster |
| normalize | 1,024 elements | 3,309.3 | 1,644.1 | 2.01× faster |
| logical xor | 3 elements | 432.4 | 214.8 | 2.01× faster |
| integer add | 3 elements, int64 | 412.9 | 203.9 | 2.03× faster |
| Array method: copy | 3 elements | 273.8 | 135.2 | 2.03× faster |
| arcsin | 3 elements | 412.0 | 203.0 | 2.03× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,250.0 | 1,600.0 | 2.03× faster |
| frombuffer.writable | 3 elements | 253.0 | 124.5 | 2.03× faster |
| empty | 1,024 elements | 239.9 | 117.5 | 2.04× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 24,100.0 | 11,800.0 | 2.04× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 470.0 | 230.0 | 2.04× faster |
| fromiter | 3 elements | 638.0 | 312.0 | 2.04× faster |
| sin out | 8 elements | 430.0 | 210.0 | 2.05× faster |
| Arguments: fromiter count | 8 Python integers | 760.0 | 370.0 | 2.05× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,800.0 | 2.06× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,700.0 | 1,800.0 | 2.06× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,750.0 | 9,100.0 | 2.06× faster |
| rint | 3 elements | 405.0 | 196.5 | 2.06× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| power | 1,024 elements | 18,047.0 | 8,725.4 | 2.07× faster |
| greater | 1,024 elements | 718.6 | 347.4 | 2.07× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,000.0 | 2,900.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,600.0 | 2,700.0 | 2.07× faster |
| pow | 1,024 elements | 18,101.0 | 8,727.1 | 2.07× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,700.0 | 1,300.0 | 2.08× faster |
| integer multiply | 3 elements, int64 | 414.8 | 199.5 | 2.08× faster |
| arctan | 3 elements | 390.5 | 187.5 | 2.08× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 500.0 | 240.0 | 2.08× faster |
| rint | 1,024 elements | 787.0 | 377.0 | 2.09× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,100.0 | 3,400.0 | 2.09× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,850.0 | 2,800.0 | 2.09× faster |
| right shift | 3 elements | 433.0 | 207.2 | 2.09× faster |
| Output reuse: sin | 8 × 3, float64 | 460.0 | 220.0 | 2.09× faster |
| equal | 1,024 elements | 735.9 | 351.7 | 2.09× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,300.0 | 620.0 | 2.10× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,300.0 | 3,000.0 | 2.10× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,200.0 | 2,000.0 | 2.10× faster |
| expm1 | 3 elements | 410.0 | 195.0 | 2.10× faster |
| array | 3 elements | 408.2 | 193.9 | 2.11× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,000.0 | 1,900.0 | 2.11× faster |
| Output reuse: sign | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| sinh | 3 elements | 428.5 | 203.0 | 2.11× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,000.0 | 9,000.0 | 2.11× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 900.0 | 2.11× faster |
| log1p | 3 elements | 393.0 | 186.0 | 2.11× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,430.0 | 1,150.0 | 2.11× faster |
| logical or | 3 elements | 444.7 | 210.0 | 2.12× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,440.0 | 680.0 | 2.12× faster |
| greater equal | 1,024 elements | 739.7 | 348.1 | 2.12× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,800.0 | 3,200.0 | 2.12× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 850.0 | 400.0 | 2.12× faster |
| arctan2 | 1,024 elements | 13,902.5 | 6,528.2 | 2.13× faster |
| Array method: flatten | 3 elements | 279.5 | 131.2 | 2.13× faster |
| less | 1,024 elements | 737.3 | 345.8 | 2.13× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 447.4 | 209.8 | 2.13× faster |
| Output reuse: less equal | 512 × 3, float64 | 960.0 | 450.0 | 2.13× faster |
| Output reuse: ptp | 512 × 3, float64 | 31,930.0 | 14,930.0 | 2.14× faster |
| log2 | 3 elements | 430.5 | 201.0 | 2.14× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,000.0 | 2,800.0 | 2.14× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 5,900.0 | 2,750.0 | 2.15× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,300.0 | 2,000.0 | 2.15× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 20,000.0 | 9,300.0 | 2.15× faster |
| log | 3 elements | 384.0 | 178.5 | 2.15× faster |
| log10 | 3 elements | 408.0 | 189.5 | 2.15× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 8,200.0 | 3,800.0 | 2.16× faster |
| argmax | 1,024 elements | 1,270.5 | 588.0 | 2.16× faster |
| integer subtract | 3 elements, int64 | 406.7 | 188.1 | 2.16× faster |
| radians | 3 elements | 392.0 | 181.2 | 2.16× faster |
| deg2rad | 3 elements | 392.4 | 181.3 | 2.16× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,500.0 | 3,000.0 | 2.17× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,600.0 | 1,200.0 | 2.17× faster |
| exp | 3 elements | 413.0 | 190.5 | 2.17× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,750.0 | 9,100.0 | 2.17× faster |
| var | 3 elements | 10,188.0 | 4,684.5 | 2.17× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,700.0 | 2.18× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,460.0 | 670.0 | 2.18× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 3,300.0 | 2.18× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,400.0 | 3,850.0 | 2.18× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,600.0 | 2.19× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,600.0 | 2.19× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,600.0 | 5,300.0 | 2.19× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,560.0 | 710.0 | 2.20× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 11,650.0 | 5,300.0 | 2.20× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 11,900.0 | 5,400.0 | 2.20× faster |
| Output reuse: greater equal | 512 × 3, float64 | 915.0 | 415.0 | 2.20× faster |
| bitwise xor | 3 elements | 426.8 | 193.2 | 2.21× faster |
| square | 1,024 elements | 868.5 | 393.0 | 2.21× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 11,500.0 | 5,200.0 | 2.21× faster |
| integer floor divide | 3 elements, int64 | 439.9 | 198.8 | 2.21× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,700.0 | 8,900.0 | 2.21× faster |
| Output reuse: logical not | 8 × 3, float64 | 410.0 | 185.0 | 2.22× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,100.0 | 3,200.0 | 2.22× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 20,200.0 | 9,100.0 | 2.22× faster |
| frombuffer | 1,024 elements | 262.0 | 118.0 | 2.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 4,000.0 | 1,800.0 | 2.22× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 600.0 | 270.0 | 2.22× faster |
| frombuffer | 3 elements | 263.5 | 118.5 | 2.22× faster |
| where(condition): 1d | 512 elements | 1,980.0 | 890.0 | 2.22× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,250.0 | 8,650.0 | 2.23× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 27,400.0 | 12,300.0 | 2.23× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,930.0 | 1,315.0 | 2.23× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 26,300.0 | 11,800.0 | 2.23× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 28,100.0 | 12,600.0 | 2.23× faster |
| rad2deg | 3 elements | 391.2 | 175.4 | 2.23× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 580.0 | 260.0 | 2.23× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 850.0 | 2.24× faster |
| bitwise and | 3 elements | 429.2 | 192.0 | 2.24× faster |
| Array method: astype | 1,024 elements | 986.3 | 441.0 | 2.24× faster |
| integer less equal | 1,024 elements, int64 | 815.3 | 364.4 | 2.24× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 27,300.0 | 12,200.0 | 2.24× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,700.0 | 2,100.0 | 2.24× faster |
| isinf | 1,024 elements | 830.0 | 370.5 | 2.24× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,700.0 | 1,650.0 | 2.24× faster |
| Output reuse: greater | 512 × 3, float64 | 920.0 | 410.0 | 2.24× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 28,050.0 | 12,500.0 | 2.24× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 26,550.0 | 11,800.0 | 2.25× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,500.0 | 2,000.0 | 2.25× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,500.0 | 2,000.0 | 2.25× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,600.0 | 1,600.0 | 2.25× faster |
| signbit | 3 elements | 463.5 | 206.0 | 2.25× faster |
| cumprod | 1,024 elements | 4,899.5 | 2,177.1 | 2.25× faster |
| degrees | 3 elements | 395.9 | 175.8 | 2.25× faster |
| integer greater | 1,024 elements, int64 | 819.2 | 363.3 | 2.25× faster |
| matmul | 1,024 elements | 1,094.3 | 485.0 | 2.26× faster |
| integer power | 3 elements, int64 | 426.3 | 188.8 | 2.26× faster |
| integer less | 1,024 elements, int64 | 815.1 | 360.8 | 2.26× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,900.0 | 2.26× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,600.0 | 9,100.0 | 2.26× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 1,500.0 | 2.27× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 750.0 | 2.27× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,750.0 | 11,800.0 | 2.27× faster |
| integer greater equal | 1,024 elements, int64 | 822.3 | 362.0 | 2.27× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,500.0 | 1,100.0 | 2.27× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 7,500.0 | 3,300.0 | 2.27× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,775.0 | 780.0 | 2.28× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,100.0 | 1,800.0 | 2.28× faster |
| integer pow | 1,024 elements, int64 | 2,196.2 | 962.4 | 2.28× faster |
| Array protocol: pickle | 3 int64 elements | 6,509.9 | 2,852.0 | 2.28× faster |
| integer power | 1,024 elements, int64 | 2,194.8 | 961.5 | 2.28× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,600.0 | 700.0 | 2.29× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,350.0 | 1,900.0 | 2.29× faster |
| 3D vector component-wise division | pre-existing rows | 474.3 | 207.1 | 2.29× faster |
| integer remainder | 3 elements, int64 | 443.9 | 193.8 | 2.29× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,900.0 | 1,700.0 | 2.29× faster |
| Output reuse: rint | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 6,200.0 | 2,700.0 | 2.30× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 6,200.0 | 2,700.0 | 2.30× faster |
| integer less equal | 3 elements, int64 | 432.0 | 187.9 | 2.30× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,150.0 | 500.0 | 2.30× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,150.0 | 500.0 | 2.30× faster |
| integer equal | 3 elements, int64 | 438.0 | 190.3 | 2.30× faster |
| integer pow | 3 elements, int64 | 433.3 | 188.1 | 2.30× faster |
| integer greater equal | 3 elements, int64 | 434.7 | 188.7 | 2.30× faster |
| integer greater | 3 elements, int64 | 433.2 | 188.0 | 2.30× faster |
| isnan | 3 elements | 466.5 | 202.0 | 2.31× faster |
| integer less | 3 elements, int64 | 433.5 | 187.5 | 2.31× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,400.0 | 1,900.0 | 2.32× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,900.0 | 2.32× faster |
| Array method: astype | 3 elements | 365.2 | 157.6 | 2.32× faster |
| bitwise or | 3 elements | 446.9 | 192.2 | 2.33× faster |
| ceil | 3 elements | 405.7 | 173.9 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| sqrt out | 8 elements | 420.0 | 180.0 | 2.33× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,400.0 | 600.0 | 2.33× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,400.0 | 600.0 | 2.33× faster |
| floor | 3 elements | 403.5 | 171.9 | 2.35× faster |
| logical or | 1,024 elements | 1,591.6 | 678.0 | 2.35× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,080.0 | 460.0 | 2.35× faster |
| floor divide | 1,024 elements | 15,204.5 | 6,464.5 | 2.35× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,000.0 | 1,700.0 | 2.35× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,700.0 | 2.35× faster |
| Output reuse: floor | 8 × 3, float64 | 400.0 | 170.0 | 2.35× faster |
| Output reuse: ceil | 8 × 3, float64 | 400.0 | 170.0 | 2.35× faster |
| Output reuse: add | 512 × 3, float64 | 1,130.0 | 480.0 | 2.35× faster |
| isinf | 3 elements | 467.5 | 198.5 | 2.36× faster |
| isfinite | 3 elements | 470.0 | 199.5 | 2.36× faster |
| 2D vector component-wise division | pre-existing rows | 475.6 | 201.8 | 2.36× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,650.0 | 700.0 | 2.36× faster |
| copy | 3 elements | 486.0 | 206.0 | 2.36× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,250.0 | 1,800.0 | 2.36× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 27,900.0 | 11,800.0 | 2.36× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,750.0 | 740.0 | 2.36× faster |
| hypot | 3 elements | 432.4 | 182.8 | 2.37× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,900.0 | 2.37× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,090.0 | 460.0 | 2.37× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,800.0 | 1,600.0 | 2.38× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,380.0 | 580.0 | 2.38× faster |
| Output reuse: concatenate | 512 × 3, float64 | 6,585.0 | 2,760.0 | 2.39× faster |
| dot | 1,024 elements | 894.3 | 374.3 | 2.39× faster |
| not equal | 3 elements | 441.5 | 184.7 | 2.39× faster |
| equal | 3 elements | 447.3 | 186.5 | 2.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,400.0 | 1,000.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,850.0 | 1,600.0 | 2.41× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,100.0 | 1,700.0 | 2.41× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,700.0 | 2.41× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,700.0 | 2.41× faster |
| Arguments: astype dtype | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| Output reuse: abs | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| less equal | 3 elements | 444.5 | 184.0 | 2.42× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,250.0 | 3,000.0 | 2.42× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,040.0 | 430.0 | 2.42× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,900.0 | 2.42× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,600.0 | 1,900.0 | 2.42× faster |
| Output reuse: sqrt | 8 × 3, float64 | 400.0 | 165.0 | 2.42× faster |
| integer operator.add | 3 elements, int64 | 471.0 | 194.1 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| Output reuse: amax | 512 × 3, float64 | 16,480.0 | 6,780.0 | 2.43× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| Output reuse: concatenate | 8 × 3, float64 | 1,000.0 | 410.0 | 2.44× faster |
| squeeze | 1 × 16 × 64 | 364.0 | 149.0 | 2.44× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,800.0 | 2.44× faster |
| copysign | 3 elements | 430.5 | 176.0 | 2.45× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,840.0 | 1,160.0 | 2.45× faster |
| integer divmod | 3 elements, int64 | 1,098.2 | 448.4 | 2.45× faster |
| logical and | 3 elements | 444.9 | 181.6 | 2.45× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,600.0 | 3,500.0 | 2.46× faster |
| Output reuse: sign | 512 × 3, float64 | 1,500.0 | 610.0 | 2.46× faster |
| operator.divmod | 3 elements | 1,111.8 | 451.9 | 2.46× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,400.0 | 3,000.0 | 2.47× faster |
| greater equal | 3 elements | 456.9 | 185.2 | 2.47× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,950.0 | 10,900.0 | 2.47× faster |
| integer operator.power | 1,024 elements, int64 | 2,314.2 | 935.5 | 2.47× faster |
| integer equal | 1,024 elements, int64 | 783.3 | 316.5 | 2.47× faster |
| greater | 3 elements | 458.9 | 185.3 | 2.48× faster |
| Output reuse: amin | 512 × 3, float64 | 16,550.0 | 6,675.0 | 2.48× faster |
| Arguments: bincount weights | 8 elements | 670.0 | 270.0 | 2.48× faster |
| integer negative | 1,024 elements, int64 | 718.0 | 289.0 | 2.48× faster |
| around.decimals | 3 elements | 2,598.5 | 1,044.0 | 2.49× faster |
| operator.left shift | 3 elements | 459.6 | 184.0 | 2.50× faster |
| integer operator.multiply | 3 elements, int64 | 483.4 | 193.4 | 2.50× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,750.0 | 700.0 | 2.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,250.0 | 500.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| in-place power | 3 elements | 500.0 | 200.0 | 2.50× faster |
| Arguments: tobytes order | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| Output reuse: positive | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| Output reuse: signbit | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,000.0 | 400.0 | 2.50× faster |
| Output reuse: invert | 8 × 3, int64 | 400.0 | 160.0 | 2.50× faster |
| bincount | 3 elements | 501.5 | 200.0 | 2.51× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 431.5 | 172.0 | 2.51× faster |
| round.decimals | 3 elements | 2,689.5 | 1,069.5 | 2.51× faster |
| less | 3 elements | 461.8 | 183.6 | 2.52× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,300.0 | 2,900.0 | 2.52× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,805.0 | 1,510.0 | 2.52× faster |
| reshape | 1,024 elements | 687.5 | 272.5 | 2.52× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,800.0 | 1,900.0 | 2.53× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,300.0 | 10,400.0 | 2.53× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,600.0 | 3,000.0 | 2.53× faster |
| maximum | 3 elements | 446.0 | 175.9 | 2.54× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,550.0 | 1,400.0 | 2.54× faster |
| operator.right shift | 3 elements | 460.6 | 181.6 | 2.54× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 27,800.0 | 10,950.0 | 2.54× faster |
| Output reuse: negative | 8 × 3, float64 | 420.0 | 165.0 | 2.55× faster |
| arctan2 | 3 elements | 549.0 | 215.6 | 2.55× faster |
| Array method: flatten | 1,024 elements | 521.5 | 204.7 | 2.55× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,900.0 | 3,100.0 | 2.55× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,800.0 | 2.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,300.0 | 900.0 | 2.56× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,600.0 | 1,800.0 | 2.56× faster |
| add | 1,024 elements | 856.5 | 335.1 | 2.56× faster |
| operator.matmul | 1,024 elements | 1,035.5 | 405.0 | 2.56× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 5,115.0 | 2,000.0 | 2.56× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,600.0 | 2.56× faster |
| Output reuse: isnan | 8 × 3, float64 | 410.0 | 160.0 | 2.56× faster |
| Output reuse: isfinite | 8 × 3, float64 | 410.0 | 160.0 | 2.56× faster |
| Array method: copy | 1,024 elements | 521.3 | 203.4 | 2.56× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,900.0 | 2,300.0 | 2.57× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 590.0 | 230.0 | 2.57× faster |
| integer mod | 3 elements, int64 | 533.7 | 208.0 | 2.57× faster |
| Output reuse: equal | 512 × 3, float64 | 950.0 | 370.0 | 2.57× faster |
| arccos | 3 elements | 409.8 | 159.5 | 2.57× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 27,250.0 | 10,600.0 | 2.57× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,800.0 | 700.0 | 2.57× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 900.0 | 350.0 | 2.57× faster |
| integer operator.subtract | 3 elements, int64 | 481.9 | 187.4 | 2.57× faster |
| count nonzero | 3 elements | 295.5 | 114.5 | 2.58× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,200.0 | 10,150.0 | 2.58× faster |
| minimum | 3 elements | 444.9 | 172.3 | 2.58× faster |
| transpose | 1 × 3 | 406.5 | 157.0 | 2.59× faster |
| Output reuse: not equal | 512 × 3, float64 | 960.0 | 370.0 | 2.59× faster |
| Output reuse: less | 512 × 3, float64 | 960.0 | 370.0 | 2.59× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,090.0 | 420.0 | 2.60× faster |
| operator.floordiv | 3 elements | 478.9 | 184.4 | 2.60× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 28,050.0 | 10,800.0 | 2.60× faster |
| result type | 3 elements | 221.5 | 85.2 | 2.60× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| result type | 1,024 elements | 222.8 | 85.5 | 2.61× faster |
| integer operator.less | 1,024 elements, int64 | 887.6 | 340.6 | 2.61× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,550.0 | 7,500.0 | 2.61× faster |
| interp.unordered | 1,024 elements | 37,454.0 | 14,355.0 | 2.61× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,800.0 | 2.61× faster |
| integer operator.greater | 1,024 elements, int64 | 901.3 | 344.8 | 2.61× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 650.0 | 2.62× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 650.0 | 2.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,450.0 | 1,700.0 | 2.62× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,950.0 | 8,000.0 | 2.62× faster |
| logical not | 3 elements | 399.8 | 152.6 | 2.62× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 21,000.0 | 8,000.0 | 2.62× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,600.0 | 2.62× faster |
| integer operator.less equal | 1,024 elements, int64 | 904.4 | 344.1 | 2.63× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,800.0 | 2,200.0 | 2.64× faster |
| bitwise invert | 3 elements | 394.9 | 149.7 | 2.64× faster |
| integer operator.greater equal | 1,024 elements, int64 | 914.9 | 346.7 | 2.64× faster |
| nonzero | 3 elements | 573.0 | 217.0 | 2.64× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,700.0 | 1,400.0 | 2.64× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 21,950.0 | 8,300.0 | 2.64× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,700.0 | 2.65× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,500.0 | 1,700.0 | 2.65× faster |
| sin | 3 elements | 392.3 | 148.2 | 2.65× faster |
| logical xor | 1,024 elements | 2,162.2 | 816.1 | 2.65× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 11,800.0 | 4,450.0 | 2.65× faster |
| tan | 3 elements | 403.7 | 152.1 | 2.65× faster |
| bitwise not | 3 elements | 397.4 | 149.6 | 2.66× faster |
| squared length | 1,024 elements | 954.3 | 358.5 | 2.66× faster |
| shape | 3 elements | 229.0 | 86.0 | 2.66× faster |
| inner | 1,024 elements | 1,068.5 | 401.0 | 2.66× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,600.0 | 2,100.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| shape | 1,024 elements | 229.5 | 86.0 | 2.67× faster |
| concatenate | 3 elements | 798.0 | 299.0 | 2.67× faster |
| invert | 3 elements | 397.2 | 148.8 | 2.67× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 26,700.0 | 10,000.0 | 2.67× faster |
| cos | 3 elements | 395.0 | 147.9 | 2.67× faster |
| atleast 1d | 1,024 elements | 301.0 | 112.5 | 2.68× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,550.0 | 1,700.0 | 2.68× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,950.0 | 1,100.0 | 2.68× faster |
| operator.xor | 3 elements | 460.2 | 171.6 | 2.68× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 22,000.0 | 8,200.0 | 2.68× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,900.0 | 2.68× faster |
| Output reuse: fabs | 8 × 3, float64 | 430.0 | 160.0 | 2.69× faster |
| integer negative | 3 elements, int64 | 405.3 | 150.8 | 2.69× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,800.0 | 2,900.0 | 2.69× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,400.0 | 7,200.0 | 2.69× faster |
| integer positive | 3 elements, int64 | 396.4 | 147.1 | 2.69× faster |
| integer operator.remainder | 3 elements, int64 | 488.1 | 181.0 | 2.70× faster |
| sign | 3 elements | 401.3 | 148.8 | 2.70× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,400.0 | 2,000.0 | 2.70× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,400.0 | 2,000.0 | 2.70× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,400.0 | 2,000.0 | 2.70× faster |
| atleast 1d | 3 elements | 302.5 | 112.0 | 2.70× faster |
| where(condition): 2d | 512 × 2 | 6,730.0 | 2,490.0 | 2.70× faster |
| integer minimum | 3 elements, int64 | 434.8 | 160.7 | 2.71× faster |
| diagonal | 1 × 3 | 680.5 | 251.5 | 2.71× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,700.0 | 2.71× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,700.0 | 2.71× faster |
| indices | 32 × 32 | 4,081.0 | 1,506.5 | 2.71× faster |
| positive | 3 elements | 398.3 | 147.0 | 2.71× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,700.0 | 2,100.0 | 2.71× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,700.0 | 2,100.0 | 2.71× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,900.0 | 700.0 | 2.71× faster |
| concatenate | 1,024 elements | 1,345.5 | 494.5 | 2.72× faster |
| unravel index | 3 elements | 883.0 | 324.0 | 2.73× faster |
| integer maximum | 3 elements, int64 | 436.9 | 160.3 | 2.73× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,900.0 | 7,300.0 | 2.73× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,050.0 | 1,850.0 | 2.73× faster |
| nanmax | 1,024 elements, finite/NaN | 3,316.5 | 1,214.5 | 2.73× faster |
| Output reuse: isinf | 8 × 3, float64 | 410.0 | 150.0 | 2.73× faster |
| integer operator.negative | 1,024 elements, int64 | 750.7 | 274.6 | 2.73× faster |
| integer absolute | 3 elements, int64 | 393.0 | 143.7 | 2.73× faster |
| integer operator.bitwise and | 3 elements, int64 | 480.5 | 175.6 | 2.74× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,200.0 | 1,900.0 | 2.74× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,900.0 | 2.74× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 1,750.0 | 2.74× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,600.0 | 2.75× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,500.0 | 2,000.0 | 2.75× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,650.0 | 600.0 | 2.75× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 400.0 | 2.75× faster |
| in-place floor divide | 3 elements | 1,100.0 | 400.0 | 2.75× faster |
| nanmin | 1,024 elements, finite/NaN | 3,334.5 | 1,209.0 | 2.76× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 12,550.0 | 4,550.0 | 2.76× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,350.0 | 2,300.0 | 2.76× faster |
| integer operator.bitwise or | 3 elements, int64 | 490.3 | 177.5 | 2.76× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,250.0 | 1,900.0 | 2.76× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,700.0 | 2.76× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 6,100.0 | 2,200.0 | 2.77× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,100.0 | 2,200.0 | 2.77× faster |
| Output reuse: invert | 512 × 3, int64 | 1,220.0 | 440.0 | 2.77× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 27,200.0 | 9,800.0 | 2.78× faster |
| integer not equal | 1,024 elements, int64 | 862.3 | 310.6 | 2.78× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,700.0 | 2,050.0 | 2.78× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,300.0 | 1,900.0 | 2.79× faster |
| integer abs | 3 elements, int64 | 393.6 | 140.9 | 2.79× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,600.0 | 2,000.0 | 2.80× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,800.0 | 1,000.0 | 2.80× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,040.0 | 370.0 | 2.81× faster |
| Arguments: interp period | 512 elements | 21,455.0 | 7,630.0 | 2.81× faster |
| reshape | 3 elements | 719.5 | 255.5 | 2.82× faster |
| bitwise invert | 1,024 elements | 1,065.8 | 378.2 | 2.82× faster |
| transpose | 16 × 64 | 423.5 | 150.0 | 2.82× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,800.0 | 1,700.0 | 2.82× faster |
| integer operator.power | 3 elements, int64 | 485.7 | 171.9 | 2.83× faster |
| invert | 1,024 elements | 1,069.3 | 378.3 | 2.83× faster |
| bitwise not | 1,024 elements | 1,068.2 | 377.6 | 2.83× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,800.0 | 2,050.0 | 2.83× faster |
| Arguments: searchsorted right | 512 elements | 1,160.0 | 410.0 | 2.83× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,860.0 | 1,010.0 | 2.83× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 6,100.0 | 2,150.0 | 2.84× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,900.0 | 2.84× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,700.0 | 2,000.0 | 2.85× faster |
| empty like | 1,024 elements | 498.0 | 174.0 | 2.86× faster |
| diagonal | 32 × 32 | 721.5 | 252.0 | 2.86× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,500.0 | 2.87× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,450.0 | 1,900.0 | 2.87× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,300.0 | 800.0 | 2.88× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,900.0 | 1,700.0 | 2.88× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 12,700.0 | 4,400.0 | 2.89× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,200.0 | 1,800.0 | 2.89× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,100.0 | 6,600.0 | 2.89× faster |
| integer operator.less equal | 3 elements, int64 | 480.7 | 166.0 | 2.90× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,315.0 | 1,490.0 | 2.90× faster |
| flip | 1,024 elements | 482.5 | 166.5 | 2.90× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,450.0 | 500.0 | 2.90× faster |
| integer operator.not equal | 3 elements, int64 | 483.0 | 166.3 | 2.90× faster |
| integer operator.less | 3 elements, int64 | 480.4 | 165.4 | 2.90× faster |
| integer subtract | 1,024 elements, int64 | 1,061.7 | 365.1 | 2.91× faster |
| integer operator.not equal | 1,024 elements, int64 | 848.4 | 291.7 | 2.91× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 550.0 | 2.91× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 550.0 | 2.91× faster |
| integer operator.greater | 3 elements, int64 | 483.3 | 165.9 | 2.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 1,200.0 | 2.92× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,390.0 | 1,160.0 | 2.92× faster |
| integer operator.equal | 3 elements, int64 | 485.7 | 166.1 | 2.92× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,500.0 | 2.93× faster |
| integer operator.greater equal | 3 elements, int64 | 486.7 | 165.8 | 2.94× faster |
| Output reuse: fmax | 8 × 3, float64 | 690.0 | 235.0 | 2.94× faster |
| Output reuse: isposinf | 512 × 3, float64 | 3,010.0 | 1,025.0 | 2.94× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 940.0 | 320.0 | 2.94× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 5,000.0 | 1,700.0 | 2.94× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,800.0 | 2.94× faster |
| absolute | 3 elements | 409.3 | 138.7 | 2.95× faster |
| abs | 3 elements | 409.6 | 138.3 | 2.96× faster |
| 2D vector absolute value | pre-existing rows | 411.0 | 138.6 | 2.97× faster |
| Output reuse: argmin | 8 × 3, float64 | 980.0 | 330.0 | 2.97× faster |
| Output reuse: argmax | 8 × 3, float64 | 980.0 | 330.0 | 2.97× faster |
| 3D vector absolute value | pre-existing rows | 414.3 | 139.3 | 2.97× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,500.0 | 500.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,200.0 | 400.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,200.0 | 400.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,200.0 | 400.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,200.0 | 400.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,800.0 | 3.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,500.0 | 500.0 | 3.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,500.0 | 500.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,400.0 | 800.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,800.0 | 600.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 200.0 | 3.00× faster |
| Output reuse: add | 8 × 3, float64 | 660.0 | 220.0 | 3.00× faster |
| Output reuse: fmin | 8 × 3, float64 | 720.0 | 240.0 | 3.00× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,590.0 | 860.0 | 3.01× faster |
| sqrt | 3 elements | 393.4 | 130.6 | 3.01× faster |
| random.rand | 1,024 elements | 6,968.0 | 2,312.0 | 3.01× faster |
| squared distance | 1,024 elements | 2,093.6 | 694.2 | 3.02× faster |
| integer operator.equal | 1,024 elements, int64 | 868.4 | 287.0 | 3.03× faster |
| arcsinh | 3 elements | 695.0 | 229.5 | 3.03× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 5,000.0 | 1,650.0 | 3.03× faster |
| atleast 2d | 1,024 elements | 605.5 | 199.5 | 3.04× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,300.0 | 2,400.0 | 3.04× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,150.4 | 378.2 | 3.04× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,467.9 | 482.4 | 3.04× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 700.0 | 230.0 | 3.04× faster |
| Output reuse: divide | 8 × 3, float64 | 670.0 | 220.0 | 3.05× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,100.0 | 2,000.0 | 3.05× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,180.0 | 1,370.0 | 3.05× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.0 | 1,800.0 | 3.06× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,500.0 | 1,800.0 | 3.06× faster |
| 2D vector addition | existing row, tuple as right operand | 795.8 | 260.2 | 3.06× faster |
| atleast 2d | 3 elements | 610.0 | 199.0 | 3.07× faster |
| negative | 3 elements | 414.5 | 134.9 | 3.07× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,550.0 | 1,800.0 | 3.08× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,700.0 | 1,200.0 | 3.08× faster |
| integer operator.invert | 1,024 elements, int64 | 1,054.0 | 341.6 | 3.09× faster |
| where | 1,024 elements | 2,101.7 | 680.2 | 3.09× faster |
| Output reuse: multiply | 8 × 3, float64 | 680.0 | 220.0 | 3.09× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,845.0 | 920.0 | 3.09× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,550.0 | 500.0 | 3.10× faster |
| copy | 1,024 elements | 860.5 | 277.5 | 3.10× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,300.0 | 1,700.0 | 3.12× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,700.0 | 3.12× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,610.0 | 2,120.0 | 3.12× faster |
| bitwise and | 1,024 elements | 1,076.9 | 345.3 | 3.12× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,560.0 | 500.0 | 3.12× faster |
| linspace: dtype=float64 | 512 samples | 7,290.0 | 2,335.0 | 3.12× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 720.0 | 230.0 | 3.13× faster |
| take | 1,024 elements | 4,361.5 | 1,393.0 | 3.13× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,700.0 | 1,500.0 | 3.13× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,480.0 | 470.0 | 3.15× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,050.0 | 1,600.0 | 3.16× faster |
| argmin | 1,024 elements | 1,271.5 | 402.5 | 3.16× faster |
| squeeze | 1 × 3 | 357.0 | 113.0 | 3.16× faster |
| 2D vector unary plus | pre-existing rows | 424.9 | 134.3 | 3.16× faster |
| integer operator.positive | 3 elements, int64 | 423.0 | 133.6 | 3.17× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,700.0 | 1,800.0 | 3.17× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| variable-count repeat | 512 elements, float64, reversed | 18,400.0 | 5,800.0 | 3.17× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 1,700.0 | 3.18× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,450.0 | 1,400.0 | 3.18× faster |
| integer operator.invert | 3 elements, int64 | 403.0 | 126.7 | 3.18× faster |
| variable-count repeat | 512 elements, int64, contiguous | 17,500.0 | 5,500.0 | 3.18× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 7,000.0 | 2,200.0 | 3.18× faster |
| Array method: min | 3 elements | 677.8 | 213.0 | 3.18× faster |
| integer operator.negative | 3 elements, int64 | 432.7 | 135.8 | 3.19× faster |
| Array method: prod | 3 elements | 704.0 | 220.5 | 3.19× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,800.0 | 1,500.0 | 3.20× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 1,400.0 | 3.21× faster |
| frombuffer.offset | 1,024 elements | 546.5 | 170.0 | 3.21× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,900.0 | 900.0 | 3.22× faster |
| 3D vector unary plus | pre-existing rows | 433.9 | 134.4 | 3.23× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 1,700.0 | 3.24× faster |
| sort | 3 elements, non-monotonic | 935.5 | 289.0 | 3.24× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,800.0 | 2,100.0 | 3.24× faster |
| variable-count repeat | 512 elements, int64, reversed | 18,300.0 | 5,650.0 | 3.24× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,450.0 | 2,300.0 | 3.24× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,140.0 | 660.0 | 3.24× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,920.0 | 900.0 | 3.24× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 1,600.0 | 3.25× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 650.0 | 200.0 | 3.25× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,430.0 | 440.0 | 3.25× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,520.0 | 2,920.0 | 3.26× faster |
| around.decimals | 1,024 elements | 4,026.5 | 1,235.0 | 3.26× faster |
| linspace: dtype=bool | 512 samples | 8,030.0 | 2,460.0 | 3.26× faster |
| round.decimals | 1,024 elements | 4,120.0 | 1,262.0 | 3.26× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,900.0 | 1,500.0 | 3.27× faster |
| operator.divmod | 1,024 elements | 9,028.1 | 2,763.5 | 3.27× faster |
| linspace: retstep=True | 512 samples | 6,470.0 | 1,980.0 | 3.27× faster |
| bool | scalar 1,024 | 276.5 | 84.5 | 3.27× faster |
| isclose | 1,024 elements | 19,396.5 | 5,919.5 | 3.28× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,900.0 | 1,800.0 | 3.28× faster |
| integer multiply | 1,024 elements, int64 | 1,053.1 | 321.0 | 3.28× faster |
| Array method: all | 1,024 elements | 2,510.0 | 764.3 | 3.28× faster |
| Output reuse: subtract | 8 × 3, float64 | 690.0 | 210.0 | 3.29× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,480.0 | 450.0 | 3.29× faster |
| frombuffer.offset | 3 elements | 569.0 | 173.0 | 3.29× faster |
| arange | 3 elements | 478.2 | 145.3 | 3.29× faster |
| bool | scalar 3 | 276.5 | 84.0 | 3.29× faster |
| Arguments: index range | 512 × 3, float64 | 28,895.0 | 8,750.0 | 3.30× faster |
| integer divmod | 1,024 elements, int64 | 9,438.6 | 2,857.9 | 3.30× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,650.0 | 3,800.0 | 3.33× faster |
| variable-count repeat | 512 elements, float64, contiguous | 18,500.0 | 5,550.0 | 3.33× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 6,000.0 | 1,800.0 | 3.33× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 1,800.0 | 3.33× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 7,000.0 | 2,100.0 | 3.33× faster |
| Output reuse: maximum | 8 × 3, float64 | 700.0 | 210.0 | 3.33× faster |
| Array method: max | 3 elements | 688.4 | 206.4 | 3.34× faster |
| Output reuse: sum | 512 × 3, float64 | 7,805.0 | 2,340.0 | 3.34× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,470.0 | 440.0 | 3.34× faster |
| bitwise xor | 1,024 elements | 1,158.0 | 346.6 | 3.34× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,700.0 | 1,700.0 | 3.35× faster |
| array equiv | 3 elements | 2,156.0 | 643.0 | 3.35× faster |
| integer operator.absolute | 3 elements, int64 | 398.1 | 118.7 | 3.35× faster |
| Output reuse: copysign | 8 × 3, float64 | 705.0 | 210.0 | 3.36× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 6,050.0 | 1,800.0 | 3.36× faster |
| Arguments: fromiter count | 512 Python integers | 8,740.0 | 2,600.0 | 3.36× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,570.0 | 1,060.0 | 3.37× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,400.0 | 1,900.0 | 3.37× faster |
| linspace: dtype=int64 | 512 samples | 8,770.0 | 2,600.0 | 3.37× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 1,600.0 | 3.38× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,350.0 | 400.0 | 3.38× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,400.0 | 1,600.0 | 3.38× faster |
| divmod | 1,024 elements | 14,847.5 | 4,397.7 | 3.38× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,140.0 | 930.0 | 3.38× faster |
| Output reuse: minimum | 8 × 3, float64 | 710.0 | 210.0 | 3.38× faster |
| Output reuse: clip | 8 × 3, float64 | 2,130.0 | 630.0 | 3.38× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,400.0 | 1,300.0 | 3.38× faster |
| bitwise or | 1,024 elements | 1,170.1 | 344.9 | 3.39× faster |
| Output reuse: positive | 512 × 3, float64 | 950.0 | 280.0 | 3.39× faster |
| flip | 3 elements | 512.5 | 151.0 | 3.39× faster |
| Array method: prod | 1,024 elements | 1,849.0 | 544.0 | 3.40× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,800.0 | 2,000.0 | 3.40× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,190.0 | 350.0 | 3.40× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,300.0 | 3,900.0 | 3.41× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,330.0 | 390.0 | 3.41× faster |
| random.uniform | 1,024 elements | 9,000.5 | 2,639.0 | 3.41× faster |
| vecdot | 1,024 elements | 963.0 | 281.0 | 3.43× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,800.0 | 1,400.0 | 3.43× faster |
| array equiv | 1,024 elements | 2,915.0 | 849.5 | 3.43× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,405.0 | 700.0 | 3.44× faster |
| Array protocol: reversed | 1,024 int64 elements | 33,636.0 | 9,787.4 | 3.44× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 1,600.0 | 3.44× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,480.0 | 720.0 | 3.44× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,600.0 | 2,200.0 | 3.45× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,500.0 | 1,300.0 | 3.46× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,200.0 | 4,100.0 | 3.46× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 1,500.0 | 3.47× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,200.0 | 1,500.0 | 3.47× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,900.0 | 1,700.0 | 3.47× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,250.0 | 1,800.0 | 3.47× faster |
| fliplr | 3 elements | 424.0 | 122.0 | 3.48× faster |
| array equal | 3 elements | 1,702.5 | 489.5 | 3.48× faster |
| integer floor divide | 1,024 elements, int64 | 7,784.5 | 2,232.9 | 3.49× faster |
| eye | 32 × 32 | 1,666.5 | 477.5 | 3.49× faster |
| unique: return counts | 512 elements | 14,990.0 | 4,295.0 | 3.49× faster |
| diag | 3 elements | 1,257.0 | 360.0 | 3.49× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,700.0 | 2,200.0 | 3.50× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,750.0 | 500.0 | 3.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 700.0 | 200.0 | 3.50× faster |
| fliplr | 1,024 elements | 429.5 | 122.5 | 3.51× faster |
| vstack | 1,024 elements | 3,416.0 | 972.5 | 3.51× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,162.1 | 330.3 | 3.52× faster |
| Array method: sum | 1,024 elements | 954.7 | 271.1 | 3.52× faster |
| count nonzero | 1,024 elements | 1,037.0 | 293.5 | 3.53× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,150.0 | 4,000.0 | 3.54× faster |
| 2D vector addition | indexed row, tuple as right operand | 1,039.7 | 293.9 | 3.54× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,600.0 | 1,300.0 | 3.54× faster |
| random.rand | 3 elements | 656.5 | 185.0 | 3.55× faster |
| 2D vector addition | indexed row, tuple as left operand | 1,019.0 | 287.1 | 3.55× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 369.5 | 104.0 | 3.55× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,171.7 | 329.6 | 3.55× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,000.0 | 2,250.0 | 3.56× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,400.0 | 1,800.0 | 3.56× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 450.0 | 3.56× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,800.0 | 4,150.0 | 3.57× faster |
| Output reuse: cumprod | 512 × 3, float64 | 7,890.0 | 2,210.0 | 3.57× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,500.0 | 700.0 | 3.57× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,770.0 | 495.0 | 3.58× faster |
| divmod | 3 elements | 1,168.3 | 326.3 | 3.58× faster |
| fromiter | 1,024 elements | 17,432.0 | 4,866.0 | 3.58× faster |
| vstack | 3 elements | 2,510.0 | 699.5 | 3.59× faster |
| operator.floordiv | 1,024 elements | 7,961.1 | 2,216.1 | 3.59× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,400.0 | 1,500.0 | 3.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,071.2 | 297.4 | 3.60× faster |
| bincount | 1,024 elements | 1,647.0 | 455.5 | 3.62× faster |
| flatnonzero | 3 elements | 1,110.0 | 306.5 | 3.62× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,400.0 | 3,700.0 | 3.62× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 13,400.0 | 3,700.0 | 3.62× faster |
| Array protocol: iter | 1,024 int64 elements | 33,878.0 | 9,351.0 | 3.62× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| integer add | 1,024 elements, int64 | 1,116.3 | 307.9 | 3.63× faster |
| Output reuse: less equal | 8 × 3, float64 | 690.0 | 190.0 | 3.63× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 4,000.0 | 1,100.0 | 3.64× faster |
| linspace: endpoint=False | 512 samples | 5,640.0 | 1,550.0 | 3.64× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 6,200.0 | 1,700.0 | 3.65× faster |
| 3D vector negation | pre-existing rows | 442.2 | 121.2 | 3.65× faster |
| moveaxis | 1 × 3 | 2,337.5 | 640.5 | 3.65× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,300.0 | 630.0 | 3.65× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,155.0 | 590.0 | 3.65× faster |
| 2D vector negation | pre-existing rows | 441.7 | 120.7 | 3.66× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,500.0 | 1,500.0 | 3.67× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 1,500.0 | 3.67× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 13,200.0 | 3,600.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 770.0 | 210.0 | 3.67× faster |
| array equal | 1,024 elements | 2,473.5 | 673.5 | 3.67× faster |
| cumsum | 1,024 elements | 4,568.5 | 1,243.5 | 3.67× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,000.0 | 1,900.0 | 3.68× faster |
| Output reuse: equal | 8 × 3, float64 | 700.0 | 190.0 | 3.68× faster |
| Output reuse: greater equal | 8 × 3, float64 | 700.0 | 190.0 | 3.68× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,149.1 | 311.8 | 3.69× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,730.0 | 740.0 | 3.69× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,850.0 | 500.0 | 3.70× faster |
| allclose | 1,024 elements | 21,274.0 | 5,733.0 | 3.71× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| Arguments: index range | 8 × 3, float64 | 2,360.0 | 635.0 | 3.72× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,500.0 | 3,900.0 | 3.72× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 1,036.3 | 278.5 | 3.72× faster |
| moveaxis | 16 × 64 | 2,387.5 | 641.5 | 3.72× faster |
| trace | 32 × 32 | 1,222.0 | 328.0 | 3.73× faster |
| 3D vector addition | existing row, tuple as right operand | 835.7 | 224.3 | 3.73× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,080.9 | 290.0 | 3.73× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,300.0 | 4,100.0 | 3.73× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 1,500.0 | 3.73× faster |
| Output reuse: not equal | 8 × 3, float64 | 710.0 | 190.0 | 3.74× faster |
| Output reuse: greater | 8 × 3, float64 | 710.0 | 190.0 | 3.74× faster |
| operator.xor | 1,024 elements | 1,179.4 | 315.4 | 3.74× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 6,000.0 | 1,600.0 | 3.75× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,770.0 | 1,270.0 | 3.76× faster |
| column stack | 3 elements | 2,352.0 | 626.0 | 3.76× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,950.0 | 1,050.0 | 3.76× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,635.0 | 1,230.0 | 3.77× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,210.0 | 320.0 | 3.78× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,950.0 | 2,100.0 | 3.79× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,300.0 | 1,400.0 | 3.79× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 1,044.4 | 275.8 | 3.79× faster |
| 2D vector subtraction | existing row, tuple as right operand | 803.2 | 212.1 | 3.79× faster |
| Output reuse: less | 8 × 3, float64 | 720.0 | 190.0 | 3.79× faster |
| integer operator.add | 1,024 elements, int64 | 1,163.0 | 306.6 | 3.79× faster |
| diag | 32 elements | 1,664.5 | 438.5 | 3.80× faster |
| ix  | 1,024 elements | 2,256.8 | 594.0 | 3.80× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,900.0 | 500.0 | 3.80× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,900.0 | 500.0 | 3.80× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,900.0 | 500.0 | 3.80× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,900.0 | 500.0 | 3.80× faster |
| in-place right shift | 1,024 elements | 1,900.0 | 500.0 | 3.80× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 1,043.3 | 274.2 | 3.80× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,850.0 | 1,800.0 | 3.81× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,550.0 | 1,195.0 | 3.81× faster |
| diff | 3 elements | 2,134.5 | 560.5 | 3.81× faster |
| ptp | 1,024 elements | 3,088.5 | 811.0 | 3.81× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,050.0 | 800.0 | 3.81× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,080.7 | 283.4 | 3.81× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,540.0 | 1,190.0 | 3.82× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,070.3 | 280.3 | 3.82× faster |
| amax | 1,024 elements | 1,656.4 | 432.3 | 3.83× faster |
| Array method: any | 3 elements | 1,347.5 | 351.5 | 3.83× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,350.0 | 4,000.0 | 3.84× faster |
| Arguments: take clip | 8 × 3, float64 | 1,190.0 | 310.0 | 3.84× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 1,033.7 | 268.9 | 3.84× faster |
| Output reuse: round | 512 × 3, float64 | 1,730.0 | 450.0 | 3.84× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 1,054.7 | 274.1 | 3.85× faster |
| Output reuse: hypot | 8 × 3, float64 | 770.0 | 200.0 | 3.85× faster |
| Output reuse: right shift | 8 × 3, int64 | 770.0 | 200.0 | 3.85× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,100.0 | 3,400.0 | 3.85× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,054.2 | 273.5 | 3.85× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,100.0 | 2,100.0 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,400.0 | 1,400.0 | 3.86× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,700.0 | 700.0 | 3.86× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,390.0 | 360.0 | 3.86× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 1,026.4 | 265.7 | 3.86× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,300.0 | 3,700.0 | 3.86× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,300.0 | 3,700.0 | 3.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 6,200.0 | 1,600.0 | 3.88× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,590.0 | 410.0 | 3.88× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 13,200.0 | 3,400.0 | 3.88× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 7,000.0 | 1,800.0 | 3.89× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,084.3 | 278.3 | 3.90× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,600.0 | 1,950.0 | 3.90× faster |
| determinant | 32 × 32 | 10,539.0 | 2,703.7 | 3.90× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,800.0 | 2,000.0 | 3.90× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,800.0 | 2,000.0 | 3.90× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 780.0 | 200.0 | 3.90× faster |
| arange | 1,024 elements | 828.7 | 212.3 | 3.90× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 16,050.0 | 4,100.0 | 3.91× faster |
| distance | 1,024 elements | 2,942.1 | 750.8 | 3.92× faster |
| int64 | scalar 1,024 | 315.5 | 80.5 | 3.92× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 5,100.0 | 1,300.0 | 3.92× faster |
| Output reuse: cumsum | 512 × 3, float64 | 7,790.0 | 1,985.0 | 3.92× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,630.0 | 670.0 | 3.93× faster |
| clip | 1,024 elements | 2,865.7 | 729.4 | 3.93× faster |
| ix  | 3 elements | 2,265.8 | 576.3 | 3.93× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 8,650.0 | 2,200.0 | 3.93× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,900.0 | 1,500.0 | 3.93× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,350.0 | 850.0 | 3.94× faster |
| eye | 2 × 2 | 1,451.0 | 368.0 | 3.94× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,800.0 | 710.0 | 3.94× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 7,100.0 | 1,800.0 | 3.94× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 8,300.0 | 2,100.0 | 3.95× faster |
| Array protocol: iter | 3 int64 elements | 625.3 | 158.2 | 3.95× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,101.5 | 278.6 | 3.95× faster |
| positive | 1,024 elements | 852.3 | 214.9 | 3.97× faster |
| isneginf | 1,024 elements | 2,866.0 | 722.5 | 3.97× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,495.0 | 880.0 | 3.97× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,750.0 | 440.0 | 3.98× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 797.6 | 200.0 | 3.99× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,083.1 | 270.8 | 4.00× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,200.0 | 2,550.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,800.0 | 1,700.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,200.0 | 3,300.0 | 4.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,400.0 | 350.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,200.0 | 300.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,200.0 | 300.0 | 4.00× faster |
| in-place left shift | 1,024 elements | 1,600.0 | 400.0 | 4.00× faster |
| unique: return index | 512 elements | 17,265.0 | 4,300.0 | 4.02× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,215.0 | 3,290.0 | 4.02× faster |
| linalg.det | 32 × 32 | 10,800.0 | 2,686.1 | 4.02× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,700.0 | 3,900.0 | 4.03× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,100.0 | 3,500.0 | 4.03× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,900.0 | 3,200.0 | 4.03× faster |
| amin | 1,024 elements | 1,639.3 | 406.5 | 4.03× faster |
| Arguments: searchsorted right | 8 elements | 1,090.0 | 270.0 | 4.04× faster |
| int64 | scalar 3 | 327.5 | 81.0 | 4.04× faster |
| intp | scalar 3 | 323.5 | 80.0 | 4.04× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 4,450.0 | 1,100.0 | 4.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,500.0 | 2,100.0 | 4.05× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,660.0 | 410.0 | 4.05× faster |
| 3D vector subtraction | existing row, tuple as right operand | 842.2 | 208.0 | 4.05× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 840.4 | 207.1 | 4.06× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,900.0 | 1,700.0 | 4.06× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,300.0 | 1,550.0 | 4.06× faster |
| stack | 1,024 elements | 3,376.0 | 830.3 | 4.07× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,720.0 | 1,160.0 | 4.07× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,630.0 | 400.0 | 4.08× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,680.0 | 900.0 | 4.09× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,335.0 | 570.0 | 4.10× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,680.0 | 410.0 | 4.10× faster |
| variable-count repeat | 8 elements, float64, reversed | 2,050.0 | 500.0 | 4.10× faster |
| variable-count repeat | 8 elements, int64, reversed | 2,050.0 | 500.0 | 4.10× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 8,700.0 | 2,120.0 | 4.10× faster |
| trace | 1 × 3 | 1,230.5 | 298.5 | 4.12× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 750.0 | 4.13× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 897.6 | 216.7 | 4.14× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,800.0 | 1,400.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,900.0 | 700.0 | 4.14× faster |
| 2D vector subtraction | existing row, tuple as left operand | 803.7 | 193.9 | 4.14× faster |
| 2D vector addition | existing row, tuple as left operand | 816.7 | 196.7 | 4.15× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,900.0 | 1,900.0 | 4.16× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 790.0 | 190.0 | 4.16× faster |
| Output reuse: left shift | 8 × 3, int64 | 790.0 | 190.0 | 4.16× faster |
| identity | 2 × 2 | 1,687.0 | 405.5 | 4.16× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,500.0 | 1,800.0 | 4.17× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 795.0 | 190.0 | 4.18× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,900.0 | 3,550.0 | 4.20× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 791.2 | 188.3 | 4.20× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,450.0 | 3,200.0 | 4.20× faster |
| ravel multi index | 3 elements | 1,131.0 | 268.5 | 4.21× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,950.0 | 700.0 | 4.21× faster |
| 3D vector subtraction | existing row, tuple as left operand | 836.6 | 198.2 | 4.22× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,600.0 | 1,800.0 | 4.22× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,740.0 | 410.0 | 4.24× faster |
| take | 3 elements | 1,070.0 | 252.0 | 4.25× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,780.0 | 890.0 | 4.25× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 750.0 | 4.27× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,440.0 | 570.0 | 4.28× faster |
| Output reuse: stack | 8 × 3, float64 | 2,870.0 | 670.0 | 4.28× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,500.0 | 350.0 | 4.29× faster |
| intp | scalar 1,024 | 351.5 | 82.0 | 4.29× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 4,375.0 | 1,020.0 | 4.29× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,330.0 | 310.0 | 4.29× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,330.0 | 310.0 | 4.29× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 831.7 | 193.8 | 4.29× faster |
| copysign | 1,024 elements | 2,699.5 | 628.5 | 4.30× faster |
| 3D vector addition | existing row, tuple as left operand | 852.9 | 198.5 | 4.30× faster |
| cross | 1,024 × 3 | 27,647.0 | 6,424.2 | 4.30× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,600.0 | 1,300.0 | 4.31× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,600.0 | 1,300.0 | 4.31× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,600.0 | 1,300.0 | 4.31× faster |
| rollaxis | 1 × 3 | 771.5 | 179.0 | 4.31× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,450.0 | 800.0 | 4.31× faster |
| integer positive | 1,024 elements, int64 | 933.6 | 216.3 | 4.32× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,950.0 | 3,000.0 | 4.32× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,135.0 | 1,420.0 | 4.32× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 801.1 | 185.3 | 4.32× faster |
| identity | 32 × 32 | 2,253.0 | 520.5 | 4.33× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,800.0 | 1,800.0 | 4.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,800.0 | 1,800.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,600.0 | 3,600.0 | 4.33× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 300.0 | 4.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,900.0 | 900.0 | 4.33× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,600.0 | 600.0 | 4.33× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,300.0 | 300.0 | 4.33× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,300.0 | 300.0 | 4.33× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,825.0 | 420.0 | 4.35× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,650.0 | 1,300.0 | 4.35× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 785.2 | 180.4 | 4.35× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,400.0 | 1,700.0 | 4.35× faster |
| Array protocol: contains | 1,024 int64 elements | 2,429.5 | 557.9 | 4.35× faster |
| broadcast arrays | 1,024 elements | 1,431.0 | 328.5 | 4.36× faster |
| rollaxis | 16 × 64 | 775.5 | 177.5 | 4.37× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,200.0 | 2,100.0 | 4.38× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,850.0 | 650.0 | 4.38× faster |
| Arguments: take clip | 512 × 3, float64 | 6,200.0 | 1,410.0 | 4.40× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 828.3 | 187.6 | 4.42× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,900.0 | 3,600.0 | 4.42× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,900.0 | 3,600.0 | 4.42× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,250.0 | 3,450.0 | 4.42× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,750.0 | 1,300.0 | 4.42× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,100.0 | 700.0 | 4.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 3,100.0 | 700.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,550.0 | 800.0 | 4.44× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 6,260.0 | 1,410.0 | 4.44× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 2,000.0 | 450.0 | 4.44× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,800.0 | 2,200.0 | 4.45× faster |
| outer | 1,024 elements | 18,453.0 | 4,131.0 | 4.47× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,350.0 | 5,000.0 | 4.47× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,600.0 | 1,700.0 | 4.47× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,790.0 | 400.0 | 4.48× faster |
| full like | 3 elements | 1,206.0 | 269.0 | 4.48× faster |
| full | 3 elements | 911.0 | 203.0 | 4.49× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,100.0 | 4,700.0 | 4.49× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,800.0 | 400.0 | 4.50× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,800.0 | 400.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,150.0 | 700.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,600.0 | 4,800.0 | 4.50× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,000.0 | 4.50× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,800.0 | 400.0 | 4.50× faster |
| diff | 1,024 elements | 2,995.0 | 664.5 | 4.51× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 21,200.0 | 4,700.0 | 4.51× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,550.0 | 5,200.0 | 4.53× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,700.0 | 1,700.0 | 4.53× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,700.0 | 1,700.0 | 4.53× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,700.0 | 1,700.0 | 4.53× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,700.0 | 1,700.0 | 4.53× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 840.7 | 185.5 | 4.53× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,400.0 | 750.0 | 4.53× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,150.0 | 2,900.0 | 4.53× faster |
| broadcast arrays | 3 elements | 1,510.0 | 333.0 | 4.53× faster |
| rad2deg | 1,024 elements | 2,087.2 | 459.9 | 4.54× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,900.0 | 1,300.0 | 4.54× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,500.0 | 1,650.0 | 4.55× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,100.0 | 900.0 | 4.56× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,350.0 | 2,050.0 | 4.56× faster |
| round | 1,024 elements | 1,589.1 | 348.4 | 4.56× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,650.0 | 800.0 | 4.56× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,000.0 | 4,600.0 | 4.57× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,300.0 | 5,100.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| isposinf | 1,024 elements | 3,626.0 | 791.5 | 4.58× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,800.0 | 1,700.0 | 4.59× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,050.0 | 1,100.0 | 4.59× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 10,100.0 | 2,200.0 | 4.59× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 22,500.0 | 4,900.0 | 4.59× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,850.0 | 620.0 | 4.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,300.0 | 500.0 | 4.60× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 7,705.0 | 1,675.0 | 4.60× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 6,000.0 | 1,300.0 | 4.62× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,000.0 | 1,300.0 | 4.62× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,295.0 | 1,580.0 | 4.62× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 21,250.0 | 4,600.0 | 4.62× faster |
| integer divide | 3 elements, int64 | 959.6 | 207.5 | 4.62× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 22,000.0 | 4,750.0 | 4.63× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,100.0 | 1,100.0 | 4.64× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 7,900.0 | 1,700.0 | 4.65× faster |
| integer true divide | 3 elements, int64 | 970.6 | 208.7 | 4.65× faster |
| expand dims | 1,024 elements | 1,509.5 | 324.5 | 4.65× faster |
| searchsorted | 1,024 elements | 15,297.0 | 3,286.0 | 4.66× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,235.0 | 1,980.0 | 4.66× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 300.0 | 4.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| vecdot | 3 elements | 843.5 | 180.5 | 4.67× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,900.0 | 4,900.0 | 4.67× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,150.0 | 1,100.0 | 4.68× faster |
| expand dims | 3 elements | 1,522.0 | 325.0 | 4.68× faster |
| degrees | 1,024 elements | 2,197.5 | 468.9 | 4.69× faster |
| around | 1,024 elements | 1,658.0 | 353.5 | 4.69× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,700.0 | 1,000.0 | 4.70× faster |
| meshgrid | two 32-element vectors | 13,806.0 | 2,935.0 | 4.70× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,550.0 | 1,600.0 | 4.72× faster |
| broadcast to | 1,024 elements | 2,282.5 | 483.5 | 4.72× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,565.0 | 6,045.0 | 4.73× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 550.0 | 4.73× faster |
| interp.unordered | 3 elements | 984.0 | 208.0 | 4.73× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,635.0 | 2,035.0 | 4.73× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,600.0 | 1,600.0 | 4.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,850.0 | 600.0 | 4.75× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,650.0 | 1,400.0 | 4.75× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 15,200.0 | 3,200.0 | 4.75× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,900.0 | 400.0 | 4.75× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,900.0 | 400.0 | 4.75× faster |
| Arguments: var correction | 512 × 3, float64 | 28,060.0 | 5,905.0 | 4.75× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,800.0 | 5,000.0 | 4.76× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 21,000.0 | 4,400.0 | 4.77× faster |
| all | 1,024 elements | 3,432.6 | 719.0 | 4.77× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,530.0 | 320.0 | 4.78× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,300.0 | 690.0 | 4.78× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,700.0 | 1,400.0 | 4.79× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 6,700.0 | 1,400.0 | 4.79× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,350.0 | 700.0 | 4.79× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,145.0 | 5,880.0 | 4.79× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,900.0 | 1,650.0 | 4.79× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,100.0 | 1,900.0 | 4.79× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,800.0 | 1,000.0 | 4.80× faster |
| interp | 3 elements | 1,032.0 | 215.0 | 4.80× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,700.0 | 1,600.0 | 4.81× faster |
| Output reuse: divmod | 512 × 3, float64 | 21,280.0 | 4,420.0 | 4.81× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,975.0 | 410.0 | 4.82× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,120.0 | 440.0 | 4.82× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 22,200.0 | 4,600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 14,500.0 | 3,000.0 | 4.83× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,300.0 | 1,300.0 | 4.85× faster |
| flatnonzero | 1,024 elements | 4,936.0 | 1,016.5 | 4.86× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,700.0 | 2,200.0 | 4.86× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,190.0 | 450.0 | 4.87× faster |
| matmul | 3 elements | 930.4 | 191.1 | 4.87× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 3,900.0 | 800.0 | 4.88× faster |
| prod | 1,024 elements | 2,593.0 | 531.5 | 4.88× faster |
| Arguments: prod dtype | 512 × 3, float64 | 8,245.0 | 1,690.0 | 4.88× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 8,300.0 | 1,700.0 | 4.88× faster |
| Output reuse: mean | 512 × 3, float64 | 11,115.0 | 2,275.0 | 4.89× faster |
| nonzero | 1,024 elements | 4,457.0 | 911.0 | 4.89× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,400.0 | 1,300.0 | 4.92× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 650.0 | 4.92× faster |
| broadcast shapes | 1,024 elements | 1,361.5 | 276.5 | 4.92× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,900.0 | 1,400.0 | 4.93× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,450.0 | 700.0 | 4.93× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,210.0 | 650.0 | 4.94× faster |
| Output reuse: var | 512 × 3, float64 | 30,055.0 | 6,075.0 | 4.95× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,950.0 | 1,000.0 | 4.95× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,100.0 | 5,870.0 | 4.96× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,540.0 | 310.0 | 4.97× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,850.0 | 4,800.0 | 4.97× faster |
| full like | 1,024 elements | 1,540.0 | 309.5 | 4.98× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,450.0 | 4,700.0 | 4.99× faster |
| broadcast shapes | 3 elements | 1,365.5 | 273.5 | 4.99× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,500.0 | 900.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,500.0 | 900.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,500.0 | 700.0 | 5.00× faster |
| in-place mod | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise and | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise xor | 1,024 elements | 1,500.0 | 300.0 | 5.00× faster |
| in-place left shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place right shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,255.0 | 5,830.0 | 5.02× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,600.0 | 4,700.0 | 5.02× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 22,100.0 | 4,400.0 | 5.02× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,600.0 | 4,300.0 | 5.02× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 8,050.0 | 1,600.0 | 5.03× faster |
| stack | 3 elements | 2,594.9 | 515.6 | 5.03× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 22,200.0 | 4,400.0 | 5.05× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,700.0 | 4,300.0 | 5.05× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,060.0 | 210.0 | 5.05× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,800.0 | 950.0 | 5.05× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 8,100.0 | 1,600.0 | 5.06× faster |
| Output reuse: radians | 512 × 3, float64 | 2,560.0 | 505.0 | 5.07× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,550.0 | 700.0 | 5.07× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,100.0 | 1,200.0 | 5.08× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 15,800.0 | 3,100.0 | 5.10× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,100.0 | 1,000.0 | 5.10× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,400.0 | 1,450.0 | 5.10× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,915.0 | 2,130.0 | 5.12× faster |
| Arguments: std correction | 512 × 3, float64 | 29,195.0 | 5,690.0 | 5.13× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,700.0 | 1,500.0 | 5.13× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 22,100.0 | 4,300.0 | 5.14× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,900.0 | 4,450.0 | 5.15× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| full | 1,024 elements | 1,262.0 | 244.0 | 5.17× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,250.0 | 1,400.0 | 5.18× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,700.0 | 1,100.0 | 5.18× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 24,100.0 | 4,650.0 | 5.18× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,415.0 | 1,430.0 | 5.19× faster |
| operator.right shift | 1,024 elements | 1,876.2 | 361.6 | 5.19× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 16,100.0 | 3,100.0 | 5.19× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,600.0 | 500.0 | 5.20× faster |
| where | 3 elements | 936.8 | 179.3 | 5.22× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,150.0 | 600.0 | 5.25× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 6,300.0 | 1,200.0 | 5.25× faster |
| Output reuse: std | 512 × 3, float64 | 31,165.0 | 5,925.0 | 5.26× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,630.0 | 690.0 | 5.26× faster |
| right shift | 1,024 elements | 2,027.2 | 385.1 | 5.26× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| integer operator.true divide | 3 elements, int64 | 1,058.3 | 199.4 | 5.31× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| in-place bitwise and | 1,024 elements | 1,600.0 | 300.0 | 5.33× faster |
| in-place bitwise or | 1,024 elements | 1,600.0 | 300.0 | 5.33× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,550.0 | 3,100.0 | 5.34× faster |
| fabs | 1,024 elements | 2,886.5 | 540.0 | 5.35× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 8,300.0 | 1,550.0 | 5.35× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 16,600.0 | 3,100.0 | 5.35× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 16,100.0 | 3,000.0 | 5.37× faster |
| integer operator.positive | 1,024 elements, int64 | 966.0 | 179.3 | 5.39× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,800.0 | 2,000.0 | 5.40× faster |
| broadcast to | 3 elements | 2,504.0 | 462.5 | 5.41× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,250.0 | 600.0 | 5.42× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,250.0 | 600.0 | 5.42× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,470.0 | 455.0 | 5.43× faster |
| argsort | 3 elements, non-monotonic | 1,217.0 | 223.5 | 5.45× faster |
| integer operator.matmul | 3 elements, int64 | 929.4 | 170.2 | 5.46× faster |
| Arguments: unique equal nan | 512 elements | 14,035.0 | 2,570.0 | 5.46× faster |
| searchsorted | 3 elements | 1,061.5 | 194.0 | 5.47× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,950.0 | 2,000.0 | 5.48× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,600.0 | 1,200.0 | 5.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise or | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 66,655.0 | 12,115.0 | 5.50× faster |
| hypot | 1,024 elements | 5,466.3 | 992.6 | 5.51× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 13,250.0 | 2,400.0 | 5.52× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,750.0 | 2,300.0 | 5.54× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,100.0 | 2,000.0 | 5.55× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,385.0 | 790.0 | 5.55× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,700.0 | 3,000.0 | 5.57× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,580.0 | 820.0 | 5.59× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| argmax | 3 elements | 1,002.5 | 179.0 | 5.60× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,260.0 | 760.0 | 5.61× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 75,485.0 | 13,450.0 | 5.61× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,200.0 | 1,100.0 | 5.64× faster |
| hstack | 1,024 elements | 2,513.9 | 445.0 | 5.65× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,995.0 | 530.0 | 5.65× faster |
| repeat | 3 elements | 1,096.0 | 193.5 | 5.66× faster |
| argmin | 3 elements | 1,039.5 | 183.5 | 5.66× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,800.0 | 1,200.0 | 5.67× faster |
| sum | 1,024 elements | 1,712.8 | 302.1 | 5.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,700.0 | 1,000.0 | 5.70× faster |
| Array method: sum | 3 elements | 657.2 | 114.9 | 5.72× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 77,255.0 | 13,470.0 | 5.74× faster |
| Array protocol: repr | 1,024 int64 elements | 35,559.0 | 6,195.8 | 5.74× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 20,200.0 | 3,500.0 | 5.77× faster |
| Array method: mean | 1,024 elements | 2,836.5 | 490.0 | 5.79× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,900.0 | 2,050.0 | 5.80× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,895.0 | 670.0 | 5.81× faster |
| Output reuse: copysign | 512 × 3, float64 | 3,730.0 | 640.0 | 5.83× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,500.0 | 600.0 | 5.83× faster |
| left shift | 1,024 elements | 1,649.4 | 282.1 | 5.85× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 8,500.0 | 1,450.0 | 5.86× faster |
| 2D vector cross product | pre-existing rows | 499.1 | 84.8 | 5.89× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,650.0 | 450.0 | 5.89× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 17,930.0 | 3,040.0 | 5.90× faster |
| random.randint | 1,024 elements | 12,224.5 | 2,072.0 | 5.90× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,500.0 | 1,100.0 | 5.91× faster |
| Output reuse: round | 8 × 3, float64 | 1,065.0 | 180.0 | 5.92× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 70,900.0 | 11,975.0 | 5.92× faster |
| Output reuse: stack | 512 × 3, float64 | 8,945.0 | 1,510.0 | 5.92× faster |
| zeros like: dtype=bool | 8 elements | 1,250.0 | 210.0 | 5.95× faster |
| interp | 1,024 elements | 7,857.5 | 1,315.5 | 5.97× faster |
| repeat | 1,024 elements | 6,892.0 | 1,149.5 | 6.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 2,100.0 | 350.0 | 6.00× faster |
| meshgrid | two 3-element vectors | 12,357.5 | 2,043.5 | 6.05× faster |
| around | 3 elements | 1,124.5 | 185.5 | 6.06× faster |
| Output reuse: nansum | 512 × 3, float64 | 13,615.0 | 2,240.0 | 6.08× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 17,700.0 | 2,900.0 | 6.10× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,470.0 | 730.0 | 6.12× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,470.0 | 240.0 | 6.13× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,050.0 | 1,800.0 | 6.14× faster |
| zeros like: dtype=int | 8 elements | 1,270.0 | 205.0 | 6.20× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,200.0 | 1,000.0 | 6.20× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 900.0 | 6.22× faster |
| deg2rad | 1,024 elements | 2,084.0 | 334.8 | 6.22× faster |
| Array method: all | 3 elements | 1,286.3 | 206.0 | 6.24× faster |
| split | 1,024 elements | 7,832.5 | 1,253.5 | 6.25× faster |
| zeros like: dtype=float | 8 elements | 1,250.0 | 200.0 | 6.25× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 21,300.0 | 3,400.0 | 6.26× faster |
| zeros like: dtype=bool | 512 elements | 1,320.0 | 210.0 | 6.29× faster |
| array | 1,024 elements | 36,833.5 | 5,848.0 | 6.30× faster |
| ravel multi index | 1,024 elements | 6,085.5 | 966.0 | 6.30× faster |
| radians | 1,024 elements | 2,076.6 | 328.7 | 6.32× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,900.0 | 300.0 | 6.33× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,800.0 | 1,700.0 | 6.35× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 17,800.0 | 2,800.0 | 6.36× faster |
| Output reuse: nanmax | 512 × 3, float64 | 21,680.0 | 3,395.0 | 6.39× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,550.0 | 1,800.0 | 6.42× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,800.0 | 900.0 | 6.44× faster |
| Output reuse: nanmin | 512 × 3, float64 | 21,810.0 | 3,380.0 | 6.45× faster |
| operator.left shift | 1,024 elements | 1,654.5 | 256.0 | 6.46× faster |
| split | 3 elements | 6,889.5 | 1,066.0 | 6.46× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,040.0 | 470.0 | 6.47× faster |
| array split | 1,024 elements | 7,160.5 | 1,102.5 | 6.49× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,600.0 | 400.0 | 6.50× faster |
| std | 1,024 elements | 12,233.0 | 1,878.0 | 6.51× faster |
| Output reuse: amax | 8 × 3, float64 | 2,150.0 | 330.0 | 6.52× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,040.0 | 465.0 | 6.54× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,600.0 | 700.0 | 6.57× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,200.0 | 1,700.0 | 6.59× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,310.0 | 500.0 | 6.62× faster |
| Output reuse: vecdot | 512 × 3, float64 | 5,975.0 | 900.0 | 6.64× faster |
| zeros like: dtype=float | 512 elements | 1,465.0 | 220.0 | 6.66× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 10,000.0 | 1,500.0 | 6.67× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,000.0 | 900.0 | 6.67× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 19,400.0 | 2,900.0 | 6.69× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 18,100.0 | 2,700.0 | 6.70× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 7,040.0 | 1,050.0 | 6.70× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 28,745.0 | 4,285.0 | 6.71× faster |
| Arguments: array split axis | 8 × 3, float64 | 6,185.0 | 920.0 | 6.72× faster |
| array split | 3 elements | 6,318.5 | 938.0 | 6.74× faster |
| Output reuse: amin | 8 × 3, float64 | 2,230.0 | 330.0 | 6.76× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 6,100.0 | 900.0 | 6.78× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 19,000.0 | 2,800.0 | 6.79× faster |
| Array method: any | 1,024 elements | 2,385.5 | 351.5 | 6.79× faster |
| Output reuse: prod | 512 × 3, float64 | 6,995.0 | 1,030.0 | 6.79× faster |
| Output reuse: prod | 8 × 3, float64 | 1,835.0 | 270.0 | 6.80× faster |
| Arguments: array split axis | 512 × 3, float64 | 6,430.0 | 940.0 | 6.84× faster |
| Array method: mean | 3 elements | 2,388.0 | 348.0 | 6.86× faster |
| zeros like: dtype=int | 512 elements | 1,520.0 | 220.0 | 6.91× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,085.0 | 880.0 | 6.91× faster |
| nansum | 1,024 elements, finite/NaN | 10,729.5 | 1,550.0 | 6.92× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,700.0 | 4,000.0 | 6.92× faster |
| operator.matmul | 3 elements | 931.5 | 134.0 | 6.95× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 25,100.0 | 3,600.0 | 6.97× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,600.0 | 800.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,350.0 | 900.0 | 7.06× faster |
| Output reuse: hypot | 512 × 3, float64 | 8,690.0 | 1,230.0 | 7.07× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,960.0 | 560.0 | 7.07× faster |
| Output reuse: sum | 8 × 3, float64 | 1,980.0 | 280.0 | 7.07× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 24,100.0 | 3,400.0 | 7.09× faster |
| Arguments: unique options | 512 elements | 32,650.0 | 4,580.0 | 7.13× faster |
| argwhere | 1,024 elements | 7,669.2 | 1,072.3 | 7.15× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,300.0 | 600.0 | 7.17× faster |
| Output reuse: argmin | 512 × 3, float64 | 6,280.0 | 870.0 | 7.22× faster |
| ones | 1,024 elements | 1,340.7 | 185.7 | 7.22× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 18,800.0 | 2,600.0 | 7.23× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 308,045.0 | 42,510.0 | 7.25× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| sin | 1,024 elements | 4,293.7 | 587.7 | 7.31× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,400.0 | 600.0 | 7.33× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,145.0 | 700.0 | 7.35× faster |
| round | 3 elements | 1,107.5 | 150.4 | 7.36× faster |
| cos | 1,024 elements | 4,328.0 | 586.9 | 7.37× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 26,600.0 | 3,600.0 | 7.39× faster |
| unique with inverse indices | 512 elements, int64, reversed | 30,300.0 | 4,100.0 | 7.39× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,520.0 | 340.0 | 7.41× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,605.0 | 620.0 | 7.43× faster |
| prod | 3 elements | 1,398.0 | 187.0 | 7.48× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,100.0 | 2,000.0 | 7.55× faster |
| unique: return index, return counts, return inverse | 512 elements | 35,490.0 | 4,685.0 | 7.58× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 24,610.5 | 3,234.0 | 7.61× faster |
| zeros like | 1,024 elements | 1,370.9 | 179.3 | 7.65× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,650.0 | 1,000.0 | 7.65× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 26,800.0 | 3,500.0 | 7.66× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,690.0 | 870.0 | 7.69× faster |
| ones like | 3 elements | 1,443.0 | 187.0 | 7.72× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,860.0 | 240.0 | 7.75× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,095.0 | 270.0 | 7.76× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,655.0 | 2,637.5 | 7.83× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,455.0 | 440.0 | 7.85× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,190.0 | 405.0 | 7.88× faster |
| cumsum | 3 elements | 1,709.0 | 214.5 | 7.97× faster |
| ones like | 1,024 elements | 1,905.0 | 238.5 | 7.99× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 14,800.0 | 1,850.0 | 8.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 4,000.0 | 500.0 | 8.00× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,205.0 | 650.0 | 8.01× faster |
| isneginf | 3 elements | 1,573.0 | 195.5 | 8.05× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,320.0 | 410.0 | 8.10× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,250.0 | 400.0 | 8.12× faster |
| Output reuse: floor divide | 512 × 3, float64 | 23,860.0 | 2,930.0 | 8.14× faster |
| Arguments: interp period | 8 elements | 11,005.0 | 1,350.0 | 8.15× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,040.0 | 250.0 | 8.16× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,230.0 | 640.0 | 8.17× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,880.0 | 230.0 | 8.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| ones | 3 elements | 1,005.8 | 121.6 | 8.27× faster |
| inner | 3 elements | 992.0 | 119.5 | 8.30× faster |
| amin | 3 elements | 1,345.5 | 159.5 | 8.44× faster |
| Output reuse: take | 8 × 3, float64 | 1,860.0 | 220.0 | 8.45× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,400.0 | 400.0 | 8.50× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,400.0 | 400.0 | 8.50× faster |
| indices | 2 × 2 | 2,858.0 | 334.0 | 8.56× faster |
| Output reuse: all | 8 × 3, float64 | 2,140.0 | 250.0 | 8.56× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,380.0 | 160.0 | 8.62× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 5,115.0 | 590.0 | 8.67× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,735.0 | 200.0 | 8.68× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,840.0 | 210.0 | 8.76× faster |
| random.uniform | 3 elements | 2,052.5 | 234.0 | 8.77× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 2,395.0 | 270.0 | 8.87× faster |
| hstack | 3 elements | 1,778.6 | 199.4 | 8.92× faster |
| mean | 1,024 elements | 3,563.5 | 399.5 | 8.92× faster |
| clip | 3 elements | 2,223.2 | 248.8 | 8.94× faster |
| zeros like | 3 elements | 1,125.4 | 124.7 | 9.02× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 4,100.0 | 450.0 | 9.11× faster |
| Output reuse: take | 512 × 3, float64 | 6,025.0 | 660.0 | 9.13× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,780.0 | 630.0 | 9.17× faster |
| linspace | 1,024 elements | 6,768.8 | 737.3 | 9.18× faster |
| interp.periodic | 3 elements | 11,031.5 | 1,197.5 | 9.21× faster |
| unique: return index | 8 elements | 6,010.0 | 650.0 | 9.25× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 31,070.0 | 3,360.0 | 9.25× faster |
| outer | 3 elements | 2,499.0 | 268.0 | 9.32× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,680.0 | 180.0 | 9.33× faster |
| Output reuse: any | 8 × 3, float64 | 2,240.0 | 240.0 | 9.33× faster |
| dot | 3 elements | 781.0 | 82.6 | 9.46× faster |
| amax | 3 elements | 1,349.0 | 142.5 | 9.47× faster |
| ptp | 3 elements | 2,485.0 | 259.0 | 9.59× faster |
| diagflat | 32 elements | 4,907.5 | 509.0 | 9.64× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 300.0 | 9.67× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,810.0 | 600.0 | 9.68× faster |
| 2D vector dot product | pre-existing rows | 788.3 | 81.3 | 9.70× faster |
| linspace: dtype=int64 | 8 samples | 7,030.0 | 720.0 | 9.76× faster |
| 3D vector dot product | pre-existing rows | 810.7 | 82.4 | 9.84× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 27,900.0 | 2,800.0 | 9.96× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,890.0 | 590.0 | 9.98× faster |
| cumprod | 3 elements | 1,429.3 | 141.9 | 10.07× faster |
| tan | 1,024 elements | 6,443.1 | 631.9 | 10.20× faster |
| tile | 1,024 elements | 3,483.5 | 341.5 | 10.20× faster |
| diagflat | 3 elements | 4,437.0 | 433.5 | 10.24× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 27,900.0 | 2,700.0 | 10.33× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,290.0 | 220.0 | 10.41× faster |
| arccos | 1,024 elements | 6,708.7 | 641.1 | 10.46× faster |
| Output reuse: logical and | 512 × 3, float64 | 5,035.0 | 480.0 | 10.49× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,790.0 | 170.0 | 10.53× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 51,600.0 | 4,900.0 | 10.53× faster |
| sum | 3 elements | 1,392.9 | 131.7 | 10.58× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,225.0 | 210.0 | 10.60× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 21,220.0 | 2,000.0 | 10.61× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,735.0 | 540.0 | 10.62× faster |
| isposinf | 3 elements | 2,108.5 | 195.0 | 10.81× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 57,240.0 | 5,270.0 | 10.86× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 57,125.0 | 5,250.0 | 10.88× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 21,865.0 | 1,995.0 | 10.96× faster |
| any | 3 elements | 4,928.5 | 449.5 | 10.96× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 22,050.0 | 2,010.0 | 10.97× faster |
| linspace: dtype=float64 | 8 samples | 6,365.0 | 580.0 | 10.97× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,330.0 | 300.0 | 11.10× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,725.0 | 5,540.0 | 11.14× faster |
| Output reuse: all | 512 × 3, float64 | 11,145.0 | 1,000.0 | 11.14× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,940.0 | 620.0 | 11.19× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,780.0 | 5,420.0 | 11.21× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,860.0 | 5,325.0 | 11.24× faster |
| unique: axis=0, return counts | 512 × 2 | 234,085.0 | 20,800.0 | 11.25× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 60,610.0 | 5,380.0 | 11.27× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 28,250.0 | 2,500.0 | 11.30× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 55,800.0 | 4,900.0 | 11.39× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,305.0 | 5,330.0 | 11.50× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 61,235.0 | 5,295.0 | 11.56× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,370.0 | 290.0 | 11.62× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,500.0 | 300.0 | 11.67× faster |
| unique with inverse indices | 512 elements, float64, reversed | 30,700.0 | 2,600.0 | 11.81× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,300.0 | 1,200.0 | 11.92× faster |
| nansum | 3 elements, finite/NaN | 4,593.0 | 382.5 | 12.01× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,630.0 | 385.0 | 12.03× faster |
| linspace: dtype=bool | 8 samples | 6,750.0 | 560.0 | 12.05× faster |
| 3D vector squared length | pre-existing rows | 847.3 | 70.2 | 12.07× faster |
| unique: axis=0, return index | 512 × 2 | 254,180.0 | 20,820.0 | 12.21× faster |
| squared length | 3 elements | 860.0 | 70.2 | 12.25× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 12,300.0 | 1,000.0 | 12.30× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 3,940.0 | 320.0 | 12.31× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,300.0 | 1,400.0 | 12.36× faster |
| 2D vector squared length | pre-existing rows | 886.3 | 71.2 | 12.45× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,300.0 | 500.0 | 12.60× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,750.0 | 1,400.0 | 12.68× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 25,500.0 | 2,000.0 | 12.75× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 275,910.0 | 21,635.0 | 12.75× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,100.0 | 1,100.0 | 12.82× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,500.0 | 1,200.0 | 12.92× faster |
| mean | 3 elements | 2,971.0 | 228.5 | 13.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,350.0 | 1,100.0 | 13.05× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,700.0 | 1,200.0 | 13.08× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,400.0 | 1,100.0 | 13.09× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 26,400.0 | 2,000.0 | 13.20× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,700.0 | 1,100.0 | 13.36× faster |
| linspace: retstep=True | 8 samples | 5,620.0 | 420.0 | 13.38× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 12,900.0 | 950.0 | 13.58× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,665.0 | 560.0 | 13.69× faster |
| linspace: endpoint=False | 8 samples | 5,260.0 | 380.0 | 13.84× faster |
| unravel index | 1,024 elements | 14,974.5 | 1,080.0 | 13.87× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 18,555.0 | 1,330.0 | 13.95× faster |
| random.seed | seed value | 1,370.0 | 97.5 | 14.05× faster |
| tile | 3 elements | 2,975.0 | 210.0 | 14.17× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,600.0 | 1,100.0 | 14.18× faster |
| all | 3 elements | 2,120.4 | 149.2 | 14.21× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 17,300.0 | 1,200.0 | 14.42× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,610.0 | 250.0 | 14.44× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 17,850.0 | 1,200.0 | 14.88× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,000.0 | 4,090.0 | 14.91× faster |
| mean method: out | 512 × 4 × 3, float64 | 60,985.0 | 4,000.0 | 15.25× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 300.0 | 15.33× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,150.0 | 400.0 | 15.37× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 61,130.0 | 3,970.0 | 15.40× faster |
| linspace: array endpoints, axis=1 | 512 samples | 28,040.0 | 1,820.0 | 15.41× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,090.0 | 200.0 | 15.45× faster |
| mean function: out | 512 × 4 × 3, float64 | 62,185.0 | 4,000.0 | 15.55× faster |
| Output reuse: mean | 8 × 3, float64 | 4,540.0 | 290.0 | 15.66× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,700.0 | 300.0 | 15.67× faster |
| linalg.det | 3 × 3 | 2,858.3 | 180.1 | 15.87× faster |
| distance | 3 elements | 2,246.3 | 139.3 | 16.13× faster |
| determinant | 3 × 3 | 2,878.0 | 178.3 | 16.14× faster |
| 3D vector distance | pre-existing rows | 2,240.0 | 138.7 | 16.15× faster |
| linalg.norm | 3 elements | 1,486.4 | 91.8 | 16.19× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,900.0 | 300.0 | 16.33× faster |
| argwhere | 3 elements | 2,586.4 | 156.6 | 16.52× faster |
| sum function: out | 512 × 4 × 3, float64 | 57,600.0 | 3,470.0 | 16.60× faster |
| squared distance | 3 elements | 1,470.7 | 87.9 | 16.73× faster |
| 3D vector length (norm) | pre-existing rows | 1,564.9 | 92.7 | 16.88× faster |
| 2D vector distance | pre-existing rows | 2,304.5 | 136.0 | 16.94× faster |
| roll | 1,024 elements | 9,924.0 | 581.5 | 17.07× faster |
| 2D vector length (norm) | pre-existing rows | 1,559.5 | 91.3 | 17.08× faster |
| unique | 1,024 elements | 13,576.0 | 789.9 | 17.19× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,700.0 | 850.0 | 17.29× faster |
| Output reuse: var | 8 × 3, float64 | 10,915.0 | 630.0 | 17.33× faster |
| in-place mod | 1,024 elements | 8,700.0 | 500.0 | 17.40× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,840.0 | 220.0 | 17.45× faster |
| 3D vector squared distance | pre-existing rows | 1,564.7 | 88.3 | 17.72× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,400.0 | 800.0 | 18.00× faster |
| random.randint | 3 elements | 5,105.0 | 282.0 | 18.10× faster |
| 2D vector squared distance | pre-existing rows | 1,541.0 | 85.1 | 18.11× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,500.0 | 800.0 | 18.12× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,550.0 | 800.0 | 18.19× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,700.0 | 800.0 | 18.38× faster |
| Output reuse: std | 8 × 3, float64 | 11,230.0 | 605.0 | 18.56× faster |
| nanmin | 3 elements, finite/NaN | 2,926.5 | 156.0 | 18.76× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,200.0 | 800.0 | 19.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,400.0 | 800.0 | 19.25× faster |
| nanmax | 3 elements, finite/NaN | 2,918.0 | 150.5 | 19.39× faster |
| roll | 3 elements | 8,698.5 | 446.5 | 19.48× faster |
| normalize | 3 elements | 2,505.8 | 128.6 | 19.49× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,700.0 | 800.0 | 19.62× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,495.0 | 280.0 | 19.62× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 75,350.0 | 3,750.0 | 20.09× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 14,800.0 | 730.0 | 20.27× faster |
| unique: return counts | 8 elements | 11,170.0 | 550.0 | 20.31× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 14,300.0 | 700.0 | 20.43× faster |
| 3D vector normalization | pre-existing rows | 2,674.4 | 130.5 | 20.49× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 76,240.0 | 3,660.0 | 20.83× faster |
| Output reuse: any | 512 × 3, float64 | 10,705.0 | 510.0 | 20.99× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,700.0 | 600.0 | 21.17× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 58,005.0 | 2,730.0 | 21.25× faster |
| linspace | 3 elements | 5,467.0 | 256.3 | 21.33× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,850.0 | 600.0 | 21.42× faster |
| 2D vector normalization | pre-existing rows | 2,711.9 | 126.5 | 21.44× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 13,000.0 | 600.0 | 21.67× faster |
| sum method: out | 512 × 4 × 3, float64 | 56,405.0 | 2,590.0 | 21.78× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 56,265.0 | 2,550.0 | 22.06× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,900.0 | 220.0 | 22.27× faster |
| unique with inverse indices | 8 elements, int64, reversed | 14,500.0 | 650.0 | 22.31× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,845.0 | 485.0 | 22.36× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 83,270.0 | 3,720.0 | 22.38× faster |
| Arguments: unique equal nan | 8 elements | 10,150.0 | 450.0 | 22.56× faster |
| unique: return index, return counts, return inverse | 8 elements | 20,215.0 | 890.0 | 22.71× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 83,100.0 | 3,640.0 | 22.83× faster |
| unique with inverse indices | 8 elements, float64, reversed | 16,150.0 | 700.0 | 23.07× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 16,250.0 | 700.0 | 23.21× faster |
| linspace: array endpoints, axis=1 | 8 samples | 17,905.0 | 750.0 | 23.87× faster |
| Arguments: var correction | 8 × 3, float64 | 10,830.0 | 450.0 | 24.07× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,270.0 | 450.0 | 25.04× faster |
| Arguments: unique options | 8 elements | 18,815.0 | 750.0 | 25.09× faster |
| Array protocol: contains | 3 int64 elements | 1,843.5 | 69.9 | 26.37× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,820.0 | 410.0 | 26.39× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 13,200.0 | 500.0 | 26.40× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,165.0 | 405.0 | 27.57× faster |
| Arguments: std correction | 8 × 3, float64 | 11,370.0 | 410.0 | 27.73× faster |
| unique | 3 elements | 7,800.0 | 271.1 | 28.77× faster |
| any | 1,024 elements | 7,333.0 | 243.0 | 30.18× faster |
| std | 3 elements | 10,210.0 | 294.5 | 34.67× faster |
| isclose | 3 elements | 14,813.0 | 409.0 | 36.22× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 43,300.0 | 930.0 | 46.56× faster |
| unique: axis=0, return index | 8 × 2 | 35,580.0 | 650.0 | 54.74× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 54,190.0 | 915.0 | 59.22× faster |
| unique: axis=0, return counts | 8 × 2 | 42,565.0 | 660.0 | 64.49× faster |
| allclose | 3 elements | 16,877.5 | 254.0 | 66.45× faster |
| cross | 3 elements | 18,560.0 | 141.3 | 131.35× faster |
| 3D vector cross product | pre-existing rows | 18,944.0 | 140.1 | 135.22× faster |
| Array protocol: repr | 3 int64 elements | 23,405.0 | 109.4 | 213.94× faster |
| coplanar | 4 points | 23,271.5 | 70.0 | 332.45× faster |
| coplanar | 1,024 points | 1,485,163.5 | 2,010.0 | 738.89× faster |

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
