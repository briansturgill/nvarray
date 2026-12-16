# nvarray full benchmark (amd64, windows)

**2026-12-16 09:02 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1990/1997**
Median nvarray vs NumPy: **3.57× faster** · Average nvarray vs NumPy: **5.75× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: less **NumPy wins** | 512 × 3, float64 | 980.0 | 1,160.0 | 1.18× slower |
| Output reuse: less equal **NumPy wins** | 512 × 3, float64 | 970.0 | 1,090.0 | 1.12× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 93.0 | 97.0 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 92.0 | 95.0 | 1.03× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 53.1 | 54.7 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 94.5 | 95.5 | 1.01× slower |
| asarray | 1,024 elements | 93.5 | 93.5 | same speed |
| Array protocol: len | 1,024 int64 elements | 54.3 | 53.0 | 1.02× faster |
| Array method: tobytes | 3 elements | 100.3 | 96.2 | 1.04× faster |
| Output reuse: log2 | 512 × 3, float64 | 13,320.0 | 12,770.0 | 1.04× faster |
| Array protocol: reversed | 3 int64 elements | 342.9 | 326.5 | 1.05× faster |
| Output reuse: exp | 512 × 3, float64 | 7,775.0 | 7,390.0 | 1.05× faster |
| Output reuse: expm1 | 512 × 3, float64 | 9,355.0 | 8,745.0 | 1.07× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 20,410.0 | 18,885.0 | 1.08× faster |
| Output reuse: sinh | 512 × 3, float64 | 12,480.0 | 11,530.0 | 1.08× faster |
| Output reuse: power | 512 × 3, float64 | 28,095.0 | 25,950.0 | 1.08× faster |
| Output reuse: log1p | 512 × 3, float64 | 10,340.0 | 9,535.0 | 1.08× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 27,865.0 | 25,645.0 | 1.09× faster |
| Output reuse: log | 512 × 3, float64 | 7,965.0 | 7,260.0 | 1.10× faster |
| Array method: tobytes | 1,024 elements | 274.1 | 248.5 | 1.10× faster |
| Output reuse: arcsin | 512 × 3, float64 | 10,000.0 | 9,035.0 | 1.11× faster |
| Output reuse: log10 | 512 × 3, float64 | 8,680.0 | 7,840.0 | 1.11× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,470.0 | 8,550.0 | 1.11× faster |
| sin out | 512 elements | 2,950.0 | 2,640.0 | 1.12× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 89,650.0 | 80,058.5 | 1.12× faster |
| Array method: tolist | 1,024 elements | 17,706.0 | 15,756.0 | 1.12× faster |
| log10 | 1,024 elements | 6,039.5 | 5,367.5 | 1.13× faster |
| expm1 | 1,024 elements | 6,481.0 | 5,738.5 | 1.13× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 76,469.0 | 67,575.5 | 1.13× faster |
| arcsinh | 1,024 elements | 19,073.0 | 16,853.0 | 1.13× faster |
| log1p | 1,024 elements | 7,910.0 | 6,979.0 | 1.13× faster |
| exp | 1,024 elements | 5,487.5 | 4,835.5 | 1.13× faster |
| Array method: tolist | 3 elements | 144.8 | 127.5 | 1.14× faster |
| sinh | 1,024 elements | 8,815.5 | 7,758.5 | 1.14× faster |
| log2 | 1,024 elements | 9,348.0 | 8,197.5 | 1.14× faster |
| Arguments: array copy | 512 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| Arguments: asarray copy | 512 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| log | 1,024 elements | 5,852.0 | 5,103.5 | 1.15× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,030.0 | 6,965.0 | 1.15× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| arcsin | 1,024 elements | 6,959.5 | 5,975.5 | 1.16× faster |
| Output reuse: greater equal | 512 × 3, float64 | 960.0 | 820.0 | 1.17× faster |
| Array method: tolist.rows | 3 × 3 float64 | 220.5 | 188.0 | 1.17× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 69,874.5 | 59,178.0 | 1.18× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,729.7 | 2,305.0 | 1.18× faster |
| Output reuse: tan | 512 × 3, float64 | 6,780.0 | 5,710.0 | 1.19× faster |
| Output reuse: greater | 512 × 3, float64 | 970.0 | 810.0 | 1.20× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 56,682.0 | 46,532.5 | 1.22× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,200.0 | 1,800.0 | 1.22× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| arctan | 1,024 elements | 5,985.0 | 4,895.0 | 1.22× faster |
| Output reuse: cos | 512 × 3, float64 | 4,810.0 | 3,910.0 | 1.23× faster |
| Arguments: array copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Array method: reshape | 1,024 elements | 217.8 | 175.8 | 1.24× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,620.0 | 1,280.0 | 1.27× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 170.5 | 133.5 | 1.28× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 1,000.0 | 1.30× faster |
| vector norm: ord=3, axis=0 | 512 elements | 14,150.0 | 10,845.0 | 1.30× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 14,160.0 | 10,830.0 | 1.31× faster |
| Array method: transpose | 1,024 elements | 250.5 | 188.5 | 1.33× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| Output reuse: trunc | 512 × 3, float64 | 865.0 | 640.0 | 1.35× faster |
| Output reuse: sin | 512 × 3, float64 | 5,140.0 | 3,740.0 | 1.37× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 3,200.0 | 1.38× faster |
| Array method: reshape | 3 elements | 215.5 | 156.6 | 1.38× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,900.0 | 2,100.0 | 1.38× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 830.0 | 600.0 | 1.38× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| Array method: transpose | 3 elements | 270.0 | 192.5 | 1.40× faster |
| Output reuse: floor | 512 × 3, float64 | 850.0 | 605.0 | 1.40× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| float64 | scalar 1,024 | 133.5 | 92.0 | 1.45× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,442.2 | 2,366.9 | 1.45× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 550.0 | 1.45× faster |
| float64 | scalar 3 | 135.5 | 93.0 | 1.46× faster |
| power | 3 elements | 495.1 | 337.1 | 1.47× faster |
| iterable | 1,024 elements | 131.5 | 89.5 | 1.47× faster |
| Output reuse: ceil | 512 × 3, float64 | 860.0 | 580.0 | 1.48× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,800.0 | 3,200.0 | 1.50× faster |
| pow | 3 elements | 487.4 | 321.5 | 1.52× faster |
| Output reuse: signbit | 512 × 3, float64 | 690.0 | 455.0 | 1.52× faster |
| sqrt | 1,024 elements | 1,171.1 | 769.5 | 1.52× faster |
| trunc | 1,024 elements | 781.0 | 510.5 | 1.53× faster |
| add | 3 elements | 425.0 | 277.2 | 1.53× faster |
| Output reuse: log2 | 8 × 3, float64 | 600.0 | 390.0 | 1.54× faster |
| Output reuse: sinh | 8 × 3, float64 | 590.0 | 380.0 | 1.55× faster |
| iterable | 3 elements | 139.5 | 89.5 | 1.56× faster |
| Output reuse: log1p | 8 × 3, float64 | 570.0 | 360.0 | 1.58× faster |
| remainder | 3 elements | 464.9 | 286.9 | 1.62× faster |
| multiply | 3 elements | 427.8 | 263.7 | 1.62× faster |
| Arguments: bincount weights | 512 elements | 1,250.0 | 770.0 | 1.62× faster |
| Output reuse: log10 | 8 × 3, float64 | 520.0 | 320.0 | 1.62× faster |
| floor | 1,024 elements | 738.8 | 454.0 | 1.63× faster |
| Array method: ravel | 1,024 elements | 148.6 | 91.3 | 1.63× faster |
| Array method: ravel | 3 elements | 149.0 | 91.4 | 1.63× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,800.0 | 1,100.0 | 1.64× faster |
| ceil | 1,024 elements | 740.2 | 451.9 | 1.64× faster |
| Output reuse: log | 8 × 3, float64 | 510.0 | 310.0 | 1.65× faster |
| sqrt out | 512 elements | 840.0 | 510.0 | 1.65× faster |
| Output reuse: arcsin | 8 × 3, float64 | 560.0 | 340.0 | 1.65× faster |
| Output reuse: expm1 | 8 × 3, float64 | 545.0 | 330.0 | 1.65× faster |
| mod | 3 elements | 465.5 | 281.6 | 1.65× faster |
| integer minimum | 1,024 elements, int64 | 867.2 | 524.1 | 1.65× faster |
| fmin | 1,024 elements | 885.0 | 533.0 | 1.66× faster |
| Output reuse: divide | 512 × 3, float64 | 1,520.0 | 910.0 | 1.67× faster |
| subtract | 3 elements | 429.8 | 255.4 | 1.68× faster |
| isfinite | 1,024 elements | 774.0 | 458.5 | 1.69× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,400.0 | 2,000.0 | 1.70× faster |
| nvarray | 3 elements | 192.0 | 112.8 | 1.70× faster |
| Output reuse: arctan | 8 × 3, float64 | 530.0 | 310.0 | 1.71× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,354.4 | 2,544.7 | 1.71× faster |
| integer absolute | 1,024 elements, int64 | 1,049.3 | 613.1 | 1.71× faster |
| empty | 3 elements | 189.0 | 110.3 | 1.71× faster |
| Output reuse: exp | 8 × 3, float64 | 515.0 | 300.0 | 1.72× faster |
| Arguments: empty like shape | 8 × 3, float64 | 430.0 | 250.0 | 1.72× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,700.0 | 2,150.0 | 1.72× faster |
| trunc | 3 elements | 410.5 | 238.5 | 1.72× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,900.0 | 1,100.0 | 1.73× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,300.0 | 750.0 | 1.73× faster |
| maximum | 1,024 elements | 840.5 | 484.8 | 1.73× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| fmin.different | 1,024 elements | 916.5 | 521.5 | 1.76× faster |
| in-place floor divide | 1,024 elements | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,900.0 | 2,200.0 | 1.77× faster |
| minimum | 1,024 elements | 845.3 | 476.6 | 1.77× faster |
| negative | 1,024 elements | 714.0 | 402.3 | 1.77× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| fmax | 1,024 elements | 940.0 | 528.5 | 1.78× faster |
| zeros | 3 elements | 187.8 | 105.4 | 1.78× faster |
| divide | 1,024 elements | 1,019.7 | 571.9 | 1.78× faster |
| true divide | 1,024 elements | 1,025.8 | 574.3 | 1.79× faster |
| integer abs | 1,024 elements, int64 | 1,107.7 | 619.5 | 1.79× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,650.0 | 2,600.0 | 1.79× faster |
| integer divide | 1,024 elements, int64 | 2,674.9 | 1,489.5 | 1.80× faster |
| Output reuse: clip | 512 × 3, float64 | 2,950.0 | 1,640.0 | 1.80× faster |
| integer true divide | 1,024 elements, int64 | 2,698.7 | 1,493.6 | 1.81× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,700.0 | 2,600.0 | 1.81× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 26,610.0 | 14,720.0 | 1.81× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,800.0 | 2,100.0 | 1.81× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 26,605.0 | 14,640.0 | 1.82× faster |
| Output reuse: power | 8 × 3, float64 | 1,110.0 | 610.0 | 1.82× faster |
| Array protocol: pickle | 1,024 int64 elements | 7,368.9 | 4,042.6 | 1.82× faster |
| floor divide | 3 elements | 466.6 | 255.2 | 1.83× faster |
| zeros | 1,024 elements | 327.7 | 178.9 | 1.83× faster |
| Output reuse: arccos | 8 × 3, float64 | 550.0 | 300.0 | 1.83× faster |
| logical and | 1,024 elements | 1,579.7 | 860.9 | 1.83× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 3,100.0 | 1.84× faster |
| 3D vector addition | pre-existing rows | 479.3 | 260.3 | 1.84× faster |
| Arguments: empty like shape | 512 × 3, float64 | 480.0 | 260.0 | 1.85× faster |
| 2D vector addition | pre-existing rows | 475.9 | 257.7 | 1.85× faster |
| linalg.norm | 1,024 elements | 1,638.1 | 882.2 | 1.86× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,600.0 | 1,400.0 | 1.86× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 26,275.0 | 14,135.0 | 1.86× faster |
| abs | 1,024 elements | 737.3 | 395.5 | 1.86× faster |
| Output reuse: degrees | 8 × 3, float64 | 430.0 | 230.0 | 1.87× faster |
| absolute | 1,024 elements | 742.1 | 396.3 | 1.87× faster |
| size | 3 elements | 252.0 | 134.5 | 1.87× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,050.0 | 560.0 | 1.88× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,650.0 | 1.88× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,200.0 | 3,300.0 | 1.88× faster |
| ndim | 1,024 elements | 209.5 | 111.0 | 1.89× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,700.0 | 900.0 | 1.89× faster |
| ndim | 3 elements | 209.0 | 110.5 | 1.89× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,768.0 | 1,458.0 | 1.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,900.0 | 1,000.0 | 1.90× faster |
| empty like | 3 elements | 333.5 | 175.5 | 1.90× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,000.0 | 2,100.0 | 1.90× faster |
| Output reuse: negative | 512 × 3, float64 | 820.0 | 430.0 | 1.91× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,700.0 | 890.0 | 1.91× faster |
| signbit | 1,024 elements | 735.0 | 384.5 | 1.91× faster |
| 3D vector component-wise multiplication | pre-existing rows | 481.9 | 250.4 | 1.92× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,290.0 | 670.0 | 1.93× faster |
| isscalar | 1,024 elements | 648.0 | 336.5 | 1.93× faster |
| Output reuse: tan | 8 × 3, float64 | 520.0 | 270.0 | 1.93× faster |
| Output reuse: remainder | 512 × 3, float64 | 23,655.0 | 12,260.0 | 1.93× faster |
| integer power | 1,024 elements, int64 | 2,199.2 | 1,135.6 | 1.94× faster |
| integer pow | 1,024 elements, int64 | 2,202.1 | 1,136.6 | 1.94× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,550.0 | 800.0 | 1.94× faster |
| empty | 1,024 elements | 239.1 | 123.3 | 1.94× faster |
| 2D vector component-wise multiplication | pre-existing rows | 479.4 | 247.2 | 1.94× faster |
| fabs | 3 elements | 417.5 | 215.0 | 1.94× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,800.0 | 1.94× faster |
| less equal | 1,024 elements | 731.3 | 375.5 | 1.95× faster |
| Array method: min | 1,024 elements | 919.7 | 471.9 | 1.95× faster |
| Array protocol: unpickle | 3 int64 elements | 3,961.2 | 2,019.2 | 1.96× faster |
| isscalar | 3 elements | 662.0 | 337.0 | 1.96× faster |
| size | 1,024 elements | 264.5 | 134.5 | 1.97× faster |
| subtract | 1,024 elements | 808.8 | 411.1 | 1.97× faster |
| not equal | 1,024 elements | 737.8 | 375.0 | 1.97× faster |
| arcsinh | 3 elements | 462.5 | 235.0 | 1.97× faster |
| Output reuse: isinf | 512 × 3, float64 | 750.0 | 380.0 | 1.97× faster |
| integer mod | 1,024 elements, int64 | 8,140.3 | 4,123.0 | 1.97× faster |
| Array method: max | 1,024 elements | 916.3 | 463.8 | 1.98× faster |
| frombuffer.writable | 1,024 elements | 244.0 | 123.0 | 1.98× faster |
| 3D vector subtraction | pre-existing rows | 484.3 | 243.6 | 1.99× faster |
| interp.periodic | 1,024 elements | 51,778.0 | 26,019.5 | 1.99× faster |
| arcsin | 3 elements | 438.0 | 220.0 | 1.99× faster |
| logical xor | 3 elements | 430.1 | 215.3 | 2.00× faster |
| integer add | 3 elements, int64 | 414.1 | 207.2 | 2.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,200.0 | 2,100.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,100.0 | 1,550.0 | 2.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 350.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 350.0 | 2.00× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,700.0 | 2,350.0 | 2.00× faster |
| Output reuse: square | 8 × 3, float64 | 420.0 | 210.0 | 2.00× faster |
| sinh | 3 elements | 432.0 | 215.5 | 2.00× faster |
| nvarray | 1,024 elements | 342.9 | 170.6 | 2.01× faster |
| 2D vector subtraction | pre-existing rows | 479.1 | 237.2 | 2.02× faster |
| Output reuse: abs | 512 × 3, float64 | 850.0 | 420.0 | 2.02× faster |
| Output reuse: rint | 512 × 3, float64 | 830.0 | 410.0 | 2.02× faster |
| Output reuse: isfinite | 512 × 3, float64 | 750.0 | 370.0 | 2.03× faster |
| arctan | 3 elements | 409.0 | 201.0 | 2.03× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,300.0 | 2,600.0 | 2.04× faster |
| Output reuse: cos | 8 × 3, float64 | 490.0 | 240.0 | 2.04× faster |
| sin out | 8 elements | 430.0 | 210.0 | 2.05× faster |
| rint | 3 elements | 421.0 | 205.5 | 2.05× faster |
| equal | 1,024 elements | 716.8 | 349.1 | 2.05× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,800.0 | 2.06× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,480.0 | 720.0 | 2.06× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,700.0 | 2.06× faster |
| remainder | 1,024 elements | 15,062.0 | 7,307.1 | 2.06× faster |
| logical or | 3 elements | 431.4 | 209.2 | 2.06× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,242.7 | 3,985.3 | 2.07× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 447.7 | 216.4 | 2.07× faster |
| expm1 | 3 elements | 439.0 | 212.0 | 2.07× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,600.0 | 2,700.0 | 2.07× faster |
| log2 | 3 elements | 433.5 | 208.5 | 2.08× faster |
| log1p | 3 elements | 402.5 | 193.5 | 2.08× faster |
| mod | 1,024 elements | 15,082.0 | 7,245.3 | 2.08× faster |
| left shift | 3 elements | 428.2 | 205.7 | 2.08× faster |
| log10 | 3 elements | 431.0 | 207.0 | 2.08× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,500.0 | 1,200.0 | 2.08× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,460.0 | 1,180.0 | 2.08× faster |
| frombuffer.writable | 3 elements | 256.5 | 123.0 | 2.09× faster |
| integer remainder | 1,024 elements, int64 | 8,599.6 | 4,120.9 | 2.09× faster |
| Output reuse: sin | 8 × 3, float64 | 480.0 | 230.0 | 2.09× faster |
| integer operator.power | 1,024 elements, int64 | 2,349.3 | 1,124.2 | 2.09× faster |
| pow | 1,024 elements | 18,001.5 | 8,606.2 | 2.09× faster |
| array | 3 elements | 407.3 | 194.6 | 2.09× faster |
| Output reuse: radians | 8 × 3, float64 | 440.0 | 210.0 | 2.10× faster |
| power | 1,024 elements | 18,906.5 | 9,021.2 | 2.10× faster |
| greater | 1,024 elements | 732.8 | 349.6 | 2.10× faster |
| multiply | 1,024 elements | 839.5 | 400.3 | 2.10× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,200.0 | 9,150.0 | 2.10× faster |
| greater equal | 1,024 elements | 735.9 | 350.7 | 2.10× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,950.0 | 1,405.0 | 2.10× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 2,000.0 | 2.10× faster |
| where(condition): 1d | 8 elements | 420.0 | 200.0 | 2.10× faster |
| Output reuse: trunc | 8 × 3, float64 | 420.0 | 200.0 | 2.10× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,238.3 | 588.7 | 2.10× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 2,000.0 | 950.0 | 2.11× faster |
| Output reuse: sum | 512 × 3, float64 | 7,210.0 | 3,420.0 | 2.11× faster |
| arctan2 | 1,024 elements | 13,849.0 | 6,562.8 | 2.11× faster |
| normalize | 1,024 elements | 3,491.1 | 1,654.2 | 2.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,700.0 | 2,700.0 | 2.11× faster |
| less | 1,024 elements | 735.0 | 347.4 | 2.12× faster |
| log | 3 elements | 415.0 | 196.0 | 2.12× faster |
| integer operator.absolute | 3 elements, int64 | 430.9 | 203.5 | 2.12× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,300.0 | 2,500.0 | 2.12× faster |
| integer multiply | 3 elements, int64 | 432.7 | 204.0 | 2.12× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,400.0 | 1,600.0 | 2.12× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,530.0 | 2,600.0 | 2.13× faster |
| square | 3 elements | 401.0 | 188.5 | 2.13× faster |
| right shift | 3 elements | 430.6 | 202.2 | 2.13× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 980.0 | 460.0 | 2.13× faster |
| deg2rad | 3 elements | 383.8 | 180.0 | 2.13× faster |
| frombuffer | 1,024 elements | 259.0 | 121.0 | 2.14× faster |
| fromiter | 3 elements | 706.5 | 330.0 | 2.14× faster |
| Arguments: fromiter count | 8 Python integers | 835.0 | 390.0 | 2.14× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,850.0 | 8,800.0 | 2.14× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,500.0 | 700.0 | 2.14× faster |
| integer floor divide | 3 elements, int64 | 448.5 | 209.3 | 2.14× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,300.0 | 3,400.0 | 2.15× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,800.0 | 2,700.0 | 2.15× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,450.0 | 3,000.0 | 2.15× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,350.0 | 9,000.0 | 2.15× faster |
| frombuffer | 3 elements | 260.5 | 121.0 | 2.15× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,530.0 | 710.0 | 2.15× faster |
| integer subtract | 3 elements, int64 | 416.4 | 193.2 | 2.16× faster |
| exp | 3 elements | 444.5 | 206.0 | 2.16× faster |
| Output reuse: square | 512 × 3, float64 | 820.0 | 380.0 | 2.16× faster |
| Arguments: transpose axes | 512 × 3, float64 | 520.0 | 240.0 | 2.17× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 5,000.0 | 2,300.0 | 2.17× faster |
| integer greater | 1,024 elements, int64 | 814.0 | 374.4 | 2.17× faster |
| radians | 3 elements | 391.6 | 180.1 | 2.17× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,700.0 | 2.18× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,700.0 | 2.18× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,100.0 | 2,800.0 | 2.18× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 610.0 | 280.0 | 2.18× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,200.0 | 3,300.0 | 2.18× faster |
| Array method: copy | 3 elements | 275.9 | 126.3 | 2.18× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 590.0 | 270.0 | 2.19× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,760.0 | 805.0 | 2.19× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,600.0 | 2.19× faster |
| integer less | 1,024 elements, int64 | 820.1 | 374.0 | 2.19× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,470.0 | 670.0 | 2.19× faster |
| where(condition): 1d | 512 elements | 2,020.0 | 920.0 | 2.20× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,500.0 | 2,500.0 | 2.20× faster |
| Output reuse: add | 512 × 3, float64 | 1,100.0 | 500.0 | 2.20× faster |
| integer maximum | 1,024 elements, int64 | 827.0 | 375.8 | 2.20× faster |
| arctan2 | 3 elements | 466.4 | 211.7 | 2.20× faster |
| Output reuse: logical not | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,300.0 | 3,300.0 | 2.21× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,550.0 | 700.0 | 2.21× faster |
| Arguments: transpose axes | 8 × 3, float64 | 500.0 | 225.0 | 2.22× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,900.0 | 8,500.0 | 2.22× faster |
| isinf | 1,024 elements | 763.0 | 343.0 | 2.22× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,800.0 | 2,600.0 | 2.23× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,700.0 | 3,000.0 | 2.23× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,500.0 | 3,350.0 | 2.24× faster |
| Array protocol: pickle | 3 int64 elements | 6,279.1 | 2,802.1 | 2.24× faster |
| Output reuse: amin | 512 × 3, float64 | 16,000.0 | 7,140.0 | 2.24× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,660.0 | 740.0 | 2.24× faster |
| rint | 1,024 elements | 806.0 | 359.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| degrees | 3 elements | 386.1 | 171.5 | 2.25× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,950.0 | 9,300.0 | 2.25× faster |
| rad2deg | 3 elements | 388.1 | 172.1 | 2.26× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,400.0 | 8,600.0 | 2.26× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,400.0 | 4,600.0 | 2.26× faster |
| integer remainder | 3 elements, int64 | 449.4 | 198.7 | 2.26× faster |
| Output reuse: sign | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| Array method: astype | 1,024 elements | 1,113.0 | 491.6 | 2.26× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,800.0 | 3,000.0 | 2.27× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,500.0 | 2.27× faster |
| integer less equal | 1,024 elements, int64 | 824.3 | 363.3 | 2.27× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,940.0 | 1,295.0 | 2.27× faster |
| Output reuse: amax | 512 × 3, float64 | 16,100.0 | 7,090.0 | 2.27× faster |
| matmul | 1,024 elements | 1,097.1 | 482.8 | 2.27× faster |
| Array method: flatten | 3 elements | 278.4 | 122.5 | 2.27× faster |
| Arguments: astype dtype | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| 3D vector component-wise division | pre-existing rows | 469.9 | 206.2 | 2.28× faster |
| bitwise xor | 3 elements | 427.6 | 187.6 | 2.28× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,600.0 | 700.0 | 2.29× faster |
| Arguments: stack dtype | 512 × 3, float64 | 5,280.0 | 2,310.0 | 2.29× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,100.0 | 480.0 | 2.29× faster |
| integer power | 3 elements, int64 | 425.4 | 185.6 | 2.29× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,300.0 | 2,300.0 | 2.30× faster |
| sqrt out | 8 elements | 415.0 | 180.0 | 2.31× faster |
| ceil | 3 elements | 401.2 | 174.0 | 2.31× faster |
| floor | 3 elements | 399.7 | 173.3 | 2.31× faster |
| integer mod | 3 elements, int64 | 446.4 | 193.5 | 2.31× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,400.0 | 1,900.0 | 2.32× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,400.0 | 1,900.0 | 2.32× faster |
| integer pow | 3 elements, int64 | 428.2 | 184.9 | 2.32× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,200.0 | 4,400.0 | 2.32× faster |
| cumprod | 1,024 elements | 5,051.0 | 2,178.2 | 2.32× faster |
| bitwise and | 3 elements | 433.7 | 187.0 | 2.32× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,200.0 | 8,700.0 | 2.32× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,450.0 | 4,500.0 | 2.32× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 20,900.0 | 9,000.0 | 2.32× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 27,250.0 | 11,700.0 | 2.33× faster |
| integer less equal | 3 elements, int64 | 429.4 | 184.3 | 2.33× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 27,500.0 | 11,800.0 | 2.33× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 300.0 | 2.33× faster |
| Output reuse: abs | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,120.0 | 480.0 | 2.33× faster |
| argmax | 1,024 elements | 1,309.5 | 560.5 | 2.34× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 27,600.0 | 11,800.0 | 2.34× faster |
| hypot | 3 elements | 430.3 | 183.9 | 2.34× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 10,300.0 | 4,400.0 | 2.34× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 27,500.0 | 11,700.0 | 2.35× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 850.0 | 2.35× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,700.0 | 2.35× faster |
| 2D vector component-wise division | pre-existing rows | 471.3 | 200.3 | 2.35× faster |
| dot | 1,024 elements | 874.3 | 371.4 | 2.35× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,650.0 | 700.0 | 2.36× faster |
| floor divide | 1,024 elements | 15,111.0 | 6,401.3 | 2.36× faster |
| integer greater equal | 1,024 elements, int64 | 848.9 | 359.1 | 2.36× faster |
| nanmin | 1,024 elements, finite/NaN | 3,396.5 | 1,436.5 | 2.36× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,550.0 | 1,500.0 | 2.37× faster |
| integer greater equal | 3 elements, int64 | 435.7 | 184.0 | 2.37× faster |
| not equal | 3 elements | 439.8 | 185.3 | 2.37× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,900.0 | 800.0 | 2.38× faster |
| where(condition): 2d | 8 × 2 | 760.0 | 320.0 | 2.38× faster |
| Output reuse: isnan | 512 × 3, float64 | 690.0 | 290.0 | 2.38× faster |
| integer equal | 3 elements, int64 | 434.9 | 182.7 | 2.38× faster |
| Array method: astype | 3 elements | 371.8 | 156.1 | 2.38× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 26,700.0 | 11,200.0 | 2.38× faster |
| operator.left shift | 3 elements | 465.2 | 194.8 | 2.39× faster |
| equal | 3 elements | 440.9 | 184.6 | 2.39× faster |
| logical and | 3 elements | 431.6 | 180.5 | 2.39× faster |
| integer greater | 3 elements, int64 | 432.1 | 180.7 | 2.39× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,600.0 | 1,500.0 | 2.40× faster |
| nanmax | 1,024 elements, finite/NaN | 3,432.0 | 1,430.0 | 2.40× faster |
| column stack | 1,024 elements | 3,558.5 | 1,482.0 | 2.40× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,900.0 | 11,200.0 | 2.40× faster |
| less equal | 3 elements | 438.9 | 182.5 | 2.40× faster |
| integer not equal | 3 elements, int64 | 437.8 | 181.8 | 2.41× faster |
| bitwise or | 3 elements | 443.6 | 184.1 | 2.41× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,750.0 | 11,100.0 | 2.41× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 26,750.0 | 11,100.0 | 2.41× faster |
| where(condition): 2d | 512 × 2 | 6,690.0 | 2,775.0 | 2.41× faster |
| Output reuse: rint | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| integer divmod | 3 elements, int64 | 1,078.4 | 446.9 | 2.41× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,350.0 | 1,800.0 | 2.42× faster |
| integer negative | 1,024 elements, int64 | 705.2 | 291.7 | 2.42× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,090.0 | 450.0 | 2.42× faster |
| integer less | 3 elements, int64 | 435.1 | 179.6 | 2.42× faster |
| integer operator.add | 3 elements, int64 | 468.6 | 193.3 | 2.42× faster |
| around.decimals | 3 elements | 2,604.5 | 1,074.0 | 2.43× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| greater equal | 3 elements | 439.0 | 180.6 | 2.43× faster |
| isnan | 3 elements | 444.0 | 182.5 | 2.43× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| operator.divmod | 3 elements | 1,128.6 | 462.6 | 2.44× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,370.0 | 1,380.0 | 2.44× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,490.0 | 610.0 | 2.44× faster |
| less | 3 elements | 440.4 | 180.2 | 2.44× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,800.0 | 2.44× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,800.0 | 2.44× faster |
| greater | 3 elements | 440.2 | 179.4 | 2.45× faster |
| copysign | 3 elements | 448.0 | 182.5 | 2.45× faster |
| interp.unordered | 1,024 elements | 37,892.5 | 15,419.5 | 2.46× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 650.0 | 2.46× faster |
| signbit | 3 elements | 428.5 | 174.0 | 2.46× faster |
| logical or | 1,024 elements | 1,575.4 | 639.2 | 2.46× faster |
| isinf | 3 elements | 437.5 | 177.5 | 2.46× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 530.0 | 215.0 | 2.47× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,800.0 | 730.0 | 2.47× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,950.0 | 1,600.0 | 2.47× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 12,100.0 | 4,900.0 | 2.47× faster |
| Arguments: tobytes order | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| Output reuse: positive | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| Output reuse: sqrt | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| Output reuse: floor | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| Output reuse: ceil | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| Output reuse: invert | 8 × 3, int64 | 420.0 | 170.0 | 2.47× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 520.0 | 210.0 | 2.48× faster |
| reshape | 1,024 elements | 734.5 | 296.5 | 2.48× faster |
| integer equal | 1,024 elements, int64 | 770.2 | 310.6 | 2.48× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 620.0 | 250.0 | 2.48× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,700.0 | 3,100.0 | 2.48× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,500.0 | 1,000.0 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,000.0 | 2,000.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,750.0 | 700.0 | 2.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,750.0 | 700.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| in-place power | 3 elements | 500.0 | 200.0 | 2.50× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,810.0 | 720.0 | 2.51× faster |
| isfinite | 3 elements | 438.0 | 174.0 | 2.52× faster |
| Output reuse: negative | 8 × 3, float64 | 430.0 | 170.0 | 2.53× faster |
| Output reuse: isnan | 8 × 3, float64 | 430.0 | 170.0 | 2.53× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,800.0 | 1,500.0 | 2.53× faster |
| arccos | 3 elements | 406.4 | 160.2 | 2.54× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,300.0 | 2.54× faster |
| squeeze | 1 × 16 × 64 | 371.0 | 146.0 | 2.54× faster |
| operator.matmul | 1,024 elements | 1,073.5 | 422.0 | 2.54× faster |
| round.decimals | 3 elements | 2,581.0 | 1,014.5 | 2.54× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 11,500.0 | 4,500.0 | 2.56× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,800.0 | 2.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,300.0 | 900.0 | 2.56× faster |
| Output reuse: ptp | 512 × 3, float64 | 31,895.0 | 12,470.0 | 2.56× faster |
| operator.floordiv | 3 elements | 480.8 | 187.8 | 2.56× faster |
| integer not equal | 1,024 elements, int64 | 801.2 | 312.9 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,100.0 | 1,600.0 | 2.56× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 4,100.0 | 1,600.0 | 2.56× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,600.0 | 2.56× faster |
| sin | 3 elements | 393.8 | 153.3 | 2.57× faster |
| maximum | 3 elements | 443.7 | 172.7 | 2.57× faster |
| integer operator.less | 1,024 elements, int64 | 879.6 | 342.3 | 2.57× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,400.0 | 2,100.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,400.0 | 2,100.0 | 2.57× faster |
| tan | 3 elements | 401.3 | 155.9 | 2.57× faster |
| minimum | 3 elements | 442.7 | 171.9 | 2.58× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,340.0 | 520.0 | 2.58× faster |
| logical not | 1,024 elements | 1,240.1 | 481.0 | 2.58× faster |
| concatenate | 3 elements | 767.5 | 297.5 | 2.58× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,700.0 | 2.59× faster |
| bitwise invert | 3 elements | 390.7 | 150.7 | 2.59× faster |
| operator.right shift | 3 elements | 484.9 | 186.7 | 2.60× faster |
| integer operator.greater equal | 1,024 elements, int64 | 926.7 | 356.8 | 2.60× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,600.0 | 1,385.0 | 2.60× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,300.0 | 500.0 | 2.60× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,300.0 | 500.0 | 2.60× faster |
| Output reuse: sign | 512 × 3, float64 | 1,535.0 | 590.0 | 2.60× faster |
| result type | 1,024 elements | 221.0 | 84.8 | 2.61× faster |
| invert | 3 elements | 389.9 | 149.5 | 2.61× faster |
| fmax | 3 elements | 480.0 | 184.0 | 2.61× faster |
| count nonzero | 3 elements | 309.5 | 118.5 | 2.61× faster |
| result type | 3 elements | 221.1 | 84.4 | 2.62× faster |
| Output reuse: equal | 512 × 3, float64 | 970.0 | 370.0 | 2.62× faster |
| bitwise not | 3 elements | 391.7 | 149.3 | 2.62× faster |
| fmin | 3 elements | 477.5 | 182.0 | 2.62× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,600.0 | 2.62× faster |
| Output reuse: signbit | 8 × 3, float64 | 420.0 | 160.0 | 2.62× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,050.0 | 400.0 | 2.62× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,750.0 | 2.63× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,000.0 | 1,900.0 | 2.63× faster |
| nonzero | 3 elements | 601.5 | 228.5 | 2.63× faster |
| integer operator.subtract | 3 elements, int64 | 479.2 | 181.8 | 2.64× faster |
| Array method: flatten | 1,024 elements | 522.0 | 198.0 | 2.64× faster |
| cos | 3 elements | 393.3 | 149.1 | 2.64× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,750.0 | 1,800.0 | 2.64× faster |
| integer minimum | 3 elements, int64 | 430.8 | 163.1 | 2.64× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,850.0 | 700.0 | 2.64× faster |
| transpose | 16 × 64 | 435.0 | 164.5 | 2.64× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,500.0 | 1,700.0 | 2.65× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,700.0 | 2.65× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,700.0 | 2.65× faster |
| Output reuse: fabs | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| logical xor | 1,024 elements | 2,155.3 | 814.1 | 2.65× faster |
| Output reuse: not equal | 512 × 3, float64 | 980.0 | 370.0 | 2.65× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,900.0 | 2,600.0 | 2.65× faster |
| integer maximum | 3 elements, int64 | 432.3 | 162.8 | 2.66× faster |
| sign | 3 elements | 400.2 | 150.7 | 2.66× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,400.0 | 7,300.0 | 2.66× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 21,550.0 | 8,100.0 | 2.66× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,800.0 | 1,800.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,400.0 | 900.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| in-place floor divide | 3 elements | 1,200.0 | 450.0 | 2.67× faster |
| atleast 1d | 1,024 elements | 301.0 | 112.5 | 2.68× faster |
| integer operator.greater | 1,024 elements, int64 | 918.6 | 343.2 | 2.68× faster |
| Array method: copy | 1,024 elements | 527.1 | 196.7 | 2.68× faster |
| atleast 1d | 3 elements | 301.5 | 112.5 | 2.68× faster |
| Output reuse: isinf | 8 × 3, float64 | 430.0 | 160.0 | 2.69× faster |
| Output reuse: isfinite | 8 × 3, float64 | 430.0 | 160.0 | 2.69× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 444.5 | 165.0 | 2.69× faster |
| integer negative | 3 elements, int64 | 395.6 | 146.8 | 2.69× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,350.0 | 500.0 | 2.70× faster |
| isnan | 1,024 elements | 735.0 | 272.0 | 2.70× faster |
| integer operator.multiply | 3 elements, int64 | 481.3 | 178.1 | 2.70× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 20,000.0 | 7,400.0 | 2.70× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 27,300.0 | 10,100.0 | 2.70× faster |
| shape | 1,024 elements | 238.0 | 88.0 | 2.70× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,700.0 | 2.71× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,700.0 | 2.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 700.0 | 2.71× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 21,450.0 | 7,900.0 | 2.72× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,390.0 | 880.0 | 2.72× faster |
| shape | 3 elements | 239.0 | 88.0 | 2.72× faster |
| inner | 1,024 elements | 1,194.5 | 439.5 | 2.72× faster |
| Output reuse: concatenate | 8 × 3, float64 | 1,060.0 | 390.0 | 2.72× faster |
| integer operator.less equal | 1,024 elements, int64 | 947.1 | 348.4 | 2.72× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 27,750.0 | 10,200.0 | 2.72× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 1,900.0 | 2.74× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,150.0 | 420.0 | 2.74× faster |
| Arguments: searchsorted right | 512 elements | 1,180.0 | 430.0 | 2.74× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,600.0 | 2.75× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,600.0 | 2.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,500.0 | 2,000.0 | 2.75× faster |
| reshape | 3 elements | 765.0 | 278.0 | 2.75× faster |
| integer operator.negative | 1,024 elements, int64 | 750.3 | 272.3 | 2.76× faster |
| copy | 3 elements | 578.0 | 209.5 | 2.76× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,700.0 | 2.76× faster |
| integer operator.remainder | 3 elements, int64 | 492.2 | 178.0 | 2.77× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 28,300.0 | 10,200.0 | 2.77× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,450.0 | 1,600.0 | 2.78× faster |
| squared length | 1,024 elements | 988.8 | 355.5 | 2.78× faster |
| integer subtract | 1,024 elements, int64 | 1,086.0 | 389.7 | 2.79× faster |
| integer positive | 3 elements, int64 | 390.9 | 140.2 | 2.79× faster |
| positive | 3 elements | 393.8 | 141.1 | 2.79× faster |
| integer absolute | 3 elements, int64 | 393.4 | 140.8 | 2.79× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,700.0 | 7,400.0 | 2.80× faster |
| integer abs | 3 elements, int64 | 393.6 | 140.7 | 2.80× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 2,000.0 | 2.80× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,100.0 | 9,300.0 | 2.81× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,250.0 | 6,500.0 | 2.81× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,600.0 | 2.81× faster |
| integer operator.bitwise and | 3 elements, int64 | 481.5 | 171.2 | 2.81× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,850.0 | 7,400.0 | 2.82× faster |
| Arguments: interp period | 512 elements | 21,845.0 | 7,745.0 | 2.82× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 1,700.0 | 2.82× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,650.0 | 2,000.0 | 2.83× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,700.0 | 600.0 | 2.83× faster |
| integer operator.power | 3 elements, int64 | 482.9 | 170.0 | 2.84× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,400.0 | 1,900.0 | 2.84× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,400.0 | 1,900.0 | 2.84× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,700.0 | 2,000.0 | 2.85× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,650.0 | 9,350.0 | 2.85× faster |
| integer operator.bitwise or | 3 elements, int64 | 491.1 | 172.2 | 2.85× faster |
| true divide | 3 elements | 417.6 | 146.4 | 2.85× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,850.0 | 1,700.0 | 2.85× faster |
| operator.xor | 3 elements | 466.3 | 163.4 | 2.85× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 700.0 | 2.86× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 27,500.0 | 9,600.0 | 2.86× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,450.0 | 1,900.0 | 2.87× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 27,900.0 | 9,700.0 | 2.88× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 27,050.0 | 9,400.0 | 2.88× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 980.0 | 340.0 | 2.88× faster |
| square | 1,024 elements | 757.5 | 262.5 | 2.89× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,200.0 | 1,800.0 | 2.89× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,200.0 | 1,800.0 | 2.89× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,800.0 | 2.89× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,800.0 | 2.89× faster |
| in-place power | 1,024 elements | 1,300.0 | 450.0 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,500.0 | 1,900.0 | 2.89× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,500.0 | 1,900.0 | 2.89× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 12,450.0 | 4,300.0 | 2.90× faster |
| integer operator.less equal | 3 elements, int64 | 482.3 | 166.3 | 2.90× faster |
| unravel index | 3 elements | 985.0 | 339.0 | 2.91× faster |
| divide | 3 elements | 421.9 | 145.2 | 2.91× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 550.0 | 2.91× faster |
| add | 1,024 elements | 806.1 | 276.7 | 2.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,750.0 | 600.0 | 2.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,300.0 | 2,500.0 | 2.92× faster |
| integer operator.less | 3 elements, int64 | 480.6 | 164.2 | 2.93× faster |
| diagonal | 1 × 3 | 743.5 | 253.5 | 2.93× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,500.0 | 2.93× faster |
| empty like | 1,024 elements | 494.0 | 168.0 | 2.94× faster |
| abs | 3 elements | 404.7 | 137.6 | 2.94× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,700.0 | 2.94× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,765.0 | 940.0 | 2.94× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,300.0 | 1,800.0 | 2.94× faster |
| random.rand | 1,024 elements | 7,206.5 | 2,442.5 | 2.95× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,390.0 | 810.0 | 2.95× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,930.0 | 1,670.0 | 2.95× faster |
| 2D vector absolute value | pre-existing rows | 404.2 | 136.8 | 2.95× faster |
| integer operator.greater equal | 3 elements, int64 | 492.2 | 166.5 | 2.96× faster |
| Arguments: bincount weights | 8 elements | 680.0 | 230.0 | 2.96× faster |
| integer operator.not equal | 1,024 elements, int64 | 874.5 | 295.7 | 2.96× faster |
| 3D vector absolute value | pre-existing rows | 405.8 | 137.2 | 2.96× faster |
| where | 1,024 elements | 2,157.0 | 727.9 | 2.96× faster |
| diagonal | 32 × 32 | 752.0 | 253.0 | 2.97× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,130.0 | 380.0 | 2.97× faster |
| absolute | 3 elements | 408.9 | 137.5 | 2.97× faster |
| atleast 2d | 1,024 elements | 607.0 | 204.0 | 2.98× faster |
| integer operator.not equal | 3 elements, int64 | 489.8 | 164.6 | 2.98× faster |
| sqrt | 3 elements | 387.3 | 130.0 | 2.98× faster |
| squared distance | 1,024 elements | 2,070.7 | 691.7 | 2.99× faster |
| integer operator.equal | 3 elements, int64 | 489.3 | 163.2 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,200.0 | 400.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,200.0 | 400.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,200.0 | 400.0 | 3.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,400.0 | 1,800.0 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,500.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,400.0 | 1,800.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,700.0 | 1,900.0 | 3.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 200.0 | 3.00× faster |
| atleast 2d | 3 elements | 606.0 | 202.0 | 3.00× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,585.0 | 860.0 | 3.01× faster |
| Array protocol: contains | 1,024 int64 elements | 2,422.7 | 806.0 | 3.01× faster |
| integer operator.equal | 1,024 elements, int64 | 878.6 | 292.1 | 3.01× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,300.0 | 6,400.0 | 3.02× faster |
| concatenate | 1,024 elements | 1,444.0 | 478.0 | 3.02× faster |
| argmin | 1,024 elements | 1,314.0 | 434.0 | 3.03× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,450.0 | 1,800.0 | 3.03× faster |
| negative | 3 elements | 410.1 | 134.9 | 3.04× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,010.0 | 330.0 | 3.06× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 1,600.0 | 3.06× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 1,600.0 | 3.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,450.0 | 800.0 | 3.06× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 735.0 | 240.0 | 3.06× faster |
| integer operator.greater | 3 elements, int64 | 508.8 | 166.1 | 3.06× faster |
| Array method: prod | 3 elements | 667.0 | 217.5 | 3.07× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,300.0 | 1,400.0 | 3.07× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,300.0 | 1,400.0 | 3.07× faster |
| linspace: dtype=float64 | 512 samples | 7,100.0 | 2,310.0 | 3.07× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,850.0 | 600.0 | 3.08× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 740.0 | 240.0 | 3.08× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,250.0 | 1,700.0 | 3.09× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 550.0 | 3.09× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 550.0 | 3.09× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 550.0 | 3.09× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,950.0 | 1,600.0 | 3.09× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,550.0 | 500.0 | 3.10× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,550.0 | 500.0 | 3.10× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,200.0 | 2,000.0 | 3.10× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,550.0 | 500.0 | 3.10× faster |
| bincount | 3 elements | 509.0 | 164.0 | 3.10× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,438.7 | 462.9 | 3.11× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,300.0 | 1,700.0 | 3.12× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,700.0 | 3.12× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,300.0 | 1,700.0 | 3.12× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,700.0 | 1,500.0 | 3.13× faster |
| frombuffer.offset | 1,024 elements | 549.0 | 175.0 | 3.14× faster |
| bool | scalar 3 | 279.5 | 89.0 | 3.14× faster |
| Array method: prod | 1,024 elements | 1,754.0 | 557.5 | 3.15× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,110.0 | 670.0 | 3.15× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,100.0 | 1,300.0 | 3.15× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 1,900.0 | 3.16× faster |
| logical not | 3 elements | 405.2 | 128.3 | 3.16× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,700.0 | 1,800.0 | 3.17× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,700.0 | 1,800.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,800.0 | 1,200.0 | 3.17× faster |
| frombuffer.offset | 3 elements | 540.0 | 170.5 | 3.17× faster |
| integer operator.negative | 3 elements, int64 | 427.0 | 134.6 | 3.17× faster |
| Output reuse: fmax | 8 × 3, float64 | 730.0 | 230.0 | 3.17× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 1,700.0 | 3.18× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,700.0 | 3.18× faster |
| transpose | 1 × 3 | 539.0 | 169.5 | 3.18× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,550.0 | 1,430.0 | 3.18× faster |
| Output reuse: add | 8 × 3, float64 | 700.0 | 220.0 | 3.18× faster |
| Output reuse: divide | 8 × 3, float64 | 700.0 | 220.0 | 3.18× faster |
| around.decimals | 1,024 elements | 3,936.5 | 1,237.0 | 3.18× faster |
| integer operator.invert | 3 elements, int64 | 414.7 | 130.1 | 3.19× faster |
| fmin.different | 3 elements | 456.0 | 143.0 | 3.19× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,600.0 | 500.0 | 3.20× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,800.0 | 1,500.0 | 3.20× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,800.0 | 1,500.0 | 3.20× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| bool | scalar 1,024 | 285.0 | 89.0 | 3.20× faster |
| flip | 3 elements | 497.5 | 155.0 | 3.21× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,180.0 | 990.0 | 3.21× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,695.0 | 1,150.0 | 3.21× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,845.0 | 2,130.0 | 3.21× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,000.0 | 2,800.0 | 3.21× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,400.0 | 3.21× faster |
| flip | 1,024 elements | 498.5 | 155.0 | 3.22× faster |
| Output reuse: fmin | 8 × 3, float64 | 740.0 | 230.0 | 3.22× faster |
| operator.divmod | 1,024 elements | 9,139.9 | 2,837.6 | 3.22× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,800.0 | 1,800.0 | 3.22× faster |
| linspace: dtype=bool | 512 samples | 8,100.0 | 2,505.0 | 3.23× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,500.0 | 1,700.0 | 3.24× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 1,700.0 | 3.24× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,600.0 | 4,800.0 | 3.25× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 1,600.0 | 3.25× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,300.0 | 400.0 | 3.25× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,900.0 | 1,200.0 | 3.25× faster |
| integer divmod | 1,024 elements, int64 | 9,358.6 | 2,877.1 | 3.25× faster |
| bitwise or | 1,024 elements | 1,124.6 | 345.3 | 3.26× faster |
| variable-count repeat | 512 elements, int64, reversed | 18,250.0 | 5,600.0 | 3.26× faster |
| divmod | 1,024 elements | 14,475.0 | 4,437.6 | 3.26× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,200.0 | 1,900.0 | 3.26× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 550.0 | 3.27× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,550.0 | 2,000.0 | 3.27× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,540.0 | 470.0 | 3.28× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,510.0 | 460.0 | 3.28× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,300.0 | 700.0 | 3.29× faster |
| bitwise xor | 1,024 elements | 1,128.0 | 343.2 | 3.29× faster |
| round.decimals | 1,024 elements | 3,993.0 | 1,212.5 | 3.29× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,055.0 | 320.0 | 3.30× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,600.0 | 2,000.0 | 3.30× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,650.0 | 500.0 | 3.30× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,650.0 | 500.0 | 3.30× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,650.0 | 500.0 | 3.30× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,650.0 | 500.0 | 3.30× faster |
| Output reuse: positive | 512 × 3, float64 | 990.0 | 300.0 | 3.30× faster |
| sort | 3 elements, non-monotonic | 1,016.5 | 308.0 | 3.30× faster |
| Output reuse: subtract | 8 × 3, float64 | 710.0 | 215.0 | 3.30× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,600.0 | 2,300.0 | 3.30× faster |
| indices | 32 × 32 | 4,372.0 | 1,322.5 | 3.31× faster |
| Output reuse: multiply | 8 × 3, float64 | 695.0 | 210.0 | 3.31× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 1,600.0 | 3.31× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 1,600.0 | 3.31× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,300.0 | 1,900.0 | 3.32× faster |
| moveaxis | 16 × 64 | 2,496.0 | 752.5 | 3.32× faster |
| Array method: all | 1,024 elements | 2,518.2 | 758.4 | 3.32× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,870.0 | 2,970.0 | 3.32× faster |
| linspace: dtype=int64 | 512 samples | 8,710.0 | 2,620.0 | 3.32× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 300.0 | 3.33× faster |
| array equal | 3 elements | 1,503.5 | 451.0 | 3.33× faster |
| Output reuse: mean | 512 × 3, float64 | 10,845.0 | 3,245.0 | 3.34× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,540.0 | 760.0 | 3.34× faster |
| Arguments: index range | 512 × 3, float64 | 30,230.0 | 9,045.0 | 3.34× faster |
| linspace: retstep=True | 512 samples | 6,525.0 | 1,945.0 | 3.35× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,580.0 | 470.0 | 3.36× faster |
| integer operator.positive | 3 elements, int64 | 422.4 | 125.6 | 3.36× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,700.0 | 1,100.0 | 3.36× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,735.0 | 1,110.0 | 3.36× faster |
| variable-count repeat | 512 elements, int64, contiguous | 17,500.0 | 5,200.0 | 3.37× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,400.0 | 1,900.0 | 3.37× faster |
| Array method: min | 3 elements | 675.3 | 200.4 | 3.37× faster |
| Arguments: fromiter count | 512 Python integers | 9,250.0 | 2,745.0 | 3.37× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,400.0 | 1,600.0 | 3.38× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,400.0 | 1,600.0 | 3.38× faster |
| integer add | 1,024 elements, int64 | 1,034.7 | 306.3 | 3.38× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,250.0 | 370.0 | 3.38× faster |
| moveaxis | 1 × 3 | 2,426.5 | 718.0 | 3.38× faster |
| Output reuse: maximum | 8 × 3, float64 | 710.0 | 210.0 | 3.38× faster |
| 2D vector unary plus | pre-existing rows | 426.7 | 126.0 | 3.39× faster |
| column stack | 3 elements | 2,306.5 | 681.0 | 3.39× faster |
| variable-count repeat | 512 elements, float64, reversed | 18,300.0 | 5,400.0 | 3.39× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,267.2 | 373.7 | 3.39× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 3D vector unary plus | pre-existing rows | 427.2 | 125.6 | 3.40× faster |
| unique: return counts | 512 elements | 14,635.0 | 4,300.0 | 3.40× faster |
| count nonzero | 1,024 elements | 1,051.0 | 308.5 | 3.41× faster |
| bitwise and | 1,024 elements | 1,174.8 | 344.6 | 3.41× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 5,800.0 | 1,700.0 | 3.41× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,800.0 | 1,700.0 | 3.41× faster |
| Output reuse: clip | 8 × 3, float64 | 2,150.0 | 630.0 | 3.41× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,540.0 | 450.0 | 3.42× faster |
| copy | 1,024 elements | 933.0 | 272.5 | 3.42× faster |
| eye | 32 × 32 | 1,686.5 | 492.5 | 3.42× faster |
| vecdot | 1,024 elements | 994.0 | 290.0 | 3.43× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,500.0 | 1,600.0 | 3.44× faster |
| Output reuse: copysign | 8 × 3, float64 | 725.0 | 210.0 | 3.45× faster |
| arange | 3 elements | 493.9 | 142.6 | 3.46× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 1,500.0 | 3.47× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,160.0 | 1,200.0 | 3.47× faster |
| random.uniform | 1,024 elements | 9,342.5 | 2,694.5 | 3.47× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,840.0 | 530.0 | 3.47× faster |
| array equiv | 3 elements | 1,880.0 | 541.5 | 3.47× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,600.0 | 1,900.0 | 3.47× faster |
| Array method: max | 3 elements | 692.4 | 198.8 | 3.48× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,090.0 | 600.0 | 3.48× faster |
| fromiter | 1,024 elements | 18,075.5 | 5,188.5 | 3.48× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,900.0 | 1,400.0 | 3.50× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,900.0 | 1,400.0 | 3.50× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,600.0 | 1,600.0 | 3.50× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,450.0 | 700.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,800.0 | 800.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,600.0 | 1,600.0 | 3.50× faster |
| in-place right shift | 1,024 elements | 2,100.0 | 600.0 | 3.50× faster |
| integer floor divide | 1,024 elements, int64 | 8,186.7 | 2,335.1 | 3.51× faster |
| fliplr | 3 elements | 436.5 | 124.5 | 3.51× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,760.0 | 500.0 | 3.52× faster |
| 2D vector addition | indexed row, tuple as right operand | 1,015.6 | 288.5 | 3.52× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,730.0 | 775.0 | 3.52× faster |
| Output reuse: minimum | 8 × 3, float64 | 740.0 | 210.0 | 3.52× faster |
| linspace: endpoint=False | 512 samples | 5,505.0 | 1,560.0 | 3.53× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,950.0 | 1,400.0 | 3.54× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| Array method: sum | 1,024 elements | 970.4 | 273.7 | 3.55× faster |
| integer multiply | 1,024 elements, int64 | 1,177.0 | 331.9 | 3.55× faster |
| operator.floordiv | 1,024 elements | 7,999.2 | 2,254.4 | 3.55× faster |
| fliplr | 1,024 elements | 436.5 | 123.0 | 3.55× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,100.0 | 2,000.0 | 3.55× faster |
| divmod | 3 elements | 1,154.7 | 324.6 | 3.56× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,530.0 | 430.0 | 3.56× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,100.0 | 1,150.0 | 3.57× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 383.5 | 107.5 | 3.57× faster |
| isclose | 1,024 elements | 20,342.0 | 5,698.5 | 3.57× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 1,030.6 | 288.4 | 3.57× faster |
| vstack | 1,024 elements | 3,436.0 | 958.5 | 3.58× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,950.0 | 1,100.0 | 3.59× faster |
| random.rand | 3 elements | 690.0 | 192.0 | 3.59× faster |
| Arguments: index range | 8 × 3, float64 | 2,480.0 | 690.0 | 3.59× faster |
| array equiv | 1,024 elements | 2,595.5 | 722.0 | 3.59× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,400.0 | 1,500.0 | 3.60× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,400.0 | 1,500.0 | 3.60× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,370.0 | 380.0 | 3.61× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,500.0 | 1,800.0 | 3.61× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 1,021.1 | 282.1 | 3.62× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,104.3 | 304.8 | 3.62× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,061.0 | 292.8 | 3.62× faster |
| cumsum | 1,024 elements | 4,279.0 | 1,178.0 | 3.63× faster |
| sign | 1,024 elements | 1,571.0 | 432.1 | 3.64× faster |
| variable-count repeat | 8 elements, float64, reversed | 2,000.0 | 550.0 | 3.64× faster |
| diag | 32 elements | 1,707.5 | 469.5 | 3.64× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,530.0 | 970.0 | 3.64× faster |
| Output reuse: not equal | 8 × 3, float64 | 730.0 | 200.0 | 3.65× faster |
| 3D vector negation | pre-existing rows | 440.6 | 120.6 | 3.65× faster |
| vstack | 3 elements | 2,473.0 | 676.5 | 3.66× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,400.0 | 1,750.0 | 3.66× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,270.0 | 620.0 | 3.66× faster |
| trace | 32 × 32 | 1,236.5 | 337.5 | 3.66× faster |
| 2D vector negation | pre-existing rows | 439.5 | 119.9 | 3.67× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,500.0 | 1,500.0 | 3.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 600.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,100.0 | 300.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,100.0 | 300.0 | 3.67× faster |
| array equal | 1,024 elements | 2,288.5 | 623.5 | 3.67× faster |
| ix  | 1,024 elements | 2,217.9 | 602.2 | 3.68× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,059.9 | 287.2 | 3.69× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,069.4 | 289.7 | 3.69× faster |
| Array protocol: reversed | 1,024 int64 elements | 33,651.0 | 9,103.2 | 3.70× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,050.0 | 3,800.0 | 3.70× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 3,260.0 | 880.0 | 3.70× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,450.0 | 3,900.0 | 3.71× faster |
| operator.xor | 1,024 elements | 1,183.0 | 319.1 | 3.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,600.0 | 700.0 | 3.71× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,300.0 | 350.0 | 3.71× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,500.0 | 1,750.0 | 3.71× faster |
| 2D vector addition | indexed row, tuple as left operand | 1,023.7 | 275.5 | 3.72× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,500.0 | 3,900.0 | 3.72× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 13,200.0 | 3,550.0 | 3.72× faster |
| Output reuse: invert | 512 × 3, int64 | 1,340.0 | 360.0 | 3.72× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,350.0 | 3,850.0 | 3.73× faster |
| invert | 1,024 elements | 1,067.6 | 286.3 | 3.73× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 1,025.9 | 275.0 | 3.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,600.0 | 1,500.0 | 3.73× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 1,027.5 | 275.2 | 3.73× faster |
| ptp | 1,024 elements | 3,033.0 | 812.0 | 3.74× faster |
| Output reuse: less equal | 8 × 3, float64 | 710.0 | 190.0 | 3.74× faster |
| Output reuse: greater equal | 8 × 3, float64 | 710.0 | 190.0 | 3.74× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,058.1 | 282.9 | 3.74× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,750.0 | 1,800.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| Output reuse: less | 8 × 3, float64 | 750.0 | 200.0 | 3.75× faster |
| flatnonzero | 3 elements | 1,170.5 | 312.0 | 3.75× faster |
| diag | 3 elements | 1,360.0 | 362.5 | 3.75× faster |
| outer | 1,024 elements | 16,997.0 | 4,511.5 | 3.77× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,900.0 | 1,300.0 | 3.77× faster |
| bitwise not | 1,024 elements | 1,067.9 | 283.2 | 3.77× faster |
| Array protocol: iter | 1,024 int64 elements | 33,600.0 | 8,897.8 | 3.78× faster |
| Output reuse: isposinf | 512 × 3, float64 | 3,140.0 | 830.0 | 3.78× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,300.0 | 1,400.0 | 3.79× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 1,400.0 | 3.79× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 1,400.0 | 3.79× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,250.0 | 330.0 | 3.79× faster |
| amin | 1,024 elements | 1,628.8 | 429.6 | 3.79× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,063.1 | 280.1 | 3.80× faster |
| bitwise invert | 1,024 elements | 1,074.2 | 283.0 | 3.80× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,645.0 | 960.0 | 3.80× faster |
| ix  | 3 elements | 2,221.5 | 584.8 | 3.80× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,900.0 | 500.0 | 3.80× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,800.0 | 1,000.0 | 3.80× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,870.0 | 490.0 | 3.82× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,980.0 | 780.0 | 3.82× faster |
| bincount | 1,024 elements | 1,643.0 | 430.0 | 3.82× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,500.0 | 1,700.0 | 3.82× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,500.0 | 1,700.0 | 3.82× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 1,024.1 | 267.5 | 3.83× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 13,400.0 | 3,500.0 | 3.83× faster |
| eye | 2 × 2 | 1,410.0 | 368.0 | 3.83× faster |
| copysign | 1,024 elements | 2,862.5 | 747.0 | 3.83× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,600.0 | 1,200.0 | 3.83× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,450.0 | 3,500.0 | 3.84× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,081.4 | 281.1 | 3.85× faster |
| int64 | scalar 3 | 331.0 | 86.0 | 3.85× faster |
| intp | scalar 3 | 329.5 | 85.5 | 3.85× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 1,400.0 | 3.86× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,700.0 | 700.0 | 3.86× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,700.0 | 3,550.0 | 3.86× faster |
| diff | 3 elements | 2,227.5 | 577.0 | 3.86× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 1,018.3 | 263.6 | 3.86× faster |
| Arguments: take clip | 8 × 3, float64 | 1,275.0 | 330.0 | 3.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 750.0 | 3.87× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,150.0 | 3,400.0 | 3.87× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,062.2 | 274.3 | 3.87× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| Array method: any | 3 elements | 1,432.5 | 369.5 | 3.88× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,275.3 | 328.6 | 3.88× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,920.0 | 750.0 | 3.89× faster |
| intp | scalar 1,024 | 329.0 | 84.5 | 3.89× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,400.0 | 1,900.0 | 3.89× faster |
| Output reuse: equal | 8 × 3, float64 | 740.0 | 190.0 | 3.89× faster |
| Output reuse: greater | 8 × 3, float64 | 740.0 | 190.0 | 3.89× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,050.0 | 5,400.0 | 3.90× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 820.0 | 210.0 | 3.90× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,500.0 | 5,500.0 | 3.91× faster |
| int64 | scalar 1,024 | 328.5 | 84.0 | 3.91× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,100.0 | 1,300.0 | 3.92× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,200.0 | 2,600.0 | 3.92× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,200.0 | 5,400.0 | 3.93× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,690.0 | 430.0 | 3.93× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 21,250.0 | 5,400.0 | 3.94× faster |
| allclose | 1,024 elements | 22,445.0 | 5,703.0 | 3.94× faster |
| stack | 1,024 elements | 3,411.9 | 864.5 | 3.95× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,400.0 | 3,900.0 | 3.95× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,066.1 | 269.8 | 3.95× faster |
| Array protocol: iter | 3 int64 elements | 620.0 | 156.5 | 3.96× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,306.7 | 328.8 | 3.97× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,800.0 | 1,700.0 | 4.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 1,400.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,200.0 | 300.0 | 4.00× faster |
| Arguments: searchsorted right | 8 elements | 1,160.0 | 290.0 | 4.00× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,730.0 | 1,425.0 | 4.02× faster |
| unique: return index | 512 elements | 17,025.0 | 4,230.0 | 4.02× faster |
| integer operator.add | 1,024 elements, int64 | 1,213.7 | 301.2 | 4.03× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,750.0 | 3,900.0 | 4.04× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,535.0 | 380.0 | 4.04× faster |
| amax | 1,024 elements | 1,648.5 | 407.9 | 4.04× faster |
| arange | 1,024 elements | 849.1 | 209.7 | 4.05× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,900.0 | 1,700.0 | 4.06× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,800.0 | 3,400.0 | 4.06× faster |
| distance | 1,024 elements | 3,091.7 | 760.0 | 4.07× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,770.0 | 680.0 | 4.07× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 20,800.0 | 5,100.0 | 4.08× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,500.0 | 3,800.0 | 4.08× faster |
| take | 3 elements | 1,117.5 | 273.5 | 4.09× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,500.0 | 3,300.0 | 4.09× faster |
| trace | 1 × 3 | 1,205.0 | 294.0 | 4.10× faster |
| clip | 1,024 elements | 2,913.5 | 710.5 | 4.10× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,800.0 | 1,900.0 | 4.11× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 886.1 | 215.7 | 4.11× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,400.0 | 1,800.0 | 4.11× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,000.0 | 1,700.0 | 4.12× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 21,000.0 | 5,100.0 | 4.12× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 10,300.0 | 2,500.0 | 4.12× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,600.0 | 1,600.0 | 4.12× faster |
| squeeze | 1 × 3 | 475.0 | 115.0 | 4.13× faster |
| integer operator.invert | 1,024 elements, int64 | 1,097.1 | 265.3 | 4.14× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,650.0 | 3,300.0 | 4.14× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,800.0 | 1,400.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,900.0 | 700.0 | 4.14× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,850.0 | 3,100.0 | 4.15× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,565.0 | 1,100.0 | 4.15× faster |
| 2D vector addition | existing row, tuple as right operand | 805.9 | 194.0 | 4.15× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,300.0 | 1,035.0 | 4.15× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,300.0 | 3,200.0 | 4.16× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,400.0 | 2,500.0 | 4.16× faster |
| identity | 2 × 2 | 1,683.5 | 404.5 | 4.16× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,500.0 | 600.0 | 4.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,500.0 | 600.0 | 4.17× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,335.0 | 320.0 | 4.17× faster |
| positive | 1,024 elements | 871.1 | 208.8 | 4.17× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,100.0 | 1,700.0 | 4.18× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,100.0 | 1,700.0 | 4.18× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,800.0 | 3,300.0 | 4.18× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,700.0 | 1,600.0 | 4.19× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,500.0 | 3,700.0 | 4.19× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,550.0 | 1,800.0 | 4.19× faster |
| Output reuse: round | 512 × 3, float64 | 1,720.0 | 410.0 | 4.20× faster |
| variable-count repeat | 8 elements, int64, reversed | 2,100.0 | 500.0 | 4.20× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,600.0 | 3,000.0 | 4.20× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,300.0 | 1,500.0 | 4.20× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 800.0 | 190.0 | 4.21× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,950.0 | 700.0 | 4.21× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,200.0 | 1,700.0 | 4.24× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,000.0 | 3,300.0 | 4.24× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,200.0 | 990.0 | 4.24× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 400.0 | 4.25× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 400.0 | 4.25× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 400.0 | 4.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 400.0 | 4.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 400.0 | 4.25× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| in-place left shift | 1,024 elements | 1,700.0 | 400.0 | 4.25× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,360.0 | 790.0 | 4.25× faster |
| rollaxis | 16 × 64 | 804.0 | 189.0 | 4.25× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,490.0 | 350.0 | 4.26× faster |
| isneginf | 1,024 elements | 2,516.5 | 591.0 | 4.26× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 810.0 | 190.0 | 4.26× faster |
| cross | 1,024 × 3 | 27,268.0 | 6,394.4 | 4.26× faster |
| identity | 32 × 32 | 2,257.0 | 528.5 | 4.27× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 800.4 | 187.4 | 4.27× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,400.0 | 2,900.0 | 4.28× faster |
| 2D vector subtraction | existing row, tuple as left operand | 801.7 | 187.3 | 4.28× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,370.0 | 320.0 | 4.28× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,370.0 | 320.0 | 4.28× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,150.0 | 1,200.0 | 4.29× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 11,160.0 | 2,600.0 | 4.29× faster |
| ravel multi index | 3 elements | 1,215.5 | 283.0 | 4.30× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,300.0 | 1,000.0 | 4.30× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,900.0 | 3,000.0 | 4.30× faster |
| diff | 1,024 elements | 2,981.5 | 692.5 | 4.31× faster |
| integer true divide | 3 elements, int64 | 995.5 | 231.0 | 4.31× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,900.0 | 1,600.0 | 4.31× faster |
| 2D vector subtraction | existing row, tuple as right operand | 797.2 | 184.8 | 4.31× faster |
| Output reuse: hypot | 8 × 3, float64 | 820.0 | 190.0 | 4.32× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 820.0 | 190.0 | 4.32× faster |
| Output reuse: right shift | 8 × 3, int64 | 820.0 | 190.0 | 4.32× faster |
| integer divide | 3 elements, int64 | 997.3 | 230.9 | 4.32× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 796.6 | 184.4 | 4.32× faster |
| broadcast arrays | 1,024 elements | 1,489.0 | 344.5 | 4.32× faster |
| broadcast arrays | 3 elements | 1,493.0 | 345.0 | 4.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,250.0 | 750.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 300.0 | 4.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 300.0 | 4.33× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,900.0 | 900.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 802.6 | 185.2 | 4.33× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,820.0 | 880.0 | 4.34× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,390.0 | 1,010.0 | 4.35× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,770.0 | 1,785.0 | 4.35× faster |
| rollaxis | 1 × 3 | 840.5 | 193.0 | 4.35× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 6,100.0 | 1,400.0 | 4.36× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,250.0 | 1,200.0 | 4.38× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,480.0 | 1,480.0 | 4.38× faster |
| 3D vector addition | existing row, tuple as right operand | 842.9 | 192.5 | 4.38× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,200.0 | 2,100.0 | 4.38× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 16,650.0 | 3,800.0 | 4.38× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,890.0 | 430.0 | 4.40× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,100.0 | 250.0 | 4.40× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,470.0 | 560.0 | 4.41× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 1,200.0 | 4.42× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,300.0 | 1,200.0 | 4.42× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,300.0 | 1,200.0 | 4.42× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,300.0 | 1,200.0 | 4.42× faster |
| 3D vector subtraction | existing row, tuple as left operand | 836.2 | 189.3 | 4.42× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,200.0 | 1,400.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| Output reuse: left shift | 8 × 3, int64 | 820.0 | 185.0 | 4.43× faster |
| 2D vector addition | existing row, tuple as left operand | 818.1 | 184.5 | 4.43× faster |
| Output reuse: cumprod | 512 × 3, float64 | 7,140.0 | 1,610.0 | 4.43× faster |
| 3D vector subtraction | existing row, tuple as right operand | 832.0 | 187.6 | 4.43× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,100.0 | 1,600.0 | 4.44× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,100.0 | 3,400.0 | 4.44× faster |
| searchsorted | 1,024 elements | 15,258.0 | 3,433.0 | 4.44× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,380.0 | 760.0 | 4.45× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,150.0 | 5,200.0 | 4.45× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,350.0 | 1,200.0 | 4.46× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,700.0 | 1,500.0 | 4.47× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 823.9 | 183.8 | 4.48× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 856.4 | 190.9 | 4.49× faster |
| full | 3 elements | 896.5 | 199.5 | 4.49× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,500.0 | 1,000.0 | 4.50× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,500.0 | 1,000.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,350.0 | 300.0 | 4.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 400.0 | 4.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,800.0 | 400.0 | 4.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,800.0 | 400.0 | 4.50× faster |
| 3D vector addition | existing row, tuple as left operand | 850.8 | 188.9 | 4.50× faster |
| Output reuse: cumsum | 512 × 3, float64 | 7,185.0 | 1,590.0 | 4.52× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 855.0 | 189.2 | 4.52× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 861.7 | 190.5 | 4.52× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,790.0 | 2,825.0 | 4.53× faster |
| full like | 3 elements | 1,182.0 | 261.0 | 4.53× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,700.0 | 2,800.0 | 4.54× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,700.0 | 2,800.0 | 4.54× faster |
| integer positive | 1,024 elements, int64 | 934.4 | 205.9 | 4.54× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,150.0 | 5,100.0 | 4.54× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,100.0 | 900.0 | 4.56× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 4,100.0 | 900.0 | 4.56× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 814.1 | 178.7 | 4.56× faster |
| broadcast to | 3 elements | 2,395.0 | 525.0 | 4.56× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,735.0 | 380.0 | 4.57× faster |
| prod | 1,024 elements | 2,560.0 | 560.5 | 4.57× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,300.0 | 5,100.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,500.0 | 4,700.0 | 4.57× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,350.0 | 950.0 | 4.58× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,750.0 | 600.0 | 4.58× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 21,100.0 | 4,600.0 | 4.59× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,900.0 | 1,500.0 | 4.60× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,900.0 | 1,500.0 | 4.60× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,000.0 | 4.60× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,200.0 | 3,300.0 | 4.61× faster |
| determinant | 32 × 32 | 10,717.0 | 2,323.2 | 4.61× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,050.0 | 3,250.0 | 4.63× faster |
| degrees | 1,024 elements | 2,092.8 | 451.4 | 4.64× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,250.0 | 700.0 | 4.64× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,950.0 | 420.0 | 4.64× faster |
| expand dims | 1,024 elements | 1,532.5 | 330.0 | 4.64× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,700.0 | 5,100.0 | 4.65× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,700.0 | 5,100.0 | 4.65× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,775.0 | 2,100.0 | 4.65× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 300.0 | 4.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,520.0 | 540.0 | 4.67× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,900.0 | 4,900.0 | 4.67× faster |
| rad2deg | 1,024 elements | 2,111.8 | 451.0 | 4.68× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,950.0 | 4,900.0 | 4.68× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,780.0 | 380.0 | 4.68× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,200.0 | 4,950.0 | 4.69× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,000.0 | 3,200.0 | 4.69× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,100.0 | 1,300.0 | 4.69× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,000.0 | 4,900.0 | 4.69× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,350.0 | 2,200.0 | 4.70× faster |
| Output reuse: stack | 8 × 3, float64 | 3,040.0 | 645.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,600.0 | 1,400.0 | 4.71× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,200.0 | 1,100.0 | 4.73× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 1,100.0 | 4.73× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,200.0 | 1,100.0 | 4.73× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,200.0 | 1,100.0 | 4.73× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 23,650.0 | 5,000.0 | 4.73× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,100.0 | 1,500.0 | 4.73× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,750.0 | 5,000.0 | 4.75× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,900.0 | 400.0 | 4.75× faster |
| all | 1,024 elements | 3,471.6 | 729.2 | 4.76× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 10,000.0 | 2,100.0 | 4.76× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 7,150.0 | 1,500.0 | 4.77× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 650.0 | 4.77× faster |
| where | 3 elements | 942.2 | 197.1 | 4.78× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,350.0 | 700.0 | 4.79× faster |
| Arguments: var correction | 512 × 3, float64 | 29,980.0 | 6,255.0 | 4.79× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 24,450.0 | 5,100.0 | 4.79× faster |
| broadcast shapes | 1,024 elements | 1,366.5 | 285.0 | 4.79× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,400.0 | 500.0 | 4.80× faster |
| interp.unordered | 3 elements | 968.0 | 201.5 | 4.80× faster |
| expand dims | 3 elements | 1,593.0 | 331.5 | 4.81× faster |
| linalg.det | 32 × 32 | 11,029.0 | 2,294.3 | 4.81× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,300.0 | 1,100.0 | 4.82× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,800.0 | 1,200.0 | 4.83× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 10,135.0 | 2,095.0 | 4.84× faster |
| vecdot | 3 elements | 881.0 | 182.0 | 4.84× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,800.0 | 1,400.0 | 4.86× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,700.0 | 350.0 | 4.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,900.0 | 800.0 | 4.88× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 5,850.0 | 1,200.0 | 4.88× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,170.0 | 445.0 | 4.88× faster |
| full like | 1,024 elements | 1,521.5 | 312.0 | 4.88× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,300.0 | 1,700.0 | 4.88× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 9,850.0 | 2,015.0 | 4.89× faster |
| stack | 3 elements | 2,596.8 | 531.2 | 4.89× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,890.0 | 590.0 | 4.90× faster |
| Arguments: var ddof | 512 × 3, float64 | 30,125.0 | 6,150.0 | 4.90× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,300.0 | 2,100.0 | 4.90× faster |
| broadcast shapes | 3 elements | 1,339.0 | 273.0 | 4.90× faster |
| full | 1,024 elements | 1,208.5 | 246.0 | 4.91× faster |
| Output reuse: std | 512 × 3, float64 | 30,385.0 | 6,180.0 | 4.92× faster |
| flatnonzero | 1,024 elements | 5,110.5 | 1,039.0 | 4.92× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,900.0 | 1,400.0 | 4.93× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,900.0 | 1,400.0 | 4.93× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,205.0 | 650.0 | 4.93× faster |
| Arguments: var dtype | 512 × 3, float64 | 30,010.0 | 6,085.0 | 4.93× faster |
| Arguments: prod dtype | 512 × 3, float64 | 8,535.0 | 1,730.0 | 4.93× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,200.0 | 4,700.0 | 4.94× faster |
| matmul | 3 elements | 944.4 | 191.1 | 4.94× faster |
| Arguments: std correction | 512 × 3, float64 | 30,250.0 | 6,100.0 | 4.96× faster |
| around | 1,024 elements | 1,618.0 | 326.0 | 4.96× faster |
| interp | 3 elements | 1,067.0 | 214.5 | 4.97× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,950.0 | 2,000.0 | 4.97× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 22,400.0 | 4,500.0 | 4.98× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,500.0 | 1,300.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,500.0 | 1,300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,500.0 | 1,100.0 | 5.00× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 3,500.0 | 700.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,550.0 | 310.0 | 5.00× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,600.0 | 320.0 | 5.00× faster |
| nonzero | 1,024 elements | 4,692.5 | 935.5 | 5.02× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 7,700.0 | 1,535.0 | 5.02× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,220.0 | 440.0 | 5.05× faster |
| Output reuse: var | 512 × 3, float64 | 29,675.0 | 5,840.0 | 5.08× faster |
| Arguments: std ddof | 512 × 3, float64 | 31,075.0 | 6,110.0 | 5.09× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,205.0 | 630.0 | 5.09× faster |
| integer operator.positive | 1,024 elements, int64 | 979.2 | 192.4 | 5.09× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,600.0 | 900.0 | 5.11× faster |
| broadcast to | 1,024 elements | 2,464.0 | 481.0 | 5.12× faster |
| meshgrid | two 32-element vectors | 15,102.5 | 2,948.0 | 5.12× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,485.0 | 680.0 | 5.12× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 24,100.0 | 4,700.0 | 5.13× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,900.0 | 1,150.0 | 5.13× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,700.0 | 1,300.0 | 5.15× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| Arguments: std dtype | 512 × 3, float64 | 30,720.0 | 5,945.0 | 5.17× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,700.0 | 1,100.0 | 5.18× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,750.0 | 1,300.0 | 5.19× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,900.0 | 4,600.0 | 5.20× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,430.0 | 660.0 | 5.20× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,900.0 | 750.0 | 5.20× faster |
| Output reuse: radians | 512 × 3, float64 | 2,705.0 | 520.0 | 5.20× faster |
| Output reuse: prod | 512 × 3, float64 | 6,575.0 | 1,260.0 | 5.22× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.0 | 900.0 | 5.22× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,500.0 | 4,300.0 | 5.23× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 24,600.0 | 4,700.0 | 5.23× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,100.0 | 210.0 | 5.24× faster |
| isposinf | 1,024 elements | 3,225.0 | 615.5 | 5.24× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 21,500.0 | 4,100.0 | 5.24× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 2,300.0 | 5.26× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,850.0 | 1,300.0 | 5.27× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,800.0 | 1,100.0 | 5.27× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 15,300.0 | 2,900.0 | 5.28× faster |
| meshgrid | two 3-element vectors | 12,606.0 | 2,388.5 | 5.28× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,700.0 | 700.0 | 5.29× faster |
| zeros like: dtype=bool | 8 elements | 1,270.0 | 240.0 | 5.29× faster |
| round | 1,024 elements | 1,594.9 | 300.9 | 5.30× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| integer operator.true divide | 3 elements, int64 | 1,045.6 | 195.4 | 5.35× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,700.0 | 1,250.0 | 5.36× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,000.0 | 4,100.0 | 5.37× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 16,100.0 | 3,000.0 | 5.37× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 21,500.0 | 4,000.0 | 5.38× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,000.0 | 1,300.0 | 5.38× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,700.0 | 1,800.0 | 5.39× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 8,100.0 | 1,500.0 | 5.40× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,600.0 | 4,000.0 | 5.40× faster |
| hstack | 1,024 elements | 2,611.6 | 483.2 | 5.40× faster |
| Array protocol: repr | 1,024 int64 elements | 35,444.0 | 6,533.4 | 5.43× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,550.0 | 1,200.0 | 5.46× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,470.0 | 635.0 | 5.46× faster |
| fabs | 1,024 elements | 2,514.5 | 458.0 | 5.49× faster |
| integer operator.matmul | 3 elements, int64 | 919.4 | 167.3 | 5.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,600.0 | 1,200.0 | 5.50× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,600.0 | 1,200.0 | 5.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,600.0 | 1,200.0 | 5.50× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,600.0 | 1,200.0 | 5.50× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,400.0 | 800.0 | 5.50× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,400.0 | 800.0 | 5.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 200.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,100.0 | 200.0 | 5.50× faster |
| in-place mod | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise and | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise or | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place left shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place right shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| hypot | 1,024 elements | 5,452.3 | 990.7 | 5.50× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 16,000.0 | 2,900.0 | 5.52× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,650.0 | 480.0 | 5.52× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,000.0 | 1,800.0 | 5.56× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,700.0 | 3,900.0 | 5.56× faster |
| Output reuse: stack | 512 × 3, float64 | 7,810.0 | 1,400.0 | 5.58× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,245.0 | 760.0 | 5.59× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 25,555.0 | 4,572.0 | 5.59× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,195.0 | 750.0 | 5.59× faster |
| searchsorted | 3 elements | 1,111.0 | 198.5 | 5.60× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,900.0 | 2,300.0 | 5.61× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,100.0 | 1,800.0 | 5.61× faster |
| argsort | 3 elements, non-monotonic | 1,261.5 | 224.5 | 5.62× faster |
| Arguments: take clip | 512 × 3, float64 | 6,415.0 | 1,140.0 | 5.63× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 16,900.0 | 3,000.0 | 5.63× faster |
| right shift | 1,024 elements | 1,937.5 | 343.0 | 5.65× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,800.0 | 1,200.0 | 5.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,800.0 | 1,200.0 | 5.67× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 17,000.0 | 3,000.0 | 5.67× faster |
| in-place bitwise and | 1,024 elements | 1,700.0 | 300.0 | 5.67× faster |
| in-place bitwise or | 1,024 elements | 1,700.0 | 300.0 | 5.67× faster |
| in-place bitwise xor | 1,024 elements | 1,700.0 | 300.0 | 5.67× faster |
| repeat | 3 elements | 1,125.5 | 198.0 | 5.68× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,925.0 | 690.0 | 5.69× faster |
| argmin | 3 elements | 1,085.0 | 190.5 | 5.70× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,700.0 | 1,000.0 | 5.70× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,700.0 | 1,000.0 | 5.70× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,700.0 | 1,000.0 | 5.70× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,550.0 | 1,145.0 | 5.72× faster |
| argmax | 3 elements | 1,072.5 | 187.0 | 5.74× faster |
| interp | 1,024 elements | 8,001.5 | 1,394.5 | 5.74× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,600.0 | 1,150.0 | 5.74× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 23,000.0 | 4,000.0 | 5.75× faster |
| sum function: out | 8 × 4 × 3, float64 | 3,050.0 | 530.0 | 5.75× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,900.0 | 850.0 | 5.76× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 75,345.0 | 13,055.0 | 5.77× faster |
| 2D vector cross product | pre-existing rows | 484.3 | 83.8 | 5.78× faster |
| Array method: mean | 1,024 elements | 2,840.0 | 490.0 | 5.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,400.0 | 1,100.0 | 5.82× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 16,900.0 | 2,900.0 | 5.83× faster |
| sum | 1,024 elements | 1,771.4 | 302.7 | 5.85× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,685.0 | 800.0 | 5.86× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,000.0 | 1,700.0 | 5.88× faster |
| Output reuse: divmod | 512 × 3, float64 | 21,555.0 | 3,660.0 | 5.89× faster |
| take | 1,024 elements | 4,668.0 | 792.0 | 5.89× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,950.0 | 500.0 | 5.90× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,950.0 | 500.0 | 5.90× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 17,700.0 | 3,000.0 | 5.90× faster |
| Array method: sum | 3 elements | 662.8 | 112.0 | 5.92× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 17,900.0 | 3,000.0 | 5.97× faster |
| left shift | 1,024 elements | 1,683.2 | 281.9 | 5.97× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 900.0 | 6.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,400.0 | 400.0 | 6.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,800.0 | 300.0 | 6.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,800.0 | 300.0 | 6.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,800.0 | 300.0 | 6.00× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 67,295.0 | 11,175.0 | 6.02× faster |
| Arguments: unique equal nan | 512 elements | 15,555.0 | 2,580.0 | 6.03× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 76,945.0 | 12,715.0 | 6.05× faster |
| random.randint | 1,024 elements | 12,697.0 | 2,094.5 | 6.06× faster |
| Output reuse: copysign | 512 × 3, float64 | 3,820.0 | 630.0 | 6.06× faster |
| array | 1,024 elements | 37,007.0 | 6,096.0 | 6.07× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,050.0 | 500.0 | 6.10× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,530.0 | 250.0 | 6.12× faster |
| array split | 1,024 elements | 7,291.5 | 1,187.0 | 6.14× faster |
| zeros like: dtype=int | 8 elements | 1,290.0 | 210.0 | 6.14× faster |
| operator.right shift | 1,024 elements | 2,046.1 | 331.9 | 6.16× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,900.0 | 1,600.0 | 6.19× faster |
| around | 3 elements | 1,120.5 | 181.0 | 6.19× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| Output reuse: hypot | 512 × 3, float64 | 7,580.0 | 1,220.0 | 6.21× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 17,400.0 | 2,800.0 | 6.21× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 900.0 | 6.22× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,200.0 | 675.0 | 6.22× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,600.0 | 4,400.0 | 6.27× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,650.0 | 900.0 | 6.28× faster |
| split | 1,024 elements | 8,194.5 | 1,303.5 | 6.29× faster |
| Arguments: sort descending | 512 × 3, float64 | 13,610.0 | 2,160.0 | 6.30× faster |
| Arguments: argsort descending | 512 × 3, float64 | 13,650.0 | 2,160.0 | 6.32× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,700.0 | 900.0 | 6.33× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,500.0 | 1,500.0 | 6.33× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,700.0 | 900.0 | 6.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,900.0 | 300.0 | 6.33× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,700.0 | 900.0 | 6.33× faster |
| Output reuse: round | 8 × 3, float64 | 1,140.0 | 180.0 | 6.33× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,415.0 | 1,170.0 | 6.34× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 17,800.0 | 2,800.0 | 6.36× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 71,310.0 | 11,210.0 | 6.36× faster |
| array split | 3 elements | 6,353.0 | 998.0 | 6.37× faster |
| zeros like: dtype=bool | 512 elements | 1,340.0 | 210.0 | 6.38× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,600.0 | 1,500.0 | 6.40× faster |
| split | 3 elements | 6,984.0 | 1,090.0 | 6.41× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,950.0 | 2,950.0 | 6.42× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,800.0 | 900.0 | 6.44× faster |
| Output reuse: amin | 8 × 3, float64 | 2,260.0 | 350.0 | 6.46× faster |
| Array method: all | 3 elements | 1,338.0 | 206.8 | 6.47× faster |
| zeros like: dtype=float | 8 elements | 1,230.0 | 190.0 | 6.47× faster |
| radians | 1,024 elements | 2,095.6 | 322.6 | 6.50× faster |
| deg2rad | 1,024 elements | 2,084.4 | 319.5 | 6.52× faster |
| Output reuse: floor divide | 512 × 3, float64 | 24,655.0 | 3,775.0 | 6.53× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 9,800.0 | 1,500.0 | 6.53× faster |
| operator.left shift | 1,024 elements | 1,725.6 | 264.1 | 6.53× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,100.0 | 2,000.0 | 6.55× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 19,000.0 | 2,900.0 | 6.55× faster |
| argwhere | 1,024 elements | 7,576.5 | 1,148.6 | 6.60× faster |
| Arguments: array split axis | 8 × 3, float64 | 6,535.0 | 990.0 | 6.60× faster |
| Output reuse: amax | 8 × 3, float64 | 2,250.0 | 340.0 | 6.62× faster |
| zeros like: dtype=float | 512 elements | 1,490.0 | 225.0 | 6.62× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,385.0 | 2,770.0 | 6.64× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 21,500.0 | 3,200.0 | 6.72× faster |
| zeros like: dtype=int | 512 elements | 1,480.0 | 220.0 | 6.73× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,400.0 | 1,100.0 | 6.73× faster |
| ravel multi index | 1,024 elements | 6,447.0 | 956.5 | 6.74× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 7,050.0 | 1,045.0 | 6.75× faster |
| Arguments: array split axis | 512 × 3, float64 | 6,815.0 | 1,010.0 | 6.75× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,750.0 | 2,925.0 | 6.75× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,380.0 | 500.0 | 6.76× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,150.0 | 1,500.0 | 6.77× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 22,400.0 | 3,300.0 | 6.79× faster |
| Output reuse: nanmin | 512 × 3, float64 | 20,010.0 | 2,945.0 | 6.79× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,820.0 | 555.0 | 6.88× faster |
| unique with inverse indices | 512 elements, int64, reversed | 30,300.0 | 4,400.0 | 6.89× faster |
| Output reuse: argmin | 512 × 3, float64 | 6,140.0 | 890.0 | 6.90× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,600.0 | 1,100.0 | 6.91× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 18,100.0 | 2,600.0 | 6.96× faster |
| sort | 1,024 elements, non-monotonic, repeated | 22,055.5 | 3,166.5 | 6.97× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,285.0 | 470.0 | 6.99× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,035.0 | 720.0 | 6.99× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 29,925.0 | 4,270.0 | 7.01× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,300.0 | 470.0 | 7.02× faster |
| ones | 1,024 elements | 1,311.4 | 186.5 | 7.03× faster |
| nansum | 1,024 elements, finite/NaN | 10,250.0 | 1,446.0 | 7.09× faster |
| Array method: mean | 3 elements | 2,321.5 | 327.5 | 7.09× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,100.0 | 1,000.0 | 7.10× faster |
| operator.matmul | 3 elements | 1,001.5 | 141.0 | 7.10× faster |
| Array method: any | 1,024 elements | 2,602.0 | 365.5 | 7.12× faster |
| unique: return index, return counts, return inverse | 512 elements | 34,125.0 | 4,780.0 | 7.14× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,300.0 | 600.0 | 7.17× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,400.0 | 890.0 | 7.19× faster |
| round | 3 elements | 1,091.8 | 150.6 | 7.25× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,800.0 | 800.0 | 7.25× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| sin | 1,024 elements | 4,301.9 | 592.0 | 7.27× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 18,900.0 | 2,600.0 | 7.27× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,300.0 | 1,000.0 | 7.30× faster |
| Output reuse: sum | 8 × 3, float64 | 2,050.0 | 280.0 | 7.32× faster |
| cos | 1,024 elements | 4,305.5 | 587.8 | 7.32× faster |
| Arguments: unique options | 512 elements | 34,765.0 | 4,740.0 | 7.33× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 320,750.0 | 43,175.0 | 7.43× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,620.0 | 350.0 | 7.49× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,590.0 | 880.0 | 7.49× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,500.0 | 1,000.0 | 7.50× faster |
| ones like | 3 elements | 1,393.0 | 185.5 | 7.51× faster |
| zeros like | 1,024 elements | 1,386.7 | 184.4 | 7.52× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,040.0 | 270.0 | 7.56× faster |
| prod | 3 elements | 1,418.5 | 186.0 | 7.63× faster |
| inner | 3 elements | 1,075.5 | 140.0 | 7.68× faster |
| Output reuse: prod | 8 × 3, float64 | 2,000.0 | 260.0 | 7.69× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,770.0 | 230.0 | 7.70× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 500.0 | 7.80× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,700.0 | 600.0 | 7.83× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 25,900.0 | 3,300.0 | 7.85× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,380.0 | 430.0 | 7.86× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 24,000.0 | 3,050.0 | 7.87× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 27,600.0 | 3,500.0 | 7.89× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 28,400.0 | 3,600.0 | 7.89× faster |
| ones | 3 elements | 974.4 | 123.5 | 7.89× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,415.0 | 810.0 | 7.92× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,260.0 | 660.0 | 7.97× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,800.0 | 350.0 | 8.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,200.0 | 400.0 | 8.00× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,190.0 | 270.0 | 8.11× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,250.0 | 400.0 | 8.12× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,950.0 | 240.0 | 8.12× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,100.0 | 500.0 | 8.20× faster |
| cumsum | 3 elements | 1,611.0 | 196.0 | 8.22× faster |
| Arguments: diff order axis | 8 × 3, float64 | 5,025.0 | 610.0 | 8.24× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,665.0 | 930.0 | 8.24× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 400.0 | 8.25× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,130.0 | 620.0 | 8.27× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,080.0 | 250.0 | 8.32× faster |
| Arguments: interp period | 8 elements | 11,495.0 | 1,380.0 | 8.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,920.0 | 230.0 | 8.35× faster |
| ones like | 1,024 elements | 1,941.5 | 232.5 | 8.35× faster |
| random.uniform | 3 elements | 2,090.0 | 250.0 | 8.36× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 5,120.0 | 610.0 | 8.39× faster |
| mean | 1,024 elements | 3,334.5 | 394.0 | 8.46× faster |
| indices | 2 × 2 | 2,879.5 | 340.0 | 8.47× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 400.0 | 8.50× faster |
| Output reuse: all | 8 × 3, float64 | 2,210.0 | 260.0 | 8.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,300.0 | 500.0 | 8.60× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,300.0 | 500.0 | 8.60× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,720.0 | 200.0 | 8.60× faster |
| any | 3 elements | 2,184.5 | 253.0 | 8.63× faster |
| Output reuse: take | 8 × 3, float64 | 1,955.0 | 225.0 | 8.69× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,500.0 | 400.0 | 8.75× faster |
| zeros like | 3 elements | 1,100.7 | 125.6 | 8.76× faster |
| clip | 3 elements | 2,154.7 | 244.0 | 8.83× faster |
| unique: return index | 8 elements | 5,940.0 | 670.0 | 8.87× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,100.0 | 1,700.0 | 8.88× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,510.0 | 170.0 | 8.88× faster |
| repeat | 1,024 elements | 7,032.5 | 785.5 | 8.95× faster |
| diagflat | 32 elements | 5,102.0 | 569.5 | 8.96× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,600.0 | 400.0 | 9.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,600.0 | 400.0 | 9.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,700.0 | 300.0 | 9.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 400.0 | 9.00× faster |
| outer | 3 elements | 2,204.0 | 242.0 | 9.11× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,735.0 | 190.0 | 9.13× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,920.0 | 210.0 | 9.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,500.0 | 600.0 | 9.17× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,775.0 | 630.0 | 9.17× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 25,750.0 | 2,800.0 | 9.20× faster |
| Output reuse: any | 8 × 3, float64 | 2,300.0 | 250.0 | 9.20× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 30,840.0 | 3,345.0 | 9.22× faster |
| hstack | 3 elements | 1,809.5 | 196.0 | 9.23× faster |
| amin | 3 elements | 1,345.9 | 144.3 | 9.33× faster |
| linspace | 1,024 elements | 6,848.9 | 734.1 | 9.33× faster |
| Output reuse: all | 512 × 3, float64 | 9,610.0 | 1,030.0 | 9.33× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 300.0 | 9.33× faster |
| amax | 3 elements | 1,356.8 | 143.2 | 9.47× faster |
| isneginf | 3 elements | 1,490.5 | 157.0 | 9.49× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,850.0 | 300.0 | 9.50× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 400.0 | 9.50× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 26,600.0 | 2,800.0 | 9.50× faster |
| ptp | 3 elements | 2,466.5 | 259.0 | 9.52× faster |
| 2D vector dot product | pre-existing rows | 784.0 | 82.2 | 9.54× faster |
| dot | 3 elements | 791.8 | 82.9 | 9.55× faster |
| 3D vector dot product | pre-existing rows | 791.7 | 82.6 | 9.58× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 300.0 | 9.67× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 300.0 | 9.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 300.0 | 9.67× faster |
| interp.periodic | 3 elements | 11,890.5 | 1,220.5 | 9.74× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,900.0 | 400.0 | 9.75× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,900.0 | 400.0 | 9.75× faster |
| tile | 1,024 elements | 3,519.5 | 359.5 | 9.79× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 14,750.0 | 1,500.0 | 9.83× faster |
| var | 1,024 elements | 12,730.0 | 1,275.5 | 9.98× faster |
| tan | 1,024 elements | 6,309.1 | 631.2 | 10.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,000.0 | 400.0 | 10.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 300.0 | 10.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 300.0 | 10.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 3,000.0 | 300.0 | 10.00× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,815.0 | 580.0 | 10.03× faster |
| Output reuse: take | 512 × 3, float64 | 6,390.0 | 630.0 | 10.14× faster |
| sum | 3 elements | 1,387.8 | 136.8 | 10.14× faster |
| std | 1,024 elements | 13,421.0 | 1,320.5 | 10.16× faster |
| cumprod | 3 elements | 1,476.9 | 143.1 | 10.32× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 300.0 | 10.33× faster |
| linspace: dtype=int64 | 8 samples | 7,150.0 | 690.0 | 10.36× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,700.0 | 1,700.0 | 10.41× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,015.0 | 1,920.0 | 10.42× faster |
| diagflat | 3 elements | 4,618.5 | 439.0 | 10.52× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,210.0 | 210.0 | 10.52× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 57,070.0 | 5,400.0 | 10.57× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,965.0 | 560.0 | 10.65× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,120.0 | 1,870.0 | 10.76× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 7,020.0 | 650.0 | 10.80× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,300.0 | 1,600.0 | 10.81× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 28,200.0 | 2,600.0 | 10.85× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 17,400.0 | 1,600.0 | 10.88× faster |
| unique with inverse indices | 512 elements, float64, reversed | 30,500.0 | 2,800.0 | 10.89× faster |
| arccos | 1,024 elements | 6,938.3 | 636.6 | 10.90× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 57,565.0 | 5,240.0 | 10.99× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 55,000.0 | 5,000.0 | 11.00× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,310.0 | 210.0 | 11.00× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,475.0 | 5,460.0 | 11.08× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,740.0 | 5,540.0 | 11.14× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 60,410.0 | 5,400.0 | 11.19× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,790.0 | 160.0 | 11.19× faster |
| linspace: dtype=float64 | 8 samples | 6,435.0 | 575.0 | 11.19× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,835.0 | 520.0 | 11.22× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,975.0 | 5,325.0 | 11.26× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,000.0 | 2,100.0 | 11.43× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,415.0 | 5,265.0 | 11.47× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,450.0 | 300.0 | 11.50× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 22,495.0 | 1,955.0 | 11.51× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,200.0 | 2,100.0 | 11.52× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,050.0 | 1,200.0 | 11.71× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 61,220.0 | 5,225.0 | 11.72× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,700.0 | 400.0 | 11.75× faster |
| isposinf | 3 elements | 1,718.5 | 146.0 | 11.77× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 18,850.0 | 1,600.0 | 11.78× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,625.0 | 390.0 | 11.86× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,440.0 | 290.0 | 11.86× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 60,000.0 | 5,050.0 | 11.88× faster |
| 3D vector squared length | pre-existing rows | 859.9 | 71.8 | 11.98× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,800.0 | 400.0 | 12.00× faster |
| squared length | 3 elements | 866.2 | 72.1 | 12.01× faster |
| linspace: dtype=bool | 8 samples | 6,630.0 | 550.0 | 12.05× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,520.0 | 290.0 | 12.14× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,600.0 | 1,200.0 | 12.17× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,680.0 | 220.0 | 12.18× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,900.0 | 400.0 | 12.25× faster |
| unique: axis=0, return counts | 512 × 2 | 242,175.0 | 19,755.0 | 12.26× faster |
| 2D vector squared length | pre-existing rows | 865.6 | 70.6 | 12.26× faster |
| unravel index | 1,024 elements | 16,100.0 | 1,291.5 | 12.47× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,380.0 | 270.0 | 12.52× faster |
| nansum | 3 elements, finite/NaN | 4,504.0 | 358.5 | 12.56× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,670.0 | 370.0 | 12.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 12,700.0 | 1,000.0 | 12.70× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,000.0 | 1,100.0 | 12.73× faster |
| mean | 3 elements | 2,857.5 | 221.0 | 12.93× faster |
| unique: axis=0, return index | 512 × 2 | 259,920.0 | 19,745.0 | 13.16× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,600.0 | 1,100.0 | 13.27× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,475.0 | 560.0 | 13.35× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,800.0 | 1,100.0 | 13.45× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,500.0 | 400.0 | 13.75× faster |
| all | 3 elements | 2,111.2 | 153.1 | 13.79× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,200.0 | 1,100.0 | 13.82× faster |
| linspace: endpoint=False | 8 samples | 5,275.0 | 380.0 | 13.88× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,600.0 | 400.0 | 14.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,400.0 | 1,100.0 | 14.00× faster |
| linspace: retstep=True | 8 samples | 5,885.0 | 420.0 | 14.01× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,795.0 | 270.0 | 14.06× faster |
| any | 1,024 elements | 3,556.0 | 252.5 | 14.08× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 12,800.0 | 900.0 | 14.22× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 287,080.0 | 20,065.0 | 14.31× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,600.0 | 600.0 | 14.33× faster |
| mean method: out | 512 × 4 × 3, float64 | 60,140.0 | 4,115.0 | 14.61× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 19,000.0 | 1,300.0 | 14.62× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,850.0 | 400.0 | 14.62× faster |
| random.seed | seed value | 1,429.5 | 97.5 | 14.66× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,600.0 | 450.0 | 14.67× faster |
| 3D vector squared distance | pre-existing rows | 1,505.3 | 102.5 | 14.69× faster |
| tile | 3 elements | 3,002.5 | 203.5 | 14.75× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 300.0 | 15.00× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,085.0 | 4,030.0 | 15.16× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 60,915.0 | 4,010.0 | 15.19× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,300.0 | 1,000.0 | 15.30× faster |
| mean function: out | 512 × 4 × 3, float64 | 60,725.0 | 3,940.0 | 15.41× faster |
| linspace: array endpoints, axis=1 | 512 samples | 27,650.0 | 1,780.0 | 15.53× faster |
| distance | 3 elements | 2,207.4 | 140.6 | 15.70× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,750.0 | 300.0 | 15.83× faster |
| 2D vector distance | pre-existing rows | 2,211.1 | 138.4 | 15.98× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,400.0 | 400.0 | 16.00× faster |
| 3D vector distance | pre-existing rows | 2,259.1 | 140.8 | 16.04× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,450.0 | 400.0 | 16.12× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,100.0 | 190.0 | 16.32× faster |
| argwhere | 3 elements | 2,578.8 | 157.2 | 16.40× faster |
| linalg.norm | 3 elements | 1,503.1 | 91.6 | 16.41× faster |
| determinant | 3 × 3 | 2,911.6 | 177.4 | 16.41× faster |
| linalg.det | 3 × 3 | 2,933.5 | 177.2 | 16.55× faster |
| 3D vector length (norm) | pre-existing rows | 1,545.3 | 91.6 | 16.87× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,750.0 | 400.0 | 16.88× faster |
| 2D vector length (norm) | pre-existing rows | 1,519.8 | 90.0 | 16.89× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,550.0 | 800.0 | 16.94× faster |
| Output reuse: mean | 8 × 3, float64 | 4,750.0 | 280.0 | 16.96× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,600.0 | 800.0 | 17.00× faster |
| Output reuse: any | 512 × 3, float64 | 9,020.0 | 530.0 | 17.02× faster |
| 2D vector squared distance | pre-existing rows | 1,499.7 | 87.1 | 17.22× faster |
| random.randint | 3 elements | 5,005.5 | 290.5 | 17.23× faster |
| unique | 1,024 elements | 13,823.0 | 797.4 | 17.34× faster |
| roll | 1,024 elements | 9,541.5 | 545.5 | 17.49× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,000.0 | 800.0 | 17.50× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,150.0 | 800.0 | 17.69× faster |
| in-place mod | 1,024 elements | 9,000.0 | 500.0 | 18.00× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,800.0 | 210.0 | 18.10× faster |
| Output reuse: var | 8 × 3, float64 | 11,685.0 | 640.0 | 18.26× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,700.0 | 800.0 | 18.38× faster |
| Output reuse: std | 8 × 3, float64 | 11,595.0 | 630.0 | 18.40× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,800.0 | 800.0 | 18.50× faster |
| nanmin | 3 elements, finite/NaN | 2,977.0 | 160.5 | 18.55× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,900.0 | 800.0 | 18.62× faster |
| normalize | 3 elements | 2,507.4 | 132.1 | 18.98× faster |
| nanmax | 3 elements, finite/NaN | 2,977.0 | 154.5 | 19.27× faster |
| 3D vector normalization | pre-existing rows | 2,566.6 | 131.4 | 19.53× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,650.0 | 750.0 | 19.53× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 5,900.0 | 300.0 | 19.67× faster |
| 2D vector normalization | pre-existing rows | 2,553.7 | 129.2 | 19.77× faster |
| unique: return counts | 8 elements | 11,000.0 | 550.0 | 20.00× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,050.0 | 2,895.0 | 20.05× faster |
| roll | 3 elements | 8,445.5 | 416.5 | 20.28× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 74,860.0 | 3,670.0 | 20.40× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,250.0 | 600.0 | 20.42× faster |
| unique with inverse indices | 8 elements, int64, reversed | 14,350.0 | 700.0 | 20.50× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,700.0 | 600.0 | 21.17× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 15,430.0 | 710.0 | 21.73× faster |
| unique: return index, return counts, return inverse | 8 elements | 20,600.0 | 940.0 | 21.91× faster |
| linspace | 3 elements | 5,498.9 | 250.4 | 21.96× faster |
| sum method: out | 512 × 4 × 3, float64 | 56,570.0 | 2,565.0 | 22.05× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 13,250.0 | 600.0 | 22.08× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 56,035.0 | 2,510.0 | 22.32× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 76,380.0 | 3,400.0 | 22.46× faster |
| linspace: array endpoints, axis=1 | 8 samples | 17,305.0 | 770.0 | 22.47× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 82,540.0 | 3,670.0 | 22.49× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 58,125.0 | 2,580.0 | 22.53× faster |
| Output reuse: nansum | 8 × 3, float64 | 6,110.0 | 270.0 | 22.63× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 15,900.0 | 700.0 | 22.71× faster |
| unique with inverse indices | 8 elements, float64, reversed | 15,900.0 | 700.0 | 22.71× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,475.0 | 500.0 | 22.95× faster |
| Arguments: unique equal nan | 8 elements | 10,680.0 | 460.0 | 23.22× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 83,005.0 | 3,560.0 | 23.32× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 14,250.0 | 600.0 | 23.75× faster |
| Arguments: var correction | 8 × 3, float64 | 11,310.0 | 470.0 | 24.06× faster |
| Arguments: std ddof | 8 × 3, float64 | 12,070.0 | 495.0 | 24.38× faster |
| Arguments: unique options | 8 elements | 20,250.0 | 810.0 | 25.00× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,800.0 | 500.0 | 25.60× faster |
| Arguments: std correction | 8 × 3, float64 | 11,825.0 | 450.0 | 26.28× faster |
| Array protocol: contains | 3 int64 elements | 1,890.5 | 71.3 | 26.51× faster |
| Arguments: var dtype | 8 × 3, float64 | 11,420.0 | 430.0 | 26.56× faster |
| unique | 3 elements | 7,400.0 | 270.8 | 27.33× faster |
| squared distance | 3 elements | 2,368.1 | 85.2 | 27.79× faster |
| Arguments: std dtype | 8 × 3, float64 | 12,075.0 | 420.0 | 28.75× faster |
| isclose | 3 elements | 15,590.0 | 433.5 | 35.96× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 46,365.0 | 970.0 | 47.80× faster |
| std | 3 elements | 11,423.5 | 230.0 | 49.67× faster |
| unique: axis=0, return index | 8 × 2 | 35,930.0 | 650.0 | 55.28× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 53,245.0 | 930.0 | 57.25× faster |
| var | 3 elements | 10,047.0 | 164.5 | 61.08× faster |
| allclose | 3 elements | 17,456.0 | 267.5 | 65.26× faster |
| unique: axis=0, return counts | 8 × 2 | 42,775.0 | 650.0 | 65.81× faster |
| cross | 3 elements | 18,022.0 | 140.7 | 128.09× faster |
| 3D vector cross product | pre-existing rows | 18,634.0 | 139.6 | 133.48× faster |
| Array protocol: repr | 3 int64 elements | 24,517.0 | 105.7 | 231.95× faster |
| coplanar | 4 points | 24,306.0 | 72.0 | 337.58× faster |
| coplanar | 1,024 points | 1,575,947.0 | 2,077.5 | 758.58× faster |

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
