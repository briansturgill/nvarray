# nvarray full benchmark (amd64, windows)

**2026-12-16 08:43 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1989/1997**
Median nvarray vs NumPy: **3.50× faster** · Average nvarray vs NumPy: **5.64× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| ascontiguousarray **NumPy wins** | 3 elements | 91.5 | 94.0 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 92.0 | 94.5 | 1.03× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 52.5 | 53.2 | 1.01× slower |
| Array method: tobytes **NumPy wins** | 1,024 elements | 237.9 | 240.8 | 1.01× slower |
| asarray **NumPy wins** | 3 elements | 93.5 | 94.0 | 1.01× slower |
| Output reuse: log1p **NumPy wins** | 512 × 3, float64 | 10,400.0 | 10,440.0 | 1.00× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 52.9 | 53.1 | 1.00× slower |
| ascontiguousarray | 1,024 elements | 93.5 | 93.5 | same speed |
| Output reuse: arctan2 | 512 × 3, float64 | 20,120.0 | 19,300.0 | 1.04× faster |
| Output reuse: expm1 | 512 × 3, float64 | 9,150.0 | 8,750.0 | 1.05× faster |
| Output reuse: log10 | 512 × 3, float64 | 8,380.0 | 7,830.0 | 1.07× faster |
| Output reuse: log2 | 512 × 3, float64 | 13,360.0 | 12,460.0 | 1.07× faster |
| Array protocol: reversed | 3 int64 elements | 342.8 | 319.6 | 1.07× faster |
| Output reuse: power | 512 × 3, float64 | 27,540.0 | 25,630.0 | 1.07× faster |
| Output reuse: sinh | 512 × 3, float64 | 12,490.0 | 11,530.0 | 1.08× faster |
| Array method: tobytes | 3 elements | 104.8 | 96.7 | 1.08× faster |
| Output reuse: log | 512 × 3, float64 | 8,040.0 | 7,340.0 | 1.10× faster |
| arcsinh | 1,024 elements | 18,488.5 | 16,838.0 | 1.10× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 27,470.0 | 25,000.0 | 1.10× faster |
| Array method: tolist | 3 elements | 139.7 | 126.9 | 1.10× faster |
| sinh | 1,024 elements | 8,809.5 | 7,978.5 | 1.10× faster |
| log2 | 1,024 elements | 9,088.0 | 8,200.5 | 1.11× faster |
| log | 1,024 elements | 5,721.0 | 5,149.5 | 1.11× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 87,110.0 | 78,204.0 | 1.11× faster |
| log10 | 1,024 elements | 5,988.5 | 5,350.5 | 1.12× faster |
| log1p | 1,024 elements | 7,833.0 | 6,976.5 | 1.12× faster |
| expm1 | 1,024 elements | 6,432.0 | 5,697.5 | 1.13× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,955.0 | 8,815.0 | 1.13× faster |
| Output reuse: tan | 512 × 3, float64 | 6,470.0 | 5,690.0 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 75,475.0 | 66,263.0 | 1.14× faster |
| Arguments: array copy | 512 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| arcsin | 1,024 elements | 6,836.5 | 5,971.0 | 1.14× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,100.0 | 1,800.0 | 1.17× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,637.9 | 2,251.1 | 1.17× faster |
| Array method: tolist | 1,024 elements | 17,393.5 | 14,833.5 | 1.17× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,665.0 | 8,240.0 | 1.17× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,210.0 | 6,985.0 | 1.18× faster |
| Array method: tolist.rows | 3 × 3 float64 | 206.5 | 175.0 | 1.18× faster |
| Array method: transpose | 3 elements | 237.5 | 200.5 | 1.18× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 69,351.5 | 58,467.0 | 1.19× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| exp | 1,024 elements | 5,790.5 | 4,821.5 | 1.20× faster |
| arctan | 1,024 elements | 5,933.0 | 4,938.5 | 1.20× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 54,916.5 | 45,646.0 | 1.20× faster |
| sin out | 512 elements | 2,970.0 | 2,460.0 | 1.21× faster |
| Array method: transpose | 1,024 elements | 239.5 | 197.5 | 1.21× faster |
| Output reuse: cos | 512 × 3, float64 | 4,640.0 | 3,780.0 | 1.23× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Arguments: asarray copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Array method: reshape | 1,024 elements | 221.3 | 179.5 | 1.23× faster |
| Output reuse: exp | 512 × 3, float64 | 9,010.0 | 7,250.0 | 1.24× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,630.0 | 1,270.0 | 1.28× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| Arguments: astype copy | 512 × 3, float64 | 170.0 | 130.0 | 1.31× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 169.0 | 128.0 | 1.32× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| Output reuse: sin | 512 × 3, float64 | 5,020.0 | 3,740.0 | 1.34× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,700.0 | 2,000.0 | 1.35× faster |
| vector norm: ord=3, axis=0 | 512 elements | 14,210.0 | 10,460.0 | 1.36× faster |
| Output reuse: trunc | 512 × 3, float64 | 850.0 | 620.0 | 1.37× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 14,370.0 | 10,430.0 | 1.38× faster |
| Array method: reshape | 3 elements | 221.4 | 160.5 | 1.38× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 830.0 | 600.0 | 1.38× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 1,150.0 | 1.39× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| float64 | scalar 3 | 132.0 | 93.0 | 1.42× faster |
| Output reuse: ceil | 512 × 3, float64 | 840.0 | 590.0 | 1.42× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,235.6 | 2,269.3 | 1.43× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| Output reuse: floor | 512 × 3, float64 | 850.0 | 590.0 | 1.44× faster |
| iterable | 1,024 elements | 127.5 | 88.0 | 1.45× faster |
| float64 | scalar 1,024 | 133.0 | 91.5 | 1.45× faster |
| iterable | 3 elements | 129.0 | 87.0 | 1.48× faster |
| power | 3 elements | 478.4 | 320.3 | 1.49× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| pow | 3 elements | 486.5 | 323.6 | 1.50× faster |
| sqrt | 1,024 elements | 1,144.3 | 754.9 | 1.52× faster |
| Output reuse: sinh | 8 × 3, float64 | 600.0 | 395.0 | 1.52× faster |
| Output reuse: log2 | 8 × 3, float64 | 600.0 | 390.0 | 1.54× faster |
| add | 3 elements | 418.9 | 272.1 | 1.54× faster |
| in-place floor divide | 1,024 elements | 2,250.0 | 1,450.0 | 1.55× faster |
| Output reuse: log1p | 8 × 3, float64 | 560.0 | 360.0 | 1.56× faster |
| Output reuse: signbit | 512 × 3, float64 | 690.0 | 440.0 | 1.57× faster |
| sqrt out | 512 elements | 810.0 | 510.0 | 1.59× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 7,650.0 | 4,800.0 | 1.59× faster |
| trunc | 1,024 elements | 803.0 | 503.0 | 1.60× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,600.0 | 1,000.0 | 1.60× faster |
| Output reuse: arcsin | 8 × 3, float64 | 560.0 | 350.0 | 1.60× faster |
| Output reuse: expm1 | 8 × 3, float64 | 545.0 | 340.0 | 1.60× faster |
| multiply | 3 elements | 433.0 | 269.8 | 1.60× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,240.0 | 770.0 | 1.61× faster |
| mod | 3 elements | 469.3 | 286.4 | 1.64× faster |
| Arguments: empty like shape | 8 × 3, float64 | 410.0 | 250.0 | 1.64× faster |
| Array method: ravel | 3 elements | 151.6 | 91.9 | 1.65× faster |
| Output reuse: divide | 512 × 3, float64 | 1,505.0 | 910.0 | 1.65× faster |
| ceil | 1,024 elements | 740.4 | 445.7 | 1.66× faster |
| Array method: ravel | 1,024 elements | 152.8 | 91.8 | 1.66× faster |
| fmax | 1,024 elements | 867.0 | 520.5 | 1.67× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,500.0 | 900.0 | 1.67× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,500.0 | 900.0 | 1.67× faster |
| Output reuse: arctan | 8 × 3, float64 | 550.0 | 330.0 | 1.67× faster |
| subtract | 3 elements | 426.6 | 255.6 | 1.67× faster |
| floor | 1,024 elements | 742.8 | 444.6 | 1.67× faster |
| remainder | 3 elements | 465.4 | 277.9 | 1.67× faster |
| integer true divide | 1,024 elements, int64 | 2,639.0 | 1,564.6 | 1.69× faster |
| fmin | 1,024 elements | 882.0 | 520.5 | 1.69× faster |
| Array method: astype | 1,024 elements | 1,013.5 | 597.3 | 1.70× faster |
| Output reuse: exp | 8 × 3, float64 | 510.0 | 300.0 | 1.70× faster |
| maximum | 1,024 elements | 821.8 | 483.1 | 1.70× faster |
| Arguments: bincount weights | 512 elements | 1,310.0 | 770.0 | 1.70× faster |
| Output reuse: log10 | 8 × 3, float64 | 530.0 | 310.0 | 1.71× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,250.0 | 730.0 | 1.71× faster |
| empty | 3 elements | 188.5 | 109.9 | 1.72× faster |
| Array protocol: pickle | 1,024 int64 elements | 7,040.8 | 4,078.4 | 1.73× faster |
| minimum | 1,024 elements | 841.3 | 486.6 | 1.73× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,000.0 | 2,300.0 | 1.74× faster |
| nvarray | 3 elements | 192.4 | 110.3 | 1.74× faster |
| zeros | 3 elements | 194.7 | 111.4 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| Output reuse: clip | 512 × 3, float64 | 2,960.0 | 1,690.0 | 1.75× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,113.4 | 2,340.3 | 1.76× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,700.0 | 2,100.0 | 1.76× faster |
| integer abs | 1,024 elements, int64 | 1,076.8 | 610.6 | 1.76× faster |
| divide | 1,024 elements | 987.6 | 559.9 | 1.76× faster |
| Output reuse: log | 8 × 3, float64 | 530.0 | 300.0 | 1.77× faster |
| fmin.different | 1,024 elements | 874.0 | 493.0 | 1.77× faster |
| negative | 1,024 elements | 680.7 | 383.7 | 1.77× faster |
| true divide | 1,024 elements | 1,017.4 | 573.0 | 1.78× faster |
| Output reuse: rint | 512 × 3, float64 | 835.0 | 470.0 | 1.78× faster |
| integer divide | 1,024 elements, int64 | 2,613.6 | 1,465.4 | 1.78× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,900.0 | 1.79× faster |
| rint | 3 elements | 374.5 | 209.0 | 1.79× faster |
| isfinite | 1,024 elements | 776.0 | 431.5 | 1.80× faster |
| integer absolute | 1,024 elements, int64 | 1,100.5 | 611.4 | 1.80× faster |
| Output reuse: isinf | 512 × 3, float64 | 720.0 | 400.0 | 1.80× faster |
| trunc | 3 elements | 423.0 | 235.0 | 1.80× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,550.0 | 860.0 | 1.80× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,900.0 | 1,050.0 | 1.81× faster |
| Output reuse: negative | 512 × 3, float64 | 760.0 | 420.0 | 1.81× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,450.0 | 800.0 | 1.81× faster |
| Arguments: empty like shape | 512 × 3, float64 | 490.0 | 270.0 | 1.81× faster |
| 3D vector addition | pre-existing rows | 464.3 | 255.4 | 1.82× faster |
| interp.periodic | 1,024 elements | 51,570.0 | 28,339.0 | 1.82× faster |
| zeros | 1,024 elements | 336.6 | 183.9 | 1.83× faster |
| floor divide | 3 elements | 455.0 | 248.3 | 1.83× faster |
| Output reuse: power | 8 × 3, float64 | 1,120.0 | 610.0 | 1.84× faster |
| fabs | 3 elements | 369.0 | 200.5 | 1.84× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 27,170.0 | 14,755.0 | 1.84× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,700.0 | 920.0 | 1.85× faster |
| greater equal | 1,024 elements | 717.2 | 387.6 | 1.85× faster |
| greater | 1,024 elements | 718.4 | 388.2 | 1.85× faster |
| 2D vector addition | pre-existing rows | 460.3 | 248.4 | 1.85× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,900.0 | 2,100.0 | 1.86× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,118.3 | 599.3 | 1.87× faster |
| Output reuse: degrees | 8 × 3, float64 | 430.0 | 230.0 | 1.87× faster |
| ndim | 3 elements | 209.5 | 112.0 | 1.87× faster |
| logical and | 1,024 elements | 1,582.4 | 844.7 | 1.87× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,050.0 | 560.0 | 1.88× faster |
| integer remainder | 1,024 elements, int64 | 8,183.3 | 4,354.1 | 1.88× faster |
| linalg.norm | 1,024 elements | 1,635.6 | 869.1 | 1.88× faster |
| integer mod | 1,024 elements, int64 | 8,184.4 | 4,346.5 | 1.88× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 27,245.0 | 14,465.0 | 1.88× faster |
| ndim | 1,024 elements | 209.5 | 111.0 | 1.89× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,000.0 | 3,700.0 | 1.89× faster |
| signbit | 1,024 elements | 723.5 | 382.0 | 1.89× faster |
| empty like | 3 elements | 331.5 | 175.0 | 1.89× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 1,900.0 | 1.89× faster |
| Output reuse: arccos | 8 × 3, float64 | 550.0 | 290.0 | 1.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,900.0 | 1,000.0 | 1.90× faster |
| absolute | 1,024 elements | 740.0 | 389.3 | 1.90× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,719.6 | 1,430.0 | 1.90× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,000.0 | 2,100.0 | 1.90× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,233.1 | 4,317.2 | 1.91× faster |
| isscalar | 3 elements | 642.5 | 336.5 | 1.91× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 28,385.0 | 14,840.0 | 1.91× faster |
| abs | 1,024 elements | 747.8 | 390.2 | 1.92× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,500.0 | 1,300.0 | 1.92× faster |
| mod | 1,024 elements | 14,924.5 | 7,742.3 | 1.93× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| size | 3 elements | 249.0 | 128.5 | 1.94× faster |
| size | 1,024 elements | 249.0 | 128.5 | 1.94× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,300.0 | 670.0 | 1.94× faster |
| 3D vector component-wise multiplication | pre-existing rows | 474.8 | 244.7 | 1.94× faster |
| Array protocol: unpickle | 3 int64 elements | 3,754.0 | 1,934.1 | 1.94× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,800.0 | 1.94× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 1,800.0 | 1.94× faster |
| isscalar | 1,024 elements | 658.5 | 338.5 | 1.95× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,400.0 | 3,800.0 | 1.95× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 1,900.0 | 1.95× faster |
| arcsinh | 3 elements | 462.0 | 237.0 | 1.95× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,950.0 | 1,000.0 | 1.95× faster |
| 2D vector component-wise multiplication | pre-existing rows | 468.4 | 240.2 | 1.95× faster |
| integer minimum | 1,024 elements, int64 | 859.7 | 440.3 | 1.95× faster |
| Output reuse: tan | 8 × 3, float64 | 510.0 | 260.0 | 1.96× faster |
| Array method: min | 1,024 elements | 952.1 | 484.3 | 1.97× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,150.0 | 1,600.0 | 1.97× faster |
| nvarray | 1,024 elements | 335.6 | 170.3 | 1.97× faster |
| remainder | 1,024 elements | 14,908.5 | 7,558.8 | 1.97× faster |
| less | 1,024 elements | 713.1 | 361.5 | 1.97× faster |
| Output reuse: isfinite | 512 × 3, float64 | 730.0 | 370.0 | 1.97× faster |
| empty | 1,024 elements | 238.5 | 120.5 | 1.98× faster |
| 3D vector subtraction | pre-existing rows | 469.7 | 236.6 | 1.99× faster |
| frombuffer.writable | 3 elements | 272.0 | 137.0 | 1.99× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,950.0 | 3,500.0 | 1.99× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| Output reuse: abs | 512 × 3, float64 | 840.0 | 420.0 | 2.00× faster |
| equal | 1,024 elements | 720.8 | 359.6 | 2.00× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 11,450.0 | 5,700.0 | 2.01× faster |
| Array method: max | 1,024 elements | 942.1 | 468.1 | 2.01× faster |
| Output reuse: remainder | 512 × 3, float64 | 23,605.0 | 11,725.0 | 2.01× faster |
| 2D vector subtraction | pre-existing rows | 470.6 | 232.6 | 2.02× faster |
| Output reuse: radians | 8 × 3, float64 | 425.0 | 210.0 | 2.02× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,650.0 | 1,800.0 | 2.03× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,700.0 | 3,300.0 | 2.03× faster |
| subtract | 1,024 elements | 787.9 | 387.6 | 2.03× faster |
| sinh | 3 elements | 429.5 | 211.0 | 2.04× faster |
| logical xor | 3 elements | 427.3 | 209.9 | 2.04× faster |
| multiply | 1,024 elements | 800.7 | 392.3 | 2.04× faster |
| integer add | 3 elements, int64 | 426.1 | 208.7 | 2.04× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,700.0 | 2,300.0 | 2.04× faster |
| Output reuse: cos | 8 × 3, float64 | 470.0 | 230.0 | 2.04× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 2,000.0 | 2.05× faster |
| sin out | 8 elements | 410.0 | 200.0 | 2.05× faster |
| Output reuse: square | 8 × 3, float64 | 410.0 | 200.0 | 2.05× faster |
| pow | 1,024 elements | 17,948.0 | 8,747.8 | 2.05× faster |
| arctan | 3 elements | 410.5 | 200.0 | 2.05× faster |
| Arguments: fromiter count | 8 Python integers | 780.0 | 380.0 | 2.05× faster |
| frombuffer.writable | 1,024 elements | 269.0 | 131.0 | 2.05× faster |
| normalize | 1,024 elements | 3,362.3 | 1,637.3 | 2.05× faster |
| arcsin | 3 elements | 429.5 | 209.0 | 2.06× faster |
| power | 1,024 elements | 17,959.0 | 8,725.2 | 2.06× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,600.0 | 2.06× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,425.0 | 690.0 | 2.07× faster |
| fromiter | 3 elements | 659.5 | 318.5 | 2.07× faster |
| log | 3 elements | 417.5 | 201.5 | 2.07× faster |
| log1p | 3 elements | 413.5 | 199.5 | 2.07× faster |
| log2 | 3 elements | 437.5 | 210.5 | 2.08× faster |
| Arguments: transpose axes | 512 × 3, float64 | 500.0 | 240.0 | 2.08× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,300.0 | 3,500.0 | 2.09× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,880.0 | 1,380.0 | 2.09× faster |
| expm1 | 3 elements | 430.0 | 206.0 | 2.09× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,560.0 | 1,220.0 | 2.10× faster |
| Array method: flatten | 3 elements | 287.3 | 136.9 | 2.10× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,250.0 | 2,500.0 | 2.10× faster |
| Output reuse: trunc | 8 × 3, float64 | 420.0 | 200.0 | 2.10× faster |
| exp | 3 elements | 419.0 | 199.5 | 2.10× faster |
| not equal | 1,024 elements | 733.6 | 348.0 | 2.11× faster |
| Array method: copy | 3 elements | 284.0 | 134.7 | 2.11× faster |
| integer multiply | 3 elements, int64 | 428.9 | 203.2 | 2.11× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,500.0 | 2,600.0 | 2.12× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| arctan2 | 1,024 elements | 14,202.0 | 6,702.3 | 2.12× faster |
| log10 | 3 elements | 426.0 | 201.0 | 2.12× faster |
| less equal | 1,024 elements | 713.3 | 336.5 | 2.12× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,300.0 | 2,500.0 | 2.12× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 417.8 | 196.4 | 2.13× faster |
| where(condition): 2d | 512 × 2 | 6,385.0 | 3,000.0 | 2.13× faster |
| Output reuse: sin | 8 × 3, float64 | 490.0 | 230.0 | 2.13× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,400.0 | 3,000.0 | 2.13× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,200.0 | 9,000.0 | 2.13× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| square | 3 elements | 392.5 | 182.5 | 2.15× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 560.0 | 260.0 | 2.15× faster |
| integer floor divide | 3 elements, int64 | 451.1 | 209.4 | 2.15× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,995.0 | 1,390.0 | 2.15× faster |
| arctan2 | 3 elements | 454.9 | 211.0 | 2.16× faster |
| Output reuse: isnan | 512 × 3, float64 | 670.0 | 310.0 | 2.16× faster |
| array | 3 elements | 404.5 | 187.0 | 2.16× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| sqrt out | 8 elements | 390.0 | 180.0 | 2.17× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,300.0 | 2,900.0 | 2.17× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,760.0 | 810.0 | 2.17× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,350.0 | 8,900.0 | 2.17× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,700.0 | 2.18× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,700.0 | 2.18× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 980.0 | 450.0 | 2.18× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 610.0 | 280.0 | 2.18× faster |
| deg2rad | 3 elements | 388.2 | 178.0 | 2.18× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,400.0 | 1,100.0 | 2.18× faster |
| left shift | 3 elements | 434.5 | 199.1 | 2.18× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,500.0 | 1,600.0 | 2.19× faster |
| logical or | 3 elements | 449.7 | 205.5 | 2.19× faster |
| radians | 3 elements | 380.6 | 173.8 | 2.19× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,700.0 | 2,600.0 | 2.19× faster |
| where(condition): 1d | 512 elements | 1,930.0 | 880.0 | 2.19× faster |
| integer maximum | 1,024 elements, int64 | 818.5 | 372.8 | 2.20× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.0 | 3,000.0 | 2.20× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.0 | 3,000.0 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,600.0 | 3,000.0 | 2.20× faster |
| Output reuse: equal | 512 × 3, float64 | 990.0 | 450.0 | 2.20× faster |
| Arguments: stack dtype | 512 × 3, float64 | 5,140.0 | 2,335.0 | 2.20× faster |
| Array protocol: pickle | 3 int64 elements | 6,228.4 | 2,816.9 | 2.21× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,400.0 | 4,700.0 | 2.21× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,000.0 | 4,500.0 | 2.22× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,900.0 | 8,500.0 | 2.22× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,900.0 | 2,200.0 | 2.23× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 490.0 | 220.0 | 2.23× faster |
| right shift | 3 elements | 443.3 | 198.8 | 2.23× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,800.0 | 1,700.0 | 2.24× faster |
| integer subtract | 3 elements, int64 | 431.3 | 192.9 | 2.24× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,400.0 | 4,650.0 | 2.24× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 10,100.0 | 4,500.0 | 2.24× faster |
| argmax | 1,024 elements | 1,292.0 | 575.0 | 2.25× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,450.0 | 9,100.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,900.0 | 8,400.0 | 2.25× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 20,050.0 | 8,900.0 | 2.25× faster |
| degrees | 3 elements | 386.9 | 171.0 | 2.26× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,300.0 | 1,900.0 | 2.26× faster |
| rad2deg | 3 elements | 378.2 | 167.1 | 2.26× faster |
| where(condition): 1d | 8 elements | 410.0 | 180.0 | 2.28× faster |
| Output reuse: amax | 512 × 3, float64 | 15,950.0 | 6,995.0 | 2.28× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,650.0 | 1,600.0 | 2.28× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,800.0 | 2,100.0 | 2.29× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 26,900.0 | 11,750.0 | 2.29× faster |
| frombuffer | 3 elements | 284.0 | 124.0 | 2.29× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,100.0 | 480.0 | 2.29× faster |
| Output reuse: greater | 512 × 3, float64 | 940.0 | 410.0 | 2.29× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,700.0 | 2.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 6,200.0 | 2,700.0 | 2.30× faster |
| integer power | 3 elements, int64 | 422.8 | 183.9 | 2.30× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,600.0 | 2,000.0 | 2.30× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,600.0 | 2,000.0 | 2.30× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 530.0 | 230.0 | 2.30× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,500.0 | 8,450.0 | 2.31× faster |
| integer pow | 3 elements, int64 | 424.7 | 184.0 | 2.31× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| integer greater | 1,024 elements, int64 | 813.7 | 351.8 | 2.31× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,620.0 | 700.0 | 2.31× faster |
| Output reuse: ptp | 512 × 3, float64 | 31,975.0 | 13,815.0 | 2.31× faster |
| matmul | 1,024 elements | 1,110.4 | 479.7 | 2.31× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,400.0 | 1,900.0 | 2.32× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 27,100.0 | 11,700.0 | 2.32× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,700.0 | 8,500.0 | 2.32× faster |
| isinf | 1,024 elements | 779.5 | 336.0 | 2.32× faster |
| bitwise xor | 3 elements | 432.1 | 185.8 | 2.33× faster |
| integer less equal | 1,024 elements, int64 | 828.5 | 356.0 | 2.33× faster |
| integer not equal | 3 elements, int64 | 430.6 | 185.0 | 2.33× faster |
| rint | 1,024 elements | 731.0 | 314.0 | 2.33× faster |
| integer mod | 3 elements, int64 | 447.7 | 192.0 | 2.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 6,300.0 | 2,700.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 300.0 | 2.33× faster |
| Arguments: transpose axes | 8 × 3, float64 | 490.0 | 210.0 | 2.33× faster |
| Output reuse: logical not | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| integer remainder | 3 elements, int64 | 448.5 | 192.1 | 2.33× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,740.0 | 745.0 | 2.34× faster |
| integer greater equal | 1,024 elements, int64 | 831.5 | 355.4 | 2.34× faster |
| integer less | 1,024 elements, int64 | 825.7 | 352.3 | 2.34× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 27,550.0 | 11,750.0 | 2.34× faster |
| not equal | 3 elements | 440.0 | 187.6 | 2.35× faster |
| frombuffer | 1,024 elements | 288.5 | 123.0 | 2.35× faster |
| bitwise or | 3 elements | 423.8 | 180.5 | 2.35× faster |
| less equal | 3 elements | 406.2 | 172.8 | 2.35× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,700.0 | 2.35× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,600.0 | 680.0 | 2.35× faster |
| Output reuse: greater equal | 512 × 3, float64 | 965.0 | 410.0 | 2.35× faster |
| 3D vector component-wise division | pre-existing rows | 459.5 | 195.2 | 2.35× faster |
| floor divide | 1,024 elements | 14,718.0 | 6,242.1 | 2.36× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,000.0 | 11,000.0 | 2.36× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,300.0 | 550.0 | 2.36× faster |
| where(condition): 2d | 8 × 2 | 710.0 | 300.0 | 2.37× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 26,750.0 | 11,300.0 | 2.37× faster |
| nanmin | 1,024 elements, finite/NaN | 3,392.5 | 1,432.5 | 2.37× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,090.0 | 460.0 | 2.37× faster |
| Output reuse: add | 512 × 3, float64 | 1,090.0 | 460.0 | 2.37× faster |
| nanmax | 1,024 elements, finite/NaN | 3,410.0 | 1,437.5 | 2.37× faster |
| integer pow | 1,024 elements, int64 | 2,197.2 | 926.1 | 2.37× faster |
| ceil | 3 elements | 402.4 | 169.6 | 2.37× faster |
| hypot | 3 elements | 421.6 | 177.6 | 2.37× faster |
| cumprod | 1,024 elements | 5,153.6 | 2,170.6 | 2.37× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,800.0 | 1,600.0 | 2.38× faster |
| integer power | 1,024 elements, int64 | 2,196.2 | 923.0 | 2.38× faster |
| integer equal | 3 elements, int64 | 426.9 | 179.2 | 2.38× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 26,700.0 | 11,200.0 | 2.38× faster |
| dot | 1,024 elements | 879.1 | 368.6 | 2.38× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,600.0 | 11,150.0 | 2.39× faster |
| Output reuse: sign | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| bitwise and | 3 elements | 426.6 | 178.3 | 2.39× faster |
| 2D vector component-wise division | pre-existing rows | 461.8 | 193.0 | 2.39× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,800.0 | 11,200.0 | 2.39× faster |
| signbit | 3 elements | 427.5 | 178.5 | 2.39× faster |
| integer greater equal | 3 elements, int64 | 429.5 | 179.3 | 2.40× faster |
| Array method: astype | 3 elements | 388.4 | 162.1 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| Output reuse: negative | 8 × 3, float64 | 420.0 | 175.0 | 2.40× faster |
| integer greater | 3 elements, int64 | 430.7 | 179.4 | 2.40× faster |
| floor | 3 elements | 400.1 | 166.3 | 2.41× faster |
| integer less | 3 elements, int64 | 429.2 | 178.2 | 2.41× faster |
| Output reuse: amin | 512 × 3, float64 | 15,965.0 | 6,625.0 | 2.41× faster |
| Arguments: astype dtype | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| Output reuse: rint | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| integer less equal | 3 elements, int64 | 433.3 | 179.4 | 2.42× faster |
| maximum | 3 elements | 441.4 | 182.4 | 2.42× faster |
| integer negative | 1,024 elements, int64 | 696.1 | 287.5 | 2.42× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,270.0 | 1,350.0 | 2.42× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| Output reuse: sign | 512 × 3, float64 | 1,530.0 | 630.0 | 2.43× faster |
| column stack | 1,024 elements | 3,580.0 | 1,473.0 | 2.43× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,145.0 | 470.0 | 2.44× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| Output reuse: positive | 8 × 3, float64 | 415.0 | 170.0 | 2.44× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,100.0 | 450.0 | 2.44× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,800.0 | 2.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 900.0 | 2.44× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 2,000.0 | 2.45× faster |
| copysign | 3 elements | 443.5 | 180.5 | 2.46× faster |
| integer operator.add | 3 elements, int64 | 466.9 | 190.0 | 2.46× faster |
| greater equal | 3 elements | 432.4 | 175.2 | 2.47× faster |
| Output reuse: ceil | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| less | 3 elements | 431.9 | 174.5 | 2.48× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 12,150.0 | 4,900.0 | 2.48× faster |
| integer divmod | 3 elements, int64 | 1,082.9 | 435.7 | 2.49× faster |
| greater | 3 elements | 435.4 | 175.0 | 2.49× faster |
| integer operator.multiply | 3 elements, int64 | 480.7 | 193.0 | 2.49× faster |
| integer not equal | 1,024 elements, int64 | 796.2 | 319.4 | 2.49× faster |
| equal | 3 elements | 440.6 | 176.4 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,500.0 | 1,000.0 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,750.0 | 700.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 750.0 | 300.0 | 2.50× faster |
| in-place power | 3 elements | 500.0 | 200.0 | 2.50× faster |
| Output reuse: sqrt | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| Output reuse: square | 512 × 3, float64 | 850.0 | 340.0 | 2.50× faster |
| operator.divmod | 3 elements | 1,172.6 | 467.5 | 2.51× faster |
| logical and | 3 elements | 443.0 | 176.4 | 2.51× faster |
| integer equal | 1,024 elements, int64 | 771.2 | 306.1 | 2.52× faster |
| logical or | 1,024 elements | 1,593.0 | 631.1 | 2.52× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,550.0 | 1,800.0 | 2.53× faster |
| Output reuse: abs | 8 × 3, float64 | 430.0 | 170.0 | 2.53× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,825.0 | 720.0 | 2.53× faster |
| squeeze | 1 × 16 × 64 | 378.5 | 149.0 | 2.54× faster |
| arccos | 3 elements | 407.7 | 160.1 | 2.55× faster |
| Output reuse: less equal | 512 × 3, float64 | 945.0 | 370.0 | 2.55× faster |
| integer operator.power | 1,024 elements, int64 | 2,308.2 | 903.3 | 2.56× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,800.0 | 2.56× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,800.0 | 2.56× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,600.0 | 2.56× faster |
| Output reuse: signbit | 8 × 3, float64 | 410.0 | 160.0 | 2.56× faster |
| isfinite | 3 elements | 440.5 | 171.5 | 2.57× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,600.0 | 1,400.0 | 2.57× faster |
| Array method: copy | 1,024 elements | 529.5 | 205.7 | 2.57× faster |
| result type | 3 elements | 217.0 | 84.3 | 2.57× faster |
| Array method: flatten | 1,024 elements | 525.5 | 203.3 | 2.58× faster |
| integer operator.less | 1,024 elements, int64 | 865.7 | 334.5 | 2.59× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,000.0 | 2,700.0 | 2.59× faster |
| Output reuse: not equal | 512 × 3, float64 | 960.0 | 370.0 | 2.59× faster |
| concatenate | 3 elements | 772.0 | 297.5 | 2.59× faster |
| sin | 3 elements | 383.4 | 147.6 | 2.60× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,200.0 | 2,000.0 | 2.60× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,300.0 | 500.0 | 2.60× faster |
| around.decimals | 3 elements | 2,489.5 | 957.5 | 2.60× faster |
| round.decimals | 3 elements | 2,889.5 | 1,111.0 | 2.60× faster |
| positive | 3 elements | 376.2 | 144.1 | 2.61× faster |
| logical not | 1,024 elements | 1,220.0 | 467.3 | 2.61× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 1,800.0 | 2.61× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,800.0 | 2.61× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 1,300.0 | 2.62× faster |
| Output reuse: concatenate | 512 × 3, float64 | 6,800.0 | 2,600.0 | 2.62× faster |
| tan | 3 elements | 390.5 | 149.3 | 2.62× faster |
| bitwise invert | 3 elements | 392.1 | 149.9 | 2.62× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 2,100.0 | 2.62× faster |
| result type | 1,024 elements | 200.5 | 76.5 | 2.62× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,880.0 | 1,480.0 | 2.62× faster |
| isnan | 3 elements | 454.0 | 173.0 | 2.62× faster |
| isinf | 3 elements | 447.5 | 170.5 | 2.62× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,600.0 | 2.62× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,600.0 | 2.62× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 630.0 | 240.0 | 2.62× faster |
| Arguments: tobytes order | 8 × 3, float64 | 420.0 | 160.0 | 2.62× faster |
| Output reuse: floor | 8 × 3, float64 | 420.0 | 160.0 | 2.62× faster |
| Output reuse: isfinite | 8 × 3, float64 | 420.0 | 160.0 | 2.62× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,050.0 | 400.0 | 2.62× faster |
| Output reuse: invert | 8 × 3, int64 | 420.0 | 160.0 | 2.62× faster |
| minimum | 3 elements | 442.3 | 168.3 | 2.63× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,420.0 | 540.0 | 2.63× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 11,050.0 | 4,200.0 | 2.63× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,000.0 | 1,900.0 | 2.63× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,750.0 | 10,150.0 | 2.64× faster |
| bitwise not | 3 elements | 384.0 | 145.6 | 2.64× faster |
| operator.floordiv | 3 elements | 499.5 | 189.3 | 2.64× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,300.0 | 7,300.0 | 2.64× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 11,900.0 | 4,500.0 | 2.64× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 420.5 | 159.0 | 2.64× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 2,000.0 | 2.65× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,300.0 | 2,000.0 | 2.65× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,300.0 | 2,000.0 | 2.65× faster |
| integer negative | 3 elements, int64 | 400.8 | 151.1 | 2.65× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,250.0 | 1,600.0 | 2.66× faster |
| concatenate | 1,024 elements | 1,315.0 | 494.0 | 2.66× faster |
| invert | 3 elements | 387.9 | 145.7 | 2.66× faster |
| cos | 3 elements | 391.0 | 146.8 | 2.66× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,200.0 | 450.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| integer operator.subtract | 3 elements, int64 | 475.7 | 178.3 | 2.67× faster |
| integer operator.greater equal | 1,024 elements, int64 | 897.0 | 336.0 | 2.67× faster |
| squared length | 1,024 elements | 893.2 | 334.0 | 2.67× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,300.0 | 860.0 | 2.67× faster |
| operator.matmul | 1,024 elements | 1,068.0 | 399.0 | 2.68× faster |
| fmin | 3 elements | 479.5 | 179.0 | 2.68× faster |
| integer positive | 3 elements, int64 | 389.5 | 145.4 | 2.68× faster |
| nonzero | 3 elements | 609.5 | 227.5 | 2.68× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,900.0 | 7,800.0 | 2.68× faster |
| atleast 1d | 3 elements | 301.5 | 112.5 | 2.68× faster |
| copy | 3 elements | 563.0 | 210.0 | 2.68× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,100.0 | 1,900.0 | 2.68× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,750.0 | 2.69× faster |
| Output reuse: isnan | 8 × 3, float64 | 430.0 | 160.0 | 2.69× faster |
| Output reuse: isinf | 8 × 3, float64 | 430.0 | 160.0 | 2.69× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,900.0 | 10,000.0 | 2.69× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,000.0 | 2,600.0 | 2.69× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 1,300.0 | 2.69× faster |
| interp.unordered | 1,024 elements | 37,524.0 | 13,903.5 | 2.70× faster |
| sign | 3 elements | 392.5 | 145.4 | 2.70× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 21,600.0 | 8,000.0 | 2.70× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,350.0 | 500.0 | 2.70× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,350.0 | 500.0 | 2.70× faster |
| Output reuse: less | 512 × 3, float64 | 1,000.0 | 370.0 | 2.70× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,600.0 | 1,700.0 | 2.71× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,700.0 | 2.71× faster |
| fmax | 3 elements | 470.0 | 173.5 | 2.71× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 27,250.0 | 10,050.0 | 2.71× faster |
| atleast 1d | 1,024 elements | 302.5 | 111.5 | 2.71× faster |
| shape | 1,024 elements | 232.0 | 85.5 | 2.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,900.0 | 700.0 | 2.71× faster |
| operator.right shift | 3 elements | 495.2 | 182.4 | 2.71× faster |
| Output reuse: concatenate | 8 × 3, float64 | 1,060.0 | 390.0 | 2.72× faster |
| integer operator.less equal | 1,024 elements, int64 | 909.8 | 334.7 | 2.72× faster |
| shape | 3 elements | 232.5 | 85.5 | 2.72× faster |
| integer operator.greater | 1,024 elements, int64 | 954.5 | 350.5 | 2.72× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,300.0 | 9,650.0 | 2.73× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 23,450.0 | 8,600.0 | 2.73× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 550.0 | 2.73× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,650.0 | 2.73× faster |
| logical xor | 1,024 elements | 2,168.5 | 794.9 | 2.73× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,800.0 | 7,600.0 | 2.74× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 26,550.0 | 9,700.0 | 2.74× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 27,400.0 | 10,000.0 | 2.74× faster |
| integer maximum | 3 elements, int64 | 437.3 | 159.5 | 2.74× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,500.0 | 7,100.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 2,000.0 | 2.75× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,600.0 | 2.75× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,650.0 | 600.0 | 2.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,650.0 | 600.0 | 2.75× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,750.0 | 1,000.0 | 2.75× faster |
| Output reuse: fabs | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| unravel index | 3 elements | 822.0 | 298.0 | 2.76× faster |
| integer operator.not equal | 3 elements, int64 | 471.8 | 170.9 | 2.76× faster |
| Arguments: searchsorted right | 512 elements | 1,270.0 | 460.0 | 2.76× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,700.0 | 2.76× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,700.0 | 2.76× faster |
| integer operator.negative | 1,024 elements, int64 | 755.4 | 272.8 | 2.77× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,400.0 | 1,950.0 | 2.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 5,000.0 | 1,800.0 | 2.78× faster |
| transpose | 1 × 3 | 426.0 | 153.0 | 2.78× faster |
| diagonal | 1 × 3 | 712.0 | 255.5 | 2.79× faster |
| integer operator.remainder | 3 elements, int64 | 491.5 | 176.3 | 2.79× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,300.0 | 1,900.0 | 2.79× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,060.0 | 380.0 | 2.79× faster |
| integer operator.power | 3 elements, int64 | 474.9 | 170.2 | 2.79× faster |
| reshape | 3 elements | 741.0 | 265.5 | 2.79× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,750.0 | 1,700.0 | 2.79× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,750.0 | 6,700.0 | 2.80× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,500.0 | 2.80× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,500.0 | 2.80× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,400.0 | 500.0 | 2.80× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,985.0 | 1,780.0 | 2.80× faster |
| reshape | 1,024 elements | 798.5 | 285.0 | 2.80× faster |
| isnan | 1,024 elements | 737.0 | 263.0 | 2.80× faster |
| diagonal | 32 × 32 | 712.5 | 254.0 | 2.81× faster |
| add | 1,024 elements | 814.9 | 290.3 | 2.81× faster |
| bitwise invert | 1,024 elements | 1,067.7 | 380.0 | 2.81× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,700.0 | 9,500.0 | 2.81× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,350.0 | 1,900.0 | 2.82× faster |
| count nonzero | 3 elements | 321.0 | 114.0 | 2.82× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,550.0 | 550.0 | 2.82× faster |
| integer minimum | 3 elements, int64 | 448.5 | 159.1 | 2.82× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,500.0 | 1,950.0 | 2.82× faster |
| invert | 1,024 elements | 1,059.0 | 374.8 | 2.83× faster |
| integer operator.bitwise and | 3 elements, int64 | 476.1 | 168.1 | 2.83× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 850.0 | 300.0 | 2.83× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 850.0 | 300.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,700.0 | 600.0 | 2.83× faster |
| integer abs | 3 elements, int64 | 392.3 | 137.9 | 2.84× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,700.0 | 1,300.0 | 2.85× faster |
| integer operator.greater | 3 elements, int64 | 482.2 | 168.9 | 2.85× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,850.0 | 9,400.0 | 2.86× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 700.0 | 2.86× faster |
| bitwise not | 1,024 elements | 1,061.7 | 371.5 | 2.86× faster |
| integer operator.bitwise or | 3 elements, int64 | 481.7 | 168.5 | 2.86× faster |
| Output reuse: invert | 512 × 3, int64 | 1,230.0 | 430.0 | 2.86× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,300.0 | 1,850.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,300.0 | 1,500.0 | 2.87× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,300.0 | 1,500.0 | 2.87× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 975.0 | 340.0 | 2.87× faster |
| Arguments: interp period | 512 elements | 22,960.0 | 8,000.0 | 2.87× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,600.0 | 1,600.0 | 2.88× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,600.0 | 2.88× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,300.0 | 800.0 | 2.88× faster |
| integer absolute | 3 elements, int64 | 395.4 | 137.4 | 2.88× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,180.0 | 410.0 | 2.88× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,000.0 | 6,600.0 | 2.88× faster |
| integer operator.greater equal | 3 elements, int64 | 470.0 | 163.0 | 2.88× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 1,800.0 | 2.89× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,200.0 | 1,800.0 | 2.89× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,800.0 | 2.89× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,800.0 | 2.89× faster |
| integer operator.less | 3 elements, int64 | 469.8 | 162.3 | 2.89× faster |
| operator.xor | 3 elements | 495.8 | 171.0 | 2.90× faster |
| divide | 3 elements | 406.5 | 139.8 | 2.91× faster |
| operator.left shift | 3 elements | 542.5 | 186.4 | 2.91× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,200.0 | 2.92× faster |
| true divide | 3 elements | 417.6 | 142.9 | 2.92× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,900.0 | 650.0 | 2.92× faster |
| integer operator.equal | 3 elements, int64 | 478.3 | 163.5 | 2.93× faster |
| linspace: dtype=float64 | 512 samples | 6,670.0 | 2,280.0 | 2.93× faster |
| argmin | 1,024 elements | 1,264.0 | 431.0 | 2.93× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,500.0 | 2.93× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 1,600.0 | 2.94× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,300.0 | 1,800.0 | 2.94× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,800.0 | 2.94× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,300.0 | 1,800.0 | 2.94× faster |
| empty like | 1,024 elements | 498.0 | 169.0 | 2.95× faster |
| integer subtract | 1,024 elements, int64 | 1,116.6 | 378.8 | 2.95× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,280.0 | 770.0 | 2.96× faster |
| integer operator.less equal | 3 elements, int64 | 483.4 | 163.1 | 2.96× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,350.0 | 1,800.0 | 2.97× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,412.9 | 472.6 | 2.99× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,500.0 | 500.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,200.0 | 400.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,200.0 | 400.0 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,800.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,800.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,760.0 | 920.0 | 3.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,100.0 | 700.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 200.0 | 3.00× faster |
| in-place floor divide | 3 elements | 1,200.0 | 400.0 | 3.00× faster |
| random.rand | 1,024 elements | 7,074.0 | 2,355.5 | 3.00× faster |
| absolute | 3 elements | 409.3 | 135.8 | 3.01× faster |
| integer operator.invert | 1,024 elements, int64 | 1,080.3 | 358.4 | 3.01× faster |
| 3D vector absolute value | pre-existing rows | 404.3 | 134.0 | 3.02× faster |
| integer operator.equal | 1,024 elements, int64 | 864.2 | 286.2 | 3.02× faster |
| sqrt | 3 elements | 385.0 | 127.4 | 3.02× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,450.0 | 1,800.0 | 3.03× faster |
| 2D vector absolute value | pre-existing rows | 401.0 | 132.3 | 3.03× faster |
| squared distance | 1,024 elements | 1,955.4 | 645.1 | 3.03× faster |
| Output reuse: argmax | 8 × 3, float64 | 970.0 | 320.0 | 3.03× faster |
| atleast 2d | 1,024 elements | 612.0 | 201.0 | 3.04× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 1,900.0 | 3.05× faster |
| integer operator.not equal | 1,024 elements, int64 | 884.5 | 289.7 | 3.05× faster |
| atleast 2d | 3 elements | 615.5 | 201.5 | 3.05× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 1,800.0 | 3.06× faster |
| Output reuse: argmin | 8 × 3, float64 | 980.0 | 320.0 | 3.06× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,300.0 | 1,400.0 | 3.07× faster |
| where | 1,024 elements | 2,216.4 | 720.4 | 3.08× faster |
| square | 1,024 elements | 737.0 | 239.5 | 3.08× faster |
| logical not | 3 elements | 393.9 | 128.0 | 3.08× faster |
| abs | 3 elements | 412.8 | 133.9 | 3.08× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,700.0 | 1,200.0 | 3.08× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 740.0 | 240.0 | 3.08× faster |
| Output reuse: add | 8 × 3, float64 | 680.0 | 220.0 | 3.09× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,550.0 | 500.0 | 3.10× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,550.0 | 500.0 | 3.10× faster |
| Array method: prod | 3 elements | 688.0 | 221.5 | 3.11× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,600.0 | 1,800.0 | 3.11× faster |
| transpose | 16 × 64 | 471.5 | 151.5 | 3.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,300.0 | 1,700.0 | 3.12× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,700.0 | 3.12× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,300.0 | 1,700.0 | 3.12× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,250.0 | 3.12× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,600.0 | 3.12× faster |
| integer operator.invert | 3 elements, int64 | 414.1 | 132.5 | 3.13× faster |
| bitwise xor | 1,024 elements | 1,046.4 | 334.2 | 3.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,800.0 | 1,850.0 | 3.14× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,620.0 | 835.0 | 3.14× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,400.0 | 3.14× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,350.0 | 1,700.0 | 3.15× faster |
| integer operator.negative | 3 elements, int64 | 425.0 | 134.4 | 3.16× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,800.0 | 1,200.0 | 3.17× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,183.4 | 373.6 | 3.17× faster |
| linspace: dtype=bool | 512 samples | 7,515.0 | 2,370.0 | 3.17× faster |
| Output reuse: fmin | 8 × 3, float64 | 730.0 | 230.0 | 3.17× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 1,700.0 | 3.18× faster |
| Arguments: bincount weights | 8 elements | 700.0 | 220.0 | 3.18× faster |
| vecdot | 1,024 elements | 975.5 | 306.5 | 3.18× faster |
| linspace: dtype=int64 | 512 samples | 8,085.0 | 2,540.0 | 3.18× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,440.0 | 1,080.0 | 3.19× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,505.0 | 1,100.0 | 3.19× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 1,600.0 | 3.19× faster |
| integer operator.positive | 3 elements, int64 | 421.2 | 132.1 | 3.19× faster |
| 2D vector unary plus | pre-existing rows | 420.8 | 131.9 | 3.19× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,800.0 | 1,500.0 | 3.20× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| fmin.different | 3 elements | 439.0 | 137.0 | 3.20× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,590.0 | 1,430.0 | 3.21× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,100.0 | 1,900.0 | 3.21× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,100.0 | 1,900.0 | 3.21× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,500.0 | 1,400.0 | 3.21× faster |
| Output reuse: fmax | 8 × 3, float64 | 740.0 | 230.0 | 3.22× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,150.0 | 1,600.0 | 3.22× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,800.0 | 1,800.0 | 3.22× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,800.0 | 1,800.0 | 3.22× faster |
| 3D vector unary plus | pre-existing rows | 425.5 | 131.9 | 3.23× faster |
| Output reuse: divide | 8 × 3, float64 | 710.0 | 220.0 | 3.23× faster |
| round.decimals | 1,024 elements | 3,937.0 | 1,218.0 | 3.23× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 1,700.0 | 3.24× faster |
| Output reuse: subtract | 8 × 3, float64 | 680.0 | 210.0 | 3.24× faster |
| frombuffer.offset | 1,024 elements | 602.5 | 186.0 | 3.24× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,550.0 | 4,800.0 | 3.24× faster |
| integer divmod | 1,024 elements, int64 | 9,267.9 | 2,860.2 | 3.24× faster |
| sort | 3 elements, non-monotonic | 939.0 | 289.0 | 3.25× faster |
| bitwise or | 1,024 elements | 1,088.7 | 335.0 | 3.25× faster |
| operator.divmod | 1,024 elements | 9,402.8 | 2,893.3 | 3.25× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 1,600.0 | 3.25× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| in-place power | 1,024 elements | 1,300.0 | 400.0 | 3.25× faster |
| linspace: retstep=True | 512 samples | 6,260.0 | 1,925.0 | 3.25× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,050.0 | 630.0 | 3.25× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 750.0 | 230.0 | 3.26× faster |
| bool | scalar 3 | 284.0 | 87.0 | 3.26× faster |
| bool | scalar 1,024 | 284.0 | 87.0 | 3.26× faster |
| variable-count repeat | 512 elements, int64, reversed | 18,300.0 | 5,600.0 | 3.27× faster |
| variable-count repeat | 512 elements, float64, reversed | 17,000.0 | 5,200.0 | 3.27× faster |
| copy | 1,024 elements | 902.5 | 276.0 | 3.27× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 550.0 | 3.27× faster |
| Arguments: index range | 512 × 3, float64 | 29,730.0 | 9,075.0 | 3.28× faster |
| divmod | 1,024 elements | 14,194.0 | 4,331.8 | 3.28× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,600.0 | 1,400.0 | 3.29× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,610.0 | 490.0 | 3.29× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,950.0 | 1,200.0 | 3.29× faster |
| flip | 3 elements | 514.5 | 156.0 | 3.30× faster |
| around.decimals | 1,024 elements | 3,923.5 | 1,189.5 | 3.30× faster |
| flip | 1,024 elements | 513.5 | 155.5 | 3.30× faster |
| Array method: prod | 1,024 elements | 1,828.0 | 553.5 | 3.30× faster |
| Array method: all | 1,024 elements | 2,569.2 | 777.8 | 3.30× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,900.0 | 4,800.0 | 3.31× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 1,600.0 | 3.31× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,300.0 | 1,600.0 | 3.31× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,300.0 | 1,900.0 | 3.32× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,650.0 | 1,400.0 | 3.32× faster |
| Array method: min | 3 elements | 679.3 | 204.3 | 3.33× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,090.0 | 1,230.0 | 3.33× faster |
| integer operator.absolute | 3 elements, int64 | 417.9 | 125.4 | 3.33× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,000.0 | 1,500.0 | 3.33× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,000.0 | 1,500.0 | 3.33× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 300.0 | 3.33× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,000.0 | 300.0 | 3.33× faster |
| in-place right shift | 1,024 elements | 2,000.0 | 600.0 | 3.33× faster |
| array equiv | 1,024 elements | 2,557.5 | 766.5 | 3.34× faster |
| negative | 3 elements | 406.6 | 121.8 | 3.34× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,555.0 | 765.0 | 3.34× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,300.0 | 985.0 | 3.35× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,700.0 | 1,700.0 | 3.35× faster |
| array equiv | 3 elements | 1,922.0 | 573.0 | 3.35× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,510.0 | 450.0 | 3.36× faster |
| array equal | 3 elements | 1,505.0 | 448.5 | 3.36× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,400.0 | 1,900.0 | 3.37× faster |
| moveaxis | 1 × 3 | 2,414.5 | 714.5 | 3.38× faster |
| unique: return counts | 512 elements | 16,660.0 | 4,930.0 | 3.38× faster |
| Output reuse: maximum | 8 × 3, float64 | 710.0 | 210.0 | 3.38× faster |
| Output reuse: copysign | 8 × 3, float64 | 710.0 | 210.0 | 3.38× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,490.0 | 440.0 | 3.39× faster |
| integer multiply | 1,024 elements, int64 | 1,119.2 | 330.4 | 3.39× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,100.0 | 1,800.0 | 3.39× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 1,150.0 | 3.39× faster |
| vstack | 1,024 elements | 3,269.5 | 964.0 | 3.39× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,730.0 | 510.0 | 3.39× faster |
| bitwise and | 1,024 elements | 1,135.3 | 334.3 | 3.40× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,815.0 | 2,890.0 | 3.40× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,800.0 | 2,000.0 | 3.40× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,800.0 | 2,000.0 | 3.40× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,450.0 | 1,600.0 | 3.41× faster |
| indices | 32 × 32 | 4,481.5 | 1,311.5 | 3.42× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,500.0 | 1,900.0 | 3.42× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,500.0 | 1,900.0 | 3.42× faster |
| 2D vector addition | indexed row, tuple as left operand | 993.5 | 290.4 | 3.42× faster |
| Output reuse: minimum | 8 × 3, float64 | 720.0 | 210.0 | 3.43× faster |
| eye | 32 × 32 | 1,656.5 | 483.0 | 3.43× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,235.0 | 360.0 | 3.43× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,150.0 | 1,500.0 | 3.43× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,500.0 | 1,600.0 | 3.44× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,510.0 | 730.0 | 3.44× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,900.0 | 2,000.0 | 3.45× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,900.0 | 2,000.0 | 3.45× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,520.0 | 440.0 | 3.45× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 7,290.0 | 2,110.0 | 3.45× faster |
| moveaxis | 16 × 64 | 2,513.5 | 727.0 | 3.46× faster |
| squeeze | 1 × 3 | 369.0 | 106.5 | 3.46× faster |
| Array method: max | 3 elements | 710.3 | 205.0 | 3.46× faster |
| Output reuse: multiply | 8 × 3, float64 | 730.0 | 210.0 | 3.48× faster |
| column stack | 3 elements | 2,280.0 | 655.5 | 3.48× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,960.0 | 850.0 | 3.48× faster |
| Output reuse: positive | 512 × 3, float64 | 1,010.0 | 290.0 | 3.48× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 361.0 | 103.5 | 3.49× faster |
| arange | 3 elements | 492.4 | 141.1 | 3.49× faster |
| Output reuse: clip | 8 × 3, float64 | 2,130.0 | 610.0 | 3.49× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,029.0 | 294.3 | 3.50× faster |
| Array protocol: reversed | 1,024 int64 elements | 33,751.0 | 9,648.6 | 3.50× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| array equal | 1,024 elements | 2,095.0 | 598.0 | 3.50× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,000.0 | 570.0 | 3.51× faster |
| 2D vector addition | indexed row, tuple as right operand | 998.5 | 283.9 | 3.52× faster |
| isclose | 1,024 elements | 20,009.0 | 5,684.5 | 3.52× faster |
| random.uniform | 1,024 elements | 9,171.0 | 2,594.5 | 3.53× faster |
| divmod | 3 elements | 1,125.3 | 317.7 | 3.54× faster |
| count nonzero | 1,024 elements | 1,059.5 | 299.0 | 3.54× faster |
| integer add | 1,024 elements, int64 | 1,130.6 | 318.5 | 3.55× faster |
| Array method: sum | 1,024 elements | 993.8 | 279.8 | 3.55× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,400.0 | 1,800.0 | 3.56× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 991.9 | 278.5 | 3.56× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,700.0 | 1,600.0 | 3.56× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 982.8 | 275.5 | 3.57× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,540.0 | 430.0 | 3.58× faster |
| operator.floordiv | 1,024 elements | 8,262.0 | 2,306.1 | 3.58× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,150.0 | 600.0 | 3.58× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,350.0 | 4,000.0 | 3.59× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,024.8 | 285.2 | 3.59× faster |
| Array protocol: iter | 1,024 int64 elements | 33,391.0 | 9,279.8 | 3.60× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,400.0 | 1,500.0 | 3.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,840.0 | 510.0 | 3.61× faster |
| Arguments: index range | 8 × 3, float64 | 2,420.0 | 670.0 | 3.61× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 993.4 | 275.0 | 3.61× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 7,805.0 | 2,155.0 | 3.62× faster |
| 3D vector negation | pre-existing rows | 434.6 | 119.9 | 3.62× faster |
| 2D vector negation | pre-existing rows | 433.7 | 119.5 | 3.63× faster |
| Output reuse: not equal | 8 × 3, float64 | 710.0 | 195.0 | 3.64× faster |
| diag | 32 elements | 1,636.0 | 449.0 | 3.64× faster |
| Output reuse: sum | 512 × 3, float64 | 7,310.0 | 2,005.0 | 3.65× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 6,200.0 | 1,700.0 | 3.65× faster |
| Output reuse: equal | 8 × 3, float64 | 730.0 | 200.0 | 3.65× faster |
| Arguments: fromiter count | 512 Python integers | 9,665.0 | 2,640.0 | 3.66× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,125.0 | 580.0 | 3.66× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 1,001.0 | 273.2 | 3.66× faster |
| sign | 1,024 elements | 1,533.5 | 418.5 | 3.66× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,041.2 | 284.1 | 3.66× faster |
| vstack | 3 elements | 2,524.0 | 688.5 | 3.67× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 300.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,100.0 | 300.0 | 3.67× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,320.0 | 360.0 | 3.67× faster |
| fliplr | 3 elements | 450.5 | 122.5 | 3.68× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,030.2 | 279.9 | 3.68× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,500.0 | 950.0 | 3.68× faster |
| frombuffer.offset | 3 elements | 693.0 | 188.0 | 3.69× faster |
| fromiter | 1,024 elements | 17,977.5 | 4,875.5 | 3.69× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 14,400.0 | 3,900.0 | 3.69× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 3,215.0 | 870.0 | 3.70× faster |
| linspace: endpoint=False | 512 samples | 5,325.0 | 1,440.0 | 3.70× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,850.0 | 500.0 | 3.70× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,250.0 | 3,850.0 | 3.70× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,450.0 | 3,900.0 | 3.71× faster |
| ix  | 1,024 elements | 2,192.3 | 591.6 | 3.71× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,300.0 | 1,700.0 | 3.71× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,300.0 | 1,700.0 | 3.71× faster |
| cumsum | 1,024 elements | 4,352.0 | 1,174.0 | 3.71× faster |
| ptp | 1,024 elements | 3,021.5 | 813.5 | 3.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,600.0 | 700.0 | 3.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,600.0 | 700.0 | 3.71× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,500.0 | 3,900.0 | 3.72× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,034.8 | 277.9 | 3.72× faster |
| inner | 1,024 elements | 1,408.5 | 378.0 | 3.73× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,035.6 | 277.8 | 3.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,600.0 | 1,500.0 | 3.73× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,270.0 | 340.0 | 3.74× faster |
| Output reuse: less equal | 8 × 3, float64 | 710.0 | 190.0 | 3.74× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 13,100.0 | 3,500.0 | 3.74× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| Output reuse: round | 512 × 3, float64 | 1,650.0 | 440.0 | 3.75× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 1,005.1 | 268.0 | 3.75× faster |
| Arguments: take clip | 8 × 3, float64 | 1,240.0 | 330.0 | 3.76× faster |
| flatnonzero | 3 elements | 1,124.0 | 299.0 | 3.76× faster |
| integer floor divide | 1,024 elements, int64 | 8,582.5 | 2,282.7 | 3.76× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,224.4 | 325.5 | 3.76× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,014.4 | 269.5 | 3.76× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,400.0 | 1,700.0 | 3.76× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,770.0 | 470.0 | 3.77× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,405.0 | 3,550.0 | 3.78× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 1,001.7 | 265.1 | 3.78× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,300.0 | 1,400.0 | 3.79× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 1,400.0 | 3.79× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 1,400.0 | 3.79× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,300.0 | 1,400.0 | 3.79× faster |
| Output reuse: less | 8 × 3, float64 | 720.0 | 190.0 | 3.79× faster |
| bincount | 3 elements | 591.5 | 156.0 | 3.79× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,900.0 | 500.0 | 3.80× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,900.0 | 500.0 | 3.80× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,900.0 | 500.0 | 3.80× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,740.0 | 720.0 | 3.81× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,300.0 | 1,650.0 | 3.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,300.0 | 1,650.0 | 3.82× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,500.0 | 1,700.0 | 3.82× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,229.7 | 321.3 | 3.83× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,840.0 | 2,570.0 | 3.83× faster |
| allclose | 1,024 elements | 22,156.5 | 5,775.0 | 3.84× faster |
| operator.xor | 1,024 elements | 1,250.1 | 325.8 | 3.84× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,890.0 | 750.0 | 3.85× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,300.0 | 3,450.0 | 3.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 1,400.0 | 3.86× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,700.0 | 700.0 | 3.86× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,800.0 | 1,500.0 | 3.87× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,261.6 | 326.2 | 3.87× faster |
| integer operator.add | 1,024 elements, int64 | 1,208.6 | 312.4 | 3.87× faster |
| eye | 2 × 2 | 1,432.0 | 370.0 | 3.87× faster |
| ix  | 3 elements | 2,190.4 | 565.8 | 3.87× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| isneginf | 1,024 elements | 2,433.5 | 628.0 | 3.88× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,062.0 | 273.6 | 3.88× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 13,200.0 | 3,400.0 | 3.88× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,600.0 | 1,700.0 | 3.88× faster |
| diff | 1,024 elements | 3,020.0 | 777.5 | 3.88× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,850.0 | 3,300.0 | 3.89× faster |
| Output reuse: cumprod | 512 × 3, float64 | 7,305.0 | 1,875.0 | 3.90× faster |
| take | 3 elements | 1,069.5 | 274.5 | 3.90× faster |
| clip | 1,024 elements | 2,851.6 | 731.4 | 3.90× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,860.0 | 1,500.0 | 3.91× faster |
| Array protocol: iter | 3 int64 elements | 613.3 | 156.9 | 3.91× faster |
| fliplr | 1,024 elements | 452.0 | 115.5 | 3.91× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,700.0 | 1,200.0 | 3.92× faster |
| intp | scalar 3 | 335.0 | 85.5 | 3.92× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,500.0 | 3,700.0 | 3.92× faster |
| amin | 1,024 elements | 1,630.7 | 416.1 | 3.92× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,750.0 | 700.0 | 3.93× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 3,150.0 | 800.0 | 3.94× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,000.0 | 3,300.0 | 3.94× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,665.0 | 930.0 | 3.94× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,700.0 | 1,700.0 | 3.94× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 20,900.0 | 5,300.0 | 3.94× faster |
| Array method: any | 3 elements | 1,361.0 | 345.0 | 3.94× faster |
| copysign | 1,024 elements | 2,829.0 | 717.0 | 3.95× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,300.0 | 1,850.0 | 3.95× faster |
| Arguments: stack axis | 8 × 3, float64 | 3,040.0 | 770.0 | 3.95× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,400.0 | 3,900.0 | 3.95× faster |
| int64 | scalar 1,024 | 334.5 | 84.5 | 3.96× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,900.0 | 2,500.0 | 3.96× faster |
| trace | 32 × 32 | 1,304.0 | 329.0 | 3.96× faster |
| int64 | scalar 3 | 333.0 | 84.0 | 3.96× faster |
| Arguments: searchsorted right | 8 elements | 1,150.0 | 290.0 | 3.97× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,050.0 | 5,300.0 | 3.97× faster |
| positive | 1,024 elements | 834.5 | 210.1 | 3.97× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,670.0 | 420.0 | 3.98× faster |
| intp | scalar 1,024 | 334.0 | 84.0 | 3.98× faster |
| arange | 1,024 elements | 825.4 | 207.5 | 3.98× faster |
| bincount | 1,024 elements | 1,641.0 | 412.0 | 3.98× faster |
| unique: return index | 512 elements | 18,685.0 | 4,680.0 | 3.99× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,400.0 | 1,850.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,000.0 | 1,750.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,400.0 | 2,600.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 750.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,800.0 | 1,700.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,800.0 | 1,700.0 | 4.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,800.0 | 700.0 | 4.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,400.0 | 350.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,000.0 | 250.0 | 4.00× faster |
| Output reuse: hypot | 8 × 3, float64 | 800.0 | 200.0 | 4.00× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 800.0 | 200.0 | 4.00× faster |
| distance | 1,024 elements | 2,972.3 | 741.5 | 4.01× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,250.0 | 3,800.0 | 4.01× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,300.0 | 3,800.0 | 4.03× faster |
| amax | 1,024 elements | 1,625.9 | 403.6 | 4.03× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,500.0 | 3,100.0 | 4.03× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,150.0 | 3,500.0 | 4.04× faster |
| diag | 3 elements | 1,425.5 | 352.5 | 4.04× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,900.0 | 1,700.0 | 4.06× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,900.0 | 1,700.0 | 4.06× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,800.0 | 3,400.0 | 4.06× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,800.0 | 3,400.0 | 4.06× faster |
| diff | 3 elements | 2,198.0 | 541.5 | 4.06× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 1,400.0 | 4.07× faster |
| stack | 1,024 elements | 3,120.5 | 766.4 | 4.07× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,600.0 | 5,300.0 | 4.08× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 20,800.0 | 5,100.0 | 4.08× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,900.0 | 1,200.0 | 4.08× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 21,650.0 | 5,300.0 | 4.08× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,150.0 | 1,500.0 | 4.10× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,100.0 | 1,000.0 | 4.10× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,100.0 | 1,000.0 | 4.10× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 4,100.0 | 1,000.0 | 4.10× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,400.0 | 1,800.0 | 4.11× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,400.0 | 1,800.0 | 4.11× faster |
| Output reuse: greater | 8 × 3, float64 | 740.0 | 180.0 | 4.11× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,600.0 | 1,600.0 | 4.12× faster |
| in-place left shift | 1,024 elements | 1,650.0 | 400.0 | 4.12× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,600.0 | 3,050.0 | 4.13× faster |
| 2D vector addition | existing row, tuple as right operand | 772.3 | 186.8 | 4.13× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,900.0 | 700.0 | 4.14× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,700.0 | 3,300.0 | 4.15× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 650.0 | 4.15× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,900.0 | 3,100.0 | 4.16× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,000.0 | 1,200.0 | 4.17× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,000.0 | 1,200.0 | 4.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| Output reuse: greater equal | 8 × 3, float64 | 750.0 | 180.0 | 4.17× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,460.0 | 830.0 | 4.17× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,550.0 | 1,090.0 | 4.17× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,450.0 | 2,500.0 | 4.18× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,340.0 | 320.0 | 4.19× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 774.0 | 184.6 | 4.19× faster |
| identity | 2 × 2 | 1,706.0 | 406.5 | 4.20× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,600.0 | 3,000.0 | 4.20× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,100.0 | 500.0 | 4.20× faster |
| ravel multi index | 3 elements | 1,042.0 | 248.0 | 4.20× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,100.0 | 2,400.0 | 4.21× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 842.6 | 200.2 | 4.21× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,950.0 | 700.0 | 4.21× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,750.0 | 3,500.0 | 4.21× faster |
| trace | 1 × 3 | 1,255.5 | 297.5 | 4.22× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,600.0 | 1,090.0 | 4.22× faster |
| random.rand | 3 elements | 767.5 | 181.5 | 4.23× faster |
| 3D vector addition | existing row, tuple as right operand | 807.7 | 190.9 | 4.23× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,200.0 | 1,700.0 | 4.24× faster |
| cross | 1,024 × 3 | 27,334.0 | 6,442.1 | 4.24× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 400.0 | 4.25× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,515.0 | 1,060.0 | 4.26× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 810.0 | 190.0 | 4.26× faster |
| broadcast arrays | 3 elements | 1,424.0 | 334.0 | 4.26× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,400.0 | 1,500.0 | 4.27× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,200.0 | 2,150.0 | 4.28× faster |
| identity | 32 × 32 | 2,232.0 | 521.5 | 4.28× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,370.0 | 320.0 | 4.28× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,300.0 | 1,700.0 | 4.29× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,600.0 | 3,400.0 | 4.29× faster |
| 2D vector subtraction | existing row, tuple as right operand | 777.6 | 181.0 | 4.30× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,300.0 | 535.0 | 4.30× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,300.0 | 1,000.0 | 4.30× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,750.0 | 5,050.0 | 4.31× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 650.0 | 4.31× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 650.0 | 4.31× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,800.0 | 650.0 | 4.31× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,900.0 | 1,600.0 | 4.31× faster |
| integer divide | 3 elements, int64 | 986.0 | 228.5 | 4.32× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 820.0 | 190.0 | 4.32× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 820.0 | 190.0 | 4.32× faster |
| Output reuse: right shift | 8 × 3, int64 | 820.0 | 190.0 | 4.32× faster |
| broadcast arrays | 1,024 elements | 1,455.0 | 337.0 | 4.32× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,450.0 | 335.0 | 4.33× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 300.0 | 4.33× faster |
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
| rollaxis | 1 × 3 | 808.5 | 186.5 | 4.34× faster |
| 2D vector subtraction | existing row, tuple as left operand | 783.6 | 180.7 | 4.34× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,400.0 | 1,700.0 | 4.35× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,400.0 | 1,700.0 | 4.35× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 775.8 | 178.1 | 4.36× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 783.3 | 179.8 | 4.36× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 24,000.0 | 5,500.0 | 4.36× faster |
| rollaxis | 16 × 64 | 811.0 | 185.0 | 4.38× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,660.0 | 2,200.0 | 4.39× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 6,600.0 | 1,500.0 | 4.40× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,400.0 | 1,000.0 | 4.40× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,600.0 | 1,500.0 | 4.40× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,100.0 | 250.0 | 4.40× faster |
| 3D vector addition | existing row, tuple as left operand | 798.7 | 181.5 | 4.40× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,565.0 | 810.0 | 4.40× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 21,600.0 | 4,900.0 | 4.41× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,600.0 | 4,900.0 | 4.41× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,000.0 | 3,400.0 | 4.41× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 766.9 | 173.8 | 4.41× faster |
| Output reuse: cumsum | 512 × 3, float64 | 7,245.0 | 1,640.0 | 4.42× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 3,100.0 | 700.0 | 4.43× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,515.0 | 1,470.0 | 4.43× faster |
| integer positive | 1,024 elements, int64 | 934.3 | 210.8 | 4.43× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,650.0 | 1,500.0 | 4.43× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,100.0 | 1,150.0 | 4.43× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,420.0 | 320.0 | 4.44× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 814.9 | 183.5 | 4.44× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 810.3 | 182.3 | 4.44× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,450.0 | 2,800.0 | 4.45× faster |
| Array protocol: contains | 1,024 int64 elements | 2,571.3 | 578.1 | 4.45× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 650.0 | 4.46× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,500.0 | 2,800.0 | 4.46× faster |
| 2D vector addition | existing row, tuple as left operand | 796.5 | 178.2 | 4.47× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,250.0 | 950.0 | 4.47× faster |
| 3D vector subtraction | existing row, tuple as left operand | 824.6 | 184.2 | 4.48× faster |
| vecdot | 3 elements | 871.5 | 194.5 | 4.48× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,885.0 | 420.0 | 4.49× faster |
| rad2deg | 1,024 elements | 1,989.0 | 442.8 | 4.49× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,000.0 | 4.50× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 9,900.0 | 2,200.0 | 4.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,800.0 | 400.0 | 4.50× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,430.0 | 540.0 | 4.50× faster |
| Output reuse: left shift | 8 × 3, int64 | 810.0 | 180.0 | 4.50× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,730.0 | 1,050.0 | 4.50× faster |
| integer true divide | 3 elements, int64 | 1,031.3 | 228.6 | 4.51× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,900.0 | 3,300.0 | 4.52× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,945.0 | 430.0 | 4.52× faster |
| Arguments: take clip | 512 × 3, float64 | 6,425.0 | 1,420.0 | 4.52× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,800.0 | 1,500.0 | 4.53× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,000.0 | 1,100.0 | 4.55× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 550.0 | 4.55× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,730.0 | 380.0 | 4.55× faster |
| prod | 1,024 elements | 2,572.0 | 564.5 | 4.56× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,710.0 | 375.0 | 4.56× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,500.0 | 1,425.0 | 4.56× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| degrees | 1,024 elements | 2,064.3 | 451.4 | 4.57× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 863.5 | 188.6 | 4.58× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,750.0 | 600.0 | 4.58× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,750.0 | 600.0 | 4.58× faster |
| Arguments: prod dtype | 512 × 3, float64 | 8,075.0 | 1,760.0 | 4.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,300.0 | 500.0 | 4.60× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 1,500.0 | 4.60× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,000.0 | 5,000.0 | 4.60× faster |
| 3D vector subtraction | existing row, tuple as right operand | 853.4 | 185.2 | 4.61× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 1,300.0 | 4.62× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,700.0 | 2,100.0 | 4.62× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,100.0 | 5,000.0 | 4.62× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,100.0 | 5,000.0 | 4.62× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,400.0 | 1,600.0 | 4.62× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 3,700.0 | 800.0 | 4.62× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,100.0 | 1,100.0 | 4.64× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,200.0 | 5,000.0 | 4.64× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,200.0 | 5,000.0 | 4.64× faster |
| full like | 3 elements | 1,172.5 | 252.5 | 4.64× faster |
| meshgrid | two 32-element vectors | 14,162.5 | 3,048.5 | 4.65× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 23,000.0 | 4,950.0 | 4.65× faster |
| expand dims | 1,024 elements | 1,526.0 | 327.5 | 4.66× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 827.3 | 177.5 | 4.66× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,200.0 | 900.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,800.0 | 5,100.0 | 4.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 300.0 | 4.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,350.0 | 5,000.0 | 4.67× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,900.0 | 4,900.0 | 4.67× faster |
| outer | 1,024 elements | 16,704.0 | 3,573.0 | 4.68× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 8,900.0 | 1,900.0 | 4.68× faster |
| Output reuse: stack | 8 × 3, float64 | 3,010.0 | 640.0 | 4.70× faster |
| full | 3 elements | 908.5 | 193.0 | 4.71× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,460.0 | 310.0 | 4.71× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,550.0 | 5,000.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,600.0 | 1,400.0 | 4.71× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,100.0 | 4,900.0 | 4.71× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,200.0 | 1,100.0 | 4.73× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,720.0 | 575.0 | 4.73× faster |
| all | 1,024 elements | 3,420.3 | 721.0 | 4.74× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,850.0 | 600.0 | 4.75× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 400.0 | 4.75× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,700.0 | 1,200.0 | 4.75× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 23,800.0 | 5,000.0 | 4.76× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,400.0 | 4,700.0 | 4.77× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 650.0 | 4.77× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,500.0 | 2,200.0 | 4.77× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,700.0 | 1,400.0 | 4.79× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,700.0 | 1,400.0 | 4.79× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,700.0 | 1,400.0 | 4.79× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,170.0 | 660.0 | 4.80× faster |
| broadcast to | 3 elements | 2,490.5 | 518.5 | 4.80× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,780.0 | 370.0 | 4.81× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,100.0 | 850.0 | 4.82× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 14,000.0 | 2,900.0 | 4.83× faster |
| determinant | 32 × 32 | 11,106.0 | 2,299.4 | 4.83× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,350.0 | 900.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| broadcast to | 1,024 elements | 2,528.5 | 521.0 | 4.85× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 12,675.0 | 2,610.0 | 4.86× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,800.0 | 1,400.0 | 4.86× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 350.0 | 4.86× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,235.0 | 460.0 | 4.86× faster |
| stack | 3 elements | 2,411.3 | 493.1 | 4.89× faster |
| expand dims | 3 elements | 1,573.5 | 321.5 | 4.89× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,100.0 | 1,450.0 | 4.90× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,350.0 | 1,700.0 | 4.91× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,950.0 | 600.0 | 4.92× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,950.0 | 600.0 | 4.92× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 5,900.0 | 1,200.0 | 4.92× faster |
| searchsorted | 1,024 elements | 15,645.0 | 3,179.5 | 4.92× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,400.0 | 1,300.0 | 4.92× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,400.0 | 1,300.0 | 4.92× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,200.0 | 4,700.0 | 4.94× faster |
| integer operator.positive | 1,024 elements, int64 | 975.3 | 197.1 | 4.95× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,700.0 | 1,150.0 | 4.96× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,620.0 | 1,530.0 | 4.98× faster |
| broadcast shapes | 3 elements | 1,380.0 | 277.0 | 4.98× faster |
| flatnonzero | 1,024 elements | 5,105.5 | 1,024.5 | 4.98× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,640.0 | 730.0 | 4.99× faster |
| interp | 3 elements | 979.5 | 196.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 1,300.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,500.0 | 1,300.0 | 5.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,000.0 | 800.0 | 5.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,500.0 | 900.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,000.0 | 1,400.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 2,000.0 | 400.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,500.0 | 700.0 | 5.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,000.0 | 800.0 | 5.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,000.0 | 800.0 | 5.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| linalg.det | 32 × 32 | 11,484.5 | 2,294.1 | 5.01× faster |
| broadcast shapes | 1,024 elements | 1,393.0 | 278.0 | 5.01× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 14,800.0 | 2,950.0 | 5.02× faster |
| nonzero | 1,024 elements | 4,667.5 | 929.0 | 5.02× faster |
| Output reuse: std | 512 × 3, float64 | 30,205.0 | 6,010.0 | 5.03× faster |
| interp.unordered | 3 elements | 995.5 | 198.0 | 5.03× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,550.0 | 1,300.0 | 5.04× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,220.0 | 440.0 | 5.05× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 8,100.0 | 1,600.0 | 5.06× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,800.0 | 4,700.0 | 5.06× faster |
| isposinf | 1,024 elements | 3,026.5 | 597.5 | 5.07× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 22,300.0 | 4,400.0 | 5.07× faster |
| full like | 1,024 elements | 1,510.5 | 298.0 | 5.07× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,600.0 | 1,300.0 | 5.08× faster |
| around | 1,024 elements | 1,760.5 | 346.5 | 5.08× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,410.0 | 670.0 | 5.09× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,800.0 | 350.0 | 5.14× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,595.0 | 310.0 | 5.15× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,700.0 | 1,300.0 | 5.15× faster |
| full | 1,024 elements | 1,236.0 | 239.5 | 5.16× faster |
| Output reuse: var | 512 × 3, float64 | 28,950.0 | 5,605.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| round | 1,024 elements | 1,528.4 | 295.8 | 5.17× faster |
| where | 3 elements | 959.5 | 185.4 | 5.18× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 14,500.0 | 2,800.0 | 5.18× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,800.0 | 4,400.0 | 5.18× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,600.0 | 500.0 | 5.20× faster |
| matmul | 3 elements | 964.1 | 184.6 | 5.22× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,240.0 | 620.0 | 5.23× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 9,835.0 | 1,880.0 | 5.23× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 15,200.0 | 2,900.0 | 5.24× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 2,300.0 | 5.26× faster |
| Arguments: std dtype | 512 × 3, float64 | 30,175.0 | 5,730.0 | 5.27× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,850.0 | 1,300.0 | 5.27× faster |
| fabs | 1,024 elements | 2,344.0 | 444.0 | 5.28× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,600.0 | 1,250.0 | 5.28× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 14,800.0 | 2,800.0 | 5.29× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,650.0 | 500.0 | 5.30× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,650.0 | 500.0 | 5.30× faster |
| searchsorted | 3 elements | 1,106.5 | 208.5 | 5.31× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,745.0 | 5,780.0 | 5.32× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,400.0 | 1,200.0 | 5.33× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| in-place bitwise xor | 1,024 elements | 1,600.0 | 300.0 | 5.33× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 15,500.0 | 2,900.0 | 5.34× faster |
| Output reuse: mean | 512 × 3, float64 | 10,630.0 | 1,980.0 | 5.37× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,900.0 | 2,400.0 | 5.38× faster |
| Arguments: std correction | 512 × 3, float64 | 30,200.0 | 5,610.0 | 5.38× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 24,174.5 | 4,487.5 | 5.39× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 21,050.0 | 3,900.0 | 5.40× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,400.0 | 1,000.0 | 5.40× faster |
| hypot | 1,024 elements | 5,242.7 | 970.1 | 5.40× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 21,650.0 | 4,000.0 | 5.41× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,500.0 | 1,200.0 | 5.42× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,500.0 | 1,200.0 | 5.42× faster |
| Array protocol: repr | 1,024 int64 elements | 34,793.5 | 6,414.9 | 5.42× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,700.0 | 4,000.0 | 5.42× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,800.0 | 700.0 | 5.43× faster |
| Output reuse: radians | 512 × 3, float64 | 2,715.0 | 500.0 | 5.43× faster |
| integer operator.true divide | 3 elements, int64 | 1,051.3 | 193.3 | 5.44× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 550.0 | 5.45× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,000.0 | 1,100.0 | 5.45× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,000.0 | 1,100.0 | 5.45× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,400.0 | 4,100.0 | 5.46× faster |
| Arguments: var correction | 512 × 3, float64 | 29,700.0 | 5,430.0 | 5.47× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 15,900.0 | 2,900.0 | 5.48× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,100.0 | 200.0 | 5.50× faster |
| in-place mod | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise and | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise or | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise xor | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place left shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place right shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| argmin | 3 elements | 1,073.0 | 195.0 | 5.50× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,890.0 | 5,430.0 | 5.50× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,050.0 | 4,000.0 | 5.51× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,815.0 | 5,400.0 | 5.52× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 21,550.0 | 3,900.0 | 5.53× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,740.0 | 495.0 | 5.54× faster |
| take | 1,024 elements | 4,303.0 | 776.5 | 5.54× faster |
| Array method: mean | 1,024 elements | 2,793.0 | 501.5 | 5.57× faster |
| integer operator.matmul | 3 elements, int64 | 921.6 | 165.4 | 5.57× faster |
| repeat | 3 elements | 1,132.0 | 203.0 | 5.58× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,700.0 | 1,200.0 | 5.58× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,500.0 | 1,700.0 | 5.59× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,800.0 | 1,750.0 | 5.60× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| argmax | 3 elements | 1,024.5 | 182.0 | 5.63× faster |
| in-place bitwise and | 1,024 elements | 1,700.0 | 300.0 | 5.67× faster |
| in-place bitwise or | 1,024 elements | 1,700.0 | 300.0 | 5.67× faster |
| right shift | 1,024 elements | 1,928.7 | 339.0 | 5.69× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,385.0 | 770.0 | 5.69× faster |
| hstack | 1,024 elements | 2,657.8 | 466.6 | 5.70× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,700.0 | 1,000.0 | 5.70× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,700.0 | 1,000.0 | 5.70× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,140.0 | 200.0 | 5.70× faster |
| argsort | 3 elements, non-monotonic | 1,168.0 | 203.5 | 5.74× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,250.0 | 3,000.0 | 5.75× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,630.0 | 630.0 | 5.76× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,710.0 | 470.0 | 5.77× faster |
| Array method: sum | 3 elements | 657.5 | 113.8 | 5.78× faster |
| Arguments: unique equal nan | 512 elements | 14,560.0 | 2,520.0 | 5.78× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,520.0 | 780.0 | 5.79× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| Output reuse: prod | 512 × 3, float64 | 6,620.0 | 1,140.0 | 5.81× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,650.0 | 800.0 | 5.81× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,400.0 | 1,100.0 | 5.82× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,900.0 | 1,700.0 | 5.82× faster |
| sum | 1,024 elements | 1,627.2 | 279.3 | 5.83× faster |
| interp | 1,024 elements | 7,535.0 | 1,290.0 | 5.84× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,680.0 | 2,170.0 | 5.84× faster |
| left shift | 1,024 elements | 1,609.2 | 273.9 | 5.88× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,700.0 | 1,650.0 | 5.88× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 900.0 | 5.89× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 950.0 | 5.89× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 18,900.0 | 3,200.0 | 5.91× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 19,500.0 | 3,300.0 | 5.91× faster |
| random.randint | 1,024 elements | 12,228.0 | 2,068.5 | 5.91× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,600.0 | 1,285.0 | 5.91× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,380.0 | 740.0 | 5.92× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,905.0 | 3,355.0 | 5.93× faster |
| Output reuse: amax | 8 × 3, float64 | 2,140.0 | 360.0 | 5.94× faster |
| Output reuse: round | 8 × 3, float64 | 1,070.0 | 180.0 | 5.94× faster |
| Output reuse: divmod | 512 × 3, float64 | 21,740.0 | 3,620.0 | 6.01× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 71,760.0 | 11,945.0 | 6.01× faster |
| 2D vector cross product | pre-existing rows | 491.5 | 81.8 | 6.01× faster |
| meshgrid | two 3-element vectors | 12,492.5 | 2,075.0 | 6.02× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 8,085.0 | 1,330.0 | 6.08× faster |
| array split | 1,024 elements | 7,278.0 | 1,197.0 | 6.08× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,050.0 | 500.0 | 6.10× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,500.0 | 900.0 | 6.11× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 900.0 | 6.11× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 72,840.0 | 11,890.0 | 6.13× faster |
| array | 1,024 elements | 37,078.5 | 6,037.1 | 6.14× faster |
| zeros like: dtype=bool | 8 elements | 1,230.0 | 200.0 | 6.15× faster |
| Arguments: argsort descending | 512 × 3, float64 | 13,045.0 | 2,120.0 | 6.15× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,535.0 | 730.0 | 6.21× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,600.0 | 900.0 | 6.22× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,600.0 | 900.0 | 6.22× faster |
| sort | 1,024 elements, non-monotonic, repeated | 19,967.0 | 3,194.0 | 6.25× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,200.0 | 2,900.0 | 6.28× faster |
| Output reuse: stack | 512 × 3, float64 | 8,980.0 | 1,430.0 | 6.28× faster |
| around | 3 elements | 1,238.0 | 196.0 | 6.32× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,800.0 | 1,550.0 | 6.32× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,900.0 | 300.0 | 6.33× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,700.0 | 900.0 | 6.33× faster |
| Output reuse: copysign | 512 × 3, float64 | 3,805.0 | 600.0 | 6.34× faster |
| Output reuse: hypot | 512 × 3, float64 | 7,750.0 | 1,220.0 | 6.35× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 17,800.0 | 2,800.0 | 6.36× faster |
| zeros like: dtype=float | 8 elements | 1,210.0 | 190.0 | 6.37× faster |
| Output reuse: amin | 8 × 3, float64 | 2,170.0 | 340.0 | 6.38× faster |
| split | 1,024 elements | 8,138.0 | 1,270.5 | 6.41× faster |
| array split | 3 elements | 6,493.0 | 1,010.0 | 6.43× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 63,935.0 | 9,915.0 | 6.45× faster |
| zeros like: dtype=float | 512 elements | 1,420.0 | 220.0 | 6.45× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,550.0 | 240.0 | 6.46× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,700.0 | 1,500.0 | 6.47× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,700.0 | 1,500.0 | 6.47× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,700.0 | 1,500.0 | 6.47× faster |
| Array method: all | 3 elements | 1,340.7 | 207.3 | 6.47× faster |
| Arguments: sort descending | 512 × 3, float64 | 13,725.0 | 2,120.0 | 6.47× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 800.0 | 6.50× faster |
| zeros like: dtype=int | 8 elements | 1,235.0 | 190.0 | 6.50× faster |
| zeros like: dtype=bool | 512 elements | 1,300.0 | 200.0 | 6.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,600.0 | 400.0 | 6.50× faster |
| operator.left shift | 1,024 elements | 1,766.3 | 270.2 | 6.54× faster |
| zeros like: dtype=int | 512 elements | 1,440.0 | 220.0 | 6.55× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,200.0 | 1,100.0 | 6.55× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 19,000.0 | 2,900.0 | 6.55× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,600.0 | 4,200.0 | 6.57× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 67,025.0 | 10,195.0 | 6.57× faster |
| operator.right shift | 1,024 elements | 2,171.4 | 330.0 | 6.58× faster |
| deg2rad | 1,024 elements | 2,035.3 | 306.8 | 6.63× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 18,600.0 | 2,800.0 | 6.64× faster |
| split | 3 elements | 7,170.5 | 1,079.0 | 6.65× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,300.0 | 1,700.0 | 6.65× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 17,300.0 | 2,600.0 | 6.65× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 2,000.0 | 300.0 | 6.67× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,200.0 | 480.0 | 6.67× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 19,085.0 | 2,860.0 | 6.67× faster |
| radians | 1,024 elements | 2,030.5 | 303.8 | 6.68× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,820.0 | 2,960.0 | 6.70× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,220.0 | 480.0 | 6.71× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,400.0 | 1,100.0 | 6.73× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,400.0 | 800.0 | 6.75× faster |
| ones | 1,024 elements | 1,284.8 | 190.3 | 6.75× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,265.0 | 480.0 | 6.80× faster |
| ravel multi index | 1,024 elements | 5,779.5 | 847.0 | 6.82× faster |
| Arguments: array split axis | 8 × 3, float64 | 6,555.0 | 960.0 | 6.83× faster |
| operator.matmul | 3 elements | 943.0 | 138.0 | 6.83× faster |
| argwhere | 1,024 elements | 7,658.0 | 1,120.5 | 6.83× faster |
| nansum | 1,024 elements, finite/NaN | 10,237.0 | 1,472.0 | 6.95× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| Arguments: array split axis | 512 × 3, float64 | 6,960.0 | 990.0 | 7.03× faster |
| Output reuse: floor divide | 512 × 3, float64 | 24,195.0 | 3,440.0 | 7.03× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,730.0 | 530.0 | 7.04× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 29,970.0 | 4,240.0 | 7.07× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 18,400.0 | 2,600.0 | 7.08× faster |
| prod | 3 elements | 1,387.5 | 195.0 | 7.12× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,300.0 | 600.0 | 7.17× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,450.0 | 900.0 | 7.17× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,400.0 | 2,000.0 | 7.20× faster |
| unique with inverse indices | 512 elements, int64, reversed | 30,300.0 | 4,200.0 | 7.21× faster |
| Array method: mean | 3 elements | 2,395.5 | 331.5 | 7.23× faster |
| Output reuse: prod | 8 × 3, float64 | 1,880.0 | 260.0 | 7.23× faster |
| unique: return index, return counts, return inverse | 512 elements | 36,995.0 | 5,080.0 | 7.28× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,420.0 | 880.0 | 7.30× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,300.0 | 1,000.0 | 7.30× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,730.0 | 920.0 | 7.32× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,400.0 | 600.0 | 7.33× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 24,200.0 | 3,300.0 | 7.33× faster |
| cos | 1,024 elements | 4,337.3 | 589.7 | 7.36× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,590.0 | 760.0 | 7.36× faster |
| sin | 1,024 elements | 4,225.2 | 574.2 | 7.36× faster |
| Output reuse: argmin | 512 × 3, float64 | 6,290.0 | 850.0 | 7.40× faster |
| round | 3 elements | 1,073.6 | 145.0 | 7.40× faster |
| Array method: any | 1,024 elements | 2,570.0 | 346.0 | 7.43× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 25,400.0 | 3,400.0 | 7.47× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,240.0 | 430.0 | 7.53× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,550.0 | 1,000.0 | 7.55× faster |
| zeros like | 1,024 elements | 1,413.9 | 186.9 | 7.57× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,450.0 | 850.0 | 7.59× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,870.0 | 640.0 | 7.61× faster |
| ones like | 3 elements | 1,401.5 | 184.0 | 7.62× faster |
| Output reuse: sum | 8 × 3, float64 | 2,095.0 | 275.0 | 7.62× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,670.0 | 350.0 | 7.63× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 24,500.0 | 3,200.0 | 7.66× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,100.0 | 400.0 | 7.75× faster |
| Arguments: unique options | 512 elements | 37,075.0 | 4,765.0 | 7.78× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,150.0 | 400.0 | 7.88× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,775.0 | 730.0 | 7.91× faster |
| ones | 3 elements | 976.5 | 122.9 | 7.95× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,230.0 | 280.0 | 7.96× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,075.0 | 260.0 | 7.98× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 14,400.0 | 1,800.0 | 8.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 4,000.0 | 500.0 | 8.00× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 335,455.0 | 41,580.0 | 8.07× faster |
| Arguments: interp period | 8 elements | 11,565.0 | 1,420.0 | 8.14× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 27,800.0 | 3,400.0 | 8.18× faster |
| ones like | 1,024 elements | 1,905.5 | 232.5 | 8.20× faster |
| cumsum | 3 elements | 1,607.0 | 196.0 | 8.20× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 400.0 | 8.25× faster |
| Output reuse: all | 8 × 3, float64 | 2,130.0 | 255.0 | 8.35× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,850.0 | 580.0 | 8.36× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,200.0 | 500.0 | 8.40× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,110.0 | 250.0 | 8.44× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,550.0 | 300.0 | 8.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 400.0 | 8.50× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,870.0 | 220.0 | 8.50× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,400.0 | 400.0 | 8.50× faster |
| inner | 3 elements | 972.5 | 113.0 | 8.61× faster |
| repeat | 1,024 elements | 6,825.5 | 793.0 | 8.61× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,980.0 | 230.0 | 8.61× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,455.0 | 865.0 | 8.62× faster |
| interp.periodic | 3 elements | 10,901.0 | 1,264.0 | 8.62× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,990.0 | 230.0 | 8.65× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,470.0 | 400.0 | 8.68× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 29,955.0 | 3,450.0 | 8.68× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,490.0 | 170.0 | 8.76× faster |
| Output reuse: take | 8 × 3, float64 | 1,940.0 | 220.0 | 8.82× faster |
| clip | 3 elements | 2,162.0 | 243.7 | 8.87× faster |
| zeros like | 3 elements | 1,144.5 | 128.5 | 8.91× faster |
| random.uniform | 3 elements | 2,076.0 | 232.5 | 8.93× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,700.0 | 190.0 | 8.95× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 5,110.0 | 570.0 | 8.96× faster |
| indices | 2 × 2 | 3,060.5 | 341.0 | 8.98× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,700.0 | 300.0 | 9.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,700.0 | 300.0 | 9.00× faster |
| mean | 1,024 elements | 3,497.5 | 386.5 | 9.05× faster |
| any | 3 elements | 2,167.0 | 238.5 | 9.09× faster |
| unique: return index | 8 elements | 6,485.0 | 710.0 | 9.13× faster |
| Output reuse: any | 8 × 3, float64 | 2,200.0 | 240.0 | 9.17× faster |
| dot | 3 elements | 767.6 | 83.1 | 9.24× faster |
| isneginf | 3 elements | 1,552.5 | 168.0 | 9.24× faster |
| linspace | 1,024 elements | 6,782.3 | 733.5 | 9.25× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,380.0 | 580.0 | 9.28× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,720.0 | 185.0 | 9.30× faster |
| 3D vector dot product | pre-existing rows | 751.0 | 80.6 | 9.32× faster |
| outer | 3 elements | 2,194.5 | 235.5 | 9.32× faster |
| amax | 3 elements | 1,329.8 | 142.4 | 9.34× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,970.0 | 210.0 | 9.38× faster |
| linspace: dtype=int64 | 8 samples | 6,570.0 | 700.0 | 9.39× faster |
| 2D vector dot product | pre-existing rows | 759.4 | 80.9 | 9.39× faster |
| diagflat | 32 elements | 5,187.0 | 548.5 | 9.46× faster |
| hstack | 3 elements | 1,861.1 | 196.3 | 9.48× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,380.0 | 560.0 | 9.61× faster |
| ptp | 3 elements | 2,465.5 | 255.5 | 9.65× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 300.0 | 9.67× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 300.0 | 9.67× faster |
| amin | 3 elements | 1,402.0 | 142.3 | 9.85× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 25,900.0 | 2,600.0 | 9.96× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 300.0 | 10.00× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,725.0 | 470.0 | 10.05× faster |
| Output reuse: take | 512 × 3, float64 | 6,280.0 | 620.0 | 10.13× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 4,100.0 | 400.0 | 10.25× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,730.0 | 2,015.0 | 10.29× faster |
| tan | 1,024 elements | 6,226.2 | 604.7 | 10.30× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,565.0 | 540.0 | 10.31× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 25,900.0 | 2,500.0 | 10.36× faster |
| cumprod | 3 elements | 1,539.8 | 148.6 | 10.36× faster |
| sum | 3 elements | 1,331.4 | 127.9 | 10.41× faster |
| tile | 1,024 elements | 3,733.5 | 358.5 | 10.41× faster |
| Output reuse: all | 512 × 3, float64 | 9,840.0 | 940.0 | 10.47× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,305.0 | 220.0 | 10.48× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 21,040.0 | 1,990.0 | 10.57× faster |
| arccos | 1,024 elements | 6,687.3 | 627.3 | 10.66× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 21,925.0 | 2,055.0 | 10.67× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 53,810.0 | 5,015.0 | 10.73× faster |
| var | 1,024 elements | 12,072.0 | 1,124.0 | 10.74× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,835.0 | 170.0 | 10.79× faster |
| std | 1,024 elements | 12,577.5 | 1,163.0 | 10.81× faster |
| diagflat | 3 elements | 4,620.0 | 427.0 | 10.82× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 54,520.0 | 4,985.0 | 10.94× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,940.0 | 5,840.0 | 10.95× faster |
| unique with inverse indices | 512 elements, float64, reversed | 30,700.0 | 2,800.0 | 10.96× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 64,140.0 | 5,800.0 | 11.06× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,230.0 | 200.0 | 11.15× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,510.0 | 5,510.0 | 11.16× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 28,550.0 | 2,550.0 | 11.20× faster |
| linspace: dtype=float64 | 8 samples | 5,850.0 | 520.0 | 11.25× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,760.0 | 5,290.0 | 11.30× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,650.0 | 500.0 | 11.30× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 54,650.0 | 4,700.0 | 11.63× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 55,300.0 | 4,750.0 | 11.64× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 58,515.0 | 4,980.0 | 11.75× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,600.0 | 390.0 | 11.79× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 58,500.0 | 4,950.0 | 11.82× faster |
| isposinf | 3 elements | 2,044.5 | 172.5 | 11.85× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,515.0 | 380.0 | 11.88× faster |
| unique: axis=0, return counts | 512 × 2 | 220,300.0 | 18,510.0 | 11.90× faster |
| linspace: dtype=bool | 8 samples | 6,200.0 | 520.0 | 11.92× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,350.0 | 1,200.0 | 11.96× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,400.0 | 1,200.0 | 12.00× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,375.0 | 280.0 | 12.05× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,375.0 | 280.0 | 12.05× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,500.0 | 1,200.0 | 12.08× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,500.0 | 1,350.0 | 12.22× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,900.0 | 400.0 | 12.25× faster |
| squared length | 3 elements | 801.1 | 65.2 | 12.29× faster |
| unique: axis=0, return index | 512 × 2 | 251,055.0 | 20,320.0 | 12.36× faster |
| unravel index | 1,024 elements | 14,056.0 | 1,137.5 | 12.36× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,730.0 | 220.0 | 12.41× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,400.0 | 1,400.0 | 12.43× faster |
| 3D vector squared length | pre-existing rows | 853.2 | 68.6 | 12.44× faster |
| 2D vector squared length | pre-existing rows | 838.4 | 67.4 | 12.44× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 23,700.0 | 1,900.0 | 12.47× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,000.0 | 400.0 | 12.50× faster |
| nansum | 3 elements, finite/NaN | 4,548.5 | 359.0 | 12.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 12,800.0 | 1,000.0 | 12.80× faster |
| mean | 3 elements | 2,841.5 | 219.0 | 12.97× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,300.0 | 1,100.0 | 13.00× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,700.0 | 1,900.0 | 13.00× faster |
| linspace: endpoint=False | 8 samples | 4,685.0 | 360.0 | 13.01× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,440.0 | 260.0 | 13.23× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,600.0 | 1,100.0 | 13.27× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,920.0 | 520.0 | 13.31× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 254,555.0 | 18,870.0 | 13.49× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 4,100.0 | 300.0 | 13.67× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,250.0 | 1,100.0 | 13.86× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,250.0 | 1,100.0 | 13.86× faster |
| linspace: retstep=True | 8 samples | 5,275.0 | 380.0 | 13.88× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,600.0 | 400.0 | 14.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 300.0 | 14.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,600.0 | 1,100.0 | 14.18× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,830.0 | 270.0 | 14.19× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 12,800.0 | 900.0 | 14.22× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 17,665.0 | 1,240.0 | 14.25× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 17,500.0 | 1,200.0 | 14.58× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 17,500.0 | 1,200.0 | 14.58× faster |
| any | 1,024 elements | 3,472.5 | 237.5 | 14.62× faster |
| mean method: out | 512 × 4 × 3, float64 | 64,465.0 | 4,405.0 | 14.63× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,400.0 | 300.0 | 14.67× faster |
| all | 3 elements | 2,176.0 | 148.2 | 14.68× faster |
| tile | 3 elements | 3,040.0 | 202.5 | 15.01× faster |
| random.seed | seed value | 1,438.5 | 94.5 | 15.22× faster |
| linspace: array endpoints, axis=1 | 512 samples | 26,200.0 | 1,710.0 | 15.32× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 58,190.0 | 3,770.0 | 15.44× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,900.0 | 900.0 | 15.44× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,900.0 | 900.0 | 15.44× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,650.0 | 300.0 | 15.50× faster |
| Output reuse: any | 512 × 3, float64 | 8,965.0 | 570.0 | 15.73× faster |
| mean function: out | 512 × 4 × 3, float64 | 59,115.0 | 3,730.0 | 15.85× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 59,095.0 | 3,705.0 | 15.95× faster |
| 3D vector distance | pre-existing rows | 2,158.0 | 134.2 | 16.08× faster |
| distance | 3 elements | 2,228.2 | 136.9 | 16.28× faster |
| 2D vector distance | pre-existing rows | 2,162.2 | 132.8 | 16.28× faster |
| squared distance | 3 elements | 1,344.2 | 82.3 | 16.33× faster |
| linalg.norm | 3 elements | 1,519.5 | 92.4 | 16.44× faster |
| 3D vector length (norm) | pre-existing rows | 1,481.6 | 89.7 | 16.52× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,140.0 | 190.0 | 16.53× faster |
| argwhere | 3 elements | 2,577.0 | 154.6 | 16.67× faster |
| 3D vector squared distance | pre-existing rows | 1,443.7 | 86.1 | 16.77× faster |
| 2D vector length (norm) | pre-existing rows | 1,477.4 | 87.8 | 16.83× faster |
| determinant | 3 × 3 | 3,078.6 | 182.6 | 16.86× faster |
| linalg.det | 3 × 3 | 3,066.3 | 181.7 | 16.88× faster |
| random.randint | 3 elements | 4,870.0 | 287.5 | 16.94× faster |
| unique | 1,024 elements | 14,105.0 | 829.9 | 17.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,800.0 | 800.0 | 17.25× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,950.0 | 800.0 | 17.44× faster |
| 2D vector squared distance | pre-existing rows | 1,468.6 | 84.2 | 17.44× faster |
| roll | 1,024 elements | 9,468.5 | 542.5 | 17.45× faster |
| Output reuse: mean | 8 × 3, float64 | 4,715.0 | 270.0 | 17.46× faster |
| Output reuse: var | 8 × 3, float64 | 11,075.0 | 625.0 | 17.72× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,400.0 | 300.0 | 18.00× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,690.0 | 205.0 | 18.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,600.0 | 800.0 | 18.25× faster |
| Output reuse: std | 8 × 3, float64 | 11,565.0 | 630.0 | 18.36× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,700.0 | 800.0 | 18.38× faster |
| in-place mod | 1,024 elements | 9,200.0 | 500.0 | 18.40× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,800.0 | 800.0 | 18.50× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,850.0 | 800.0 | 18.56× faster |
| nanmax | 3 elements, finite/NaN | 2,991.0 | 158.5 | 18.87× faster |
| nanmin | 3 elements, finite/NaN | 2,994.0 | 156.5 | 19.13× faster |
| sum function: out | 512 × 4 × 3, float64 | 55,145.0 | 2,840.0 | 19.42× faster |
| 3D vector normalization | pre-existing rows | 2,508.1 | 127.5 | 19.67× faster |
| normalize | 3 elements | 2,577.8 | 129.4 | 19.92× faster |
| unique: return counts | 8 elements | 12,375.0 | 620.0 | 19.96× faster |
| 2D vector normalization | pre-existing rows | 2,493.7 | 124.7 | 20.00× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 14,400.0 | 720.0 | 20.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,200.0 | 600.0 | 20.33× faster |
| roll | 3 elements | 8,473.0 | 412.0 | 20.57× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,555.0 | 270.0 | 20.57× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 14,500.0 | 700.0 | 20.71× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 71,105.0 | 3,420.0 | 20.79× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,500.0 | 600.0 | 20.83× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,625.0 | 220.0 | 21.02× faster |
| linspace | 3 elements | 5,506.4 | 259.5 | 21.22× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,950.0 | 600.0 | 21.58× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 53,425.0 | 2,440.0 | 21.90× faster |
| linspace: array endpoints, axis=1 | 8 samples | 16,095.0 | 730.0 | 22.05× faster |
| unique with inverse indices | 8 elements, int64, reversed | 14,500.0 | 650.0 | 22.31× faster |
| sum method: out | 512 × 4 × 3, float64 | 53,820.0 | 2,410.0 | 22.33× faster |
| unique: return index, return counts, return inverse | 8 elements | 23,200.0 | 1,035.0 | 22.42× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 72,935.0 | 3,230.0 | 22.58× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,355.0 | 500.0 | 22.71× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 15,900.0 | 700.0 | 22.71× faster |
| Arguments: unique equal nan | 8 elements | 10,850.0 | 460.0 | 23.59× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 79,960.0 | 3,360.0 | 23.80× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 55,580.0 | 2,325.0 | 23.91× faster |
| Arguments: var correction | 8 × 3, float64 | 11,310.0 | 470.0 | 24.06× faster |
| Arguments: unique options | 8 elements | 20,090.0 | 790.0 | 25.43× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 87,385.0 | 3,430.0 | 25.48× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,800.0 | 500.0 | 25.60× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,990.0 | 460.0 | 26.07× faster |
| Array protocol: contains | 3 int64 elements | 1,859.7 | 70.3 | 26.45× faster |
| unique with inverse indices | 8 elements, float64, reversed | 15,900.0 | 600.0 | 26.50× faster |
| Arguments: var dtype | 8 × 3, float64 | 11,420.0 | 420.0 | 27.19× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,860.0 | 410.0 | 28.93× faster |
| unique | 3 elements | 7,900.0 | 268.4 | 29.43× faster |
| Arguments: std correction | 8 × 3, float64 | 14,395.0 | 430.0 | 33.48× faster |
| isclose | 3 elements | 15,623.0 | 429.0 | 36.42× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 45,780.0 | 950.0 | 48.19× faster |
| std | 3 elements | 10,691.0 | 210.5 | 50.79× faster |
| unique: axis=0, return index | 8 × 2 | 38,650.0 | 730.0 | 52.95× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 51,545.0 | 900.0 | 57.27× faster |
| var | 3 elements | 9,983.0 | 167.5 | 59.60× faster |
| unique: axis=0, return counts | 8 × 2 | 46,430.0 | 730.0 | 63.60× faster |
| allclose | 3 elements | 17,621.0 | 260.0 | 67.77× faster |
| cross | 3 elements | 17,858.0 | 140.6 | 127.01× faster |
| 3D vector cross product | pre-existing rows | 18,053.0 | 136.4 | 132.35× faster |
| Array protocol: repr | 3 int64 elements | 22,343.5 | 106.5 | 209.80× faster |
| coplanar | 4 points | 23,818.0 | 70.0 | 340.26× faster |
| coplanar | 1,024 points | 1,546,929.0 | 2,104.0 | 735.23× faster |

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
