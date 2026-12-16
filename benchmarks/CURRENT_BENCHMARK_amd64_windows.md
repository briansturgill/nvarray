# nvarray full benchmark (amd64, windows)

**2026-12-16 13:53 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1991/1997**
Median nvarray vs NumPy: **3.50× faster** · Average nvarray vs NumPy: **5.54× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| ascontiguousarray **NumPy wins** | 3 elements | 91.5 | 95.0 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 92.0 | 95.0 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 92.5 | 95.0 | 1.03× slower |
| Output reuse: tan **NumPy wins** | 512 × 3, float64 | 6,415.0 | 6,580.0 | 1.03× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 51.9 | 53.2 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 92.5 | 94.5 | 1.02× slower |
| Array protocol: len | 1,024 int64 elements | 51.7 | 51.6 | 1.00× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 19,830.0 | 19,470.0 | 1.02× faster |
| Output reuse: power | 512 × 3, float64 | 26,935.0 | 25,855.0 | 1.04× faster |
| Array method: tobytes | 3 elements | 99.9 | 95.4 | 1.05× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,475.0 | 9,030.0 | 1.05× faster |
| Array method: tobytes | 1,024 elements | 245.1 | 232.9 | 1.05× faster |
| Output reuse: log2 | 512 × 3, float64 | 13,280.0 | 12,455.0 | 1.07× faster |
| Output reuse: sinh | 512 × 3, float64 | 12,470.0 | 11,610.0 | 1.07× faster |
| Output reuse: log10 | 512 × 3, float64 | 8,250.0 | 7,670.0 | 1.08× faster |
| Output reuse: exp | 512 × 3, float64 | 7,600.0 | 7,040.0 | 1.08× faster |
| arcsinh | 1,024 elements | 17,235.5 | 15,717.5 | 1.10× faster |
| Array protocol: reversed | 3 int64 elements | 329.3 | 299.3 | 1.10× faster |
| Array method: tolist | 3 elements | 133.2 | 120.9 | 1.10× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 27,860.0 | 25,260.0 | 1.10× faster |
| log2 | 1,024 elements | 8,473.0 | 7,679.0 | 1.10× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,240.0 | 8,350.0 | 1.11× faster |
| log1p | 1,024 elements | 7,119.0 | 6,403.5 | 1.11× faster |
| sin out | 512 elements | 2,820.0 | 2,530.0 | 1.11× faster |
| expm1 | 1,024 elements | 5,971.0 | 5,350.5 | 1.12× faster |
| exp | 1,024 elements | 5,007.5 | 4,478.5 | 1.12× faster |
| Output reuse: expm1 | 512 × 3, float64 | 9,540.0 | 8,530.0 | 1.12× faster |
| log10 | 1,024 elements | 5,466.5 | 4,869.0 | 1.12× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 76,299.5 | 67,934.0 | 1.12× faster |
| sinh | 1,024 elements | 8,024.5 | 7,119.0 | 1.13× faster |
| Output reuse: arctan | 512 × 3, float64 | 7,950.0 | 7,045.0 | 1.13× faster |
| log | 1,024 elements | 5,202.0 | 4,588.5 | 1.13× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 90,650.5 | 79,902.0 | 1.13× faster |
| Output reuse: floor | 512 × 3, float64 | 810.0 | 710.0 | 1.14× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| Arguments: array copy | 8 × 3, float64 | 155.0 | 135.0 | 1.15× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| arcsin | 1,024 elements | 6,355.0 | 5,467.5 | 1.16× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,100.0 | 1,800.0 | 1.17× faster |
| Array method: tolist | 1,024 elements | 17,164.0 | 14,661.5 | 1.17× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 68,935.0 | 58,774.0 | 1.17× faster |
| arctan | 1,024 elements | 5,382.0 | 4,570.0 | 1.18× faster |
| Output reuse: log | 512 × 3, float64 | 8,700.0 | 7,340.0 | 1.19× faster |
| Output reuse: cos | 512 × 3, float64 | 4,745.0 | 3,935.0 | 1.21× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,570.0 | 1,300.0 | 1.21× faster |
| Output reuse: log1p | 512 × 3, float64 | 11,780.0 | 9,730.0 | 1.21× faster |
| Array method: reshape | 1,024 elements | 217.6 | 179.4 | 1.21× faster |
| Array method: transpose | 3 elements | 245.0 | 199.5 | 1.23× faster |
| Arguments: array copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Array method: tolist.rows | 3 × 3 float64 | 207.5 | 168.5 | 1.23× faster |
| Output reuse: ceil | 512 × 3, float64 | 850.0 | 690.0 | 1.23× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 13,115.0 | 10,620.0 | 1.23× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 56,044.5 | 45,294.5 | 1.24× faster |
| Array method: transpose | 1,024 elements | 253.0 | 202.5 | 1.25× faster |
| vector norm: ord=3, axis=0 | 512 elements | 13,090.0 | 10,410.0 | 1.26× faster |
| Output reuse: sin | 512 × 3, float64 | 4,770.0 | 3,740.0 | 1.28× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,940.0 | 2,255.8 | 1.30× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 165.5 | 124.5 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 120.0 | 1.33× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 950.0 | 700.0 | 1.36× faster |
| Array method: reshape | 3 elements | 217.1 | 159.3 | 1.36× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,600.0 | 1,900.0 | 1.37× faster |
| Output reuse: trunc | 512 × 3, float64 | 860.0 | 620.0 | 1.39× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,154.3 | 2,259.3 | 1.40× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| in-place floor divide | 1,024 elements | 2,100.0 | 1,500.0 | 1.40× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 830.0 | 590.0 | 1.41× faster |
| float64 | scalar 1,024 | 123.5 | 87.0 | 1.42× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| float64 | scalar 3 | 124.0 | 86.5 | 1.43× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| trunc | 1,024 elements | 693.5 | 468.5 | 1.48× faster |
| sqrt | 1,024 elements | 1,118.5 | 755.1 | 1.48× faster |
| add | 3 elements | 425.1 | 285.6 | 1.49× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| Arguments: bincount weights | 512 elements | 1,140.0 | 750.0 | 1.52× faster |
| Output reuse: log2 | 8 × 3, float64 | 580.0 | 380.0 | 1.53× faster |
| pow | 3 elements | 468.5 | 305.5 | 1.53× faster |
| iterable | 1,024 elements | 135.0 | 88.0 | 1.53× faster |
| power | 3 elements | 469.1 | 305.1 | 1.54× faster |
| iterable | 3 elements | 136.0 | 87.5 | 1.55× faster |
| 2D vector addition | pre-existing rows | 459.1 | 290.1 | 1.58× faster |
| 2D vector component-wise multiplication | pre-existing rows | 466.4 | 293.3 | 1.59× faster |
| multiply | 3 elements | 408.6 | 256.2 | 1.59× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,600.0 | 1,000.0 | 1.60× faster |
| Output reuse: log1p | 8 × 3, float64 | 560.0 | 350.0 | 1.60× faster |
| 3D vector addition | pre-existing rows | 467.8 | 292.1 | 1.60× faster |
| Output reuse: expm1 | 8 × 3, float64 | 530.0 | 330.0 | 1.61× faster |
| zeros | 3 elements | 205.6 | 127.9 | 1.61× faster |
| Output reuse: signbit | 512 × 3, float64 | 660.0 | 410.0 | 1.61× faster |
| Output reuse: clip | 512 × 3, float64 | 2,850.0 | 1,770.0 | 1.61× faster |
| Array method: ravel | 1,024 elements | 151.7 | 94.2 | 1.61× faster |
| Array method: ravel | 3 elements | 151.6 | 93.5 | 1.62× faster |
| Output reuse: sinh | 8 × 3, float64 | 600.0 | 370.0 | 1.62× faster |
| isfinite | 1,024 elements | 751.5 | 461.5 | 1.63× faster |
| Arguments: empty like shape | 8 × 3, float64 | 440.0 | 270.0 | 1.63× faster |
| 3D vector component-wise multiplication | pre-existing rows | 466.0 | 285.7 | 1.63× faster |
| sqrt out | 512 elements | 800.0 | 490.0 | 1.63× faster |
| Output reuse: divide | 512 × 3, float64 | 1,460.0 | 890.0 | 1.64× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,883.0 | 2,343.4 | 1.66× faster |
| floor | 1,024 elements | 712.4 | 427.9 | 1.66× faster |
| Output reuse: arcsin | 8 × 3, float64 | 550.0 | 330.0 | 1.67× faster |
| fmin | 1,024 elements | 822.0 | 493.0 | 1.67× faster |
| Output reuse: log10 | 8 × 3, float64 | 520.0 | 310.0 | 1.68× faster |
| remainder | 3 elements | 452.4 | 268.2 | 1.69× faster |
| ceil | 1,024 elements | 728.5 | 430.6 | 1.69× faster |
| Array protocol: pickle | 1,024 int64 elements | 6,609.6 | 3,898.7 | 1.70× faster |
| fmax | 1,024 elements | 840.0 | 495.0 | 1.70× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,400.0 | 2,000.0 | 1.70× faster |
| subtract | 3 elements | 423.8 | 248.4 | 1.71× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,100.0 | 2,400.0 | 1.71× faster |
| mod | 3 elements | 461.1 | 269.9 | 1.71× faster |
| linalg.norm | 1,024 elements | 1,429.9 | 836.9 | 1.71× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 2,100.0 | 1.71× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 24,760.0 | 14,405.0 | 1.72× faster |
| minimum | 1,024 elements | 818.3 | 472.1 | 1.73× faster |
| Output reuse: log | 8 × 3, float64 | 520.0 | 300.0 | 1.73× faster |
| integer absolute | 1,024 elements, int64 | 1,036.8 | 597.3 | 1.74× faster |
| trunc | 3 elements | 378.0 | 217.0 | 1.74× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| maximum | 1,024 elements | 806.3 | 459.9 | 1.75× faster |
| Array method: max | 1,024 elements | 896.7 | 511.3 | 1.75× faster |
| Output reuse: exp | 8 × 3, float64 | 510.0 | 290.0 | 1.76× faster |
| fmin.different | 1,024 elements | 792.0 | 448.5 | 1.77× faster |
| Output reuse: arctan | 8 × 3, float64 | 550.0 | 310.0 | 1.77× faster |
| integer abs | 1,024 elements, int64 | 1,073.5 | 602.5 | 1.78× faster |
| negative | 1,024 elements | 690.8 | 386.1 | 1.79× faster |
| Output reuse: arccos | 8 × 3, float64 | 540.0 | 300.0 | 1.80× faster |
| integer true divide | 1,024 elements, int64 | 2,636.2 | 1,461.4 | 1.80× faster |
| integer divide | 1,024 elements, int64 | 2,643.5 | 1,457.9 | 1.81× faster |
| Arguments: empty like shape | 512 × 3, float64 | 490.0 | 270.0 | 1.81× faster |
| floor divide | 3 elements | 449.0 | 246.9 | 1.82× faster |
| fromiter | 3 elements | 626.5 | 344.5 | 1.82× faster |
| divide | 1,024 elements | 995.6 | 546.9 | 1.82× faster |
| true divide | 1,024 elements | 998.2 | 547.6 | 1.82× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 25,955.0 | 14,205.0 | 1.83× faster |
| empty | 3 elements | 191.4 | 104.7 | 1.83× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,285.0 | 13,830.0 | 1.83× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,610.0 | 880.0 | 1.83× faster |
| fabs | 3 elements | 421.0 | 230.0 | 1.83× faster |
| integer maximum | 1,024 elements, int64 | 791.6 | 432.1 | 1.83× faster |
| abs | 1,024 elements | 696.0 | 378.5 | 1.84× faster |
| Output reuse: isfinite | 512 × 3, float64 | 710.0 | 385.0 | 1.84× faster |
| absolute | 1,024 elements | 702.7 | 380.9 | 1.84× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,400.0 | 1,300.0 | 1.85× faster |
| Output reuse: power | 8 × 3, float64 | 1,110.0 | 600.0 | 1.85× faster |
| logical and | 1,024 elements | 1,517.3 | 819.2 | 1.85× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| ndim | 3 elements | 191.5 | 102.5 | 1.87× faster |
| ndim | 1,024 elements | 191.5 | 102.5 | 1.87× faster |
| Output reuse: isinf | 512 × 3, float64 | 710.0 | 380.0 | 1.87× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,010.0 | 540.0 | 1.87× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,160.0 | 620.0 | 1.87× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| Arguments: fromiter count | 8 Python integers | 750.0 | 400.0 | 1.88× faster |
| Array protocol: unpickle | 3 int64 elements | 3,563.9 | 1,898.7 | 1.88× faster |
| nvarray | 3 elements | 197.8 | 105.3 | 1.88× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,700.0 | 900.0 | 1.89× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,570.0 | 1,350.0 | 1.90× faster |
| normalize | 1,024 elements | 2,978.6 | 1,563.4 | 1.91× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,710.4 | 1,421.6 | 1.91× faster |
| Array method: min | 1,024 elements | 895.8 | 469.3 | 1.91× faster |
| interp.periodic | 1,024 elements | 51,380.0 | 26,915.5 | 1.91× faster |
| empty like | 3 elements | 330.5 | 173.0 | 1.91× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,300.0 | 1,200.0 | 1.92× faster |
| less | 1,024 elements | 682.1 | 354.9 | 1.92× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,052.8 | 4,184.4 | 1.92× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,134.0 | 588.2 | 1.93× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,350.0 | 700.0 | 1.93× faster |
| Output reuse: rint | 512 × 3, float64 | 810.0 | 420.0 | 1.93× faster |
| Output reuse: negative | 512 × 3, float64 | 755.0 | 390.0 | 1.94× faster |
| integer remainder | 1,024 elements, int64 | 8,058.7 | 4,152.9 | 1.94× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,750.0 | 900.0 | 1.94× faster |
| arcsinh | 3 elements | 422.0 | 217.0 | 1.94× faster |
| greater equal | 1,024 elements | 685.9 | 352.7 | 1.94× faster |
| greater | 1,024 elements | 687.7 | 353.4 | 1.95× faster |
| integer mod | 1,024 elements, int64 | 8,103.9 | 4,163.3 | 1.95× faster |
| frombuffer.writable | 3 elements | 272.5 | 139.5 | 1.95× faster |
| isscalar | 1,024 elements | 591.0 | 302.5 | 1.95× faster |
| Output reuse: degrees | 8 × 3, float64 | 430.0 | 220.0 | 1.95× faster |
| isscalar | 3 elements | 605.5 | 309.5 | 1.96× faster |
| left shift | 3 elements | 413.4 | 210.1 | 1.97× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 910.0 | 460.0 | 1.98× faster |
| 3D vector subtraction | pre-existing rows | 507.6 | 256.2 | 1.98× faster |
| equal | 1,024 elements | 699.7 | 353.0 | 1.98× faster |
| integer add | 3 elements, int64 | 421.2 | 211.5 | 1.99× faster |
| arcsin | 3 elements | 385.0 | 193.0 | 1.99× faster |
| Arguments: stack dtype | 512 × 3, float64 | 4,715.0 | 2,360.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,100.0 | 2,550.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,200.0 | 1,100.0 | 2.00× faster |
| Output reuse: tan | 8 × 3, float64 | 520.0 | 260.0 | 2.00× faster |
| Output reuse: radians | 8 × 3, float64 | 420.0 | 210.0 | 2.00× faster |
| size | 3 elements | 239.0 | 119.5 | 2.00× faster |
| 2D vector subtraction | pre-existing rows | 505.5 | 252.1 | 2.01× faster |
| log1p | 3 elements | 385.5 | 192.0 | 2.01× faster |
| size | 1,024 elements | 249.5 | 124.0 | 2.01× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,290.0 | 640.0 | 2.02× faster |
| subtract | 1,024 elements | 767.1 | 380.3 | 2.02× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,340.0 | 1,160.0 | 2.02× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,480.0 | 730.0 | 2.03× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,440.0 | 710.0 | 2.03× faster |
| radians | 3 elements | 379.4 | 186.4 | 2.04× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 550.0 | 270.0 | 2.04× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,300.0 | 2,600.0 | 2.04× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,000.0 | 2,450.0 | 2.04× faster |
| log2 | 3 elements | 390.5 | 191.0 | 2.04× faster |
| signbit | 1,024 elements | 720.5 | 352.0 | 2.05× faster |
| array | 3 elements | 384.2 | 187.5 | 2.05× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,400.0 | 3,600.0 | 2.06× faster |
| Output reuse: remainder | 512 × 3, float64 | 23,065.0 | 11,220.0 | 2.06× faster |
| mod | 1,024 elements | 14,526.0 | 7,061.0 | 2.06× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,700.0 | 2.06× faster |
| less equal | 1,024 elements | 717.6 | 348.0 | 2.06× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,600.0 | 3,200.0 | 2.06× faster |
| sinh | 3 elements | 414.0 | 200.5 | 2.06× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,350.0 | 2,590.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,200.0 | 3,000.0 | 2.07× faster |
| integer multiply | 3 elements, int64 | 428.0 | 206.6 | 2.07× faster |
| remainder | 1,024 elements | 14,594.0 | 7,028.4 | 2.08× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,950.0 | 1,900.0 | 2.08× faster |
| expm1 | 3 elements | 391.5 | 188.0 | 2.08× faster |
| Array protocol: pickle | 3 int64 elements | 5,723.2 | 2,747.5 | 2.08× faster |
| empty | 1,024 elements | 239.8 | 115.1 | 2.08× faster |
| logical xor | 3 elements | 419.6 | 201.0 | 2.09× faster |
| not equal | 1,024 elements | 688.8 | 328.8 | 2.09× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,400.0 | 2,100.0 | 2.10× faster |
| zeros | 1,024 elements | 387.0 | 184.5 | 2.10× faster |
| nvarray | 1,024 elements | 334.7 | 159.5 | 2.10× faster |
| sin out | 8 elements | 420.0 | 200.0 | 2.10× faster |
| Output reuse: square | 8 × 3, float64 | 420.0 | 200.0 | 2.10× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 17,750.0 | 8,450.0 | 2.10× faster |
| log | 3 elements | 381.0 | 181.0 | 2.10× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 590.0 | 280.0 | 2.11× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,600.0 | 3,600.0 | 2.11× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 17,550.0 | 8,300.0 | 2.11× faster |
| arctan2 | 1,024 elements | 13,423.5 | 6,340.3 | 2.12× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,150.0 | 2,900.0 | 2.12× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,650.0 | 2.12× faster |
| pow | 1,024 elements | 17,733.5 | 8,348.4 | 2.12× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 6,800.0 | 3,200.0 | 2.12× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 1,600.0 | 2.12× faster |
| log10 | 3 elements | 381.5 | 179.5 | 2.13× faster |
| right shift | 3 elements | 411.5 | 193.4 | 2.13× faster |
| power | 1,024 elements | 17,777.5 | 8,348.4 | 2.13× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,400.0 | 4,400.0 | 2.14× faster |
| Output reuse: sin | 8 × 3, float64 | 470.0 | 220.0 | 2.14× faster |
| exp | 3 elements | 411.5 | 192.5 | 2.14× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 9,300.0 | 4,350.0 | 2.14× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,200.0 | 2,900.0 | 2.14× faster |
| arctan | 3 elements | 401.0 | 187.5 | 2.14× faster |
| logical or | 3 elements | 422.5 | 197.3 | 2.14× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,000.0 | 2,800.0 | 2.14× faster |
| deg2rad | 3 elements | 378.3 | 176.5 | 2.14× faster |
| Output reuse: trunc | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 17,000.0 | 7,900.0 | 2.15× faster |
| integer minimum | 1,024 elements, int64 | 863.5 | 401.1 | 2.15× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,450.0 | 1,600.0 | 2.16× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 17,900.0 | 8,300.0 | 2.16× faster |
| Output reuse: abs | 512 × 3, float64 | 820.0 | 380.0 | 2.16× faster |
| integer subtract | 3 elements, int64 | 423.0 | 195.9 | 2.16× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,150.0 | 8,400.0 | 2.16× faster |
| square | 3 elements | 434.5 | 201.0 | 2.16× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,600.0 | 8,600.0 | 2.16× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,300.0 | 2,450.0 | 2.16× faster |
| integer floor divide | 3 elements, int64 | 442.3 | 204.3 | 2.16× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,250.0 | 1,500.0 | 2.17× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,495.0 | 690.0 | 2.17× faster |
| Output reuse: greater | 512 × 3, float64 | 890.0 | 410.0 | 2.17× faster |
| Output reuse: greater equal | 512 × 3, float64 | 870.0 | 400.0 | 2.17× faster |
| degrees | 3 elements | 376.1 | 172.4 | 2.18× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,600.0 | 4,400.0 | 2.18× faster |
| 3D vector component-wise division | pre-existing rows | 441.1 | 201.8 | 2.19× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,500.0 | 1,600.0 | 2.19× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,600.0 | 2.19× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,600.0 | 2.19× faster |
| frombuffer.writable | 1,024 elements | 267.5 | 122.0 | 2.19× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 9,650.0 | 4,400.0 | 2.19× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 1,550.0 | 2.19× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,550.0 | 2.19× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 1,550.0 | 2.19× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,400.0 | 1,550.0 | 2.19× faster |
| rad2deg | 3 elements | 381.1 | 173.3 | 2.20× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,400.0 | 2,000.0 | 2.20× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,300.0 | 1,500.0 | 2.20× faster |
| rint | 1,024 elements | 714.5 | 324.0 | 2.21× faster |
| arctan2 | 3 elements | 447.7 | 201.9 | 2.22× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 25,100.0 | 11,300.0 | 2.22× faster |
| where(condition): 1d | 512 elements | 1,890.0 | 850.0 | 2.22× faster |
| integer greater | 1,024 elements, int64 | 785.1 | 352.5 | 2.23× faster |
| Arguments: transpose axes | 8 × 3, float64 | 490.0 | 220.0 | 2.23× faster |
| Output reuse: cos | 8 × 3, float64 | 490.0 | 220.0 | 2.23× faster |
| frombuffer | 1,024 elements | 281.0 | 126.0 | 2.23× faster |
| Array method: copy | 3 elements | 280.7 | 125.8 | 2.23× faster |
| frombuffer | 3 elements | 282.5 | 126.5 | 2.23× faster |
| integer less | 1,024 elements, int64 | 784.5 | 350.8 | 2.24× faster |
| integer power | 3 elements, int64 | 417.3 | 186.6 | 2.24× faster |
| integer power | 1,024 elements, int64 | 2,130.2 | 952.0 | 2.24× faster |
| isinf | 1,024 elements | 756.5 | 336.5 | 2.25× faster |
| integer pow | 1,024 elements, int64 | 2,139.0 | 951.3 | 2.25× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 17,600.0 | 7,800.0 | 2.26× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 6,100.0 | 2,700.0 | 2.26× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 6,100.0 | 2,700.0 | 2.26× faster |
| Arguments: transpose axes | 512 × 3, float64 | 520.0 | 230.0 | 2.26× faster |
| matmul | 1,024 elements | 1,050.0 | 464.1 | 2.26× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,100.0 | 8,000.0 | 2.26× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 25,800.0 | 11,400.0 | 2.26× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,300.0 | 1,900.0 | 2.26× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,400.0 | 1,500.0 | 2.27× faster |
| integer less equal | 1,024 elements, int64 | 802.6 | 352.4 | 2.28× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,650.0 | 1,600.0 | 2.28× faster |
| argmax | 1,024 elements | 1,210.5 | 530.5 | 2.28× faster |
| bitwise xor | 3 elements | 410.9 | 180.0 | 2.28× faster |
| integer mod | 3 elements, int64 | 443.3 | 194.1 | 2.28× faster |
| integer greater equal | 1,024 elements, int64 | 802.3 | 351.2 | 2.28× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 700.0 | 2.29× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,400.0 | 2.29× faster |
| Array method: flatten | 3 elements | 278.2 | 121.7 | 2.29× faster |
| integer pow | 3 elements, int64 | 418.6 | 183.0 | 2.29× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,030.0 | 450.0 | 2.29× faster |
| reshape | 1,024 elements | 661.5 | 289.0 | 2.29× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 24,950.0 | 10,900.0 | 2.29× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,350.0 | 1,900.0 | 2.29× faster |
| Output reuse: isnan | 512 × 3, float64 | 665.0 | 290.0 | 2.29× faster |
| integer remainder | 3 elements, int64 | 444.7 | 193.5 | 2.30× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,300.0 | 11,000.0 | 2.30× faster |
| bitwise and | 3 elements | 410.3 | 178.2 | 2.30× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,150.0 | 1,800.0 | 2.31× faster |
| nanmax | 1,024 elements, finite/NaN | 3,038.0 | 1,317.5 | 2.31× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,090.0 | 1,340.0 | 2.31× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,040.0 | 450.0 | 2.31× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,780.0 | 770.0 | 2.31× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,700.0 | 1,600.0 | 2.31× faster |
| cumprod | 1,024 elements | 5,044.2 | 2,178.3 | 2.32× faster |
| integer negative | 1,024 elements, int64 | 696.0 | 300.2 | 2.32× faster |
| where(condition): 2d | 512 × 2 | 6,435.0 | 2,775.0 | 2.32× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,900.0 | 10,300.0 | 2.32× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,650.0 | 2,000.0 | 2.33× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 24,700.0 | 10,600.0 | 2.33× faster |
| nanmin | 1,024 elements, finite/NaN | 3,071.0 | 1,316.5 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,800.0 | 2.33× faster |
| where(condition): 1d | 8 elements | 420.0 | 180.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,400.0 | 600.0 | 2.33× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,100.0 | 900.0 | 2.33× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,400.0 | 600.0 | 2.33× faster |
| Output reuse: sign | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| Output reuse: square | 512 × 3, float64 | 830.0 | 355.0 | 2.34× faster |
| Output reuse: add | 512 × 3, float64 | 1,100.0 | 470.0 | 2.34× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,100.0 | 1,750.0 | 2.34× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,750.0 | 1,600.0 | 2.34× faster |
| logical or | 1,024 elements | 1,539.5 | 656.7 | 2.34× faster |
| dot | 1,024 elements | 820.2 | 349.8 | 2.34× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,690.0 | 720.0 | 2.35× faster |
| ceil | 3 elements | 390.0 | 165.9 | 2.35× faster |
| Output reuse: rint | 8 × 3, float64 | 400.0 | 170.0 | 2.35× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 24,500.0 | 10,400.0 | 2.36× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,650.0 | 700.0 | 2.36× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,650.0 | 700.0 | 2.36× faster |
| floor divide | 1,024 elements | 14,582.5 | 6,170.7 | 2.36× faster |
| bitwise or | 3 elements | 424.4 | 179.2 | 2.37× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,900.0 | 10,500.0 | 2.37× faster |
| copysign | 3 elements | 411.5 | 173.5 | 2.37× faster |
| Array method: astype | 3 elements | 375.8 | 158.4 | 2.37× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,600.0 | 2.38× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,070.0 | 450.0 | 2.38× faster |
| hypot | 3 elements | 417.6 | 175.4 | 2.38× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 500.0 | 210.0 | 2.38× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,050.0 | 1,700.0 | 2.38× faster |
| Output reuse: ceil | 8 × 3, float64 | 405.0 | 170.0 | 2.38× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,100.0 | 1,300.0 | 2.38× faster |
| Output reuse: logical not | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| round.decimals | 3 elements | 2,519.5 | 1,052.0 | 2.39× faster |
| integer not equal | 3 elements, int64 | 429.2 | 179.2 | 2.40× faster |
| integer less | 3 elements, int64 | 429.3 | 179.2 | 2.40× faster |
| floor | 3 elements | 386.1 | 161.1 | 2.40× faster |
| column stack | 1,024 elements | 3,608.0 | 1,505.0 | 2.40× faster |
| integer operator.add | 3 elements, int64 | 461.4 | 192.3 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,200.0 | 500.0 | 2.40× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 500.0 | 2.40× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,200.0 | 500.0 | 2.40× faster |
| Output reuse: abs | 8 × 3, float64 | 420.0 | 175.0 | 2.40× faster |
| multiply | 1,024 elements | 800.0 | 332.7 | 2.40× faster |
| integer greater | 3 elements, int64 | 428.5 | 178.2 | 2.40× faster |
| 2D vector component-wise division | pre-existing rows | 503.3 | 209.2 | 2.41× faster |
| logical and | 3 elements | 413.6 | 171.9 | 2.41× faster |
| operator.matmul | 1,024 elements | 934.0 | 387.5 | 2.41× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,100.0 | 1,700.0 | 2.41× faster |
| sqrt out | 8 elements | 410.0 | 170.0 | 2.41× faster |
| Arguments: astype dtype | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| Output reuse: positive | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,450.0 | 600.0 | 2.42× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 24,600.0 | 10,150.0 | 2.42× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| integer less equal | 3 elements, int64 | 432.3 | 178.0 | 2.43× faster |
| integer equal | 3 elements, int64 | 434.1 | 178.5 | 2.43× faster |
| integer greater equal | 3 elements, int64 | 432.0 | 177.4 | 2.44× faster |
| less equal | 3 elements | 444.2 | 181.9 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,200.0 | 900.0 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,200.0 | 900.0 | 2.44× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,150.0 | 2,100.0 | 2.45× faster |
| integer operator.power | 1,024 elements, int64 | 2,283.6 | 929.3 | 2.46× faster |
| around.decimals | 3 elements | 2,553.0 | 1,038.5 | 2.46× faster |
| Output reuse: not equal | 512 × 3, float64 | 910.0 | 370.0 | 2.46× faster |
| signbit | 3 elements | 437.0 | 177.5 | 2.46× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,700.0 | 2.47× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,200.0 | 1,700.0 | 2.47× faster |
| Output reuse: negative | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| isfinite | 3 elements | 439.5 | 177.5 | 2.48× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 520.0 | 210.0 | 2.48× faster |
| integer operator.multiply | 3 elements, int64 | 470.0 | 189.8 | 2.48× faster |
| squared length | 1,024 elements | 845.5 | 341.2 | 2.48× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,925.0 | 1,180.0 | 2.48× faster |
| transpose | 1 × 3 | 368.5 | 148.5 | 2.48× faster |
| Output reuse: amax | 512 × 3, float64 | 15,995.0 | 6,445.0 | 2.48× faster |
| integer equal | 1,024 elements, int64 | 745.9 | 300.5 | 2.48× faster |
| Output reuse: equal | 512 × 3, float64 | 920.0 | 370.0 | 2.49× faster |
| less | 3 elements | 430.6 | 173.1 | 2.49× faster |
| not equal | 3 elements | 432.2 | 173.7 | 2.49× faster |
| transpose | 16 × 64 | 372.5 | 149.5 | 2.49× faster |
| indices | 32 × 32 | 3,671.5 | 1,472.5 | 2.49× faster |
| greater | 3 elements | 432.2 | 173.3 | 2.49× faster |
| copy | 3 elements | 477.0 | 191.0 | 2.50× faster |
| integer divmod | 3 elements, int64 | 1,092.1 | 437.2 | 2.50× faster |
| squeeze | 1 × 16 × 64 | 353.5 | 141.5 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 2,000.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,000.0 | 2,000.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 750.0 | 300.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 200.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 500.0 | 200.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 200.0 | 2.50× faster |
| in-place power | 3 elements | 500.0 | 200.0 | 2.50× faster |
| atleast 1d | 1,024 elements | 300.5 | 120.0 | 2.50× faster |
| Output reuse: concatenate | 8 × 3, float64 | 980.0 | 390.0 | 2.51× faster |
| integer not equal | 1,024 elements, int64 | 768.7 | 305.9 | 2.51× faster |
| operator.left shift | 3 elements | 473.4 | 188.3 | 2.51× faster |
| Output reuse: amin | 512 × 3, float64 | 15,600.0 | 6,200.0 | 2.52× faster |
| where(condition): 2d | 8 × 2 | 730.0 | 290.0 | 2.52× faster |
| integer operator.greater equal | 1,024 elements, int64 | 844.6 | 335.3 | 2.52× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,310.0 | 520.0 | 2.52× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,300.0 | 2,500.0 | 2.52× faster |
| atleast 1d | 3 elements | 301.5 | 119.5 | 2.52× faster |
| integer operator.negative | 1,024 elements, int64 | 738.9 | 292.5 | 2.53× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,570.0 | 1,410.0 | 2.53× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,500.0 | 2.53× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,500.0 | 2.53× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,500.0 | 2.53× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,500.0 | 2.53× faster |
| inner | 1,024 elements | 963.0 | 380.0 | 2.53× faster |
| concatenate | 3 elements | 779.5 | 307.5 | 2.53× faster |
| isnan | 3 elements | 439.0 | 173.0 | 2.54× faster |
| operator.right shift | 3 elements | 478.0 | 188.2 | 2.54× faster |
| equal | 3 elements | 440.8 | 173.4 | 2.54× faster |
| rint | 3 elements | 389.0 | 153.0 | 2.54× faster |
| greater equal | 3 elements | 440.4 | 173.2 | 2.54× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 550.0 | 2.55× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 550.0 | 2.55× faster |
| logical not | 1,024 elements | 1,160.9 | 455.5 | 2.55× faster |
| integer operator.less | 1,024 elements, int64 | 841.9 | 329.9 | 2.55× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 453.7 | 177.7 | 2.55× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,100.0 | 1,600.0 | 2.56× faster |
| Arguments: tobytes order | 8 × 3, float64 | 410.0 | 160.0 | 2.56× faster |
| Output reuse: sqrt | 8 × 3, float64 | 410.0 | 160.0 | 2.56× faster |
| Output reuse: signbit | 8 × 3, float64 | 410.0 | 160.0 | 2.56× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 442.5 | 172.0 | 2.57× faster |
| operator.floordiv | 3 elements | 490.0 | 189.7 | 2.58× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,200.0 | 2,400.0 | 2.58× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,170.0 | 840.0 | 2.58× faster |
| operator.divmod | 3 elements | 1,220.0 | 472.1 | 2.58× faster |
| interp.unordered | 1,024 elements | 37,736.0 | 14,588.0 | 2.59× faster |
| isinf | 3 elements | 445.0 | 172.0 | 2.59× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,400.0 | 1,700.0 | 2.59× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,700.0 | 2.59× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,900.0 | 6,900.0 | 2.59× faster |
| integer operator.subtract | 3 elements, int64 | 474.5 | 182.8 | 2.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,300.0 | 500.0 | 2.60× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 2,000.0 | 2.60× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,500.0 | 2.60× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,300.0 | 500.0 | 2.60× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,080.0 | 415.0 | 2.60× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,480.0 | 1,720.0 | 2.60× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,950.0 | 1,900.0 | 2.61× faster |
| logical xor | 1,024 elements | 2,045.2 | 784.5 | 2.61× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 1,800.0 | 2.61× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,700.0 | 1,800.0 | 2.61× faster |
| Output reuse: less equal | 512 × 3, float64 | 940.0 | 360.0 | 2.61× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,400.0 | 1,300.0 | 2.62× faster |
| fmin | 3 elements | 450.0 | 172.0 | 2.62× faster |
| nonzero | 3 elements | 540.5 | 206.5 | 2.62× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,900.0 | 7,600.0 | 2.62× faster |
| concatenate | 1,024 elements | 1,321.5 | 504.5 | 2.62× faster |
| Array method: flatten | 1,024 elements | 517.2 | 197.4 | 2.62× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,700.0 | 9,800.0 | 2.62× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 630.0 | 240.0 | 2.62× faster |
| Output reuse: floor | 8 × 3, float64 | 420.0 | 160.0 | 2.62× faster |
| Output reuse: isfinite | 8 × 3, float64 | 420.0 | 160.0 | 2.62× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,350.0 | 6,600.0 | 2.63× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,630.0 | 620.0 | 2.63× faster |
| shape | 3 elements | 213.0 | 81.0 | 2.63× faster |
| integer operator.greater | 1,024 elements, int64 | 876.0 | 332.9 | 2.63× faster |
| Arguments: searchsorted right | 512 elements | 1,080.0 | 410.0 | 2.63× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,350.0 | 1,650.0 | 2.64× faster |
| Output reuse: less | 512 × 3, float64 | 950.0 | 360.0 | 2.64× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 25,100.0 | 9,500.0 | 2.64× faster |
| result type | 1,024 elements | 212.5 | 80.4 | 2.64× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,100.0 | 1,550.0 | 2.65× faster |
| shape | 1,024 elements | 213.0 | 80.5 | 2.65× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,700.0 | 2.65× faster |
| 2D vector absolute value | pre-existing rows | 397.2 | 150.0 | 2.65× faster |
| reshape | 3 elements | 735.0 | 277.5 | 2.65× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 25,200.0 | 9,500.0 | 2.65× faster |
| Output reuse: isnan | 8 × 3, float64 | 425.0 | 160.0 | 2.66× faster |
| integer minimum | 3 elements, int64 | 427.0 | 160.7 | 2.66× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,010.0 | 380.0 | 2.66× faster |
| result type | 3 elements | 212.2 | 79.8 | 2.66× faster |
| arccos | 3 elements | 404.7 | 152.1 | 2.66× faster |
| maximum | 3 elements | 435.2 | 163.5 | 2.66× faster |
| integer negative | 3 elements, int64 | 404.6 | 152.0 | 2.66× faster |
| integer operator.less equal | 1,024 elements, int64 | 889.1 | 333.9 | 2.66× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 450.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,600.0 | 600.0 | 2.67× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,000.0 | 1,500.0 | 2.67× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,400.0 | 900.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,100.0 | 7,150.0 | 2.67× faster |
| sin | 3 elements | 383.6 | 143.5 | 2.67× faster |
| tan | 3 elements | 388.3 | 145.1 | 2.68× faster |
| fmax | 3 elements | 447.5 | 167.0 | 2.68× faster |
| integer operator.bitwise and | 3 elements, int64 | 473.1 | 176.4 | 2.68× faster |
| integer operator.power | 3 elements, int64 | 467.0 | 174.0 | 2.68× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,100.0 | 1,900.0 | 2.68× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 1,900.0 | 2.68× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,100.0 | 1,900.0 | 2.68× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,200.0 | 7,150.0 | 2.69× faster |
| cos | 3 elements | 382.4 | 142.4 | 2.69× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 1,600.0 | 2.69× faster |
| Output reuse: invert | 8 × 3, int64 | 430.0 | 160.0 | 2.69× faster |
| bitwise invert | 3 elements | 382.9 | 142.3 | 2.69× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,500.0 | 1,300.0 | 2.69× faster |
| 3D vector absolute value | pre-existing rows | 395.2 | 146.3 | 2.70× faster |
| bitwise not | 3 elements | 384.2 | 142.2 | 2.70× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,400.0 | 9,400.0 | 2.70× faster |
| integer maximum | 3 elements, int64 | 436.1 | 160.9 | 2.71× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,150.0 | 1,900.0 | 2.71× faster |
| minimum | 3 elements | 441.9 | 162.7 | 2.72× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,900.0 | 1,800.0 | 2.72× faster |
| bincount | 3 elements | 406.0 | 149.0 | 2.72× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 550.0 | 2.73× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,550.0 | 4,600.0 | 2.73× faster |
| Output reuse: sign | 512 × 3, float64 | 1,530.0 | 560.0 | 2.73× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,500.0 | 2.73× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,100.0 | 1,500.0 | 2.73× faster |
| atleast 2d | 3 elements | 560.5 | 205.0 | 2.73× faster |
| invert | 3 elements | 389.7 | 142.4 | 2.74× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 1,900.0 | 2.74× faster |
| Array method: astype | 1,024 elements | 1,103.2 | 402.8 | 2.74× faster |
| count nonzero | 3 elements | 290.5 | 106.0 | 2.74× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,700.0 | 1,350.0 | 2.74× faster |
| Arguments: interp period | 512 elements | 21,425.0 | 7,810.0 | 2.74× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,700.0 | 9,000.0 | 2.74× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,300.0 | 6,300.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,600.0 | 2.75× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,600.0 | 2.75× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,600.0 | 2.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 800.0 | 2.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,500.0 | 2,000.0 | 2.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,300.0 | 1,200.0 | 2.75× faster |
| in-place floor divide | 3 elements | 1,100.0 | 400.0 | 2.75× faster |
| Array method: copy | 1,024 elements | 526.7 | 191.4 | 2.75× faster |
| integer operator.remainder | 3 elements, int64 | 488.0 | 176.9 | 2.76× faster |
| integer operator.bitwise or | 3 elements, int64 | 483.2 | 175.0 | 2.76× faster |
| integer positive | 3 elements, int64 | 385.5 | 139.5 | 2.76× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 24,600.0 | 8,900.0 | 2.76× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,150.0 | 6,200.0 | 2.77× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,200.0 | 7,300.0 | 2.77× faster |
| sign | 3 elements | 394.1 | 142.2 | 2.77× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,000.0 | 1,800.0 | 2.78× faster |
| diagonal | 1 × 3 | 653.0 | 235.0 | 2.78× faster |
| isnan | 1,024 elements | 740.0 | 266.0 | 2.78× faster |
| Arguments: bincount weights | 8 elements | 640.0 | 230.0 | 2.78× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 24,800.0 | 8,900.0 | 2.79× faster |
| integer abs | 3 elements, int64 | 389.2 | 139.5 | 2.79× faster |
| linspace: dtype=float64 | 512 samples | 6,030.0 | 2,160.0 | 2.79× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 12,850.0 | 4,600.0 | 2.79× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,740.0 | 980.0 | 2.80× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,200.0 | 1,500.0 | 2.80× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,200.0 | 1,500.0 | 2.80× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| Output reuse: isinf | 8 × 3, float64 | 420.0 | 150.0 | 2.80× faster |
| operator.xor | 3 elements | 491.4 | 175.1 | 2.81× faster |
| Output reuse: fabs | 8 × 3, float64 | 450.0 | 160.0 | 2.81× faster |
| unravel index | 3 elements | 882.0 | 313.5 | 2.81× faster |
| integer absolute | 3 elements, int64 | 390.5 | 138.7 | 2.82× faster |
| squared distance | 1,024 elements | 1,853.6 | 658.0 | 2.82× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,160.0 | 760.0 | 2.84× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,000.0 | 700.0 | 2.86× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,000.0 | 1,400.0 | 2.86× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,745.0 | 610.0 | 2.86× faster |
| integer operator.not equal | 1,024 elements, int64 | 817.3 | 285.4 | 2.86× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,470.0 | 860.0 | 2.87× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,600.0 | 2.88× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 12,950.0 | 4,500.0 | 2.88× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,900.0 | 1,700.0 | 2.88× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,900.0 | 1,700.0 | 2.88× faster |
| square | 1,024 elements | 800.0 | 277.5 | 2.88× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,200.0 | 1,800.0 | 2.89× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 450.0 | 2.89× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 450.0 | 2.89× faster |
| diagonal | 32 × 32 | 689.0 | 238.5 | 2.89× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,390.0 | 480.0 | 2.90× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,200.0 | 1,450.0 | 2.90× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,450.0 | 500.0 | 2.90× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,350.0 | 1,500.0 | 2.90× faster |
| positive | 3 elements | 392.5 | 135.2 | 2.90× faster |
| linspace: dtype=bool | 512 samples | 6,995.0 | 2,400.0 | 2.91× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,500.0 | 1,200.0 | 2.92× faster |
| add | 1,024 elements | 771.4 | 264.2 | 2.92× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,100.0 | 1,400.0 | 2.93× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,100.0 | 1,400.0 | 2.93× faster |
| integer operator.greater | 3 elements, int64 | 472.7 | 161.2 | 2.93× faster |
| divide | 3 elements | 403.6 | 137.5 | 2.94× faster |
| Output reuse: fmax | 8 × 3, float64 | 690.0 | 235.0 | 2.94× faster |
| array equal | 3 elements | 1,528.5 | 520.5 | 2.94× faster |
| integer subtract | 1,024 elements, int64 | 1,108.3 | 377.3 | 2.94× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 1,600.0 | 2.94× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,700.0 | 1,600.0 | 2.94× faster |
| integer operator.not equal | 3 elements, int64 | 475.3 | 161.8 | 2.94× faster |
| integer operator.less | 3 elements, int64 | 471.7 | 160.4 | 2.94× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,700.0 | 2.94× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,700.0 | 2.94× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,300.0 | 1,800.0 | 2.94× faster |
| array equal | 1,024 elements | 2,134.5 | 724.5 | 2.95× faster |
| linspace: retstep=True | 512 samples | 5,600.0 | 1,900.0 | 2.95× faster |
| empty like | 1,024 elements | 494.5 | 167.5 | 2.95× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,402.6 | 474.6 | 2.96× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,550.0 | 1,200.0 | 2.96× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 710.0 | 240.0 | 2.96× faster |
| true divide | 3 elements | 406.6 | 137.4 | 2.96× faster |
| integer operator.equal | 3 elements, int64 | 479.0 | 161.8 | 2.96× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,050.0 | 1,700.0 | 2.97× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,100.0 | 370.0 | 2.97× faster |
| integer operator.less equal | 3 elements, int64 | 477.3 | 160.4 | 2.98× faster |
| abs | 3 elements | 391.6 | 131.1 | 2.99× faster |
| integer operator.equal | 1,024 elements, int64 | 859.4 | 287.5 | 2.99× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 400.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 400.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 400.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 400.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 400.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,200.0 | 400.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,500.0 | 500.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| in-place power | 1,024 elements | 1,200.0 | 400.0 | 3.00× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,380.0 | 460.0 | 3.00× faster |
| absolute | 3 elements | 392.9 | 130.9 | 3.00× faster |
| integer operator.greater equal | 3 elements, int64 | 486.3 | 161.9 | 3.00× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,020.0 | 670.0 | 3.01× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 995.0 | 330.0 | 3.02× faster |
| random.rand | 1,024 elements | 7,468.5 | 2,472.0 | 3.02× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,580.0 | 1,180.0 | 3.03× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,350.0 | 3.04× faster |
| negative | 3 elements | 394.2 | 129.7 | 3.04× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 730.0 | 240.0 | 3.04× faster |
| bitwise and | 1,024 elements | 1,009.6 | 331.9 | 3.04× faster |
| Output reuse: divide | 8 × 3, float64 | 640.0 | 210.0 | 3.05× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 1,900.0 | 3.05× faster |
| sqrt | 3 elements | 380.1 | 124.5 | 3.05× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,200.0 | 1,700.0 | 3.06× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 1,700.0 | 3.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,200.0 | 1,700.0 | 3.06× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,010.0 | 330.0 | 3.06× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,900.0 | 1,600.0 | 3.06× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,900.0 | 1,600.0 | 3.06× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,430.0 | 1,120.0 | 3.06× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,400.0 | 3.07× faster |
| fmin.different | 3 elements | 402.5 | 131.0 | 3.07× faster |
| integer multiply | 1,024 elements, int64 | 1,044.5 | 339.5 | 3.08× faster |
| Array method: prod | 3 elements | 684.0 | 222.0 | 3.08× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,700.0 | 1,200.0 | 3.08× faster |
| frombuffer.offset | 1,024 elements | 547.5 | 177.5 | 3.08× faster |
| flip | 3 elements | 446.0 | 144.5 | 3.09× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,400.0 | 1,100.0 | 3.09× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,320.0 | 750.0 | 3.09× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,950.0 | 1,600.0 | 3.09× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,550.0 | 500.0 | 3.10× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,650.0 | 1,500.0 | 3.10× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,740.0 | 560.0 | 3.11× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 450.0 | 3.11× faster |
| 2D vector negation | pre-existing rows | 424.8 | 136.3 | 3.12× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,700.0 | 3.12× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,300.0 | 1,700.0 | 3.12× faster |
| frombuffer.offset | 3 elements | 546.0 | 175.0 | 3.12× faster |
| Output reuse: clip | 8 × 3, float64 | 2,060.0 | 660.0 | 3.12× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 1,600.0 | 3.12× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,000.0 | 1,600.0 | 3.12× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,250.0 | 400.0 | 3.12× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,470.0 | 3,030.0 | 3.13× faster |
| linspace: dtype=int64 | 512 samples | 7,760.0 | 2,480.0 | 3.13× faster |
| Output reuse: fmin | 8 × 3, float64 | 720.0 | 230.0 | 3.13× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 1,850.0 | 3.14× faster |
| array equiv | 3 elements | 2,008.0 | 639.5 | 3.14× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,400.0 | 1,400.0 | 3.14× faster |
| squeeze | 1 × 3 | 347.5 | 110.5 | 3.14× faster |
| integer operator.invert | 3 elements, int64 | 411.6 | 130.7 | 3.15× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,100.0 | 1,300.0 | 3.15× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,230.0 | 390.0 | 3.15× faster |
| integer operator.negative | 3 elements, int64 | 425.9 | 135.0 | 3.15× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,430.0 | 770.0 | 3.16× faster |
| logical not | 3 elements | 385.9 | 122.2 | 3.16× faster |
| Output reuse: sum | 512 × 3, float64 | 6,985.0 | 2,210.0 | 3.16× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,900.0 | 1,550.0 | 3.16× faster |
| where | 1,024 elements | 2,278.4 | 719.8 | 3.17× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,750.0 | 1,500.0 | 3.17× faster |
| unique: return counts | 512 elements | 12,990.0 | 4,100.0 | 3.17× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,430.0 | 450.0 | 3.18× faster |
| arange | 3 elements | 430.7 | 135.5 | 3.18× faster |
| Output reuse: cumprod | 512 × 3, float64 | 7,100.0 | 2,230.0 | 3.18× faster |
| bool | scalar 3 | 259.5 | 81.5 | 3.18× faster |
| bitwise xor | 1,024 elements | 1,098.2 | 344.7 | 3.19× faster |
| copy | 1,024 elements | 809.5 | 253.0 | 3.20× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,600.0 | 500.0 | 3.20× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| bool | scalar 1,024 | 261.0 | 81.5 | 3.20× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,450.0 | 1,700.0 | 3.21× faster |
| bitwise or | 1,024 elements | 1,075.8 | 335.2 | 3.21× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,870.0 | 2,140.0 | 3.21× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,500.0 | 1,400.0 | 3.21× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,500.0 | 1,400.0 | 3.21× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 1,400.0 | 3.21× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,500.0 | 1,400.0 | 3.21× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,800.0 | 1,800.0 | 3.22× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,800.0 | 1,800.0 | 3.22× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,800.0 | 1,800.0 | 3.22× faster |
| column stack | 3 elements | 2,235.5 | 693.5 | 3.22× faster |
| Array method: all | 1,024 elements | 2,498.6 | 772.9 | 3.23× faster |
| around.decimals | 1,024 elements | 3,943.5 | 1,218.5 | 3.24× faster |
| Output reuse: add | 8 × 3, float64 | 680.0 | 210.0 | 3.24× faster |
| Output reuse: subtract | 8 × 3, float64 | 680.0 | 210.0 | 3.24× faster |
| Output reuse: multiply | 8 × 3, float64 | 680.0 | 210.0 | 3.24× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,080.0 | 950.0 | 3.24× faster |
| argmin | 1,024 elements | 1,263.5 | 389.0 | 3.25× faster |
| vstack | 1,024 elements | 3,208.5 | 987.5 | 3.25× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 800.0 | 3.25× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,200.0 | 1,600.0 | 3.25× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,300.0 | 400.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,300.0 | 400.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,300.0 | 400.0 | 3.25× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,400.0 | 430.0 | 3.26× faster |
| integer divmod | 1,024 elements, int64 | 9,124.5 | 2,801.3 | 3.26× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,010.0 | 310.0 | 3.26× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,600.0 | 1,100.0 | 3.27× faster |
| fliplr | 3 elements | 376.5 | 115.0 | 3.27× faster |
| operator.divmod | 1,024 elements | 9,844.5 | 3,005.1 | 3.28× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,600.0 | 1,400.0 | 3.29× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,600.0 | 1,400.0 | 3.29× faster |
| sort | 3 elements, non-monotonic | 908.5 | 276.0 | 3.29× faster |
| divmod | 1,024 elements | 13,883.0 | 4,217.1 | 3.29× faster |
| integer operator.absolute | 3 elements, int64 | 412.7 | 125.3 | 3.29× faster |
| array equiv | 1,024 elements | 2,732.5 | 829.5 | 3.29× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,650.0 | 500.0 | 3.30× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,650.0 | 500.0 | 3.30× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,300.0 | 1,000.0 | 3.30× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,680.0 | 810.0 | 3.31× faster |
| diag | 3 elements | 1,103.0 | 333.0 | 3.31× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,300.0 | 1,900.0 | 3.32× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,460.0 | 440.0 | 3.32× faster |
| vstack | 3 elements | 2,394.5 | 721.5 | 3.32× faster |
| linspace: endpoint=False | 512 samples | 4,945.0 | 1,490.0 | 3.32× faster |
| round.decimals | 1,024 elements | 4,067.0 | 1,225.0 | 3.32× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,193.7 | 359.5 | 3.32× faster |
| Arguments: index range | 512 × 3, float64 | 29,505.0 | 8,885.0 | 3.32× faster |
| Array method: prod | 1,024 elements | 1,836.5 | 553.0 | 3.32× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 450.0 | 3.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 450.0 | 3.33× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,000.0 | 600.0 | 3.33× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,000.0 | 300.0 | 3.33× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| 3D vector unary plus | pre-existing rows | 444.0 | 133.0 | 3.34× faster |
| Output reuse: minimum | 8 × 3, float64 | 670.0 | 200.0 | 3.35× faster |
| Array method: min | 3 elements | 681.7 | 203.4 | 3.35× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,475.0 | 440.0 | 3.35× faster |
| vecdot | 1,024 elements | 908.5 | 271.0 | 3.35× faster |
| moveaxis | 1 × 3 | 2,271.5 | 676.5 | 3.36× faster |
| diff | 3 elements | 1,903.0 | 565.0 | 3.37× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,350.0 | 400.0 | 3.38× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,400.0 | 1,300.0 | 3.38× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,600.0 | 1,950.0 | 3.38× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,850.0 | 3,500.0 | 3.39× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,600.0 | 4,600.0 | 3.39× faster |
| Arguments: fromiter count | 512 Python integers | 8,940.0 | 2,630.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,100.0 | 1,500.0 | 3.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| Output reuse: not equal | 8 × 3, float64 | 680.0 | 200.0 | 3.40× faster |
| broadcast arrays | 1,024 elements | 1,222.5 | 359.5 | 3.40× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,010.0 | 590.0 | 3.41× faster |
| Array method: max | 3 elements | 683.3 | 200.5 | 3.41× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,700.0 | 4,600.0 | 3.41× faster |
| integer operator.positive | 3 elements, int64 | 420.7 | 123.2 | 3.41× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,450.0 | 1,300.0 | 3.42× faster |
| Output reuse: copysign | 8 × 3, float64 | 720.0 | 210.0 | 3.43× faster |
| fliplr | 1,024 elements | 386.0 | 112.5 | 3.43× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,680.0 | 780.0 | 3.44× faster |
| moveaxis | 16 × 64 | 2,266.5 | 659.0 | 3.44× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,200.0 | 1,800.0 | 3.44× faster |
| eye | 32 × 32 | 1,662.0 | 482.5 | 3.44× faster |
| Array method: sum | 1,024 elements | 947.2 | 274.9 | 3.45× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,000.0 | 4,350.0 | 3.45× faster |
| ix  | 1,024 elements | 2,071.3 | 600.5 | 3.45× faster |
| Output reuse: invert | 512 × 3, int64 | 1,210.0 | 350.0 | 3.46× faster |
| Output reuse: cumsum | 512 × 3, float64 | 7,055.0 | 2,040.0 | 3.46× faster |
| count nonzero | 1,024 elements | 965.0 | 278.5 | 3.46× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 750.0 | 3.47× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,200.0 | 1,500.0 | 3.47× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 5,900.0 | 1,700.0 | 3.47× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,900.0 | 1,700.0 | 3.47× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,600.0 | 1,900.0 | 3.47× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,125.0 | 610.0 | 3.48× faster |
| integer floor divide | 1,024 elements, int64 | 7,982.9 | 2,290.0 | 3.49× faster |
| ptp | 1,024 elements | 2,967.5 | 848.0 | 3.50× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,900.0 | 1,400.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,800.0 | 800.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,330.0 | 380.0 | 3.50× faster |
| random.uniform | 1,024 elements | 9,547.5 | 2,721.5 | 3.51× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,100.0 | 4,300.0 | 3.51× faster |
| isclose | 1,024 elements | 18,605.0 | 5,285.0 | 3.52× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,224.7 | 346.7 | 3.53× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,300.0 | 1,500.0 | 3.53× faster |
| Array method: any | 3 elements | 1,415.0 | 400.0 | 3.54× faster |
| broadcast arrays | 3 elements | 1,205.0 | 339.5 | 3.55× faster |
| bincount | 1,024 elements | 1,429.0 | 402.5 | 3.55× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,950.0 | 830.0 | 3.55× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 450.0 | 3.56× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 450.0 | 3.56× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,400.0 | 1,800.0 | 3.56× faster |
| diag | 32 elements | 1,556.5 | 437.5 | 3.56× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,100.0 | 3,400.0 | 3.56× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,700.0 | 1,600.0 | 3.56× faster |
| integer add | 1,024 elements, int64 | 1,094.7 | 307.0 | 3.57× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,200.0 | 3,700.0 | 3.57× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,000.0 | 1,400.0 | 3.57× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,000.0 | 1,400.0 | 3.57× faster |
| operator.floordiv | 1,024 elements | 8,092.1 | 2,263.5 | 3.58× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,900.0 | 1,650.0 | 3.58× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,800.0 | 1,900.0 | 3.58× faster |
| intp | scalar 3 | 295.5 | 82.5 | 3.58× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,900.0 | 3,600.0 | 3.58× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,900.0 | 3,600.0 | 3.58× faster |
| Output reuse: positive | 512 × 3, float64 | 970.0 | 270.0 | 3.59× faster |
| divmod | 3 elements | 1,127.7 | 313.8 | 3.59× faster |
| isneginf | 1,024 elements | 2,400.5 | 667.5 | 3.60× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,400.0 | 1,500.0 | 3.60× faster |
| in-place right shift | 1,024 elements | 1,800.0 | 500.0 | 3.60× faster |
| Output reuse: maximum | 8 × 3, float64 | 720.0 | 200.0 | 3.60× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,385.0 | 940.0 | 3.60× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,900.0 | 3,300.0 | 3.61× faster |
| Arguments: index range | 8 × 3, float64 | 2,310.0 | 640.0 | 3.61× faster |
| 2D vector addition | indexed row, tuple as right operand | 999.0 | 275.8 | 3.62× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| Output reuse: less equal | 8 × 3, float64 | 690.0 | 190.0 | 3.63× faster |
| Output reuse: greater equal | 8 × 3, float64 | 690.0 | 190.0 | 3.63× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 3,125.0 | 860.0 | 3.63× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,100.0 | 3,600.0 | 3.64× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,550.0 | 700.0 | 3.64× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 382.5 | 105.0 | 3.64× faster |
| sign | 1,024 elements | 1,511.5 | 414.8 | 3.64× faster |
| intp | scalar 1,024 | 297.0 | 81.5 | 3.64× faster |
| fromiter | 1,024 elements | 18,127.0 | 4,974.0 | 3.64× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,200.0 | 1,700.0 | 3.65× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,200.0 | 1,700.0 | 3.65× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,200.0 | 1,700.0 | 3.65× faster |
| Array protocol: iter | 1,024 int64 elements | 32,498.0 | 8,892.2 | 3.65× faster |
| Array protocol: reversed | 1,024 int64 elements | 33,305.0 | 9,087.9 | 3.66× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,390.0 | 925.0 | 3.66× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 1,001.5 | 273.2 | 3.67× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,400.0 | 1,200.0 | 3.67× faster |
| operator.xor | 1,024 elements | 1,239.6 | 338.0 | 3.67× faster |
| Output reuse: less | 8 × 3, float64 | 700.0 | 190.0 | 3.68× faster |
| flatnonzero | 3 elements | 1,028.5 | 278.5 | 3.69× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,810.0 | 490.0 | 3.69× faster |
| cumsum | 1,024 elements | 4,357.0 | 1,178.5 | 3.70× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,213.0 | 327.9 | 3.70× faster |
| distance | 1,024 elements | 2,646.7 | 715.1 | 3.70× faster |
| Output reuse: round | 512 × 3, float64 | 1,650.0 | 445.0 | 3.71× faster |
| bitwise invert | 1,024 elements | 998.6 | 269.2 | 3.71× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 975.3 | 262.7 | 3.71× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 700.0 | 3.71× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,600.0 | 700.0 | 3.71× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 1,400.0 | 3.71× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,600.0 | 700.0 | 3.71× faster |
| flip | 1,024 elements | 540.5 | 145.5 | 3.71× faster |
| ix  | 3 elements | 2,059.9 | 554.2 | 3.72× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 961.7 | 258.7 | 3.72× faster |
| bitwise not | 1,024 elements | 989.0 | 266.0 | 3.72× faster |
| integer operator.add | 1,024 elements, int64 | 1,196.4 | 321.4 | 3.72× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 1,001.8 | 269.1 | 3.72× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,300.0 | 3,300.0 | 3.73× faster |
| int64 | scalar 1,024 | 296.5 | 79.5 | 3.73× faster |
| int64 | scalar 3 | 297.0 | 79.5 | 3.74× faster |
| Output reuse: equal | 8 × 3, float64 | 710.0 | 190.0 | 3.74× faster |
| Output reuse: greater | 8 × 3, float64 | 710.0 | 190.0 | 3.74× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,000.0 | 1,600.0 | 3.75× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 400.0 | 3.75× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 400.0 | 3.75× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 400.0 | 3.75× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,500.0 | 400.0 | 3.75× faster |
| in-place left shift | 1,024 elements | 1,500.0 | 400.0 | 3.75× faster |
| 2D vector addition | indexed row, tuple as left operand | 995.7 | 265.3 | 3.75× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,450.0 | 3,050.0 | 3.75× faster |
| identity | 2 × 2 | 1,689.0 | 449.5 | 3.76× faster |
| invert | 1,024 elements | 1,004.1 | 267.2 | 3.76× faster |
| amax | 1,024 elements | 1,550.2 | 411.8 | 3.76× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 1,005.6 | 267.0 | 3.77× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,044.1 | 277.0 | 3.77× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 999.0 | 264.7 | 3.77× faster |
| trace | 32 × 32 | 1,185.5 | 314.0 | 3.78× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 6,800.0 | 1,800.0 | 3.78× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 3,400.0 | 900.0 | 3.78× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,500.0 | 3,300.0 | 3.79× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,047.5 | 276.0 | 3.80× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,059.7 | 279.0 | 3.80× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,002.5 | 263.9 | 3.80× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,048.7 | 276.0 | 3.80× faster |
| random.rand | 3 elements | 729.0 | 191.0 | 3.82× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,260.0 | 330.0 | 3.82× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 723.8 | 188.6 | 3.84× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,300.0 | 1,900.0 | 3.84× faster |
| Output reuse: right shift | 8 × 3, int64 | 730.0 | 190.0 | 3.84× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 1,300.0 | 3.85× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,500.0 | 650.0 | 3.85× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| Arguments: searchsorted right | 8 elements | 1,080.0 | 280.0 | 3.86× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,036.1 | 268.6 | 3.86× faster |
| eye | 2 × 2 | 1,432.0 | 371.0 | 3.86× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,900.0 | 3,600.0 | 3.86× faster |
| rollaxis | 1 × 3 | 664.5 | 172.0 | 3.86× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,750.0 | 3,300.0 | 3.86× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,700.0 | 440.0 | 3.86× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,600.0 | 3,000.0 | 3.87× faster |
| Arguments: take clip | 8 × 3, float64 | 1,160.0 | 300.0 | 3.87× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,030.7 | 266.3 | 3.87× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,000.0 | 3,100.0 | 3.87× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,200.0 | 310.0 | 3.87× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,200.0 | 1,600.0 | 3.88× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,200.0 | 1,600.0 | 3.88× faster |
| unique: return index | 512 elements | 16,210.0 | 4,180.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,600.0 | 1,700.0 | 3.88× faster |
| arange | 1,024 elements | 776.2 | 199.7 | 3.89× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,046.3 | 268.9 | 3.89× faster |
| stack | 1,024 elements | 3,086.4 | 792.7 | 3.89× faster |
| Output reuse: hypot | 8 × 3, float64 | 740.0 | 190.0 | 3.89× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,300.0 | 2,900.0 | 3.90× faster |
| rollaxis | 16 × 64 | 664.5 | 170.5 | 3.90× faster |
| atleast 2d | 1,024 elements | 795.5 | 204.0 | 3.90× faster |
| 3D vector addition | existing row, tuple as right operand | 765.9 | 196.4 | 3.90× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,380.0 | 610.0 | 3.90× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,500.0 | 3,200.0 | 3.91× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,050.0 | 1,800.0 | 3.92× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,500.0 | 3,700.0 | 3.92× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,450.0 | 370.0 | 3.92× faster |
| clip | 1,024 elements | 2,726.0 | 695.2 | 3.92× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,765.0 | 450.0 | 3.92× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,300.0 | 1,350.0 | 3.93× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,690.0 | 685.0 | 3.93× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,695.0 | 1,450.0 | 3.93× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.0 | 1,400.0 | 3.93× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,400.0 | 2,900.0 | 3.93× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,100.0 | 1,550.0 | 3.94× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,450.0 | 2,400.0 | 3.94× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,300.0 | 1,600.0 | 3.94× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,300.0 | 1,600.0 | 3.94× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,700.0 | 1,700.0 | 3.94× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,000.0 | 3,550.0 | 3.94× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,100.0 | 1,800.0 | 3.94× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 710.0 | 180.0 | 3.94× faster |
| Array protocol: iter | 3 int64 elements | 598.7 | 151.7 | 3.95× faster |
| take | 3 elements | 930.5 | 235.5 | 3.95× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,700.0 | 2,450.0 | 3.96× faster |
| amin | 1,024 elements | 1,549.7 | 391.2 | 3.96× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,260.0 | 570.0 | 3.96× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,100.0 | 3,300.0 | 3.97× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,055.0 | 3,280.0 | 3.98× faster |
| allclose | 1,024 elements | 20,743.5 | 5,210.5 | 3.98× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,460.0 | 1,120.0 | 3.98× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,224.8 | 306.3 | 4.00× faster |
| degrees | 1,024 elements | 1,975.4 | 493.9 | 4.00× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 770.0 | 192.5 | 4.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,800.0 | 1,200.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 9,600.0 | 2,400.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,400.0 | 1,600.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,400.0 | 1,600.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,600.0 | 1,650.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,400.0 | 1,600.0 | 4.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,800.0 | 700.0 | 4.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,200.0 | 300.0 | 4.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,200.0 | 300.0 | 4.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,400.0 | 350.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,200.0 | 300.0 | 4.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,600.0 | 1,400.0 | 4.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,000.0 | 250.0 | 4.00× faster |
| ravel multi index | 3 elements | 1,046.0 | 261.0 | 4.01× faster |
| identity | 32 × 32 | 2,261.5 | 563.5 | 4.01× faster |
| rad2deg | 1,024 elements | 1,989.8 | 495.7 | 4.01× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,100.0 | 3,000.0 | 4.03× faster |
| positive | 1,024 elements | 803.7 | 199.2 | 4.03× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,070.0 | 760.0 | 4.04× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,850.0 | 1,200.0 | 4.04× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 9,300.0 | 2,300.0 | 4.04× faster |
| Output reuse: left shift | 8 × 3, int64 | 730.0 | 180.0 | 4.06× faster |
| 2D vector addition | existing row, tuple as right operand | 726.6 | 179.0 | 4.06× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,050.0 | 3,700.0 | 4.07× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,850.0 | 700.0 | 4.07× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,700.0 | 1,400.0 | 4.07× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 1,400.0 | 4.07× faster |
| Array protocol: contains | 1,024 int64 elements | 2,179.9 | 535.0 | 4.07× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,300.0 | 1,300.0 | 4.08× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 1,300.0 | 4.08× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,900.0 | 1,200.0 | 4.08× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,900.0 | 1,200.0 | 4.08× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,390.0 | 340.0 | 4.09× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,500.0 | 1,100.0 | 4.09× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,500.0 | 3,300.0 | 4.09× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 845.4 | 206.3 | 4.10× faster |
| integer operator.invert | 1,024 elements, int64 | 1,053.9 | 255.7 | 4.12× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,370.0 | 1,060.0 | 4.12× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 3,300.0 | 800.0 | 4.12× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,050.0 | 5,100.0 | 4.13× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,280.0 | 310.0 | 4.13× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,030.0 | 1,460.0 | 4.13× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,735.0 | 420.0 | 4.13× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,200.0 | 2,700.0 | 4.15× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,610.0 | 870.0 | 4.15× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 757.0 | 182.4 | 4.15× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,700.0 | 3,300.0 | 4.15× faster |
| outer | 1,024 elements | 17,253.0 | 4,153.0 | 4.15× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,285.0 | 1,030.0 | 4.16× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,540.0 | 370.0 | 4.16× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,540.0 | 370.0 | 4.16× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,250.0 | 300.0 | 4.17× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,420.0 | 340.0 | 4.18× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 710.0 | 170.0 | 4.18× faster |
| Output reuse: stack | 8 × 3, float64 | 2,715.0 | 650.0 | 4.18× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,600.0 | 1,100.0 | 4.18× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 743.0 | 177.5 | 4.19× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 718.0 | 171.3 | 4.19× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,100.0 | 500.0 | 4.20× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,200.0 | 1,000.0 | 4.20× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,800.0 | 900.0 | 4.22× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 760.0 | 180.0 | 4.22× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,500.0 | 1,300.0 | 4.23× faster |
| cross | 1,024 × 3 | 25,694.5 | 6,071.6 | 4.23× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,845.0 | 2,560.0 | 4.24× faster |
| trace | 1 × 3 | 1,176.5 | 277.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,400.0 | 800.0 | 4.25× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,800.0 | 1,600.0 | 4.25× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,700.0 | 400.0 | 4.25× faster |
| 2D vector subtraction | existing row, tuple as right operand | 737.4 | 173.3 | 4.26× faster |
| meshgrid | two 32-element vectors | 12,314.0 | 2,888.0 | 4.26× faster |
| diff | 1,024 elements | 2,697.0 | 632.0 | 4.27× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,700.0 | 1,100.0 | 4.27× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,700.0 | 1,100.0 | 4.27× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,635.0 | 1,785.0 | 4.28× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 770.0 | 180.0 | 4.28× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,000.0 | 4.30× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,420.0 | 330.0 | 4.30× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,900.0 | 1,600.0 | 4.31× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 739.6 | 171.4 | 4.32× faster |
| integer true divide | 3 elements, int64 | 997.3 | 231.0 | 4.32× faster |
| 3D vector subtraction | existing row, tuple as left operand | 759.7 | 175.9 | 4.32× faster |
| integer divide | 3 elements, int64 | 993.0 | 229.4 | 4.33× faster |
| expand dims | 3 elements | 1,347.0 | 311.0 | 4.33× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,500.0 | 1,500.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,700.0 | 2,700.0 | 4.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 300.0 | 4.33× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 300.0 | 4.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| expand dims | 1,024 elements | 1,350.0 | 311.0 | 4.34× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,100.0 | 4,850.0 | 4.35× faster |
| 2D vector subtraction | existing row, tuple as left operand | 760.7 | 174.6 | 4.36× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 768.3 | 176.3 | 4.36× faster |
| 3D vector subtraction | existing row, tuple as right operand | 773.8 | 177.5 | 4.36× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,800.0 | 1,100.0 | 4.36× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,800.0 | 1,100.0 | 4.36× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,800.0 | 1,100.0 | 4.36× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 20,100.0 | 4,600.0 | 4.37× faster |
| broadcast to | 3 elements | 2,112.5 | 482.0 | 4.38× faster |
| 2D vector unary plus | pre-existing rows | 583.0 | 132.9 | 4.39× faster |
| full | 3 elements | 862.0 | 196.5 | 4.39× faster |
| integer positive | 1,024 elements, int64 | 911.1 | 207.4 | 4.39× faster |
| full like | 3 elements | 1,156.0 | 263.0 | 4.40× faster |
| broadcast to | 1,024 elements | 2,176.0 | 495.0 | 4.40× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 9,345.0 | 2,120.0 | 4.41× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,600.0 | 4,900.0 | 4.41× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,650.0 | 600.0 | 4.42× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,200.0 | 1,400.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,200.0 | 1,400.0 | 4.43× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 3,100.0 | 700.0 | 4.43× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,270.0 | 1,640.0 | 4.43× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 20,400.0 | 4,600.0 | 4.43× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,750.0 | 3,100.0 | 4.44× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,820.0 | 410.0 | 4.44× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 776.7 | 174.9 | 4.44× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 20,900.0 | 4,700.0 | 4.45× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,090.0 | 470.0 | 4.45× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,630.0 | 1,040.0 | 4.45× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,400.0 | 4,800.0 | 4.46× faster |
| 2D vector addition | existing row, tuple as left operand | 761.8 | 170.8 | 4.46× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,250.0 | 1,400.0 | 4.46× faster |
| 3D vector negation | pre-existing rows | 566.8 | 126.6 | 4.48× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,500.0 | 4,800.0 | 4.48× faster |
| copysign | 1,024 elements | 2,672.0 | 596.5 | 4.48× faster |
| vecdot | 3 elements | 766.0 | 171.0 | 4.48× faster |
| around | 1,024 elements | 1,524.5 | 339.0 | 4.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,850.0 | 1,300.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,150.0 | 700.0 | 4.50× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,300.0 | 1,400.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,300.0 | 1,400.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,000.0 | 2,000.0 | 4.50× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,800.0 | 400.0 | 4.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 200.0 | 4.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 900.0 | 200.0 | 4.50× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,100.0 | 4,900.0 | 4.51× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,000.0 | 3,100.0 | 4.52× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,700.0 | 4,800.0 | 4.52× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,900.0 | 1,300.0 | 4.54× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,350.0 | 4,700.0 | 4.54× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,350.0 | 4,700.0 | 4.54× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,090.0 | 460.0 | 4.54× faster |
| 3D vector addition | existing row, tuple as left operand | 799.5 | 175.7 | 4.55× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,150.0 | 1,350.0 | 4.56× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,500.0 | 4,500.0 | 4.56× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,900.0 | 4,800.0 | 4.56× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,740.0 | 600.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,400.0 | 1,400.0 | 4.57× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,400.0 | 1,400.0 | 4.57× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 350.0 | 4.57× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,550.0 | 1,650.0 | 4.58× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,000.0 | 4,800.0 | 4.58× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,500.0 | 1,200.0 | 4.58× faster |
| interp | 3 elements | 949.5 | 206.0 | 4.61× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 650.0 | 4.62× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 650.0 | 4.62× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 9,700.0 | 2,100.0 | 4.62× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 20,800.0 | 4,500.0 | 4.62× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,400.0 | 1,600.0 | 4.62× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,700.0 | 800.0 | 4.62× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,700.0 | 800.0 | 4.62× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 5,550.0 | 1,200.0 | 4.62× faster |
| interp.unordered | 3 elements | 934.5 | 202.0 | 4.63× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,050.0 | 4,550.0 | 4.63× faster |
| isposinf | 1,024 elements | 3,026.0 | 654.0 | 4.63× faster |
| round | 1,024 elements | 1,533.5 | 331.3 | 4.63× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 2,050.0 | 4.63× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,400.0 | 4,400.0 | 4.64× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,500.0 | 1,400.0 | 4.64× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 20,000.0 | 4,300.0 | 4.65× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,400.0 | 4,600.0 | 4.65× faster |
| all | 1,024 elements | 3,254.3 | 698.3 | 4.66× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,200.0 | 900.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,700.0 | 4,650.0 | 4.67× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,800.0 | 2,100.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| stack | 3 elements | 2,342.1 | 501.1 | 4.67× faster |
| Output reuse: var | 512 × 3, float64 | 28,120.0 | 6,015.0 | 4.67× faster |
| broadcast shapes | 3 elements | 1,264.0 | 269.5 | 4.69× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,100.0 | 1,300.0 | 4.69× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,100.0 | 1,300.0 | 4.69× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,100.0 | 1,300.0 | 4.69× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,350.0 | 500.0 | 4.70× faster |
| linalg.det | 32 × 32 | 11,328.5 | 2,405.4 | 4.71× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,460.0 | 310.0 | 4.71× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 20,300.0 | 4,300.0 | 4.72× faster |
| broadcast shapes | 1,024 elements | 1,264.0 | 267.5 | 4.73× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,350.0 | 4,500.0 | 4.74× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,850.0 | 600.0 | 4.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,850.0 | 600.0 | 4.75× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 1,200.0 | 4.75× faster |
| in-place bitwise or | 3 elements | 950.0 | 200.0 | 4.75× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,500.0 | 4,300.0 | 4.77× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,200.0 | 1,300.0 | 4.77× faster |
| matmul | 3 elements | 876.6 | 183.8 | 4.77× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 20,750.0 | 4,350.0 | 4.77× faster |
| prod | 1,024 elements | 2,582.0 | 539.5 | 4.79× faster |
| full like | 1,024 elements | 1,479.0 | 309.0 | 4.79× faster |
| Output reuse: std | 512 × 3, float64 | 29,300.0 | 6,120.0 | 4.79× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,160.0 | 660.0 | 4.79× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,400.0 | 500.0 | 4.80× faster |
| determinant | 32 × 32 | 10,779.0 | 2,244.6 | 4.80× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,850.0 | 800.0 | 4.81× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,700.0 | 4,300.0 | 4.81× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,100.0 | 850.0 | 4.82× faster |
| searchsorted | 1,024 elements | 14,533.5 | 3,013.0 | 4.82× faster |
| where | 3 elements | 981.8 | 203.2 | 4.83× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,300.0 | 1,300.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| flatnonzero | 1,024 elements | 4,717.5 | 966.5 | 4.88× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,400.0 | 1,300.0 | 4.92× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,400.0 | 690.0 | 4.93× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,900.0 | 1,400.0 | 4.93× faster |
| repeat | 3 elements | 915.5 | 185.5 | 4.94× faster |
| searchsorted | 3 elements | 941.0 | 190.5 | 4.94× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,145.0 | 635.0 | 4.95× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,170.0 | 640.0 | 4.95× faster |
| Arguments: var correction | 512 × 3, float64 | 28,590.0 | 5,770.0 | 4.95× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,200.0 | 1,250.0 | 4.96× faster |
| integer operator.positive | 1,024 elements, int64 | 941.7 | 189.5 | 4.97× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,805.0 | 5,795.0 | 4.97× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,945.0 | 2,000.0 | 4.97× faster |
| Arguments: prod dtype | 512 × 3, float64 | 8,115.0 | 1,630.0 | 4.98× faster |
| full | 1,024 elements | 1,211.0 | 242.5 | 4.99× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,000.0 | 1,200.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,000.0 | 1,000.0 | 5.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,000.0 | 800.0 | 5.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,000.0 | 800.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,500.0 | 900.0 | 5.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,000.0 | 200.0 | 5.00× faster |
| in-place mod | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise and | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise and | 1,024 elements | 1,500.0 | 300.0 | 5.00× faster |
| in-place bitwise or | 1,024 elements | 1,500.0 | 300.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise xor | 1,024 elements | 1,500.0 | 300.0 | 5.00× faster |
| in-place left shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place right shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| right shift | 1,024 elements | 1,878.1 | 373.7 | 5.03× faster |
| nonzero | 1,024 elements | 4,411.5 | 875.0 | 5.04× faster |
| Array method: mean | 1,024 elements | 2,608.5 | 517.0 | 5.05× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,835.0 | 5,710.0 | 5.05× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 20,200.0 | 4,000.0 | 5.05× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 20,200.0 | 4,000.0 | 5.05× faster |
| Output reuse: divmod | 512 × 3, float64 | 21,790.0 | 4,310.0 | 5.06× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,550.0 | 700.0 | 5.07× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,630.0 | 5,835.0 | 5.08× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,100.0 | 1,200.0 | 5.08× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,100.0 | 1,200.0 | 5.08× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 7,580.0 | 1,490.0 | 5.09× faster |
| Output reuse: radians | 512 × 3, float64 | 2,700.0 | 530.0 | 5.09× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,200.0 | 1,800.0 | 5.11× faster |
| Output reuse: mean | 512 × 3, float64 | 10,435.0 | 2,040.0 | 5.12× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,920.0 | 5,845.0 | 5.12× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,550.0 | 4,200.0 | 5.13× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,100.0 | 4,100.0 | 5.15× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,200.0 | 1,200.0 | 5.17× faster |
| Array protocol: repr | 1,024 int64 elements | 31,616.0 | 6,116.5 | 5.17× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,800.0 | 1,700.0 | 5.18× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,700.0 | 1,100.0 | 5.18× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,700.0 | 1,100.0 | 5.18× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,600.0 | 500.0 | 5.20× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,600.0 | 500.0 | 5.20× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,850.0 | 1,700.0 | 5.21× faster |
| Output reuse: stack | 512 × 3, float64 | 7,475.0 | 1,430.0 | 5.23× faster |
| Arguments: std correction | 512 × 3, float64 | 29,600.0 | 5,660.0 | 5.23× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 21,450.0 | 4,100.0 | 5.23× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,250.0 | 1,000.0 | 5.25× faster |
| Arguments: unique equal nan | 512 elements | 13,445.0 | 2,550.0 | 5.27× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 550.0 | 5.27× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,100.0 | 4,000.0 | 5.28× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 15,300.0 | 2,900.0 | 5.28× faster |
| sum | 1,024 elements | 1,728.7 | 327.6 | 5.28× faster |
| 2D vector cross product | pre-existing rows | 466.1 | 88.1 | 5.29× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,350.0 | 1,200.0 | 5.29× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,000.0 | 1,700.0 | 5.29× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,650.0 | 500.0 | 5.30× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,650.0 | 500.0 | 5.30× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,600.0 | 300.0 | 5.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,600.0 | 300.0 | 5.33× faster |
| hstack | 1,024 elements | 2,273.1 | 423.5 | 5.37× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,450.0 | 1,200.0 | 5.38× faster |
| integer operator.true divide | 3 elements, int64 | 1,051.3 | 195.4 | 5.38× faster |
| hypot | 1,024 elements | 5,190.1 | 964.4 | 5.38× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,850.0 | 2,200.0 | 5.39× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,200.0 | 1,150.0 | 5.39× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,590.0 | 480.0 | 5.40× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| fabs | 1,024 elements | 2,692.5 | 497.5 | 5.41× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,500.0 | 2,300.0 | 5.43× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,490.0 | 640.0 | 5.45× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,595.0 | 1,755.0 | 5.47× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,200.0 | 950.0 | 5.47× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,850.0 | 520.0 | 5.48× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,170.0 | 760.0 | 5.49× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,750.0 | 500.0 | 5.50× faster |
| zeros like: dtype=bool | 8 elements | 1,210.0 | 220.0 | 5.50× faster |
| argsort | 3 elements, non-monotonic | 1,178.0 | 214.0 | 5.50× faster |
| random.randint | 1,024 elements | 12,485.0 | 2,259.0 | 5.53× faster |
| integer operator.matmul | 3 elements, int64 | 920.5 | 166.1 | 5.54× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,000.0 | 900.0 | 5.56× faster |
| operator.right shift | 1,024 elements | 2,084.7 | 372.8 | 5.59× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,140.0 | 740.0 | 5.59× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,200.0 | 2,180.0 | 5.60× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,050.0 | 900.0 | 5.61× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 14,600.0 | 2,600.0 | 5.62× faster |
| meshgrid | two 3-element vectors | 10,906.0 | 1,938.5 | 5.63× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,700.0 | 300.0 | 5.67× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,700.0 | 300.0 | 5.67× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,700.0 | 300.0 | 5.67× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,700.0 | 300.0 | 5.67× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,700.0 | 300.0 | 5.67× faster |
| Arguments: take clip | 512 × 3, float64 | 6,200.0 | 1,090.0 | 5.69× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,160.0 | 730.0 | 5.70× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,850.0 | 500.0 | 5.70× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,850.0 | 500.0 | 5.70× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,345.0 | 1,100.0 | 5.77× faster |
| interp | 1,024 elements | 7,456.0 | 1,291.5 | 5.77× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,200.0 | 900.0 | 5.78× faster |
| argmin | 3 elements | 1,006.5 | 174.0 | 5.78× faster |
| argmax | 3 elements | 991.0 | 171.0 | 5.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| Array method: sum | 3 elements | 643.5 | 110.9 | 5.80× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 71,920.0 | 12,360.0 | 5.82× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 61,670.0 | 10,590.0 | 5.82× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,740.0 | 985.0 | 5.83× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,750.0 | 1,500.0 | 5.83× faster |
| left shift | 1,024 elements | 1,577.2 | 270.1 | 5.84× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,300.0 | 900.0 | 5.89× faster |
| split | 1,024 elements | 6,926.5 | 1,170.0 | 5.92× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 15,400.0 | 2,600.0 | 5.92× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,600.0 | 1,450.0 | 5.93× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 72,530.0 | 12,170.0 | 5.96× faster |
| array split | 1,024 elements | 6,285.0 | 1,051.0 | 5.98× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 900.0 | 6.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,400.0 | 400.0 | 6.00× faster |
| Array method: mean | 3 elements | 2,149.0 | 357.5 | 6.01× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 15,700.0 | 2,600.0 | 6.04× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,300.0 | 710.0 | 6.06× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,100.0 | 1,500.0 | 6.07× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 15,800.0 | 2,600.0 | 6.08× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 19,450.0 | 3,200.0 | 6.08× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 27,750.0 | 4,550.0 | 6.10× faster |
| split | 3 elements | 6,054.5 | 989.0 | 6.12× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,970.0 | 970.0 | 6.15× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 15,450.0 | 2,500.0 | 6.18× faster |
| Output reuse: copysign | 512 × 3, float64 | 3,790.0 | 610.0 | 6.21× faster |
| Array method: all | 3 elements | 1,329.3 | 213.1 | 6.24× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 15,600.0 | 2,500.0 | 6.24× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,000.0 | 800.0 | 6.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 400.0 | 6.25× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 15,650.0 | 2,500.0 | 6.26× faster |
| Output reuse: hypot | 512 × 3, float64 | 7,530.0 | 1,200.0 | 6.28× faster |
| Arguments: sort descending | 512 × 3, float64 | 13,310.0 | 2,120.0 | 6.28× faster |
| argwhere | 1,024 elements | 7,222.6 | 1,150.3 | 6.28× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 66,700.0 | 10,610.0 | 6.29× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,295.0 | 1,000.0 | 6.29× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 23,300.0 | 3,700.0 | 6.30× faster |
| array split | 3 elements | 5,624.5 | 890.0 | 6.32× faster |
| zeros like: dtype=bool | 512 elements | 1,265.0 | 200.0 | 6.33× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 17,100.0 | 2,700.0 | 6.33× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,040.0 | 480.0 | 6.33× faster |
| operator.matmul | 3 elements | 823.0 | 129.5 | 6.36× faster |
| take | 1,024 elements | 4,389.0 | 690.0 | 6.36× faster |
| operator.left shift | 1,024 elements | 1,703.5 | 267.5 | 6.37× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 800.0 | 6.38× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 800.0 | 6.38× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,530.0 | 240.0 | 6.38× faster |
| around | 3 elements | 1,103.5 | 172.5 | 6.40× faster |
| deg2rad | 1,024 elements | 1,976.1 | 308.3 | 6.41× faster |
| zeros like: dtype=int | 8 elements | 1,220.0 | 190.0 | 6.42× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 16,700.0 | 2,600.0 | 6.42× faster |
| Arguments: argsort descending | 512 × 3, float64 | 13,010.0 | 2,025.0 | 6.42× faster |
| radians | 1,024 elements | 2,117.7 | 328.2 | 6.45× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,000.0 | 1,700.0 | 6.47× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 400.0 | 6.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 400.0 | 6.50× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,100.0 | 1,400.0 | 6.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 400.0 | 6.50× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,135.0 | 940.0 | 6.53× faster |
| Output reuse: amax | 8 × 3, float64 | 2,220.0 | 340.0 | 6.53× faster |
| Output reuse: amin | 8 × 3, float64 | 2,230.0 | 340.0 | 6.56× faster |
| Output reuse: round | 8 × 3, float64 | 1,120.0 | 170.0 | 6.59× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,120.0 | 170.0 | 6.59× faster |
| ones | 1,024 elements | 1,196.1 | 181.3 | 6.60× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,500.0 | 2,800.0 | 6.61× faster |
| Output reuse: nanmax | 512 × 3, float64 | 20,230.0 | 3,060.0 | 6.61× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,390.0 | 2,780.0 | 6.62× faster |
| Output reuse: nanmin | 512 × 3, float64 | 20,390.0 | 3,080.0 | 6.62× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 800.0 | 6.62× faster |
| nansum | 1,024 elements, finite/NaN | 9,920.5 | 1,495.5 | 6.63× faster |
| zeros like: dtype=int | 512 elements | 1,430.0 | 215.0 | 6.65× faster |
| array | 1,024 elements | 36,139.0 | 5,420.2 | 6.67× faster |
| ravel multi index | 1,024 elements | 5,711.0 | 852.0 | 6.70× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 18,100.0 | 2,700.0 | 6.70× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 16,900.0 | 2,500.0 | 6.76× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,260.0 | 480.0 | 6.79× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,605.0 | 530.0 | 6.80× faster |
| zeros like: dtype=float | 8 elements | 1,225.0 | 180.0 | 6.81× faster |
| Array method: any | 1,024 elements | 2,532.5 | 370.5 | 6.84× faster |
| prod | 3 elements | 1,364.5 | 198.5 | 6.87× faster |
| unique: return index, return counts, return inverse | 512 elements | 31,810.0 | 4,620.0 | 6.89× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,170.0 | 460.0 | 6.89× faster |
| Arguments: unique options | 512 elements | 33,105.0 | 4,775.0 | 6.93× faster |
| Output reuse: prod | 512 × 3, float64 | 6,450.0 | 930.0 | 6.94× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,365.0 | 910.0 | 6.99× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| unique with inverse indices | 512 elements, int64, reversed | 25,950.0 | 3,700.0 | 7.01× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,525.0 | 360.0 | 7.01× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,050.0 | 1,000.0 | 7.05× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,680.0 | 660.0 | 7.09× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,100.0 | 1,000.0 | 7.10× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,100.0 | 1,000.0 | 7.10× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,565.0 | 640.0 | 7.13× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,570.0 | 220.0 | 7.14× faster |
| ones like | 3 elements | 1,336.5 | 187.0 | 7.15× faster |
| zeros like: dtype=float | 512 elements | 1,430.0 | 200.0 | 7.15× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 18,000.0 | 2,500.0 | 7.20× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,200.0 | 1,000.0 | 7.20× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,700.0 | 650.0 | 7.23× faster |
| Output reuse: argmin | 512 × 3, float64 | 6,015.0 | 830.0 | 7.25× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,960.0 | 270.0 | 7.26× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,720.0 | 650.0 | 7.26× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,200.0 | 440.0 | 7.27× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,400.0 | 880.0 | 7.27× faster |
| inner | 3 elements | 846.0 | 116.0 | 7.29× faster |
| Output reuse: sum | 8 × 3, float64 | 2,050.0 | 280.0 | 7.32× faster |
| indices | 2 × 2 | 2,441.5 | 332.0 | 7.35× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,080.0 | 280.0 | 7.43× faster |
| sin | 1,024 elements | 4,157.2 | 558.5 | 7.44× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,450.0 | 1,000.0 | 7.45× faster |
| ones like | 1,024 elements | 1,774.0 | 237.5 | 7.47× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,000.0 | 400.0 | 7.50× faster |
| Output reuse: prod | 8 × 3, float64 | 1,960.0 | 260.0 | 7.54× faster |
| cos | 1,024 elements | 4,166.5 | 551.3 | 7.56× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,400.0 | 1,900.0 | 7.58× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,820.0 | 240.0 | 7.58× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,665.0 | 615.0 | 7.59× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,050.0 | 400.0 | 7.62× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,060.0 | 925.0 | 7.63× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,600.0 | 600.0 | 7.67× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,600.0 | 600.0 | 7.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,300.0 | 300.0 | 7.67× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,600.0 | 3,200.0 | 7.69× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 350.0 | 7.71× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,100.0 | 400.0 | 7.75× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 312,565.0 | 40,200.0 | 7.78× faster |
| Arguments: interp period | 8 elements | 10,860.0 | 1,390.0 | 7.81× faster |
| mean | 1,024 elements | 3,128.5 | 397.5 | 7.87× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,150.0 | 400.0 | 7.88× faster |
| ones | 3 elements | 932.6 | 117.6 | 7.93× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 23,000.0 | 2,900.0 | 7.93× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 24,600.0 | 3,100.0 | 7.94× faster |
| round | 3 elements | 1,177.5 | 147.6 | 7.98× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,400.0 | 300.0 | 8.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,400.0 | 300.0 | 8.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 300.0 | 8.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,400.0 | 300.0 | 8.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,400.0 | 300.0 | 8.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 14,400.0 | 1,800.0 | 8.00× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 24,000.0 | 3,000.0 | 8.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,200.0 | 400.0 | 8.00× faster |
| zeros like | 1,024 elements | 1,573.1 | 194.9 | 8.07× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,058.0 | 2,482.0 | 8.08× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 23,986.5 | 2,957.5 | 8.11× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 25,200.0 | 3,100.0 | 8.13× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,300.0 | 405.0 | 8.15× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,450.0 | 300.0 | 8.17× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,560.0 | 190.0 | 8.21× faster |
| cumsum | 3 elements | 1,636.5 | 198.5 | 8.24× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 400.0 | 8.25× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,900.0 | 230.0 | 8.26× faster |
| random.uniform | 3 elements | 2,057.5 | 248.0 | 8.30× faster |
| outer | 3 elements | 2,280.5 | 274.5 | 8.31× faster |
| Output reuse: floor divide | 512 × 3, float64 | 23,830.0 | 2,860.0 | 8.33× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| Output reuse: take | 8 × 3, float64 | 1,750.0 | 210.0 | 8.33× faster |
| 3D vector dot product | pre-existing rows | 687.7 | 82.4 | 8.35× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,100.0 | 250.0 | 8.40× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,790.0 | 570.0 | 8.40× faster |
| ptp | 3 elements | 2,469.5 | 292.5 | 8.44× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,235.0 | 620.0 | 8.44× faster |
| linspace | 1,024 elements | 6,008.8 | 708.8 | 8.48× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 400.0 | 8.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,550.0 | 300.0 | 8.50× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,700.0 | 200.0 | 8.50× faster |
| Output reuse: all | 8 × 3, float64 | 2,140.0 | 250.0 | 8.56× faster |
| unique: return index | 8 elements | 5,330.0 | 620.0 | 8.60× faster |
| dot | 3 elements | 686.7 | 79.8 | 8.61× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,450.0 | 400.0 | 8.62× faster |
| 2D vector dot product | pre-existing rows | 703.0 | 81.4 | 8.64× faster |
| clip | 3 elements | 2,048.5 | 237.0 | 8.64× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,600.0 | 300.0 | 8.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,600.0 | 300.0 | 8.67× faster |
| isneginf | 3 elements | 1,504.0 | 173.0 | 8.69× faster |
| diagflat | 32 elements | 4,449.5 | 506.5 | 8.78× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 27,975.0 | 3,180.0 | 8.80× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,410.0 | 160.0 | 8.81× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,650.0 | 300.0 | 8.83× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,650.0 | 300.0 | 8.83× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,860.0 | 210.0 | 8.86× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,150.0 | 580.0 | 8.88× faster |
| repeat | 1,024 elements | 6,544.5 | 734.0 | 8.92× faster |
| any | 3 elements | 2,236.5 | 250.0 | 8.95× faster |
| cumprod | 3 elements | 1,424.6 | 158.9 | 8.97× faster |
| tile | 1,024 elements | 3,144.5 | 350.0 | 8.98× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,700.0 | 300.0 | 9.00× faster |
| hstack | 3 elements | 1,632.6 | 179.7 | 9.09× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,750.0 | 300.0 | 9.17× faster |
| linspace: dtype=int64 | 8 samples | 6,200.0 | 670.0 | 9.25× faster |
| zeros like | 3 elements | 1,252.7 | 134.9 | 9.29× faster |
| interp.periodic | 3 elements | 11,593.5 | 1,246.0 | 9.30× faster |
| amin | 3 elements | 1,288.5 | 138.4 | 9.31× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 300.0 | 9.33× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,800.0 | 300.0 | 9.33× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,220.0 | 550.0 | 9.49× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,800.0 | 400.0 | 9.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,850.0 | 300.0 | 9.50× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,800.0 | 400.0 | 9.50× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,800.0 | 400.0 | 9.50× faster |
| Output reuse: take | 512 × 3, float64 | 6,015.0 | 630.0 | 9.55× faster |
| amax | 3 elements | 1,310.5 | 136.9 | 9.57× faster |
| sum | 3 elements | 1,306.1 | 135.4 | 9.65× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 300.0 | 9.67× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 300.0 | 9.67× faster |
| Output reuse: any | 8 × 3, float64 | 2,320.0 | 240.0 | 9.67× faster |
| var | 1,024 elements | 10,802.0 | 1,104.5 | 9.78× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,330.0 | 540.0 | 9.87× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,560.0 | 460.0 | 9.91× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 19,075.0 | 1,920.0 | 9.93× faster |
| std | 1,024 elements | 11,513.5 | 1,154.5 | 9.97× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 19,170.0 | 1,910.0 | 10.04× faster |
| diagflat | 3 elements | 4,055.0 | 404.0 | 10.04× faster |
| linspace: dtype=float64 | 8 samples | 5,430.0 | 540.0 | 10.06× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 25,200.0 | 2,500.0 | 10.08× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,235.0 | 220.0 | 10.16× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 20,565.0 | 2,010.0 | 10.23× faster |
| Output reuse: all | 512 × 3, float64 | 9,755.0 | 950.0 | 10.27× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 24,700.0 | 2,400.0 | 10.29× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,965.0 | 190.0 | 10.34× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,315.0 | 610.0 | 10.35× faster |
| tan | 1,024 elements | 6,161.3 | 594.2 | 10.37× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,875.0 | 270.0 | 10.65× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 54,570.0 | 5,120.0 | 10.66× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,175.0 | 390.0 | 10.71× faster |
| arccos | 1,024 elements | 6,382.7 | 594.7 | 10.73× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,110.0 | 380.0 | 10.82× faster |
| unique: axis=0, return counts | 512 × 2 | 223,535.0 | 20,530.0 | 10.89× faster |
| linspace: dtype=bool | 8 samples | 5,705.0 | 520.0 | 10.97× faster |
| squared length | 3 elements | 763.8 | 69.5 | 10.99× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 54,375.0 | 4,910.0 | 11.07× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,520.0 | 5,530.0 | 11.12× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 58,380.0 | 5,200.0 | 11.23× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,800.0 | 160.0 | 11.25× faster |
| isposinf | 3 elements | 1,995.0 | 177.0 | 11.27× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,730.0 | 5,290.0 | 11.29× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 58,510.0 | 5,170.0 | 11.32× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 52,100.0 | 4,600.0 | 11.33× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 57,775.0 | 5,055.0 | 11.43× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 57,605.0 | 5,020.0 | 11.48× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 51,700.0 | 4,500.0 | 11.49× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,900.0 | 1,100.0 | 11.73× faster |
| mean | 3 elements | 2,611.5 | 222.5 | 11.74× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 400.0 | 11.75× faster |
| linspace: endpoint=False | 8 samples | 4,470.0 | 380.0 | 11.76× faster |
| nansum | 3 elements, finite/NaN | 4,326.0 | 367.5 | 11.77× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,000.0 | 1,100.0 | 11.82× faster |
| linspace: retstep=True | 8 samples | 4,850.0 | 410.0 | 11.83× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,435.0 | 290.0 | 11.84× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,490.0 | 210.0 | 11.86× faster |
| unique: axis=0, return index | 512 × 2 | 244,090.0 | 20,490.0 | 11.91× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,385.0 | 280.0 | 12.09× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,300.0 | 1,100.0 | 12.09× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,350.0 | 1,100.0 | 12.14× faster |
| unique with inverse indices | 512 elements, float64, reversed | 25,600.0 | 2,100.0 | 12.19× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,900.0 | 400.0 | 12.25× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 12,250.0 | 1,000.0 | 12.25× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 261,815.0 | 21,275.0 | 12.31× faster |
| 2D vector squared length | pre-existing rows | 871.8 | 70.6 | 12.35× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 23,600.0 | 1,900.0 | 12.42× faster |
| unravel index | 1,024 elements | 14,266.0 | 1,130.5 | 12.62× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,955.0 | 550.0 | 12.65× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,500.0 | 1,300.0 | 12.69× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,050.0 | 1,100.0 | 12.77× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,200.0 | 1,100.0 | 12.91× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,800.0 | 1,300.0 | 12.92× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,200.0 | 400.0 | 13.00× faster |
| tile | 3 elements | 2,516.0 | 193.0 | 13.04× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,600.0 | 350.0 | 13.14× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 23,700.0 | 1,800.0 | 13.17× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,515.0 | 260.0 | 13.52× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 12,200.0 | 900.0 | 13.56× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,100.0 | 300.0 | 13.67× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,710.0 | 270.0 | 13.74× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 23,400.0 | 1,700.0 | 13.76× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 16,200.0 | 1,175.0 | 13.79× faster |
| all | 3 elements | 2,088.8 | 150.9 | 13.84× faster |
| 3D vector distance | pre-existing rows | 1,974.6 | 141.1 | 13.99× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,000.0 | 1,000.0 | 14.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,100.0 | 1,000.0 | 14.10× faster |
| 2D vector distance | pre-existing rows | 1,964.0 | 138.8 | 14.15× faster |
| any | 1,024 elements | 3,591.0 | 249.5 | 14.39× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,760.0 | 190.0 | 14.53× faster |
| mean method: out | 512 × 4 × 3, float64 | 57,755.0 | 3,940.0 | 14.66× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 300.0 | 14.67× faster |
| random.seed | seed value | 1,552.0 | 105.5 | 14.71× faster |
| linalg.norm | 3 elements | 1,322.8 | 89.9 | 14.71× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 16,200.0 | 1,100.0 | 14.73× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,900.0 | 400.0 | 14.75× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,900.0 | 400.0 | 14.75× faster |
| linspace: array endpoints, axis=1 | 512 samples | 25,415.0 | 1,720.0 | 14.78× faster |
| squared distance | 3 elements | 1,292.1 | 87.4 | 14.78× faster |
| random.randint | 3 elements | 4,893.0 | 330.5 | 14.80× faster |
| distance | 3 elements | 1,991.6 | 134.4 | 14.82× faster |
| argwhere | 3 elements | 2,312.9 | 155.2 | 14.90× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 16,500.0 | 1,100.0 | 15.00× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,500.0 | 300.0 | 15.00× faster |
| roll | 1,024 elements | 8,390.5 | 554.0 | 15.15× faster |
| 2D vector length (norm) | pre-existing rows | 1,401.0 | 92.2 | 15.20× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 58,065.0 | 3,820.0 | 15.20× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,100.0 | 400.0 | 15.25× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,200.0 | 400.0 | 15.50× faster |
| mean function: out | 512 × 4 × 3, float64 | 59,020.0 | 3,780.0 | 15.61× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,500.0 | 800.0 | 15.62× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 300.0 | 15.67× faster |
| Output reuse: var | 8 × 3, float64 | 10,660.0 | 680.0 | 15.68× faster |
| determinant | 3 × 3 | 2,792.3 | 177.8 | 15.70× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 59,205.0 | 3,760.0 | 15.75× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,600.0 | 800.0 | 15.75× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,600.0 | 800.0 | 15.75× faster |
| 2D vector squared distance | pre-existing rows | 1,372.5 | 86.5 | 15.87× faster |
| Output reuse: mean | 8 × 3, float64 | 4,485.0 | 280.0 | 16.02× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,000.0 | 800.0 | 16.25× faster |
| 3D vector squared distance | pre-existing rows | 1,465.0 | 88.9 | 16.48× faster |
| roll | 3 elements | 7,404.5 | 449.0 | 16.49× faster |
| Output reuse: ptp | 512 × 3, float64 | 31,290.0 | 1,880.0 | 16.64× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,000.0 | 300.0 | 16.67× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,530.0 | 210.0 | 16.81× faster |
| linalg.det | 3 × 3 | 3,063.4 | 179.6 | 17.06× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,650.0 | 800.0 | 17.06× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,700.0 | 800.0 | 17.12× faster |
| in-place mod | 1,024 elements | 8,700.0 | 500.0 | 17.40× faster |
| normalize | 3 elements | 2,203.6 | 125.4 | 17.57× faster |
| unique | 1,024 elements | 15,524.0 | 876.1 | 17.72× faster |
| unique: return counts | 8 elements | 9,350.0 | 520.0 | 17.98× faster |
| 3D vector squared length | pre-existing rows | 1,310.3 | 72.5 | 18.07× faster |
| nanmax | 3 elements, finite/NaN | 2,637.0 | 145.0 | 18.19× faster |
| Output reuse: any | 512 × 3, float64 | 9,285.0 | 510.0 | 18.21× faster |
| Output reuse: std | 8 × 3, float64 | 11,470.0 | 630.0 | 18.21× faster |
| nanmin | 3 elements, finite/NaN | 2,732.0 | 148.5 | 18.40× faster |
| 3D vector normalization | pre-existing rows | 2,422.4 | 129.9 | 18.65× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,200.0 | 700.0 | 18.86× faster |
| 2D vector normalization | pre-existing rows | 2,432.4 | 128.2 | 18.97× faster |
| 3D vector length (norm) | pre-existing rows | 1,784.2 | 93.6 | 19.06× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,500.0 | 600.0 | 19.17× faster |
| sum function: out | 512 × 4 × 3, float64 | 55,480.0 | 2,880.0 | 19.26× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,700.0 | 700.0 | 19.57× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,040.0 | 560.0 | 19.71× faster |
| linspace: array endpoints, axis=1 | 8 samples | 15,235.0 | 770.0 | 19.79× faster |
| unique with inverse indices | 8 elements, int64, reversed | 11,900.0 | 600.0 | 19.83× faster |
| linspace | 3 elements | 4,749.7 | 238.4 | 19.92× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 71,765.0 | 3,585.0 | 20.02× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,050.0 | 600.0 | 20.08× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,100.0 | 600.0 | 20.17× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 14,180.0 | 690.0 | 20.55× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,615.0 | 270.0 | 20.80× faster |
| unique: return index, return counts, return inverse | 8 elements | 17,885.0 | 860.0 | 20.80× faster |
| Arguments: unique equal nan | 8 elements | 9,605.0 | 450.0 | 21.34× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,510.0 | 210.0 | 21.48× faster |
| Arguments: var correction | 8 × 3, float64 | 10,960.0 | 510.0 | 21.49× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,900.0 | 600.0 | 21.50× faster |
| sum method: out | 512 × 4 × 3, float64 | 54,240.0 | 2,495.0 | 21.74× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 54,145.0 | 2,490.0 | 21.74× faster |
| unique with inverse indices | 8 elements, float64, reversed | 13,200.0 | 600.0 | 22.00× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 80,215.0 | 3,585.0 | 22.38× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 73,280.0 | 3,270.0 | 22.41× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 13,450.0 | 600.0 | 22.42× faster |
| Arguments: unique options | 8 elements | 18,065.0 | 800.0 | 22.58× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 55,945.0 | 2,410.0 | 23.21× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 79,570.0 | 3,325.0 | 23.93× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,050.0 | 500.0 | 24.10× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,860.0 | 490.0 | 24.20× faster |
| Array protocol: contains | 3 int64 elements | 1,666.3 | 68.4 | 24.36× faster |
| Arguments: var dtype | 8 × 3, float64 | 11,060.0 | 450.0 | 24.58× faster |
| Arguments: std correction | 8 × 3, float64 | 11,515.0 | 450.0 | 25.59× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,740.0 | 440.0 | 26.68× faster |
| unique | 3 elements | 8,700.0 | 307.7 | 28.27× faster |
| isclose | 3 elements | 14,038.0 | 399.5 | 35.14× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 41,825.0 | 960.0 | 43.57× faster |
| std | 3 elements | 9,533.0 | 203.5 | 46.85× faster |
| unique: axis=0, return index | 8 × 2 | 31,635.0 | 650.0 | 48.67× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 48,875.0 | 900.0 | 54.31× faster |
| unique: axis=0, return counts | 8 × 2 | 37,820.0 | 650.0 | 58.18× faster |
| var | 3 elements | 8,942.5 | 149.5 | 59.82× faster |
| allclose | 3 elements | 16,081.5 | 247.5 | 64.98× faster |
| 3D vector cross product | pre-existing rows | 17,052.5 | 139.3 | 122.42× faster |
| cross | 3 elements | 16,763.0 | 135.4 | 123.80× faster |
| Array protocol: repr | 3 int64 elements | 20,842.5 | 103.0 | 202.35× faster |
| coplanar | 4 points | 24,139.0 | 77.5 | 311.47× faster |
| coplanar | 1,024 points | 1,409,025.0 | 2,154.5 | 653.99× faster |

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
