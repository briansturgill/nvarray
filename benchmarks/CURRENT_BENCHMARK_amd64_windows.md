# nvarray full benchmark (amd64, windows)

**2026-12-16 09:24 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1992/1997**
Median nvarray vs NumPy: **3.60× faster** · Average nvarray vs NumPy: **5.89× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| ascontiguousarray **NumPy wins** | 3 elements | 102.5 | 106.0 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 102.5 | 106.0 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 102.5 | 105.0 | 1.02× slower |
| asarray **NumPy wins** | 3 elements | 102.0 | 104.0 | 1.02× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 56.8 | 57.3 | 1.01× slower |
| Array protocol: len | 3 int64 elements | 56.7 | 56.4 | 1.01× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 22,005.0 | 21,380.0 | 1.03× faster |
| Output reuse: power | 512 × 3, float64 | 30,420.0 | 29,520.0 | 1.03× faster |
| Array method: tobytes | 3 elements | 111.9 | 108.0 | 1.04× faster |
| Output reuse: log2 | 512 × 3, float64 | 14,700.0 | 14,100.0 | 1.04× faster |
| Output reuse: expm1 | 512 × 3, float64 | 10,090.0 | 9,640.0 | 1.05× faster |
| Array method: tobytes | 1,024 elements | 292.1 | 278.6 | 1.05× faster |
| Output reuse: arcsin | 512 × 3, float64 | 10,715.0 | 10,180.0 | 1.05× faster |
| Arguments: array copy | 512 × 3, float64 | 170.0 | 160.0 | 1.06× faster |
| Output reuse: tan | 512 × 3, float64 | 7,100.0 | 6,680.0 | 1.06× faster |
| Array method: tolist | 1,024 elements | 19,915.5 | 18,731.0 | 1.06× faster |
| Arguments: asarray copy | 512 × 3, float64 | 160.0 | 150.0 | 1.07× faster |
| log1p | 1,024 elements | 8,364.5 | 7,746.0 | 1.08× faster |
| Output reuse: arccos | 512 × 3, float64 | 10,200.0 | 9,425.0 | 1.08× faster |
| Output reuse: log10 | 512 × 3, float64 | 9,480.0 | 8,675.0 | 1.09× faster |
| Output reuse: log | 512 × 3, float64 | 8,905.0 | 8,100.0 | 1.10× faster |
| log10 | 1,024 elements | 6,366.5 | 5,784.0 | 1.10× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 125,274.0 | 113,090.0 | 1.11× faster |
| Array method: tolist | 3 elements | 155.2 | 140.0 | 1.11× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,220.0 | 11,020.0 | 1.11× faster |
| expm1 | 1,024 elements | 8,728.0 | 7,832.0 | 1.11× faster |
| Output reuse: sinh | 512 × 3, float64 | 14,500.0 | 13,010.0 | 1.11× faster |
| log2 | 1,024 elements | 10,677.0 | 9,494.0 | 1.12× faster |
| arcsinh | 1,024 elements | 28,096.0 | 24,935.5 | 1.13× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 110,570.5 | 97,651.0 | 1.13× faster |
| sinh | 1,024 elements | 12,396.5 | 10,861.0 | 1.14× faster |
| sin out | 512 elements | 3,170.0 | 2,760.0 | 1.15× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 3,138.1 | 2,725.0 | 1.15× faster |
| exp | 1,024 elements | 7,860.0 | 6,698.5 | 1.17× faster |
| log | 1,024 elements | 6,350.5 | 5,386.0 | 1.18× faster |
| arcsin | 1,024 elements | 9,642.5 | 8,176.0 | 1.18× faster |
| Array protocol: reversed | 3 int64 elements | 373.5 | 316.2 | 1.18× faster |
| Arguments: asarray copy | 8 × 3, float64 | 180.0 | 150.0 | 1.20× faster |
| Arguments: astype copy | 512 × 3, float64 | 180.0 | 150.0 | 1.20× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 35,060.0 | 29,010.0 | 1.21× faster |
| Output reuse: exp | 512 × 3, float64 | 9,430.0 | 7,780.0 | 1.21× faster |
| Output reuse: cos | 512 × 3, float64 | 5,240.0 | 4,295.0 | 1.22× faster |
| Array method: reshape | 1,024 elements | 247.3 | 200.6 | 1.23× faster |
| arctan2 | 1,024 elements | 19,688.0 | 15,964.0 | 1.23× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 105,435.5 | 85,241.5 | 1.24× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,600.0 | 2,100.0 | 1.24× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,800.0 | 1,440.0 | 1.25× faster |
| arctan | 1,024 elements | 8,655.0 | 6,903.5 | 1.25× faster |
| Array method: transpose | 1,024 elements | 388.0 | 308.0 | 1.26× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,400.0 | 1,100.0 | 1.27× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,400.0 | 1,100.0 | 1.27× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 208.0 | 163.0 | 1.28× faster |
| Arguments: array copy | 8 × 3, float64 | 200.0 | 155.0 | 1.29× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 16,625.0 | 12,830.0 | 1.30× faster |
| Output reuse: arctan | 512 × 3, float64 | 10,665.0 | 8,035.0 | 1.33× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 3,200.0 | 2,400.0 | 1.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 200.0 | 150.0 | 1.33× faster |
| Output reuse: sin | 512 × 3, float64 | 5,640.0 | 4,210.0 | 1.34× faster |
| vector norm: ord=3, axis=0 | 512 elements | 16,990.0 | 12,490.0 | 1.36× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,831.2 | 2,814.6 | 1.36× faster |
| Array method: reshape | 3 elements | 246.9 | 179.3 | 1.38× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 82,974.5 | 59,826.5 | 1.39× faster |
| Output reuse: trunc | 512 × 3, float64 | 1,010.0 | 720.0 | 1.40× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 970.0 | 680.0 | 1.43× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| Array method: tolist.rows | 3 × 3 float64 | 323.0 | 226.0 | 1.43× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 750.0 | 1.47× faster |
| Arguments: bincount weights | 512 elements | 1,370.0 | 930.0 | 1.47× faster |
| Output reuse: floor | 512 × 3, float64 | 1,010.0 | 680.0 | 1.49× faster |
| Output reuse: ceil | 512 × 3, float64 | 1,010.0 | 680.0 | 1.49× faster |
| float64 | scalar 3 | 153.0 | 102.5 | 1.49× faster |
| sqrt | 1,024 elements | 1,755.8 | 1,172.6 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| float64 | scalar 1,024 | 154.0 | 102.0 | 1.51× faster |
| power | 3 elements | 542.7 | 358.0 | 1.52× faster |
| Array method: transpose | 3 elements | 356.5 | 234.0 | 1.52× faster |
| add | 3 elements | 593.7 | 382.4 | 1.55× faster |
| in-place floor divide | 1,024 elements | 2,800.0 | 1,800.0 | 1.56× faster |
| pow | 3 elements | 557.5 | 358.2 | 1.56× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| iterable | 3 elements | 176.0 | 112.0 | 1.57× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| Output reuse: log2 | 8 × 3, float64 | 710.0 | 440.0 | 1.61× faster |
| sqrt out | 512 elements | 890.0 | 550.0 | 1.62× faster |
| Output reuse: sinh | 8 × 3, float64 | 700.0 | 430.0 | 1.63× faster |
| floor | 1,024 elements | 813.8 | 499.4 | 1.63× faster |
| Output reuse: divide | 512 × 3, float64 | 1,780.0 | 1,090.0 | 1.63× faster |
| mod | 3 elements | 507.9 | 310.9 | 1.63× faster |
| Output reuse: log1p | 8 × 3, float64 | 670.0 | 410.0 | 1.63× faster |
| fmin | 1,024 elements | 971.5 | 594.0 | 1.64× faster |
| fmax | 1,024 elements | 982.0 | 600.0 | 1.64× faster |
| remainder | 3 elements | 518.8 | 315.5 | 1.64× faster |
| trunc | 3 elements | 641.0 | 389.5 | 1.65× faster |
| trunc | 1,024 elements | 1,186.0 | 719.5 | 1.65× faster |
| Output reuse: signbit | 512 × 3, float64 | 810.0 | 490.0 | 1.65× faster |
| maximum | 1,024 elements | 869.3 | 523.9 | 1.66× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 2,000.0 | 1,200.0 | 1.67× faster |
| Array method: ravel | 3 elements | 169.3 | 100.6 | 1.68× faster |
| Arguments: empty like shape | 512 × 3, float64 | 540.0 | 320.0 | 1.69× faster |
| ceil | 1,024 elements | 843.9 | 499.8 | 1.69× faster |
| Output reuse: arcsin | 8 × 3, float64 | 660.0 | 390.0 | 1.69× faster |
| fmin.different | 1,024 elements | 936.0 | 549.5 | 1.70× faster |
| Array protocol: pickle | 1,024 int64 elements | 7,796.6 | 4,574.7 | 1.70× faster |
| isfinite | 1,024 elements | 829.0 | 485.5 | 1.71× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,892.5 | 2,861.1 | 1.71× faster |
| Output reuse: expm1 | 8 × 3, float64 | 650.0 | 380.0 | 1.71× faster |
| Array method: ravel | 1,024 elements | 169.6 | 98.7 | 1.72× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 4,500.0 | 2,600.0 | 1.73× faster |
| integer true divide | 1,024 elements, int64 | 2,997.0 | 1,727.5 | 1.73× faster |
| subtract | 3 elements | 503.0 | 288.0 | 1.75× faster |
| multiply | 3 elements | 501.3 | 287.0 | 1.75× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 2,100.0 | 1,200.0 | 1.75× faster |
| Output reuse: log10 | 8 × 3, float64 | 630.0 | 360.0 | 1.75× faster |
| empty | 3 elements | 253.1 | 144.6 | 1.75× faster |
| Output reuse: clip | 512 × 3, float64 | 3,355.0 | 1,915.0 | 1.75× faster |
| zeros | 3 elements | 214.6 | 122.4 | 1.75× faster |
| Arguments: empty like shape | 8 × 3, float64 | 530.0 | 300.0 | 1.77× faster |
| integer abs | 1,024 elements, int64 | 1,216.3 | 687.7 | 1.77× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,600.0 | 2,600.0 | 1.77× faster |
| divide | 1,024 elements | 1,512.3 | 854.6 | 1.77× faster |
| nvarray | 3 elements | 258.4 | 145.6 | 1.77× faster |
| zeros | 1,024 elements | 369.0 | 207.8 | 1.78× faster |
| integer absolute | 1,024 elements, int64 | 1,201.0 | 672.5 | 1.79× faster |
| Output reuse: exp | 8 × 3, float64 | 610.0 | 340.0 | 1.79× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,800.0 | 1,000.0 | 1.80× faster |
| Output reuse: log | 8 × 3, float64 | 630.0 | 350.0 | 1.80× faster |
| integer divide | 1,024 elements, int64 | 3,202.9 | 1,776.3 | 1.80× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 33,540.0 | 18,550.0 | 1.81× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 33,860.0 | 18,530.0 | 1.83× faster |
| arctan | 3 elements | 621.0 | 339.5 | 1.83× faster |
| greater | 1,024 elements | 795.7 | 434.6 | 1.83× faster |
| Output reuse: arctan | 8 × 3, float64 | 660.0 | 360.0 | 1.83× faster |
| integer operator.true divide | 1,024 elements, int64 | 3,017.4 | 1,643.4 | 1.84× faster |
| empty like | 3 elements | 366.5 | 199.5 | 1.84× faster |
| logical and | 1,024 elements | 1,702.5 | 926.5 | 1.84× faster |
| greater equal | 1,024 elements | 794.8 | 432.4 | 1.84× faster |
| sinh | 3 elements | 586.5 | 318.5 | 1.84× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,310.0 | 710.0 | 1.85× faster |
| fabs | 3 elements | 447.5 | 242.5 | 1.85× faster |
| true divide | 1,024 elements | 1,263.3 | 683.1 | 1.85× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,850.0 | 1,000.0 | 1.85× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,850.0 | 1,000.0 | 1.85× faster |
| linalg.norm | 1,024 elements | 2,170.8 | 1,173.4 | 1.85× faster |
| 3D vector addition | pre-existing rows | 656.6 | 354.0 | 1.85× faster |
| floor divide | 3 elements | 507.6 | 273.5 | 1.86× faster |
| 2D vector addition | pre-existing rows | 659.1 | 355.1 | 1.86× faster |
| integer operator.remainder | 1,024 elements, int64 | 9,023.7 | 4,824.2 | 1.87× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 34,970.0 | 18,630.0 | 1.88× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,700.0 | 2,500.0 | 1.88× faster |
| integer mod | 1,024 elements, int64 | 9,264.2 | 4,921.0 | 1.88× faster |
| minimum | 1,024 elements | 935.5 | 495.2 | 1.89× faster |
| integer remainder | 1,024 elements, int64 | 9,393.5 | 4,967.0 | 1.89× faster |
| negative | 1,024 elements | 795.4 | 418.9 | 1.90× faster |
| Output reuse: power | 8 × 3, float64 | 1,330.0 | 700.0 | 1.90× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,249.5 | 657.3 | 1.90× faster |
| Output reuse: arccos | 8 × 3, float64 | 650.0 | 340.0 | 1.91× faster |
| Arguments: stack dtype | 512 × 3, float64 | 5,740.0 | 3,000.0 | 1.91× faster |
| isscalar | 3 elements | 694.5 | 361.0 | 1.92× faster |
| isscalar | 1,024 elements | 694.0 | 360.5 | 1.93× faster |
| Output reuse: remainder | 512 × 3, float64 | 25,530.0 | 13,245.0 | 1.93× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,465.0 | 760.0 | 1.93× faster |
| Output reuse: isfinite | 512 × 3, float64 | 870.0 | 450.0 | 1.93× faster |
| 3D vector component-wise multiplication | pre-existing rows | 658.5 | 337.9 | 1.95× faster |
| less | 1,024 elements | 775.8 | 397.4 | 1.95× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 4,300.0 | 2,200.0 | 1.95× faster |
| Output reuse: concatenate | 512 × 3, float64 | 6,045.0 | 3,060.0 | 1.98× faster |
| remainder | 1,024 elements | 16,588.5 | 8,396.6 | 1.98× faster |
| 2D vector component-wise multiplication | pre-existing rows | 658.2 | 332.4 | 1.98× faster |
| normalize | 1,024 elements | 4,602.1 | 2,321.7 | 1.98× faster |
| fromiter | 3 elements | 722.0 | 364.0 | 1.98× faster |
| absolute | 1,024 elements | 839.8 | 422.5 | 1.99× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,440.0 | 1,730.0 | 1.99× faster |
| empty | 1,024 elements | 321.0 | 161.4 | 1.99× faster |
| array | 3 elements | 427.4 | 214.7 | 1.99× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,300.0 | 2,150.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,800.0 | 900.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 300.0 | 2.00× faster |
| Output reuse: rint | 512 × 3, float64 | 1,000.0 | 500.0 | 2.00× faster |
| abs | 1,024 elements | 833.9 | 415.1 | 2.01× faster |
| Output reuse: negative | 512 × 3, float64 | 925.0 | 460.0 | 2.01× faster |
| Array protocol: unpickle | 3 int64 elements | 4,247.8 | 2,112.0 | 2.01× faster |
| 3D vector subtraction | pre-existing rows | 664.4 | 330.2 | 2.01× faster |
| arcsin | 3 elements | 649.0 | 322.0 | 2.02× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,270.0 | 630.0 | 2.02× faster |
| expm1 | 3 elements | 606.0 | 300.5 | 2.02× faster |
| log1p | 3 elements | 494.5 | 245.0 | 2.02× faster |
| less equal | 1,024 elements | 787.1 | 388.8 | 2.02× faster |
| Output reuse: abs | 512 × 3, float64 | 955.0 | 470.0 | 2.03× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 8,750.0 | 4,300.0 | 2.03× faster |
| mod | 1,024 elements | 16,587.0 | 8,150.0 | 2.04× faster |
| equal | 1,024 elements | 833.9 | 408.5 | 2.04× faster |
| 2D vector subtraction | pre-existing rows | 667.0 | 326.5 | 2.04× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 2,250.0 | 1,100.0 | 2.05× faster |
| Arguments: fromiter count | 8 Python integers | 900.0 | 440.0 | 2.05× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,700.0 | 4,250.0 | 2.05× faster |
| not equal | 1,024 elements | 769.1 | 375.7 | 2.05× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 4,300.0 | 2,100.0 | 2.05× faster |
| rint | 3 elements | 454.0 | 221.5 | 2.05× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 4,100.0 | 2,000.0 | 2.05× faster |
| Output reuse: divmod | 8 × 3, float64 | 2,030.0 | 990.0 | 2.05× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,900.0 | 1,900.0 | 2.05× faster |
| exp | 3 elements | 480.0 | 233.5 | 2.06× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,800.0 | 3,300.0 | 2.06× faster |
| Array method: max | 1,024 elements | 1,113.4 | 540.3 | 2.06× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,650.0 | 800.0 | 2.06× faster |
| integer greater | 1,024 elements, int64 | 890.0 | 431.4 | 2.06× faster |
| Output reuse: tan | 8 × 3, float64 | 620.0 | 300.0 | 2.07× faster |
| integer add | 3 elements, int64 | 485.8 | 234.9 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,000.0 | 2,900.0 | 2.07× faster |
| Arguments: transpose axes | 8 × 3, float64 | 600.0 | 290.0 | 2.07× faster |
| Output reuse: isinf | 512 × 3, float64 | 870.0 | 420.0 | 2.07× faster |
| log2 | 3 elements | 473.5 | 228.5 | 2.07× faster |
| Output reuse: equal | 512 × 3, float64 | 1,120.0 | 540.0 | 2.07× faster |
| arcsinh | 3 elements | 717.5 | 345.0 | 2.08× faster |
| Array method: min | 1,024 elements | 1,097.3 | 523.9 | 2.09× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,800.0 | 4,200.0 | 2.10× faster |
| integer negative | 1,024 elements, int64 | 773.9 | 369.0 | 2.10× faster |
| subtract | 1,024 elements | 940.7 | 448.0 | 2.10× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 8,400.0 | 4,000.0 | 2.10× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,300.0 | 3,000.0 | 2.10× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 4,200.0 | 2,000.0 | 2.10× faster |
| logical xor | 3 elements | 495.9 | 236.0 | 2.10× faster |
| log | 3 elements | 493.0 | 234.5 | 2.10× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 22,100.0 | 10,500.0 | 2.10× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,900.0 | 2,800.0 | 2.11× faster |
| interp.periodic | 1,024 elements | 80,344.5 | 38,114.5 | 2.11× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 4,350.0 | 2,050.0 | 2.12× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,100.0 | 2,400.0 | 2.12× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,700.0 | 800.0 | 2.12× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,700.0 | 800.0 | 2.12× faster |
| logical or | 3 elements | 497.3 | 233.8 | 2.13× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 21,700.0 | 10,200.0 | 2.13× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,745.0 | 820.0 | 2.13× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 22,350.0 | 10,500.0 | 2.13× faster |
| rint | 1,024 elements | 907.0 | 426.0 | 2.13× faster |
| sin out | 8 elements | 490.0 | 230.0 | 2.13× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 21,850.0 | 10,250.0 | 2.13× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,400.0 | 3,000.0 | 2.13× faster |
| pow | 1,024 elements | 21,361.5 | 10,002.5 | 2.14× faster |
| power | 1,024 elements | 20,741.0 | 9,705.3 | 2.14× faster |
| square | 3 elements | 459.5 | 215.0 | 2.14× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 6,200.0 | 2,900.0 | 2.14× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 6,200.0 | 2,900.0 | 2.14× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,700.0 | 3,600.0 | 2.14× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 3,000.0 | 1,400.0 | 2.14× faster |
| Output reuse: ptp | 512 × 3, float64 | 33,700.0 | 15,705.0 | 2.15× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,300.0 | 3,400.0 | 2.15× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 2,150.0 | 1,000.0 | 2.15× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 2,000.0 | 2.15× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 2,000.0 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 2,000.0 | 2.15× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 491.1 | 228.3 | 2.15× faster |
| integer maximum | 1,024 elements, int64 | 892.1 | 414.3 | 2.15× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 690.0 | 320.0 | 2.16× faster |
| log10 | 3 elements | 469.0 | 217.5 | 2.16× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 4,100.0 | 1,900.0 | 2.16× faster |
| Output reuse: degrees | 8 × 3, float64 | 540.0 | 250.0 | 2.16× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,970.0 | 1,370.0 | 2.17× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 20,000.0 | 9,200.0 | 2.17× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,400.0 | 3,400.0 | 2.18× faster |
| Output reuse: greater | 512 × 3, float64 | 1,090.0 | 500.0 | 2.18× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 20,350.0 | 9,300.0 | 2.19× faster |
| integer floor divide | 3 elements, int64 | 498.2 | 227.6 | 2.19× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,820.0 | 830.0 | 2.19× faster |
| Array method: flatten | 3 elements | 302.5 | 137.6 | 2.20× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,400.0 | 2,000.0 | 2.20× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,200.0 | 1,000.0 | 2.20× faster |
| isinf | 1,024 elements | 815.0 | 369.5 | 2.21× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,200.0 | 1,900.0 | 2.21× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 4,200.0 | 1,900.0 | 2.21× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 730.0 | 330.0 | 2.21× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 599.5 | 271.0 | 2.21× faster |
| signbit | 1,024 elements | 806.0 | 364.0 | 2.21× faster |
| Output reuse: square | 8 × 3, float64 | 510.0 | 230.0 | 2.22× faster |
| vector norm: ord=2, axis=0 | 512 elements | 3,415.0 | 1,540.0 | 2.22× faster |
| left shift | 3 elements | 489.6 | 220.7 | 2.22× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,000.0 | 1,800.0 | 2.22× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,000.0 | 900.0 | 2.22× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,000.0 | 900.0 | 2.22× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,000.0 | 900.0 | 2.22× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| Output reuse: greater equal | 512 × 3, float64 | 1,090.0 | 490.0 | 2.22× faster |
| logical or | 1,024 elements | 1,695.9 | 761.6 | 2.23× faster |
| nvarray | 1,024 elements | 486.7 | 218.4 | 2.23× faster |
| Output reuse: cos | 8 × 3, float64 | 580.0 | 260.0 | 2.23× faster |
| size | 3 elements | 360.5 | 161.5 | 2.23× faster |
| integer multiply | 3 elements, int64 | 507.8 | 226.5 | 2.24× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 800.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,800.0 | 800.0 | 2.25× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| Output reuse: radians | 8 × 3, float64 | 540.0 | 240.0 | 2.25× faster |
| empty like | 1,024 elements | 420.0 | 186.5 | 2.25× faster |
| Arguments: transpose axes | 512 × 3, float64 | 610.0 | 270.0 | 2.26× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 2,300.0 | 2.26× faster |
| where(condition): 1d | 8 elements | 520.0 | 230.0 | 2.26× faster |
| Output reuse: trunc | 8 × 3, float64 | 520.0 | 230.0 | 2.26× faster |
| integer minimum | 1,024 elements, int64 | 920.9 | 407.1 | 2.26× faster |
| right shift | 3 elements | 504.3 | 222.9 | 2.26× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,900.0 | 2.26× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,900.0 | 2.26× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 4,300.0 | 1,900.0 | 2.26× faster |
| integer less equal | 1,024 elements, int64 | 928.4 | 410.1 | 2.26× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,000.0 | 5,300.0 | 2.26× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 21,300.0 | 9,400.0 | 2.27× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,350.0 | 5,450.0 | 2.27× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,850.0 | 2.27× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 2,200.0 | 2.27× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 5,000.0 | 2,200.0 | 2.27× faster |
| argmax | 1,024 elements | 1,165.0 | 512.5 | 2.27× faster |
| column stack | 1,024 elements | 3,623.0 | 1,592.5 | 2.28× faster |
| size | 1,024 elements | 367.5 | 161.5 | 2.28× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 2,060.0 | 905.0 | 2.28× faster |
| matmul | 1,024 elements | 1,504.1 | 659.4 | 2.28× faster |
| Array protocol: pickle | 3 int64 elements | 7,007.8 | 3,071.7 | 2.28× faster |
| frombuffer.writable | 1,024 elements | 381.0 | 167.0 | 2.28× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 28,900.0 | 12,650.0 | 2.28× faster |
| deg2rad | 3 elements | 445.4 | 194.9 | 2.29× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,600.0 | 700.0 | 2.29× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,600.0 | 700.0 | 2.29× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,950.0 | 6,100.0 | 2.29× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 12,600.0 | 5,500.0 | 2.29× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 5,500.0 | 2,400.0 | 2.29× faster |
| integer less | 1,024 elements, int64 | 939.3 | 409.4 | 2.29× faster |
| Output reuse: amin | 512 × 3, float64 | 17,405.0 | 7,585.0 | 2.29× faster |
| Output reuse: square | 512 × 3, float64 | 1,010.0 | 440.0 | 2.30× faster |
| integer operator.negative | 1,024 elements, int64 | 800.4 | 348.6 | 2.30× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 30,800.0 | 13,400.0 | 2.30× faster |
| floor divide | 1,024 elements | 16,213.0 | 7,050.0 | 2.30× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 12,650.0 | 5,500.0 | 2.30× faster |
| sqrt out | 8 elements | 460.0 | 200.0 | 2.30× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 30,850.0 | 13,400.0 | 2.30× faster |
| integer subtract | 3 elements, int64 | 503.4 | 218.4 | 2.30× faster |
| multiply | 1,024 elements | 913.6 | 396.0 | 2.31× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,850.0 | 800.0 | 2.31× faster |
| cumprod | 1,024 elements | 6,061.5 | 2,619.9 | 2.31× faster |
| where(condition): 1d | 512 elements | 2,360.0 | 1,020.0 | 2.31× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 30,800.0 | 13,300.0 | 2.32× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 4,400.0 | 1,900.0 | 2.32× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 31,750.0 | 13,700.0 | 2.32× faster |
| integer mod | 3 elements, int64 | 498.8 | 215.2 | 2.32× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 5,100.0 | 2,200.0 | 2.32× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 580.0 | 250.0 | 2.32× faster |
| Output reuse: sin | 8 × 3, float64 | 580.0 | 250.0 | 2.32× faster |
| integer greater equal | 1,024 elements, int64 | 955.0 | 411.1 | 2.32× faster |
| squeeze | 1 × 16 × 64 | 581.0 | 250.0 | 2.32× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,790.0 | 770.0 | 2.32× faster |
| iterable | 1,024 elements | 240.0 | 103.0 | 2.33× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 21,450.0 | 9,200.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,400.0 | 600.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,600.0 | 2,400.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 2,100.0 | 900.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,100.0 | 900.0 | 2.33× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,450.0 | 1,900.0 | 2.34× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,700.0 | 2,000.0 | 2.35× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,700.0 | 2,000.0 | 2.35× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 29,150.0 | 12,400.0 | 2.35× faster |
| bitwise xor | 3 elements | 595.1 | 253.0 | 2.35× faster |
| Output reuse: less equal | 512 × 3, float64 | 1,060.0 | 450.0 | 2.36× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 29,950.0 | 12,700.0 | 2.36× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 5,200.0 | 2,200.0 | 2.36× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 29,200.0 | 12,350.0 | 2.36× faster |
| integer remainder | 3 elements, int64 | 514.1 | 217.3 | 2.37× faster |
| Output reuse: amax | 512 × 3, float64 | 17,520.0 | 7,405.0 | 2.37× faster |
| radians | 3 elements | 535.2 | 226.0 | 2.37× faster |
| ndim | 1,024 elements | 305.5 | 129.0 | 2.37× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 4,500.0 | 1,900.0 | 2.37× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 4,500.0 | 1,900.0 | 2.37× faster |
| Output reuse: isnan | 512 × 3, float64 | 830.0 | 350.0 | 2.37× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,900.0 | 800.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,400.0 | 1,850.0 | 2.38× faster |
| integer pow | 3 elements, int64 | 504.9 | 212.1 | 2.38× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 5,000.0 | 2,100.0 | 2.38× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 5,000.0 | 2,100.0 | 2.38× faster |
| dot | 1,024 elements | 1,199.8 | 503.8 | 2.38× faster |
| degrees | 3 elements | 445.1 | 186.5 | 2.39× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,800.0 | 2,000.0 | 2.40× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,800.0 | 2,000.0 | 2.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,800.0 | 750.0 | 2.40× faster |
| Output reuse: not equal | 512 × 3, float64 | 1,080.0 | 450.0 | 2.40× faster |
| integer less | 3 elements, int64 | 486.4 | 202.6 | 2.40× faster |
| 3D vector component-wise division | pre-existing rows | 660.1 | 273.3 | 2.42× faster |
| integer greater | 3 elements, int64 | 482.7 | 199.8 | 2.42× faster |
| ndim | 3 elements | 310.5 | 128.5 | 2.42× faster |
| less | 3 elements | 482.1 | 199.5 | 2.42× faster |
| integer power | 1,024 elements, int64 | 2,451.1 | 1,014.3 | 2.42× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 5,200.0 | 2,150.0 | 2.42× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 4,600.0 | 1,900.0 | 2.42× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,600.0 | 1,900.0 | 2.42× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 4,600.0 | 1,900.0 | 2.42× faster |
| integer equal | 3 elements, int64 | 472.7 | 195.2 | 2.42× faster |
| ceil | 3 elements | 439.8 | 181.6 | 2.42× faster |
| nanmin | 1,024 elements, finite/NaN | 3,937.0 | 1,621.5 | 2.43× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 5,100.0 | 2,100.0 | 2.43× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 5,100.0 | 2,100.0 | 2.43× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1,300.0 | 535.0 | 2.43× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,240.0 | 510.0 | 2.43× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,350.0 | 2,200.0 | 2.43× faster |
| integer greater equal | 3 elements, int64 | 488.3 | 200.6 | 2.43× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 5,600.0 | 2,300.0 | 2.43× faster |
| operator.matmul | 1,024 elements | 1,158.0 | 475.5 | 2.44× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,340.0 | 550.0 | 2.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,400.0 | 1,800.0 | 2.44× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 4,400.0 | 1,800.0 | 2.44× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 2,200.0 | 900.0 | 2.44× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,200.0 | 900.0 | 2.44× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 2,200.0 | 900.0 | 2.44× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,320.0 | 540.0 | 2.44× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 5,400.0 | 2,200.0 | 2.45× faster |
| round.decimals | 3 elements | 3,917.0 | 1,594.0 | 2.46× faster |
| nanmax | 1,024 elements, finite/NaN | 3,970.5 | 1,615.5 | 2.46× faster |
| copysign | 3 elements | 491.0 | 199.5 | 2.46× faster |
| integer power | 3 elements, int64 | 500.3 | 203.2 | 2.46× faster |
| 2D vector component-wise division | pre-existing rows | 658.8 | 267.4 | 2.46× faster |
| bitwise and | 3 elements | 625.7 | 253.6 | 2.47× faster |
| Output reuse: add | 512 × 3, float64 | 1,370.0 | 555.0 | 2.47× faster |
| Array method: copy | 3 elements | 325.4 | 131.8 | 2.47× faster |
| integer pow | 1,024 elements, int64 | 2,560.1 | 1,036.8 | 2.47× faster |
| bitwise or | 3 elements | 619.1 | 250.5 | 2.47× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,700.0 | 1,900.0 | 2.47× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 4,750.0 | 1,920.0 | 2.47× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,200.0 | 2,100.0 | 2.48× faster |
| Output reuse: sign | 8 × 3, float64 | 520.0 | 210.0 | 2.48× faster |
| Output reuse: logical not | 8 × 3, float64 | 520.0 | 210.0 | 2.48× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,450.0 | 2,200.0 | 2.48× faster |
| Output reuse: concatenate | 8 × 3, float64 | 1,140.0 | 460.0 | 2.48× faster |
| integer less equal | 3 elements, int64 | 493.9 | 199.1 | 2.48× faster |
| where(condition): 2d | 8 × 2 | 920.0 | 370.0 | 2.49× faster |
| Output reuse: right shift | 512 × 3, int64 | 2,015.0 | 810.0 | 2.49× faster |
| Output reuse: less | 512 × 3, float64 | 1,120.0 | 450.0 | 2.49× faster |
| greater equal | 3 elements | 492.4 | 197.8 | 2.49× faster |
| copy | 3 elements | 775.5 | 311.5 | 2.49× faster |
| greater | 3 elements | 483.4 | 194.0 | 2.49× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 23,600.0 | 9,450.0 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 6,000.0 | 2,400.0 | 2.50× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,500.0 | 600.0 | 2.50× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,500.0 | 600.0 | 2.50× faster |
| Arguments: astype dtype | 8 × 3, float64 | 500.0 | 200.0 | 2.50× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 600.0 | 240.0 | 2.50× faster |
| Output reuse: rint | 8 × 3, float64 | 500.0 | 200.0 | 2.50× faster |
| isfinite | 3 elements | 470.0 | 187.5 | 2.51× faster |
| less equal | 3 elements | 495.2 | 197.3 | 2.51× faster |
| frombuffer.writable | 3 elements | 368.0 | 146.5 | 2.51× faster |
| hypot | 3 elements | 497.5 | 198.0 | 2.51× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,550.0 | 2,200.0 | 2.52× faster |
| operator.right shift | 3 elements | 521.5 | 206.7 | 2.52× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,300.0 | 2,100.0 | 2.52× faster |
| Array method: astype | 3 elements | 449.0 | 177.8 | 2.53× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,800.0 | 1,900.0 | 2.53× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,570.0 | 620.0 | 2.53× faster |
| signbit | 3 elements | 474.0 | 187.0 | 2.53× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,880.0 | 740.0 | 2.54× faster |
| inner | 1,024 elements | 1,174.0 | 461.5 | 2.54× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,800.0 | 1,100.0 | 2.55× faster |
| integer operator.add | 3 elements, int64 | 524.4 | 205.5 | 2.55× faster |
| isnan | 3 elements | 476.0 | 186.5 | 2.55× faster |
| rad2deg | 3 elements | 558.7 | 218.6 | 2.56× faster |
| operator.divmod | 3 elements | 1,369.9 | 535.4 | 2.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 4,100.0 | 1,600.0 | 2.56× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 23,000.0 | 8,950.0 | 2.57× faster |
| floor | 3 elements | 473.2 | 184.1 | 2.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 700.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 700.0 | 2.57× faster |
| Array method: copy | 1,024 elements | 568.5 | 220.9 | 2.57× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 11,100.0 | 4,300.0 | 2.58× faster |
| bincount | 3 elements | 707.5 | 274.0 | 2.58× faster |
| concatenate | 3 elements | 820.0 | 317.5 | 2.58× faster |
| integer equal | 1,024 elements, int64 | 870.9 | 337.0 | 2.58× faster |
| fmax | 3 elements | 516.5 | 199.5 | 2.59× faster |
| isinf | 3 elements | 494.0 | 190.5 | 2.59× faster |
| integer not equal | 3 elements, int64 | 520.0 | 200.5 | 2.59× faster |
| nonzero | 3 elements | 857.0 | 330.0 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,300.0 | 500.0 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,300.0 | 500.0 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,300.0 | 500.0 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,300.0 | 500.0 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,300.0 | 500.0 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,300.0 | 500.0 | 2.60× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,200.0 | 2,000.0 | 2.60× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 5,200.0 | 2,000.0 | 2.60× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 780.0 | 300.0 | 2.60× faster |
| Output reuse: ceil | 8 × 3, float64 | 520.0 | 200.0 | 2.60× faster |
| transpose | 16 × 64 | 671.0 | 258.0 | 2.60× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 6,250.0 | 2,400.0 | 2.60× faster |
| integer operator.less | 1,024 elements, int64 | 956.1 | 366.9 | 2.61× faster |
| logical and | 3 elements | 508.7 | 195.0 | 2.61× faster |
| around.decimals | 3 elements | 3,962.5 | 1,517.5 | 2.61× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,750.0 | 2,200.0 | 2.61× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 650.0 | 2.62× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 21,600.0 | 8,250.0 | 2.62× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,500.0 | 2,100.0 | 2.62× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,500.0 | 2,100.0 | 2.62× faster |
| arccos | 3 elements | 460.7 | 175.8 | 2.62× faster |
| logical not | 1,024 elements | 1,371.8 | 523.1 | 2.62× faster |
| arctan2 | 3 elements | 742.4 | 283.0 | 2.62× faster |
| add | 1,024 elements | 1,196.7 | 456.1 | 2.62× faster |
| maximum | 3 elements | 484.7 | 184.7 | 2.62× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,300.0 | 2,400.0 | 2.62× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 2,100.0 | 800.0 | 2.62× faster |
| equal | 3 elements | 509.8 | 194.0 | 2.63× faster |
| Output reuse: negative | 8 × 3, float64 | 500.0 | 190.0 | 2.63× faster |
| Output reuse: positive | 8 × 3, float64 | 500.0 | 190.0 | 2.63× faster |
| Output reuse: sqrt | 8 × 3, float64 | 500.0 | 190.0 | 2.63× faster |
| operator.floordiv | 3 elements | 542.0 | 205.7 | 2.63× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,800.0 | 2,200.0 | 2.64× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,750.0 | 1,800.0 | 2.64× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 21,400.0 | 8,100.0 | 2.64× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,300.0 | 2,000.0 | 2.65× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,300.0 | 2,000.0 | 2.65× faster |
| not equal | 3 elements | 519.6 | 196.0 | 2.65× faster |
| integer operator.multiply | 3 elements, int64 | 534.2 | 201.1 | 2.66× faster |
| Output reuse: abs | 8 × 3, float64 | 505.0 | 190.0 | 2.66× faster |
| Array method: astype | 1,024 elements | 1,278.4 | 480.8 | 2.66× faster |
| integer operator.power | 1,024 elements, int64 | 2,564.0 | 964.2 | 2.66× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| atleast 1d | 1,024 elements | 324.5 | 121.5 | 2.67× faster |
| atleast 2d | 3 elements | 584.0 | 218.5 | 2.67× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 30,500.0 | 11,400.0 | 2.68× faster |
| indices | 32 × 32 | 4,647.5 | 1,736.5 | 2.68× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,900.0 | 2,200.0 | 2.68× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,900.0 | 2,200.0 | 2.68× faster |
| operator.left shift | 3 elements | 530.6 | 197.8 | 2.68× faster |
| Output reuse: floor | 8 × 3, float64 | 510.0 | 190.0 | 2.68× faster |
| Output reuse: signbit | 8 × 3, float64 | 510.0 | 190.0 | 2.68× faster |
| Output reuse: invert | 8 × 3, int64 | 510.0 | 190.0 | 2.68× faster |
| sin | 3 elements | 543.1 | 202.3 | 2.68× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,150.0 | 800.0 | 2.69× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 4,300.0 | 1,600.0 | 2.69× faster |
| concatenate | 1,024 elements | 1,430.5 | 532.0 | 2.69× faster |
| reshape | 3 elements | 1,094.5 | 407.0 | 2.69× faster |
| invert | 3 elements | 447.3 | 166.2 | 2.69× faster |
| where(condition): 2d | 512 × 2 | 8,025.0 | 2,980.0 | 2.69× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,350.0 | 500.0 | 2.70× faster |
| integer operator.greater | 1,024 elements, int64 | 1,018.3 | 377.1 | 2.70× faster |
| minimum | 3 elements | 506.3 | 187.1 | 2.71× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 30,850.0 | 11,400.0 | 2.71× faster |
| integer operator.less equal | 1,024 elements, int64 | 995.8 | 367.2 | 2.71× faster |
| result type | 3 elements | 283.9 | 104.6 | 2.71× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,900.0 | 700.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,900.0 | 700.0 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,900.0 | 700.0 | 2.71× faster |
| integer negative | 3 elements, int64 | 441.9 | 162.6 | 2.72× faster |
| result type | 1,024 elements | 290.9 | 107.0 | 2.72× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,400.0 | 2,350.0 | 2.72× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 31,050.0 | 11,400.0 | 2.72× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,860.0 | 1,050.0 | 2.72× faster |
| integer operator.greater equal | 1,024 elements, int64 | 1,057.0 | 387.6 | 2.73× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 6,000.0 | 2,200.0 | 2.73× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 550.0 | 2.73× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 2,200.0 | 2.73× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,600.0 | 3,150.0 | 2.73× faster |
| Output reuse: sign | 512 × 3, float64 | 1,830.0 | 670.0 | 2.73× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 4,100.0 | 1,500.0 | 2.73× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 4,100.0 | 1,500.0 | 2.73× faster |
| integer maximum | 3 elements, int64 | 483.5 | 176.7 | 2.74× faster |
| Output reuse: isnan | 8 × 3, float64 | 520.0 | 190.0 | 2.74× faster |
| Output reuse: isfinite | 8 × 3, float64 | 520.0 | 190.0 | 2.74× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 31,500.0 | 11,500.0 | 2.74× faster |
| integer divmod | 3 elements, int64 | 1,287.9 | 469.8 | 2.74× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 22,500.0 | 8,200.0 | 2.74× faster |
| unravel index | 3 elements | 1,041.5 | 379.5 | 2.74× faster |
| fmin | 3 elements | 527.5 | 192.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 6,050.0 | 2,200.0 | 2.75× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,650.0 | 600.0 | 2.75× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,805.0 | 1,020.0 | 2.75× faster |
| cos | 3 elements | 449.6 | 163.3 | 2.75× faster |
| integer not equal | 1,024 elements, int64 | 933.3 | 338.6 | 2.76× faster |
| integer operator.power | 3 elements, int64 | 517.0 | 187.3 | 2.76× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,700.0 | 1,700.0 | 2.76× faster |
| tan | 3 elements | 557.0 | 201.4 | 2.77× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 28,800.0 | 10,400.0 | 2.77× faster |
| atleast 2d | 1,024 elements | 606.0 | 218.5 | 2.77× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 29,700.0 | 10,700.0 | 2.78× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 1,800.0 | 2.78× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 1,140.0 | 410.0 | 2.78× faster |
| Arguments: searchsorted right | 512 elements | 1,335.0 | 480.0 | 2.78× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 6,400.0 | 2,300.0 | 2.78× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,350.0 | 3,000.0 | 2.78× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 20,600.0 | 7,400.0 | 2.78× faster |
| squared length | 1,024 elements | 1,338.3 | 480.6 | 2.78× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 23,400.0 | 8,400.0 | 2.79× faster |
| logical xor | 1,024 elements | 2,431.7 | 870.0 | 2.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,400.0 | 500.0 | 2.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,400.0 | 500.0 | 2.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,400.0 | 500.0 | 2.80× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,600.0 | 2,000.0 | 2.80× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| in-place floor divide | 3 elements | 1,400.0 | 500.0 | 2.80× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,260.0 | 450.0 | 2.80× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,960.0 | 700.0 | 2.80× faster |
| frombuffer | 1,024 elements | 393.5 | 140.5 | 2.80× faster |
| linspace: dtype=float64 | 512 samples | 7,985.0 | 2,850.0 | 2.80× faster |
| sign | 3 elements | 552.1 | 196.9 | 2.80× faster |
| integer operator.remainder | 3 elements, int64 | 538.1 | 191.9 | 2.80× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 6,450.0 | 2,300.0 | 2.80× faster |
| Arguments: bincount weights | 8 elements | 730.0 | 260.0 | 2.81× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,600.0 | 2,350.0 | 2.81× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,320.0 | 470.0 | 2.81× faster |
| integer operator.subtract | 3 elements, int64 | 539.0 | 191.9 | 2.81× faster |
| isnan | 1,024 elements | 785.5 | 279.0 | 2.82× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 5,350.0 | 1,900.0 | 2.82× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 29,300.0 | 10,400.0 | 2.82× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 6,200.0 | 2,200.0 | 2.82× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 6,200.0 | 2,200.0 | 2.82× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 3,100.0 | 1,100.0 | 2.82× faster |
| integer minimum | 3 elements, int64 | 512.3 | 181.5 | 2.82× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 15,250.0 | 5,400.0 | 2.82× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 29,250.0 | 10,350.0 | 2.83× faster |
| interp.unordered | 1,024 elements | 57,901.0 | 20,487.5 | 2.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,700.0 | 600.0 | 2.83× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,950.0 | 2,100.0 | 2.83× faster |
| Arguments: tobytes order | 8 × 3, float64 | 510.0 | 180.0 | 2.83× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,250.0 | 2,200.0 | 2.84× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 5,400.0 | 1,900.0 | 2.84× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,400.0 | 1,900.0 | 2.84× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,255.0 | 440.0 | 2.85× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 1,000.0 | 350.0 | 2.86× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 2,000.0 | 700.0 | 2.86× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 2,000.0 | 700.0 | 2.86× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 2,000.0 | 700.0 | 2.86× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 2,000.0 | 700.0 | 2.86× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 2,000.0 | 700.0 | 2.86× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 2,000.0 | 700.0 | 2.86× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 2,000.0 | 700.0 | 2.86× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 2,000.0 | 700.0 | 2.86× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 3,120.0 | 1,090.0 | 2.86× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,300.0 | 2,200.0 | 2.86× faster |
| atleast 1d | 3 elements | 336.5 | 117.5 | 2.86× faster |
| bitwise not | 3 elements | 451.5 | 157.4 | 2.87× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,900.0 | 1,700.0 | 2.88× faster |
| integer abs | 3 elements, int64 | 443.4 | 153.8 | 2.88× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 6,350.0 | 2,200.0 | 2.89× faster |
| Output reuse: isinf | 8 × 3, float64 | 520.0 | 180.0 | 2.89× faster |
| bitwise invert | 3 elements | 458.5 | 158.7 | 2.89× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 5,500.0 | 1,900.0 | 2.89× faster |
| Output reuse: fabs | 8 × 3, float64 | 550.0 | 190.0 | 2.89× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,450.0 | 500.0 | 2.90× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 4,350.0 | 1,500.0 | 2.90× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 550.0 | 2.91× faster |
| integer positive | 3 elements, int64 | 426.8 | 146.6 | 2.91× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,950.0 | 1,700.0 | 2.91× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,750.0 | 600.0 | 2.92× faster |
| variable-count repeat | 512 elements, int64, contiguous | 19,850.0 | 6,800.0 | 2.92× faster |
| square | 1,024 elements | 841.0 | 288.0 | 2.92× faster |
| array equal | 3 elements | 1,650.5 | 565.0 | 2.92× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 5,625.0 | 1,920.0 | 2.93× faster |
| frombuffer | 3 elements | 414.5 | 141.0 | 2.94× faster |
| operator.xor | 3 elements | 536.1 | 182.3 | 2.94× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,000.0 | 1,700.0 | 2.94× faster |
| Array method: prod | 3 elements | 1,043.0 | 354.5 | 2.94× faster |
| integer absolute | 3 elements, int64 | 442.5 | 150.3 | 2.94× faster |
| variable-count repeat | 512 elements, int64, reversed | 21,800.0 | 7,400.0 | 2.95× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,600.0 | 1,900.0 | 2.95× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,050.0 | 2,050.0 | 2.95× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,200.0 | 2,100.0 | 2.95× faster |
| fliplr | 3 elements | 533.0 | 180.5 | 2.95× faster |
| frombuffer.offset | 3 elements | 818.5 | 277.0 | 2.95× faster |
| transpose | 1 × 3 | 625.0 | 211.5 | 2.96× faster |
| Arguments: index range | 512 × 3, float64 | 31,985.0 | 10,785.0 | 2.97× faster |
| integer operator.less | 3 elements, int64 | 537.1 | 181.1 | 2.97× faster |
| Arguments: interp period | 512 elements | 25,940.0 | 8,725.0 | 2.97× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,130.0 | 380.0 | 2.97× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 1,950.0 | 2.97× faster |
| Array method: flatten | 1,024 elements | 606.5 | 203.9 | 2.97× faster |
| linspace: dtype=bool | 512 samples | 8,990.0 | 3,020.0 | 2.98× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 21,250.0 | 7,100.0 | 2.99× faster |
| true divide | 3 elements | 475.4 | 158.5 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,300.0 | 2,100.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 6,300.0 | 2,100.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 6,000.0 | 2,000.0 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 600.0 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 600.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 600.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 600.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 600.0 | 3.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 1,900.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 600.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 600.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 600.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 600.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 600.0 | 3.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 2,100.0 | 700.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 2,100.0 | 700.0 | 3.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,400.0 | 800.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 2,100.0 | 700.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,200.0 | 400.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,200.0 | 400.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 200.0 | 3.00× faster |
| in-place power | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place power | 1,024 elements | 1,500.0 | 500.0 | 3.00× faster |
| integer operator.less equal | 3 elements, int64 | 523.3 | 174.4 | 3.00× faster |
| linspace: retstep=True | 512 samples | 7,395.0 | 2,460.0 | 3.01× faster |
| variable-count repeat | 512 elements, float64, reversed | 21,350.0 | 7,100.0 | 3.01× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,715.0 | 570.0 | 3.01× faster |
| integer operator.not equal | 3 elements, int64 | 537.1 | 178.4 | 3.01× faster |
| integer operator.greater | 3 elements, int64 | 539.2 | 179.0 | 3.01× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,780.0 | 590.0 | 3.02× faster |
| variable-count repeat | 512 elements, float64, contiguous | 20,250.0 | 6,700.0 | 3.02× faster |
| integer operator.bitwise and | 3 elements, int64 | 548.8 | 181.5 | 3.02× faster |
| reshape | 1,024 elements | 1,206.5 | 399.0 | 3.02× faster |
| 3D vector absolute value | pre-existing rows | 557.6 | 184.4 | 3.02× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,200.0 | 2,050.0 | 3.02× faster |
| Arguments: clip aliases | 512 × 3, float64 | 4,055.0 | 1,340.0 | 3.03× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,150.0 | 380.0 | 3.03× faster |
| integer operator.greater equal | 3 elements, int64 | 538.9 | 177.9 | 3.03× faster |
| integer operator.bitwise or | 3 elements, int64 | 551.3 | 181.8 | 3.03× faster |
| divide | 3 elements | 582.0 | 191.1 | 3.05× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,631.5 | 535.6 | 3.05× faster |
| integer operator.equal | 3 elements, int64 | 530.2 | 174.0 | 3.05× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,100.0 | 2,000.0 | 3.05× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,100.0 | 2,000.0 | 3.05× faster |
| sqrt | 3 elements | 524.0 | 171.8 | 3.05× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 5,200.0 | 1,700.0 | 3.06× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,325.0 | 760.0 | 3.06× faster |
| random.rand | 1,024 elements | 10,306.5 | 3,357.5 | 3.07× faster |
| 2D vector absolute value | pre-existing rows | 558.8 | 182.0 | 3.07× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 4,300.0 | 1,400.0 | 3.07× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,720.0 | 560.0 | 3.07× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 830.0 | 270.0 | 3.07× faster |
| diagonal | 1 × 3 | 1,136.5 | 369.5 | 3.08× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 2,000.0 | 650.0 | 3.08× faster |
| positive | 3 elements | 452.0 | 146.8 | 3.08× faster |
| where | 1,024 elements | 2,515.3 | 816.8 | 3.08× faster |
| squared distance | 1,024 elements | 2,943.3 | 954.3 | 3.08× faster |
| integer subtract | 1,024 elements, int64 | 1,376.2 | 445.9 | 3.09× faster |
| integer operator.equal | 1,024 elements, int64 | 974.4 | 315.5 | 3.09× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 550.0 | 3.09× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,500.0 | 2,100.0 | 3.10× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 6,200.0 | 2,000.0 | 3.10× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,200.0 | 2,000.0 | 3.10× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,200.0 | 2,000.0 | 3.10× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 6,200.0 | 2,000.0 | 3.10× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,600.0 | 1,800.0 | 3.11× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,400.0 | 450.0 | 3.11× faster |
| negative | 3 elements | 442.9 | 142.3 | 3.11× faster |
| diagonal | 32 × 32 | 1,149.5 | 368.5 | 3.12× faster |
| absolute | 3 elements | 452.4 | 145.0 | 3.12× faster |
| abs | 3 elements | 453.8 | 144.9 | 3.13× faster |
| fmin.different | 3 elements | 474.5 | 151.5 | 3.13× faster |
| Arguments: diff order axis | 512 × 3, float64 | 11,315.0 | 3,605.0 | 3.14× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 4,400.0 | 1,400.0 | 3.14× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 6,600.0 | 2,100.0 | 3.14× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 4,400.0 | 1,400.0 | 3.14× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,860.0 | 910.0 | 3.14× faster |
| integer operator.not equal | 1,024 elements, int64 | 994.6 | 316.4 | 3.14× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 850.0 | 270.0 | 3.15× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 6,300.0 | 2,000.0 | 3.15× faster |
| fromiter | 1,024 elements | 20,938.0 | 6,643.0 | 3.15× faster |
| linspace: dtype=int64 | 512 samples | 10,010.0 | 3,170.0 | 3.16× faster |
| argmin | 1,024 elements | 1,376.0 | 435.5 | 3.16× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,700.0 | 1,800.0 | 3.17× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 600.0 | 3.17× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 600.0 | 3.17× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 600.0 | 3.17× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 7,000.0 | 2,200.0 | 3.18× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,660.0 | 1,150.0 | 3.18× faster |
| Output reuse: fmax | 8 × 3, float64 | 860.0 | 270.0 | 3.19× faster |
| logical not | 3 elements | 453.4 | 142.0 | 3.19× faster |
| column stack | 3 elements | 2,300.0 | 719.5 | 3.20× faster |
| count nonzero | 3 elements | 435.0 | 136.0 | 3.20× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,800.0 | 1,500.0 | 3.20× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,600.0 | 500.0 | 3.20× faster |
| Output reuse: add | 8 × 3, float64 | 800.0 | 250.0 | 3.20× faster |
| Output reuse: subtract | 8 × 3, float64 | 800.0 | 250.0 | 3.20× faster |
| Output reuse: multiply | 8 × 3, float64 | 800.0 | 250.0 | 3.20× faster |
| diag | 3 elements | 1,726.5 | 539.0 | 3.20× faster |
| bool | scalar 3 | 306.0 | 95.5 | 3.20× faster |
| operator.divmod | 1,024 elements | 10,677.0 | 3,327.0 | 3.21× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 6,100.0 | 1,900.0 | 3.21× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,690.0 | 525.0 | 3.22× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,800.0 | 1,800.0 | 3.22× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 3,320.0 | 1,030.0 | 3.22× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 14,200.0 | 4,400.0 | 3.23× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 7,100.0 | 2,200.0 | 3.23× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 2,100.0 | 650.0 | 3.23× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 4,200.0 | 1,300.0 | 3.23× faster |
| array equal | 1,024 elements | 2,271.0 | 701.0 | 3.24× faster |
| integer add | 1,024 elements, int64 | 1,273.1 | 392.8 | 3.24× faster |
| Arguments: reshape copy | 512 × 3, float64 | 2,010.0 | 620.0 | 3.24× faster |
| bool | scalar 1,024 | 308.5 | 95.0 | 3.25× faster |
| integer operator.invert | 3 elements, int64 | 466.5 | 143.6 | 3.25× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,950.0 | 600.0 | 3.25× faster |
| integer divmod | 1,024 elements, int64 | 10,510.3 | 3,232.8 | 3.25× faster |
| random.rand | 3 elements | 962.5 | 296.0 | 3.25× faster |
| bitwise or | 1,024 elements | 1,490.0 | 458.1 | 3.25× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 15,950.0 | 4,900.0 | 3.26× faster |
| Output reuse: fmin | 8 × 3, float64 | 880.0 | 270.0 | 3.26× faster |
| shape | 3 elements | 359.0 | 110.0 | 3.26× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 15,700.0 | 4,800.0 | 3.27× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 14,400.0 | 4,400.0 | 3.27× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 550.0 | 3.27× faster |
| Output reuse: ptp | 8 × 3, float64 | 4,490.0 | 1,370.0 | 3.28× faster |
| sort | 3 elements, non-monotonic | 1,109.5 | 338.5 | 3.28× faster |
| vecdot | 1,024 elements | 1,065.5 | 325.0 | 3.28× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,900.0 | 2,100.0 | 3.29× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 4,600.0 | 1,400.0 | 3.29× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,645.0 | 500.0 | 3.29× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,900.0 | 2,400.0 | 3.29× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 15,800.0 | 4,800.0 | 3.29× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,600.0 | 1,700.0 | 3.29× faster |
| unique: return counts | 512 elements | 16,820.0 | 5,080.0 | 3.31× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,690.0 | 510.0 | 3.31× faster |
| Output reuse: invert | 512 × 3, int64 | 1,460.0 | 440.0 | 3.32× faster |
| Array method: all | 1,024 elements | 2,990.8 | 900.5 | 3.32× faster |
| arange | 3 elements | 516.4 | 155.1 | 3.33× faster |
| bitwise and | 1,024 elements | 1,521.5 | 456.5 | 3.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 2,000.0 | 600.0 | 3.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 2,000.0 | 600.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,270.0 | 680.0 | 3.34× faster |
| Arguments: stack axis | 8 × 3, float64 | 3,140.0 | 940.0 | 3.34× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,350.0 | 1,900.0 | 3.34× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,700.0 | 3,500.0 | 3.34× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 6,700.0 | 2,000.0 | 3.35× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,700.0 | 1,700.0 | 3.35× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,700.0 | 1,400.0 | 3.36× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,700.0 | 1,400.0 | 3.36× faster |
| Arguments: round decimals | 512 × 3, float64 | 5,275.0 | 1,570.0 | 3.36× faster |
| Output reuse: divide | 8 × 3, float64 | 840.0 | 250.0 | 3.36× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 7,400.0 | 2,200.0 | 3.36× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,750.0 | 2,300.0 | 3.37× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,387.5 | 411.3 | 3.37× faster |
| ix  | 3 elements | 2,466.2 | 731.0 | 3.37× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,100.0 | 2,400.0 | 3.38× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,075.0 | 2,390.0 | 3.38× faster |
| vstack | 1,024 elements | 3,390.0 | 1,003.0 | 3.38× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 14,200.0 | 4,200.0 | 3.38× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 7,450.0 | 2,200.0 | 3.39× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 6,100.0 | 1,800.0 | 3.39× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 16,300.0 | 4,800.0 | 3.40× faster |
| integer operator.negative | 3 elements, int64 | 480.8 | 141.5 | 3.40× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 14,300.0 | 4,200.0 | 3.40× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,600.0 | 1,350.0 | 3.41× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 7,500.0 | 2,200.0 | 3.41× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,900.0 | 850.0 | 3.41× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 2,050.0 | 600.0 | 3.42× faster |
| Output reuse: minimum | 8 × 3, float64 | 820.0 | 240.0 | 3.42× faster |
| array equiv | 1,024 elements | 2,846.0 | 832.0 | 3.42× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,930.0 | 855.0 | 3.43× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 6,000.0 | 1,750.0 | 3.43× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 5,500.0 | 1,600.0 | 3.44× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 3,100.0 | 900.0 | 3.44× faster |
| integer operator.positive | 3 elements, int64 | 471.1 | 136.5 | 3.45× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 8,285.0 | 2,400.0 | 3.45× faster |
| Output reuse: clip | 8 × 3, float64 | 2,590.0 | 750.0 | 3.45× faster |
| count nonzero | 1,024 elements | 1,478.0 | 427.5 | 3.46× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 4,150.0 | 1,200.0 | 3.46× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,500.0 | 1,300.0 | 3.46× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,470.0 | 710.0 | 3.48× faster |
| moveaxis | 16 × 64 | 3,581.5 | 1,028.5 | 3.48× faster |
| diag | 32 elements | 2,361.0 | 678.0 | 3.48× faster |
| array equiv | 3 elements | 2,143.0 | 614.5 | 3.49× faster |
| Array method: prod | 1,024 elements | 2,708.0 | 776.0 | 3.49× faster |
| shape | 1,024 elements | 349.5 | 100.0 | 3.49× faster |
| 3D vector unary plus | pre-existing rows | 586.9 | 167.7 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,600.0 | 1,600.0 | 3.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 2,100.0 | 600.0 | 3.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 2,100.0 | 600.0 | 3.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 2,100.0 | 600.0 | 3.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 6,300.0 | 1,800.0 | 3.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 2,100.0 | 600.0 | 3.50× faster |
| Output reuse: copysign | 8 × 3, float64 | 840.0 | 240.0 | 3.50× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 17,000.0 | 4,850.0 | 3.51× faster |
| Output reuse: cumsum | 512 × 3, float64 | 7,950.0 | 2,265.0 | 3.51× faster |
| flip | 3 elements | 687.5 | 195.5 | 3.52× faster |
| Array method: sum | 1,024 elements | 1,121.9 | 319.0 | 3.52× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,550.0 | 440.0 | 3.52× faster |
| 2D vector unary plus | pre-existing rows | 589.6 | 167.2 | 3.53× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 6,700.0 | 1,900.0 | 3.53× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,000.0 | 1,700.0 | 3.53× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 6,000.0 | 1,700.0 | 3.53× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,590.0 | 450.0 | 3.53× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 17,000.0 | 4,800.0 | 3.54× faster |
| integer floor divide | 1,024 elements, int64 | 9,249.1 | 2,610.1 | 3.54× faster |
| vstack | 3 elements | 2,559.0 | 722.0 | 3.54× faster |
| Array protocol: reversed | 1,024 int64 elements | 35,637.5 | 10,002.5 | 3.56× faster |
| Array protocol: iter | 1,024 int64 elements | 36,552.0 | 10,257.5 | 3.56× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,200.0 | 2,300.0 | 3.57× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 7,500.0 | 2,100.0 | 3.57× faster |
| moveaxis | 1 × 3 | 3,570.5 | 999.0 | 3.57× faster |
| linspace: endpoint=False | 512 samples | 6,375.0 | 1,780.0 | 3.58× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 6,100.0 | 1,700.0 | 3.59× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 14,000.0 | 3,900.0 | 3.59× faster |
| bitwise not | 1,024 elements | 1,116.1 | 310.8 | 3.59× faster |
| Output reuse: positive | 512 × 3, float64 | 1,115.0 | 310.0 | 3.60× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,800.0 | 500.0 | 3.60× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 5,400.0 | 1,500.0 | 3.60× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 500.0 | 3.60× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 500.0 | 3.60× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 16,600.0 | 4,600.0 | 3.61× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 6,500.0 | 1,800.0 | 3.61× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,600.0 | 1,550.0 | 3.61× faster |
| Output reuse: sum | 512 × 3, float64 | 8,130.0 | 2,250.0 | 3.61× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,800.0 | 1,600.0 | 3.62× faster |
| bitwise xor | 1,024 elements | 1,657.0 | 456.5 | 3.63× faster |
| integer operator.absolute | 3 elements, int64 | 502.8 | 138.5 | 3.63× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,380.0 | 380.0 | 3.63× faster |
| diff | 3 elements | 3,026.5 | 830.5 | 3.64× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 6,200.0 | 1,700.0 | 3.65× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,970.0 | 540.0 | 3.65× faster |
| operator.floordiv | 1,024 elements | 9,333.3 | 2,557.9 | 3.65× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 4,420.0 | 1,210.0 | 3.65× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 6,950.0 | 1,900.0 | 3.66× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 17,200.0 | 4,700.0 | 3.66× faster |
| copy | 1,024 elements | 1,394.5 | 381.0 | 3.66× faster |
| variable-count repeat | 8 elements, int64, reversed | 2,200.0 | 600.0 | 3.67× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 14,300.0 | 3,900.0 | 3.67× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 6,600.0 | 1,800.0 | 3.67× faster |
| fliplr | 1,024 elements | 611.5 | 166.0 | 3.68× faster |
| cumsum | 1,024 elements | 4,582.5 | 1,242.0 | 3.69× faster |
| invert | 1,024 elements | 1,180.8 | 320.0 | 3.69× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 7,750.0 | 2,100.0 | 3.69× faster |
| in-place right shift | 1,024 elements | 2,400.0 | 650.0 | 3.69× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 6,650.0 | 1,800.0 | 3.69× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 4,400.0 | 1,190.0 | 3.70× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,400.0 | 2,000.0 | 3.70× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,850.0 | 500.0 | 3.70× faster |
| integer multiply | 1,024 elements, int64 | 1,308.6 | 353.6 | 3.70× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 14,450.0 | 3,900.0 | 3.71× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,300.0 | 1,700.0 | 3.71× faster |
| bitwise invert | 1,024 elements | 1,179.5 | 317.9 | 3.71× faster |
| rollaxis | 16 × 64 | 1,120.0 | 301.5 | 3.71× faster |
| int64 | scalar 1,024 | 348.0 | 93.5 | 3.72× faster |
| Output reuse: isposinf | 512 × 3, float64 | 3,765.0 | 1,010.0 | 3.73× faster |
| around.decimals | 1,024 elements | 6,516.0 | 1,747.0 | 3.73× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,930.0 | 1,320.0 | 3.73× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,850.0 | 2,100.0 | 3.74× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 5,205.0 | 1,390.0 | 3.74× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 400.0 | 3.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 400.0 | 3.75× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 400.0 | 3.75× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 3,000.0 | 800.0 | 3.75× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| round.decimals | 1,024 elements | 6,678.0 | 1,779.5 | 3.75× faster |
| eye | 32 × 32 | 2,006.5 | 534.5 | 3.75× faster |
| int64 | scalar 3 | 351.5 | 93.5 | 3.76× faster |
| intp | scalar 3 | 351.5 | 93.5 | 3.76× faster |
| Output reuse: maximum | 8 × 3, float64 | 865.0 | 230.0 | 3.76× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 16,550.0 | 4,400.0 | 3.76× faster |
| Arguments: index range | 8 × 3, float64 | 2,935.0 | 780.0 | 3.76× faster |
| rollaxis | 1 × 3 | 1,082.0 | 287.5 | 3.76× faster |
| Arguments: fromiter count | 512 Python integers | 10,840.0 | 2,880.0 | 3.76× faster |
| intp | scalar 1,024 | 348.5 | 92.5 | 3.77× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 14,700.0 | 3,900.0 | 3.77× faster |
| Output reuse: not equal | 8 × 3, float64 | 830.0 | 220.0 | 3.77× faster |
| random.uniform | 1,024 elements | 13,738.0 | 3,639.5 | 3.77× faster |
| take | 3 elements | 1,443.0 | 382.0 | 3.78× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| broadcast arrays | 3 elements | 1,828.5 | 484.0 | 3.78× faster |
| Arguments: stack dtype | 8 × 3, float64 | 3,250.0 | 860.0 | 3.78× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,750.0 | 2,050.0 | 3.78× faster |
| copysign | 1,024 elements | 2,951.5 | 780.5 | 3.78× faster |
| Arguments: take clip | 8 × 3, float64 | 1,400.0 | 370.0 | 3.78× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,200.0 | 1,900.0 | 3.79× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 16,500.0 | 4,350.0 | 3.79× faster |
| ptp | 1,024 elements | 3,327.5 | 876.5 | 3.80× faster |
| broadcast arrays | 1,024 elements | 1,894.5 | 499.0 | 3.80× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 15,950.0 | 4,200.0 | 3.80× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,900.0 | 500.0 | 3.80× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,900.0 | 500.0 | 3.80× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 500.0 | 3.80× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 500.0 | 3.80× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 500.0 | 3.80× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 500.0 | 3.80× faster |
| Array method: min | 3 elements | 842.4 | 221.6 | 3.80× faster |
| 2D vector negation | pre-existing rows | 605.2 | 159.2 | 3.80× faster |
| 3D vector negation | pre-existing rows | 605.9 | 159.3 | 3.80× faster |
| Array method: max | 3 elements | 850.8 | 223.5 | 3.81× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 8,000.0 | 2,100.0 | 3.81× faster |
| determinant | 32 × 32 | 12,377.0 | 3,247.1 | 3.81× faster |
| Output reuse: greater equal | 8 × 3, float64 | 840.0 | 220.0 | 3.82× faster |
| flatnonzero | 3 elements | 1,647.5 | 431.0 | 3.82× faster |
| ix  | 1,024 elements | 3,037.6 | 793.5 | 3.83× faster |
| outer | 1,024 elements | 19,136.5 | 4,998.5 | 3.83× faster |
| sign | 1,024 elements | 2,196.3 | 572.6 | 3.84× faster |
| stack | 1,024 elements | 4,627.8 | 1,206.1 | 3.84× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 14,200.0 | 3,700.0 | 3.84× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 16,150.0 | 4,200.0 | 3.85× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,700.0 | 2,000.0 | 3.85× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,700.0 | 700.0 | 3.86× faster |
| operator.xor | 1,024 elements | 1,398.8 | 361.1 | 3.87× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 3,100.0 | 800.0 | 3.88× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 3,100.0 | 800.0 | 3.88× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,550.0 | 400.0 | 3.88× faster |
| amax | 1,024 elements | 1,853.5 | 478.3 | 3.88× faster |
| Arguments: searchsorted right | 8 elements | 1,260.0 | 325.0 | 3.88× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 850.0 | 3.88× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 7,000.0 | 1,800.0 | 3.89× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 7,000.0 | 1,800.0 | 3.89× faster |
| unique: return index | 512 elements | 19,640.0 | 5,050.0 | 3.89× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 14,400.0 | 3,700.0 | 3.89× faster |
| arange | 1,024 elements | 936.8 | 240.2 | 3.90× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,200.0 | 2,100.0 | 3.90× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 4,300.0 | 1,100.0 | 3.91× faster |
| linalg.det | 32 × 32 | 12,625.5 | 3,226.5 | 3.91× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,700.0 | 1,200.0 | 3.92× faster |
| divmod | 3 elements | 1,731.3 | 441.6 | 3.92× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,450.0 | 1,900.0 | 3.92× faster |
| trace | 32 × 32 | 1,826.0 | 465.5 | 3.92× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 7,850.0 | 2,000.0 | 3.92× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 5,500.0 | 1,400.0 | 3.93× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,394.2 | 354.1 | 3.94× faster |
| squeeze | 1 × 3 | 537.5 | 136.5 | 3.94× faster |
| Array protocol: iter | 3 int64 elements | 689.5 | 174.9 | 3.94× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 8,300.0 | 2,100.0 | 3.95× faster |
| Arguments: index tuple | 8 × 3, float64 | 2,135.0 | 540.0 | 3.95× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 17,400.0 | 4,400.0 | 3.95× faster |
| flip | 1,024 elements | 755.5 | 191.0 | 3.96× faster |
| eye | 2 × 2 | 1,716.0 | 432.0 | 3.97× faster |
| frombuffer.offset | 1,024 elements | 847.5 | 213.0 | 3.98× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,950.0 | 490.0 | 3.98× faster |
| Output reuse: round | 512 × 3, float64 | 2,030.0 | 510.0 | 3.98× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,400.0 | 3,100.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,600.0 | 1,900.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 8,000.0 | 2,000.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,000.0 | 500.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 2,000.0 | 500.0 | 4.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 2,000.0 | 500.0 | 4.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,200.0 | 300.0 | 4.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 2,000.0 | 500.0 | 4.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 2,000.0 | 500.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,200.0 | 300.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,200.0 | 300.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,200.0 | 300.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,200.0 | 300.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,200.0 | 300.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,200.0 | 300.0 | 4.00× faster |
| in-place left shift | 1,024 elements | 2,000.0 | 500.0 | 4.00× faster |
| Output reuse: greater | 8 × 3, float64 | 840.0 | 210.0 | 4.00× faster |
| integer operator.invert | 1,024 elements, int64 | 1,193.0 | 297.0 | 4.02× faster |
| ravel multi index | 3 elements | 1,249.5 | 311.0 | 4.02× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 8,450.0 | 2,100.0 | 4.02× faster |
| amin | 1,024 elements | 1,882.0 | 467.5 | 4.03× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,850.0 | 1,700.0 | 4.03× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,630.0 | 650.0 | 4.05× faster |
| Output reuse: less equal | 8 × 3, float64 | 870.0 | 215.0 | 4.05× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 16,800.0 | 4,150.0 | 4.05× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,100.0 | 2,000.0 | 4.05× faster |
| integer operator.add | 1,024 elements, int64 | 1,367.9 | 337.1 | 4.06× faster |
| Arguments: ones like shape | 512 × 3, float64 | 2,070.0 | 510.0 | 4.06× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,250.0 | 800.0 | 4.06× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,250.0 | 800.0 | 4.06× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 3,250.0 | 800.0 | 4.06× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,600.0 | 3,100.0 | 4.06× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 12,600.0 | 3,100.0 | 4.06× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 9,350.0 | 2,300.0 | 4.07× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,443.7 | 355.1 | 4.07× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,100.0 | 1,500.0 | 4.07× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,100.0 | 1,500.0 | 4.07× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 17,300.0 | 4,250.0 | 4.07× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 6,930.0 | 1,700.0 | 4.08× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 520.0 | 127.5 | 4.08× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 1,200.0 | 4.08× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 9,400.0 | 2,300.0 | 4.09× faster |
| Output reuse: equal | 8 × 3, float64 | 900.0 | 220.0 | 4.09× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 971.4 | 237.2 | 4.10× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,200.0 | 2,000.0 | 4.10× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,850.0 | 450.0 | 4.11× faster |
| Output reuse: degrees | 512 × 3, float64 | 3,210.0 | 780.0 | 4.12× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,500.0 | 850.0 | 4.12× faster |
| isclose | 1,024 elements | 33,899.5 | 8,226.0 | 4.12× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 16,900.0 | 4,100.0 | 4.12× faster |
| isneginf | 1,024 elements | 2,890.5 | 701.0 | 4.12× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,600.0 | 1,600.0 | 4.12× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,900.0 | 460.0 | 4.13× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 5,660.0 | 1,370.0 | 4.13× faster |
| Output reuse: less | 8 × 3, float64 | 910.0 | 220.0 | 4.14× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,700.0 | 2,100.0 | 4.14× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,800.0 | 1,400.0 | 4.14× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,300.0 | 2,000.0 | 4.15× faster |
| distance | 1,024 elements | 4,249.5 | 1,020.8 | 4.16× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,505.0 | 360.0 | 4.18× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,350.0 | 800.0 | 4.19× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 12,800.0 | 3,050.0 | 4.20× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,250.0 | 2,200.0 | 4.20× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 15,725.0 | 3,735.0 | 4.21× faster |
| divmod | 1,024 elements | 20,468.5 | 4,861.6 | 4.21× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,600.0 | 1,800.0 | 4.22× faster |
| Array method: any | 3 elements | 2,276.0 | 538.0 | 4.23× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 4,190.0 | 990.0 | 4.23× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,425.2 | 336.7 | 4.23× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,600.0 | 850.0 | 4.24× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 5,870.0 | 1,385.0 | 4.24× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 14,000.0 | 3,300.0 | 4.24× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 10,400.0 | 2,450.0 | 4.24× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,800.0 | 1,600.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 800.0 | 4.25× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,950.0 | 1,400.0 | 4.25× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,700.0 | 400.0 | 4.25× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,700.0 | 1,100.0 | 4.27× faster |
| identity | 2 × 2 | 1,904.5 | 445.5 | 4.27× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,550.0 | 2,000.0 | 4.28× faster |
| Array protocol: contains | 1,024 int64 elements | 2,593.8 | 606.5 | 4.28× faster |
| trace | 1 × 3 | 1,823.0 | 426.0 | 4.28× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 6,000.0 | 1,400.0 | 4.29× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 6,000.0 | 1,400.0 | 4.29× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 6,000.0 | 1,400.0 | 4.29× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,000.0 | 1,400.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,500.0 | 350.0 | 4.29× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,500.0 | 350.0 | 4.29× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 8,150.0 | 1,900.0 | 4.29× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,300.0 | 1,700.0 | 4.29× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 5,720.0 | 1,330.0 | 4.30× faster |
| broadcast shapes | 3 elements | 1,895.0 | 440.5 | 4.30× faster |
| searchsorted | 1,024 elements | 16,817.5 | 3,906.5 | 4.31× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,450.0 | 800.0 | 4.31× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,450.0 | 800.0 | 4.31× faster |
| Output reuse: stack | 8 × 3, float64 | 3,235.0 | 750.0 | 4.31× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 1,200.0 | 4.33× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,950.0 | 450.0 | 4.33× faster |
| positive | 1,024 elements | 1,224.0 | 281.8 | 4.34× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 870.0 | 200.0 | 4.35× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 8,050.0 | 1,850.0 | 4.35× faster |
| Output reuse: hypot | 8 × 3, float64 | 960.0 | 220.0 | 4.36× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 14,000.0 | 3,200.0 | 4.38× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 6,800.0 | 1,550.0 | 4.39× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 25,450.0 | 5,800.0 | 4.39× faster |
| full | 3 elements | 976.5 | 222.5 | 4.39× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,900.0 | 1,800.0 | 4.39× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,150.0 | 1,400.0 | 4.39× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,150.0 | 1,400.0 | 4.39× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,350.0 | 1,900.0 | 4.39× faster |
| variable-count repeat | 8 elements, float64, reversed | 2,200.0 | 500.0 | 4.40× faster |
| Arguments: full like shape | 512 × 3, float64 | 2,210.0 | 500.0 | 4.42× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,200.0 | 1,400.0 | 4.43× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,200.0 | 1,400.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,595.0 | 360.0 | 4.43× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,730.0 | 390.0 | 4.44× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 928.5 | 209.2 | 4.44× faster |
| identity | 32 × 32 | 2,520.5 | 567.0 | 4.45× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 24,900.0 | 5,600.0 | 4.45× faster |
| integer divide | 3 elements, int64 | 1,146.5 | 257.5 | 4.45× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 980.0 | 220.0 | 4.45× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 24,950.0 | 5,600.0 | 4.46× faster |
| 2D vector addition | indexed row, tuple as right operand | 1,400.7 | 314.2 | 4.46× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 10,700.0 | 2,400.0 | 4.46× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 25,050.0 | 5,600.0 | 4.47× faster |
| Arguments: unique equal nan | 512 elements | 13,230.0 | 2,950.0 | 4.48× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 5,965.0 | 1,330.0 | 4.48× faster |
| meshgrid | two 32-element vectors | 15,084.5 | 3,354.0 | 4.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 400.0 | 4.50× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 400.0 | 4.50× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,500.0 | 1,000.0 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,500.0 | 1,000.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,800.0 | 400.0 | 4.50× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,880.0 | 640.0 | 4.50× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,745.0 | 1,940.0 | 4.51× faster |
| around | 1,024 elements | 2,614.5 | 580.0 | 4.51× faster |
| Arguments: index memoryview | 512 × 3, float64 | 8,530.0 | 1,890.0 | 4.51× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 847.6 | 187.8 | 4.51× faster |
| 3D vector addition | existing row, tuple as left operand | 919.6 | 203.7 | 4.51× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 25,750.0 | 5,700.0 | 4.52× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 10,600.0 | 2,345.0 | 4.52× faster |
| cross | 1,024 × 3 | 30,712.5 | 6,784.1 | 4.53× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 929.0 | 204.6 | 4.54× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 25,450.0 | 5,600.0 | 4.54× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 5,000.0 | 1,100.0 | 4.55× faster |
| Output reuse: right shift | 8 × 3, int64 | 1,000.0 | 220.0 | 4.55× faster |
| full like | 3 elements | 1,342.5 | 295.0 | 4.55× faster |
| Arguments: stack axis | 512 × 3, float64 | 7,420.0 | 1,630.0 | 4.55× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 4,100.0 | 900.0 | 4.56× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 4,100.0 | 900.0 | 4.56× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 4,100.0 | 900.0 | 4.56× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 4,100.0 | 900.0 | 4.56× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,455.4 | 319.4 | 4.56× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 3,170.0 | 695.0 | 4.56× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 26,000.0 | 5,700.0 | 4.56× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 26,000.0 | 5,700.0 | 4.56× faster |
| rad2deg | 1,024 elements | 2,760.4 | 605.0 | 4.56× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 25,600.0 | 5,600.0 | 4.57× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,400.0 | 1,400.0 | 4.57× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,400.0 | 1,400.0 | 4.57× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,600.0 | 350.0 | 4.57× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,000.0 | 2,400.0 | 4.58× faster |
| vecdot | 3 elements | 919.0 | 200.5 | 4.58× faster |
| expand dims | 3 elements | 2,155.0 | 469.5 | 4.59× faster |
| integer positive | 1,024 elements, int64 | 1,035.7 | 225.1 | 4.60× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,680.0 | 365.0 | 4.60× faster |
| expand dims | 1,024 elements | 2,170.5 | 471.5 | 4.60× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 24,400.0 | 5,300.0 | 4.60× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 990.0 | 215.0 | 4.60× faster |
| interp.unordered | 3 elements | 1,544.5 | 335.0 | 4.61× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 8,300.0 | 1,800.0 | 4.61× faster |
| searchsorted | 3 elements | 1,107.0 | 239.5 | 4.62× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,700.0 | 800.0 | 4.62× faster |
| integer true divide | 3 elements, int64 | 1,140.3 | 246.4 | 4.63× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 26,850.0 | 5,800.0 | 4.63× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 25,000.0 | 5,400.0 | 4.63× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,890.0 | 840.0 | 4.63× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 26,400.0 | 5,700.0 | 4.63× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 1,100.0 | 4.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,100.0 | 1,100.0 | 4.64× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 25,500.0 | 5,500.0 | 4.64× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 26,450.0 | 5,700.0 | 4.64× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,250.0 | 700.0 | 4.64× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,250.0 | 700.0 | 4.64× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 975.0 | 210.0 | 4.64× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 27,000.0 | 5,800.0 | 4.66× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,850.0 | 1,900.0 | 4.66× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 24,700.0 | 5,300.0 | 4.66× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 4,200.0 | 900.0 | 4.67× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 25,200.0 | 5,400.0 | 4.67× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 8,680.0 | 1,860.0 | 4.67× faster |
| broadcast shapes | 1,024 elements | 1,958.5 | 419.0 | 4.67× faster |
| bincount | 1,024 elements | 2,102.5 | 449.5 | 4.68× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 26,200.0 | 5,600.0 | 4.68× faster |
| Output reuse: left shift | 8 × 3, int64 | 985.0 | 210.0 | 4.69× faster |
| interp | 3 elements | 1,171.0 | 249.5 | 4.69× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 1,000.0 | 4.70× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 24,500.0 | 5,200.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| diff | 1,024 elements | 4,494.0 | 952.5 | 4.72× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,310.0 | 1,970.0 | 4.73× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 23,650.0 | 5,000.0 | 4.73× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 8,050.0 | 1,700.0 | 4.74× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,850.0 | 2,500.0 | 4.74× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 24,650.0 | 5,200.0 | 4.74× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 8,300.0 | 1,750.0 | 4.74× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,800.0 | 800.0 | 4.75× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,600.0 | 1,600.0 | 4.75× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,900.0 | 400.0 | 4.75× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,900.0 | 400.0 | 4.75× faster |
| in-place bitwise and | 1,024 elements | 1,900.0 | 400.0 | 4.75× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 4,110.0 | 865.0 | 4.75× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 1,368.3 | 287.6 | 4.76× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 4,380.0 | 920.0 | 4.76× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 1,439.1 | 302.2 | 4.76× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,810.0 | 380.0 | 4.76× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,810.0 | 380.0 | 4.76× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 913.1 | 191.5 | 4.77× faster |
| degrees | 1,024 elements | 2,344.6 | 491.7 | 4.77× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,250.0 | 1,100.0 | 4.77× faster |
| broadcast to | 3 elements | 3,504.5 | 734.0 | 4.77× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,300.0 | 900.0 | 4.78× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 4,300.0 | 900.0 | 4.78× faster |
| 2D vector addition | indexed row, tuple as left operand | 1,440.4 | 301.4 | 4.78× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,440.5 | 301.4 | 4.78× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,350.0 | 700.0 | 4.79× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 8,150.0 | 1,700.0 | 4.79× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 24,950.0 | 5,200.0 | 4.80× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,300.0 | 1,100.0 | 4.82× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 1,419.3 | 294.0 | 4.83× faster |
| repeat | 3 elements | 1,525.5 | 315.5 | 4.84× faster |
| prod | 1,024 elements | 2,724.0 | 561.5 | 4.85× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 1,419.2 | 292.2 | 4.86× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,485.2 | 305.7 | 4.86× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 1,404.2 | 288.9 | 4.86× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,464.4 | 300.9 | 4.87× faster |
| Output reuse: mean | 512 × 3, float64 | 11,505.0 | 2,360.0 | 4.88× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 24,900.0 | 5,100.0 | 4.88× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 8,550.0 | 1,750.0 | 4.89× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 4,300.0 | 880.0 | 4.89× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,340.0 | 680.0 | 4.91× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,505.4 | 306.1 | 4.92× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 26,600.0 | 5,400.0 | 4.93× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,100.0 | 2,050.0 | 4.93× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 6,900.0 | 1,400.0 | 4.93× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,245.0 | 2,480.0 | 4.94× faster |
| Output reuse: std | 512 × 3, float64 | 32,940.0 | 6,670.0 | 4.94× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,473.2 | 298.3 | 4.94× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 4,200.0 | 850.0 | 4.94× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 8,400.0 | 1,700.0 | 4.94× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 27,200.0 | 5,500.0 | 4.95× faster |
| Arguments: std dtype | 512 × 3, float64 | 31,545.0 | 6,370.0 | 4.95× faster |
| Output reuse: stack | 512 × 3, float64 | 8,280.0 | 1,670.0 | 4.96× faster |
| stack | 3 elements | 3,593.3 | 722.0 | 4.98× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 1,379.2 | 276.8 | 4.98× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,482.2 | 296.6 | 5.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 4,000.0 | 800.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 8,000.0 | 1,600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 3,000.0 | 600.0 | 5.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 2,000.0 | 400.0 | 5.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 2,000.0 | 400.0 | 5.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,500.0 | 1,300.0 | 5.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,500.0 | 900.0 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,500.0 | 300.0 | 5.00× faster |
| in-place bitwise or | 1,024 elements | 2,000.0 | 400.0 | 5.00× faster |
| in-place bitwise xor | 1,024 elements | 2,000.0 | 400.0 | 5.00× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,650.0 | 530.0 | 5.00× faster |
| full | 1,024 elements | 1,346.0 | 269.0 | 5.00× faster |
| full like | 1,024 elements | 1,714.0 | 342.0 | 5.01× faster |
| Output reuse: divmod | 512 × 3, float64 | 25,850.0 | 5,150.0 | 5.02× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,680.0 | 530.0 | 5.06× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 4,300.0 | 850.0 | 5.06× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,600.0 | 1,500.0 | 5.07× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 24,350.0 | 4,800.0 | 5.07× faster |
| integer operator.positive | 1,024 elements, int64 | 1,066.6 | 210.0 | 5.08× faster |
| nonzero | 1,024 elements | 6,561.0 | 1,291.0 | 5.08× faster |
| broadcast to | 1,024 elements | 3,644.0 | 716.5 | 5.09× faster |
| round | 1,024 elements | 2,389.8 | 469.4 | 5.09× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 24,950.0 | 4,900.0 | 5.09× faster |
| matmul | 3 elements | 1,306.9 | 256.3 | 5.10× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 25,000.0 | 4,900.0 | 5.10× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,438.0 | 281.7 | 5.10× faster |
| flatnonzero | 1,024 elements | 7,165.0 | 1,402.0 | 5.11× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 25,600.0 | 5,000.0 | 5.12× faster |
| Output reuse: var | 512 × 3, float64 | 32,495.0 | 6,345.0 | 5.12× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 4,100.0 | 800.0 | 5.12× faster |
| all | 1,024 elements | 4,140.4 | 806.8 | 5.13× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 8,250.0 | 1,600.0 | 5.16× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 3,100.0 | 600.0 | 5.17× faster |
| Arguments: std correction | 512 × 3, float64 | 33,370.0 | 6,450.0 | 5.17× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 8,300.0 | 1,600.0 | 5.19× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 25,950.0 | 5,000.0 | 5.19× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,200.0 | 1,000.0 | 5.20× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 7,800.0 | 1,500.0 | 5.20× faster |
| clip | 1,024 elements | 4,413.9 | 848.4 | 5.20× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 16,715.0 | 3,210.0 | 5.21× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,890.0 | 2,475.0 | 5.21× faster |
| where | 3 elements | 1,086.5 | 208.5 | 5.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 12,250.0 | 2,350.0 | 5.21× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 8,350.0 | 1,600.0 | 5.22× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,950.0 | 1,900.0 | 5.24× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 4,200.0 | 800.0 | 5.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 4,200.0 | 800.0 | 5.25× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 4,200.0 | 800.0 | 5.25× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 2,100.0 | 400.0 | 5.25× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 2,100.0 | 400.0 | 5.25× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 2,100.0 | 400.0 | 5.25× faster |
| 2D vector addition | existing row, tuple as right operand | 1,130.0 | 215.1 | 5.25× faster |
| Array protocol: repr | 1,024 int64 elements | 38,316.5 | 7,284.9 | 5.26× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 25,800.0 | 4,900.0 | 5.27× faster |
| isposinf | 1,024 elements | 3,569.5 | 676.5 | 5.28× faster |
| Arguments: var ddof | 512 × 3, float64 | 33,990.0 | 6,440.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| right shift | 1,024 elements | 2,316.1 | 437.7 | 5.29× faster |
| Arguments: std ddof | 512 × 3, float64 | 35,075.0 | 6,620.0 | 5.30× faster |
| Arguments: var dtype | 512 × 3, float64 | 31,940.0 | 6,015.0 | 5.31× faster |
| hstack | 1,024 elements | 3,525.8 | 663.1 | 5.32× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 8,000.0 | 1,500.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 14,950.0 | 2,800.0 | 5.34× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,800.0 | 2,200.0 | 5.36× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 4,300.0 | 800.0 | 5.38× faster |
| Arguments: var correction | 512 × 3, float64 | 32,805.0 | 6,095.0 | 5.38× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,800.0 | 3,300.0 | 5.39× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 5,400.0 | 1,000.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,800.0 | 700.0 | 5.43× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 1,121.9 | 206.0 | 5.45× faster |
| 3D vector addition | existing row, tuple as right operand | 1,168.9 | 214.3 | 5.45× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 13,330.0 | 2,440.0 | 5.46× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 15,300.0 | 2,800.0 | 5.46× faster |
| fabs | 1,024 elements | 2,841.0 | 519.5 | 5.47× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,950.0 | 2,000.0 | 5.48× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,600.0 | 3,200.0 | 5.50× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 5,390.0 | 980.0 | 5.50× faster |
| Output reuse: nansum | 512 × 3, float64 | 14,265.0 | 2,580.0 | 5.53× faster |
| Output reuse: prod | 512 × 3, float64 | 7,300.0 | 1,315.0 | 5.55× faster |
| Output reuse: radians | 512 × 3, float64 | 3,220.0 | 580.0 | 5.55× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 1,185.9 | 213.4 | 5.56× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,560.0 | 640.0 | 5.56× faster |
| Array method: mean | 1,024 elements | 4,102.0 | 737.0 | 5.57× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 8,350.0 | 1,500.0 | 5.57× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,900.0 | 700.0 | 5.57× faster |
| 2D vector subtraction | existing row, tuple as left operand | 1,119.1 | 200.8 | 5.57× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,700.0 | 1,200.0 | 5.58× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,300.0 | 2,200.0 | 5.59× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 5,620.0 | 1,005.0 | 5.59× faster |
| 2D vector subtraction | existing row, tuple as right operand | 1,131.5 | 202.2 | 5.60× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 8,400.0 | 1,500.0 | 5.60× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 16,800.0 | 3,000.0 | 5.60× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 1,118.4 | 198.8 | 5.63× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 5,295.0 | 940.0 | 5.63× faster |
| 2D vector addition | existing row, tuple as left operand | 1,113.7 | 197.7 | 5.63× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 8,450.0 | 1,500.0 | 5.63× faster |
| 3D vector subtraction | existing row, tuple as left operand | 1,184.3 | 210.1 | 5.64× faster |
| take | 1,024 elements | 4,983.5 | 883.5 | 5.64× faster |
| hypot | 1,024 elements | 6,066.4 | 1,072.2 | 5.66× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 8,500.0 | 1,500.0 | 5.67× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| interp | 1,024 elements | 8,877.5 | 1,566.5 | 5.67× faster |
| sum function: out | 8 × 4 × 3, float64 | 3,345.0 | 590.0 | 5.67× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 7,950.0 | 1,400.0 | 5.68× faster |
| integer operator.matmul | 3 elements, int64 | 1,040.9 | 183.3 | 5.68× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 18,750.0 | 3,300.0 | 5.68× faster |
| argmax | 3 elements | 969.5 | 170.0 | 5.70× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,850.0 | 1,200.0 | 5.71× faster |
| 2D vector cross product | pre-existing rows | 636.1 | 111.3 | 5.72× faster |
| argmin | 3 elements | 1,173.0 | 204.5 | 5.74× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 17,800.0 | 3,100.0 | 5.74× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 1,167.7 | 203.1 | 5.75× faster |
| 3D vector subtraction | existing row, tuple as right operand | 1,188.7 | 206.5 | 5.76× faster |
| Output reuse: hypot | 512 × 3, float64 | 8,510.0 | 1,475.0 | 5.77× faster |
| Output reuse: copysign | 512 × 3, float64 | 4,385.0 | 760.0 | 5.77× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,350.0 | 1,100.0 | 5.77× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 6,350.0 | 1,100.0 | 5.77× faster |
| argsort | 3 elements, non-monotonic | 1,412.0 | 243.5 | 5.80× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,800.0 | 1,000.0 | 5.80× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,500.0 | 600.0 | 5.83× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 7,000.0 | 1,200.0 | 5.83× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,500.0 | 600.0 | 5.83× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 18,700.0 | 3,200.0 | 5.84× faster |
| allclose | 1,024 elements | 37,503.0 | 6,409.0 | 5.85× faster |
| integer operator.true divide | 3 elements, int64 | 1,268.7 | 215.3 | 5.89× faster |
| around | 3 elements | 1,705.0 | 289.0 | 5.90× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,800.0 | 2,000.0 | 5.90× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 12,100.0 | 2,050.0 | 5.90× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 6,500.0 | 1,100.0 | 5.91× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,550.0 | 600.0 | 5.92× faster |
| meshgrid | two 3-element vectors | 13,733.0 | 2,305.5 | 5.96× faster |
| Arguments: take clip | 512 × 3, float64 | 7,605.0 | 1,275.0 | 5.96× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 8,650.0 | 1,450.0 | 5.97× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,600.0 | 600.0 | 6.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 18,600.0 | 3,100.0 | 6.00× faster |
| zeros like: dtype=bool | 8 elements | 1,560.0 | 260.0 | 6.00× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 18,700.0 | 3,100.0 | 6.03× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 5,500.0 | 910.0 | 6.04× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,500.0 | 1,900.0 | 6.05× faster |
| Arguments: take wrap | 512 × 3, float64 | 7,740.0 | 1,270.0 | 6.09× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,750.0 | 1,100.0 | 6.14× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,700.0 | 1,900.0 | 6.16× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 600.0 | 6.17× faster |
| Arguments: prod dtype | 8 × 3, float64 | 3,330.0 | 540.0 | 6.17× faster |
| operator.right shift | 1,024 elements | 2,544.2 | 412.1 | 6.17× faster |
| operator.matmul | 3 elements | 972.5 | 157.5 | 6.17× faster |
| array split | 1,024 elements | 10,567.5 | 1,711.0 | 6.18× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 3,100.0 | 500.0 | 6.20× faster |
| ravel multi index | 1,024 elements | 6,966.5 | 1,117.5 | 6.23× faster |
| split | 3 elements | 10,176.0 | 1,627.0 | 6.25× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 31,815.0 | 5,080.0 | 6.26× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,900.0 | 1,100.0 | 6.27× faster |
| left shift | 1,024 elements | 1,862.9 | 296.3 | 6.29× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 14,200.0 | 2,255.0 | 6.30× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 83,075.0 | 13,165.0 | 6.31× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 7,660.0 | 1,210.0 | 6.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 600.0 | 6.33× faster |
| sum | 1,024 elements | 2,570.8 | 404.9 | 6.35× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,100.0 | 1,900.0 | 6.37× faster |
| zeros like: dtype=int | 8 elements | 1,530.0 | 240.0 | 6.38× faster |
| Arguments: array split axis | 8 × 3, float64 | 7,035.0 | 1,100.0 | 6.40× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,400.0 | 1,000.0 | 6.40× faster |
| zeros like: dtype=bool | 512 elements | 1,600.0 | 250.0 | 6.40× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,715.0 | 580.0 | 6.41× faster |
| array | 1,024 elements | 40,771.0 | 6,364.7 | 6.41× faster |
| Array method: sum | 3 elements | 799.1 | 124.5 | 6.42× faster |
| Arguments: array split axis | 512 × 3, float64 | 7,385.0 | 1,150.0 | 6.42× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 21,850.0 | 3,400.0 | 6.43× faster |
| Output reuse: round | 8 × 3, float64 | 1,350.0 | 210.0 | 6.43× faster |
| Output reuse: nanmax | 512 × 3, float64 | 21,615.0 | 3,360.0 | 6.43× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 72,140.0 | 11,190.0 | 6.45× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,250.0 | 500.0 | 6.50× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,500.0 | 1,000.0 | 6.50× faster |
| in-place mod | 3 elements | 1,300.0 | 200.0 | 6.50× faster |
| in-place bitwise and | 3 elements | 1,300.0 | 200.0 | 6.50× faster |
| in-place bitwise xor | 3 elements | 1,300.0 | 200.0 | 6.50× faster |
| in-place right shift | 3 elements | 1,300.0 | 200.0 | 6.50× faster |
| zeros like: dtype=int | 512 elements | 1,760.0 | 270.0 | 6.52× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 8,500.0 | 1,300.0 | 6.54× faster |
| zeros like: dtype=float | 8 elements | 1,540.0 | 235.0 | 6.55× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,200.0 | 1,250.0 | 6.56× faster |
| split | 1,024 elements | 11,825.0 | 1,799.5 | 6.57× faster |
| operator.left shift | 1,024 elements | 1,873.4 | 284.9 | 6.58× faster |
| array split | 3 elements | 9,368.0 | 1,424.0 | 6.58× faster |
| zeros like: dtype=float | 512 elements | 1,780.0 | 270.0 | 6.59× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,300.0 | 500.0 | 6.60× faster |
| Output reuse: amin | 8 × 3, float64 | 2,640.0 | 400.0 | 6.60× faster |
| Output reuse: amax | 8 × 3, float64 | 2,650.0 | 400.0 | 6.62× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 73,865.0 | 11,125.0 | 6.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 8,300.0 | 1,250.0 | 6.64× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,330.0 | 200.0 | 6.65× faster |
| random.randint | 1,024 elements | 20,850.0 | 3,132.5 | 6.66× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 21,300.0 | 3,200.0 | 6.66× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 2,000.0 | 300.0 | 6.67× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 22,700.0 | 3,400.0 | 6.68× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 22,100.0 | 3,300.0 | 6.70× faster |
| Output reuse: argmin | 512 × 3, float64 | 6,630.0 | 990.0 | 6.70× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 87,455.0 | 13,030.0 | 6.71× faster |
| Output reuse: nanmin | 512 × 3, float64 | 24,020.0 | 3,565.0 | 6.74× faster |
| in-place left shift | 3 elements | 1,350.0 | 200.0 | 6.75× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,400.0 | 500.0 | 6.80× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,910.0 | 280.0 | 6.82× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 21,150.0 | 3,100.0 | 6.82× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 23,600.0 | 3,450.0 | 6.84× faster |
| radians | 1,024 elements | 2,833.5 | 414.1 | 6.84× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 6,850.0 | 1,000.0 | 6.85× faster |
| deg2rad | 1,024 elements | 2,378.1 | 345.1 | 6.89× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 14,755.0 | 2,140.0 | 6.89× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,450.0 | 500.0 | 6.90× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,450.0 | 500.0 | 6.90× faster |
| nansum | 1,024 elements, finite/NaN | 10,702.5 | 1,550.0 | 6.90× faster |
| argwhere | 1,024 elements | 8,641.5 | 1,251.3 | 6.91× faster |
| Output reuse: vecdot | 512 × 3, float64 | 7,115.0 | 1,030.0 | 6.91× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 23,500.0 | 3,400.0 | 6.91× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 8,300.0 | 1,200.0 | 6.92× faster |
| Array method: all | 3 elements | 1,692.7 | 243.8 | 6.94× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,950.0 | 1,000.0 | 6.95× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 4,380.0 | 630.0 | 6.95× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 500.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,500.0 | 500.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 500.0 | 7.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 2,100.0 | 300.0 | 7.00× faster |
| in-place bitwise or | 3 elements | 1,400.0 | 200.0 | 7.00× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,650.0 | 520.0 | 7.02× faster |
| Array method: mean | 3 elements | 3,444.0 | 490.0 | 7.03× faster |
| unique: return index, return counts, return inverse | 512 elements | 40,770.0 | 5,780.0 | 7.05× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 21,900.0 | 3,100.0 | 7.06× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 8,600.0 | 1,200.0 | 7.17× faster |
| Array method: any | 1,024 elements | 3,694.0 | 514.5 | 7.18× faster |
| ones | 1,024 elements | 1,804.7 | 251.2 | 7.18× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,465.0 | 760.0 | 7.19× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 500.0 | 7.20× faster |
| Output reuse: argmax | 512 × 3, float64 | 7,110.0 | 980.0 | 7.26× faster |
| Output reuse: sum | 8 × 3, float64 | 2,330.0 | 320.0 | 7.28× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,847.0 | 3,815.5 | 7.30× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,650.0 | 500.0 | 7.30× faster |
| prod | 3 elements | 1,442.5 | 197.5 | 7.30× faster |
| ones like | 1,024 elements | 1,928.0 | 262.0 | 7.36× faster |
| inner | 3 elements | 1,046.0 | 142.0 | 7.37× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,910.0 | 530.0 | 7.38× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,985.0 | 540.0 | 7.38× faster |
| ones like | 3 elements | 1,551.5 | 210.0 | 7.39× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 7,800.0 | 1,050.0 | 7.43× faster |
| Output reuse: prod | 8 × 3, float64 | 2,230.0 | 300.0 | 7.43× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,750.0 | 500.0 | 7.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 9,000.0 | 1,200.0 | 7.50× faster |
| Arguments: diff order axis | 8 × 3, float64 | 5,490.0 | 730.0 | 7.52× faster |
| sin | 1,024 elements | 5,596.9 | 743.3 | 7.53× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 8,620.0 | 1,140.0 | 7.56× faster |
| cos | 1,024 elements | 4,797.1 | 634.1 | 7.57× faster |
| Output reuse: floor divide | 512 × 3, float64 | 26,290.0 | 3,470.0 | 7.58× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,800.0 | 500.0 | 7.60× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,550.0 | 730.0 | 7.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,050.0 | 400.0 | 7.62× faster |
| sort | 1,024 elements, non-monotonic, repeated | 23,328.5 | 3,049.0 | 7.65× faster |
| indices | 2 × 2 | 2,929.0 | 382.0 | 7.67× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 29,200.0 | 3,800.0 | 7.68× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,690.0 | 740.0 | 7.69× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,100.0 | 2,200.0 | 7.77× faster |
| zeros like | 1,024 elements | 1,573.3 | 202.4 | 7.77× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 2,210.0 | 280.0 | 7.89× faster |
| Output reuse: logical and | 8 × 3, float64 | 2,210.0 | 280.0 | 7.89× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 30,100.0 | 3,800.0 | 7.92× faster |
| Arguments: clip aliases | 8 × 3, float64 | 3,260.0 | 410.0 | 7.95× faster |
| Arguments: unique options | 512 elements | 41,910.0 | 5,240.0 | 8.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,000.0 | 500.0 | 8.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,000.0 | 500.0 | 8.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,600.0 | 450.0 | 8.00× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,495.0 | 310.0 | 8.05× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 29,800.0 | 3,700.0 | 8.05× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 29,000.0 | 3,600.0 | 8.06× faster |
| cumsum | 3 elements | 1,744.0 | 215.5 | 8.09× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,590.0 | 320.0 | 8.09× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 5,510.0 | 680.0 | 8.10× faster |
| Output reuse: logical xor | 8 × 3, float64 | 2,190.0 | 270.0 | 8.11× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,250.0 | 400.0 | 8.12× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 17,100.0 | 2,100.0 | 8.14× faster |
| Output reuse: take | 8 × 3, float64 | 2,040.0 | 250.0 | 8.16× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,100.0 | 500.0 | 8.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,100.0 | 500.0 | 8.20× faster |
| Arguments: interp period | 8 elements | 13,220.0 | 1,610.0 | 8.21× faster |
| round | 3 elements | 1,609.9 | 195.7 | 8.23× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,300.0 | 400.0 | 8.25× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,925.0 | 475.0 | 8.26× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 5,000.0 | 600.0 | 8.33× faster |
| Arguments: index memoryview | 8 × 3, float64 | 2,000.0 | 240.0 | 8.33× faster |
| Output reuse: any | 8 × 3, float64 | 2,505.0 | 300.0 | 8.35× faster |
| 2D vector dot product | pre-existing rows | 891.4 | 106.5 | 8.37× faster |
| mean | 1,024 elements | 3,464.5 | 413.0 | 8.39× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 5,050.0 | 600.0 | 8.42× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 450.0 | 8.44× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 5,500.0 | 650.0 | 8.46× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 400.0 | 8.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,400.0 | 400.0 | 8.50× faster |
| random.uniform | 3 elements | 3,099.0 | 363.0 | 8.54× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,500.0 | 290.0 | 8.62× faster |
| Output reuse: all | 8 × 3, float64 | 2,500.0 | 290.0 | 8.62× faster |
| any | 3 elements | 2,314.5 | 268.0 | 8.64× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 377,395.0 | 43,595.0 | 8.66× faster |
| unique: return index | 8 elements | 6,595.0 | 760.0 | 8.68× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,500.0 | 400.0 | 8.75× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 3,500.0 | 400.0 | 8.75× faster |
| outer | 3 elements | 2,420.0 | 274.5 | 8.82× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 350.0 | 8.86× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 6,555.0 | 740.0 | 8.86× faster |
| 3D vector dot product | pre-existing rows | 971.7 | 108.8 | 8.93× faster |
| repeat | 1,024 elements | 9,903.5 | 1,107.5 | 8.94× faster |
| hstack | 3 elements | 2,434.6 | 271.1 | 8.98× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,500.0 | 500.0 | 9.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,600.0 | 400.0 | 9.00× faster |
| vector norm: ord=1, axis=0 | 8 elements | 2,070.0 | 230.0 | 9.00× faster |
| Output reuse: logical or | 8 × 3, float64 | 2,160.0 | 240.0 | 9.00× faster |
| Output reuse: take | 512 × 3, float64 | 6,780.0 | 750.0 | 9.04× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 35,215.0 | 3,895.0 | 9.04× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,650.0 | 400.0 | 9.12× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 4,600.0 | 500.0 | 9.20× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 4,600.0 | 500.0 | 9.20× faster |
| isneginf | 3 elements | 1,650.5 | 179.0 | 9.22× faster |
| zeros like | 3 elements | 1,278.7 | 137.7 | 9.29× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,750.0 | 400.0 | 9.38× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 6,700.0 | 710.0 | 9.44× faster |
| dot | 3 elements | 1,022.3 | 107.8 | 9.48× faster |
| var | 1,024 elements | 13,406.0 | 1,411.5 | 9.50× faster |
| ptp | 3 elements | 2,577.5 | 271.0 | 9.51× faster |
| mean function: out | 8 × 4 × 3, float64 | 6,385.0 | 670.0 | 9.53× faster |
| clip | 3 elements | 3,274.2 | 340.6 | 9.61× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 300.0 | 9.67× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 30,100.0 | 3,100.0 | 9.71× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,850.0 | 190.0 | 9.74× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,900.0 | 400.0 | 9.75× faster |
| diagflat | 32 elements | 7,528.0 | 772.0 | 9.75× faster |
| Output reuse: logical and | 512 × 3, float64 | 5,485.0 | 560.0 | 9.79× faster |
| amax | 3 elements | 1,570.9 | 157.9 | 9.95× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 300.0 | 10.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 4,000.0 | 400.0 | 10.00× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 30,050.0 | 3,000.0 | 10.02× faster |
| linspace: dtype=int64 | 8 samples | 8,305.0 | 820.0 | 10.13× faster |
| tile | 1,024 elements | 5,019.5 | 495.0 | 10.14× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 6,515.0 | 640.0 | 10.18× faster |
| Output reuse: all | 512 × 3, float64 | 10,710.0 | 1,050.0 | 10.20× faster |
| std | 1,024 elements | 14,193.5 | 1,389.5 | 10.21× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 26,430.0 | 2,580.0 | 10.24× faster |
| arccos | 1,024 elements | 7,265.1 | 706.7 | 10.28× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 300.0 | 10.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,100.0 | 300.0 | 10.33× faster |
| linspace | 1,024 elements | 10,455.0 | 1,005.4 | 10.40× faster |
| amin | 3 elements | 1,616.5 | 155.4 | 10.40× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,885.0 | 5,945.0 | 10.41× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,345.0 | 5,780.0 | 10.44× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,620.0 | 250.0 | 10.48× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 26,055.0 | 2,480.0 | 10.51× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 25,960.0 | 2,460.0 | 10.55× faster |
| interp.periodic | 3 elements | 18,435.0 | 1,740.5 | 10.59× faster |
| linspace: dtype=float64 | 8 samples | 6,940.0 | 655.0 | 10.60× faster |
| unique: axis=0, return counts | 512 × 2 | 265,805.0 | 25,070.0 | 10.60× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 8,500.0 | 800.0 | 10.62× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,845.0 | 5,755.0 | 10.75× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,830.0 | 5,720.0 | 10.81× faster |
| vector norm: ord=3, axis=0 | 8 elements | 5,210.0 | 480.0 | 10.85× faster |
| cumprod | 3 elements | 1,703.9 | 156.5 | 10.89× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,450.0 | 500.0 | 10.90× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 65,485.0 | 6,000.0 | 10.91× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 7,650.0 | 700.0 | 10.93× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 300.0 | 11.00× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,530.0 | 230.0 | 11.00× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 64,195.0 | 5,820.0 | 11.03× faster |
| diagflat | 3 elements | 6,899.0 | 620.0 | 11.13× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 5,380.0 | 480.0 | 11.21× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 15,700.0 | 1,400.0 | 11.21× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 4,500.0 | 400.0 | 11.25× faster |
| unique: axis=0, return index | 512 × 2 | 276,095.0 | 24,415.0 | 11.31× faster |
| sum | 3 elements | 2,057.6 | 181.3 | 11.35× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,790.0 | 330.0 | 11.48× faster |
| ones | 3 elements | 1,475.1 | 128.4 | 11.49× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 49,600.0 | 4,300.0 | 11.53× faster |
| linspace: dtype=bool | 8 samples | 7,500.0 | 650.0 | 11.54× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 16,200.0 | 1,400.0 | 11.57× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 70,365.0 | 6,030.0 | 11.67× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 67,550.0 | 5,780.0 | 11.69× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,900.0 | 500.0 | 11.80× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,900.0 | 500.0 | 11.80× faster |
| tan | 1,024 elements | 9,705.8 | 819.7 | 11.84× faster |
| Output reuse: isposinf | 8 × 3, float64 | 2,280.0 | 190.0 | 12.00× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 15,700.0 | 1,300.0 | 12.08× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 67,650.0 | 5,600.0 | 12.08× faster |
| 3D vector squared length | pre-existing rows | 1,128.3 | 93.3 | 12.09× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 20,600.0 | 1,700.0 | 12.12× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 14,550.0 | 1,200.0 | 12.12× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 66,700.0 | 5,500.0 | 12.13× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 305,480.0 | 25,050.0 | 12.19× faster |
| squared length | 3 elements | 1,127.0 | 92.2 | 12.22× faster |
| mean | 3 elements | 2,880.5 | 235.5 | 12.23× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 3,320.0 | 270.0 | 12.30× faster |
| isposinf | 3 elements | 2,172.5 | 176.5 | 12.31× faster |
| linspace: endpoint=False | 8 samples | 5,300.0 | 430.0 | 12.33× faster |
| 2D vector squared length | pre-existing rows | 1,129.5 | 91.5 | 12.34× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 16,050.0 | 1,300.0 | 12.35× faster |
| nansum | 3 elements, finite/NaN | 4,723.5 | 382.0 | 12.37× faster |
| Output reuse: nanmin | 8 × 3, float64 | 4,210.0 | 340.0 | 12.38× faster |
| unravel index | 1,024 elements | 17,435.0 | 1,407.0 | 12.39× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 5,000.0 | 400.0 | 12.50× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 20,100.0 | 1,600.0 | 12.56× faster |
| Output reuse: nanmax | 8 × 3, float64 | 4,160.0 | 330.0 | 12.61× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,400.0 | 500.0 | 12.80× faster |
| linspace: retstep=True | 8 samples | 6,160.0 | 480.0 | 12.83× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 16,750.0 | 1,300.0 | 12.88× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 16,800.0 | 1,300.0 | 12.92× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 8,715.0 | 670.0 | 13.01× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 27,450.0 | 2,100.0 | 13.07× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 17,000.0 | 1,300.0 | 13.08× faster |
| unique with inverse indices | 512 elements, int64, reversed | 56,300.0 | 4,300.0 | 13.09× faster |
| tile | 3 elements | 4,118.5 | 312.0 | 13.20× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 21,605.0 | 1,615.0 | 13.38× faster |
| any | 1,024 elements | 3,597.5 | 268.0 | 13.42× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,750.0 | 500.0 | 13.50× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 28,600.0 | 2,100.0 | 13.62× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 15,300.0 | 1,100.0 | 13.91× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 16,750.0 | 1,200.0 | 13.96× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 5,600.0 | 400.0 | 14.00× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 19,650.0 | 1,400.0 | 14.04× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 4,520.0 | 320.0 | 14.12× faster |
| mean method: out | 512 × 4 × 3, float64 | 64,945.0 | 4,590.0 | 14.15× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,100.0 | 500.0 | 14.20× faster |
| mean function: out | 512 × 4 × 3, float64 | 68,005.0 | 4,710.0 | 14.44× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,250.0 | 500.0 | 14.50× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 65,160.0 | 4,450.0 | 14.64× faster |
| 2D vector length (norm) | pre-existing rows | 1,842.8 | 124.1 | 14.85× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 68,460.0 | 4,610.0 | 14.85× faster |
| linspace: array endpoints, axis=1 | 512 samples | 31,295.0 | 2,100.0 | 14.90× faster |
| all | 3 elements | 2,568.6 | 170.8 | 15.04× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,050.0 | 400.0 | 15.12× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 20,150.0 | 1,300.0 | 15.50× faster |
| roll | 1,024 elements | 8,805.0 | 565.0 | 15.58× faster |
| 3D vector length (norm) | pre-existing rows | 1,961.0 | 124.8 | 15.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,100.0 | 450.0 | 15.78× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 15,800.0 | 1,000.0 | 15.80× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 15,800.0 | 1,000.0 | 15.80× faster |
| linalg.norm | 3 elements | 1,930.3 | 121.5 | 15.89× faster |
| 3D vector distance | pre-existing rows | 2,984.7 | 186.2 | 16.03× faster |
| distance | 3 elements | 3,025.9 | 186.3 | 16.24× faster |
| determinant | 3 × 3 | 3,447.4 | 212.1 | 16.25× faster |
| Output reuse: mean | 8 × 3, float64 | 5,240.0 | 320.0 | 16.38× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,770.0 | 230.0 | 16.39× faster |
| 2D vector distance | pre-existing rows | 3,030.4 | 184.2 | 16.45× faster |
| linalg.det | 3 × 3 | 3,450.6 | 207.8 | 16.61× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 6,700.0 | 400.0 | 16.75× faster |
| argwhere | 3 elements | 2,749.7 | 163.6 | 16.81× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,800.0 | 400.0 | 17.00× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 4,265.0 | 250.0 | 17.06× faster |
| Output reuse: any | 512 × 3, float64 | 10,835.0 | 635.0 | 17.06× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 15,650.0 | 900.0 | 17.39× faster |
| random.seed | seed value | 2,126.0 | 122.0 | 17.43× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 15,800.0 | 900.0 | 17.56× faster |
| 2D vector squared distance | pre-existing rows | 1,967.4 | 111.5 | 17.64× faster |
| squared distance | 3 elements | 2,031.1 | 115.1 | 17.65× faster |
| Output reuse: var | 8 × 3, float64 | 13,310.0 | 750.0 | 17.75× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 16,200.0 | 900.0 | 18.00× faster |
| in-place mod | 1,024 elements | 10,800.0 | 600.0 | 18.00× faster |
| roll | 3 elements | 7,947.0 | 438.5 | 18.12× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,300.0 | 400.0 | 18.25× faster |
| random.randint | 3 elements | 8,425.5 | 459.5 | 18.34× faster |
| unique | 1,024 elements | 17,006.5 | 927.2 | 18.34× faster |
| nanmin | 3 elements, finite/NaN | 3,259.0 | 177.5 | 18.36× faster |
| Output reuse: std | 8 × 3, float64 | 13,985.0 | 760.0 | 18.40× faster |
| nanmax | 3 elements, finite/NaN | 3,160.0 | 171.5 | 18.43× faster |
| unique: return counts | 8 elements | 12,430.0 | 670.0 | 18.55× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 16,900.0 | 900.0 | 18.78× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 16,900.0 | 900.0 | 18.78× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 16,950.0 | 900.0 | 18.83× faster |
| normalize | 3 elements | 3,157.3 | 165.8 | 19.04× faster |
| 3D vector squared distance | pre-existing rows | 1,945.3 | 99.9 | 19.47× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 49,050.0 | 2,500.0 | 19.62× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 13,950.0 | 700.0 | 19.93× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 79,370.0 | 3,970.0 | 19.99× faster |
| Output reuse: logical or | 512 × 3, float64 | 5,280.0 | 260.0 | 20.31× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 81,270.0 | 4,000.0 | 20.32× faster |
| 2D vector normalization | pre-existing rows | 3,474.8 | 170.5 | 20.38× faster |
| Output reuse: nansum | 8 × 3, float64 | 6,550.0 | 320.0 | 20.47× faster |
| linspace: array endpoints, axis=1 | 8 samples | 19,650.0 | 940.0 | 20.90× faster |
| unique: return index, return counts, return inverse | 8 elements | 23,655.0 | 1,120.0 | 21.12× faster |
| sum method: out | 512 × 4 × 3, float64 | 59,835.0 | 2,800.0 | 21.37× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 87,635.0 | 4,090.0 | 21.43× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 60,305.0 | 2,800.0 | 21.54× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 91,605.0 | 4,235.0 | 21.63× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 17,980.0 | 830.0 | 21.66× faster |
| sum function: out | 512 × 4 × 3, float64 | 61,435.0 | 2,810.0 | 21.86× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 61,905.0 | 2,730.0 | 22.68× faster |
| Arguments: var ddof | 8 × 3, float64 | 13,280.0 | 585.0 | 22.70× faster |
| unique with inverse indices | 512 elements, float64, reversed | 59,300.0 | 2,600.0 | 22.81× faster |
| Arguments: unique equal nan | 8 elements | 11,965.0 | 520.0 | 23.01× faster |
| 3D vector normalization | pre-existing rows | 3,440.3 | 148.6 | 23.15× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 13,950.0 | 600.0 | 23.25× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 14,250.0 | 600.0 | 23.75× faster |
| Array protocol: contains | 3 int64 elements | 1,880.6 | 78.4 | 23.99× faster |
| Arguments: std ddof | 8 × 3, float64 | 13,975.0 | 570.0 | 24.52× faster |
| linspace | 3 elements | 8,428.5 | 339.7 | 24.81× faster |
| Arguments: unique options | 8 elements | 22,965.0 | 920.0 | 24.96× faster |
| unique with inverse indices | 8 elements, int64, reversed | 19,000.0 | 750.0 | 25.33× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 15,250.0 | 600.0 | 25.42× faster |
| Arguments: var correction | 8 × 3, float64 | 13,810.0 | 540.0 | 25.57× faster |
| Arguments: std correction | 8 × 3, float64 | 14,575.0 | 520.0 | 28.03× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 19,950.0 | 700.0 | 28.50× faster |
| Arguments: var dtype | 8 × 3, float64 | 13,975.0 | 490.0 | 28.52× faster |
| Arguments: std dtype | 8 × 3, float64 | 14,790.0 | 510.0 | 29.00× faster |
| unique | 3 elements | 9,600.0 | 312.2 | 30.75× faster |
| unique with inverse indices | 8 elements, float64, reversed | 21,800.0 | 700.0 | 31.14× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 23,700.0 | 700.0 | 33.86× faster |
| isclose | 3 elements | 26,475.5 | 673.5 | 39.31× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 52,130.0 | 1,120.0 | 46.54× faster |
| std | 3 elements | 12,229.5 | 247.5 | 49.41× faster |
| unique: axis=0, return index | 8 × 2 | 40,975.0 | 790.0 | 51.87× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 63,880.0 | 1,140.0 | 56.04× faster |
| var | 3 elements | 10,700.5 | 182.5 | 58.63× faster |
| unique: axis=0, return counts | 8 × 2 | 53,375.0 | 790.0 | 67.56× faster |
| allclose | 3 elements | 29,834.5 | 402.0 | 74.22× faster |
| 3D vector cross product | pre-existing rows | 28,801.0 | 186.2 | 154.68× faster |
| cross | 3 elements | 28,493.0 | 156.6 | 181.95× faster |
| Array protocol: repr | 3 int64 elements | 24,769.0 | 113.2 | 218.81× faster |
| coplanar | 4 points | 39,903.0 | 78.5 | 508.32× faster |
| coplanar | 1,024 points | 1,677,556.5 | 2,485.5 | 674.94× faster |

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
