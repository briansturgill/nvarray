# nvarray full benchmark (amd64, windows)

**2026-12-16 08:53 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1992/1997**
Median nvarray vs NumPy: **3.50× faster** · Average nvarray vs NumPy: **5.53× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| ascontiguousarray **NumPy wins** | 1,024 elements | 92.0 | 95.0 | 1.03× slower |
| Output reuse: tan **NumPy wins** | 512 × 3, float64 | 6,410.0 | 6,575.0 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 92.5 | 94.5 | 1.02× slower |
| asarray **NumPy wins** | 1,024 elements | 95.0 | 96.5 | 1.02× slower |
| asarray | 3 elements | 96.0 | 96.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 51.4 | 51.3 | 1.00× faster |
| Array method: tobytes | 3 elements | 101.5 | 101.2 | 1.00× faster |
| Array protocol: len | 3 int64 elements | 52.0 | 51.6 | 1.01× faster |
| Array method: tobytes | 1,024 elements | 258.3 | 255.0 | 1.01× faster |
| Output reuse: power | 512 × 3, float64 | 26,820.0 | 25,680.0 | 1.04× faster |
| Output reuse: exp | 512 × 3, float64 | 7,575.0 | 7,215.0 | 1.05× faster |
| Output reuse: log2 | 512 × 3, float64 | 13,025.0 | 12,170.0 | 1.07× faster |
| Output reuse: log10 | 512 × 3, float64 | 8,250.0 | 7,655.0 | 1.08× faster |
| Array method: tolist | 3 elements | 137.5 | 127.1 | 1.08× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,590.0 | 8,855.0 | 1.08× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 27,465.0 | 25,080.0 | 1.10× faster |
| arcsinh | 1,024 elements | 18,329.0 | 16,709.0 | 1.10× faster |
| log2 | 1,024 elements | 8,859.0 | 8,075.0 | 1.10× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 19,885.0 | 18,020.0 | 1.10× faster |
| Output reuse: sinh | 512 × 3, float64 | 12,455.0 | 11,240.0 | 1.11× faster |
| Output reuse: expm1 | 512 × 3, float64 | 9,500.0 | 8,560.0 | 1.11× faster |
| expm1 | 1,024 elements | 6,226.5 | 5,595.5 | 1.11× faster |
| sin out | 512 elements | 2,810.0 | 2,520.0 | 1.12× faster |
| log1p | 1,024 elements | 7,694.0 | 6,815.0 | 1.13× faster |
| Array protocol: reversed | 3 int64 elements | 331.0 | 292.7 | 1.13× faster |
| Array method: tolist | 1,024 elements | 17,421.0 | 15,383.0 | 1.13× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,230.0 | 8,145.0 | 1.13× faster |
| sinh | 1,024 elements | 8,602.0 | 7,584.0 | 1.13× faster |
| arcsin | 1,024 elements | 6,634.5 | 5,838.0 | 1.14× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 91,429.5 | 80,342.0 | 1.14× faster |
| exp | 1,024 elements | 5,342.5 | 4,687.0 | 1.14× faster |
| Arguments: array copy | 512 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 78,001.0 | 68,187.5 | 1.14× faster |
| transpose | 16 × 64 | 399.5 | 348.0 | 1.15× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| log10 | 1,024 elements | 5,996.5 | 5,194.5 | 1.15× faster |
| arctan | 1,024 elements | 5,922.0 | 5,119.5 | 1.16× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 69,928.5 | 60,288.5 | 1.16× faster |
| Output reuse: cos | 512 × 3, float64 | 4,440.0 | 3,795.0 | 1.17× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,000.0 | 1,700.0 | 1.18× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,015.0 | 6,800.0 | 1.18× faster |
| log | 1,024 elements | 5,750.0 | 4,877.0 | 1.18× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,665.8 | 2,246.2 | 1.19× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 56,476.5 | 47,350.0 | 1.19× faster |
| Array method: transpose | 1,024 elements | 242.5 | 199.5 | 1.22× faster |
| Array method: tolist.rows | 3 × 3 float64 | 211.0 | 173.0 | 1.22× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| Array method: reshape | 1,024 elements | 219.2 | 179.1 | 1.22× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,580.0 | 1,280.0 | 1.23× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 120.0 | 1.25× faster |
| Array method: transpose | 3 elements | 243.0 | 194.0 | 1.25× faster |
| Output reuse: log | 512 × 3, float64 | 9,095.0 | 7,170.0 | 1.27× faster |
| Output reuse: log1p | 512 × 3, float64 | 11,865.0 | 9,310.0 | 1.27× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| vector norm: ord=3, axis=0 | 512 elements | 13,570.0 | 10,465.0 | 1.30× faster |
| Arguments: bincount weights | 512 elements | 1,120.0 | 860.0 | 1.30× faster |
| Arguments: asarray copy | 512 × 3, float64 | 170.0 | 130.0 | 1.31× faster |
| Arguments: astype copy | 512 × 3, float64 | 170.0 | 130.0 | 1.31× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 13,565.0 | 10,350.0 | 1.31× faster |
| Output reuse: sin | 512 × 3, float64 | 4,855.0 | 3,670.0 | 1.32× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 120.0 | 1.33× faster |
| Output reuse: trunc | 512 × 3, float64 | 830.0 | 620.0 | 1.34× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 173.5 | 129.5 | 1.34× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,600.0 | 1,900.0 | 1.37× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| Array method: reshape | 3 elements | 220.4 | 159.2 | 1.38× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 3,200.0 | 1.41× faster |
| Output reuse: floor | 512 × 3, float64 | 830.0 | 590.0 | 1.41× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 810.0 | 570.0 | 1.42× faster |
| Output reuse: ceil | 512 × 3, float64 | 810.0 | 560.0 | 1.45× faster |
| float64 | scalar 1,024 | 130.5 | 90.0 | 1.45× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,800.0 | 3,300.0 | 1.45× faster |
| float64 | scalar 3 | 131.5 | 90.0 | 1.46× faster |
| iterable | 3 elements | 124.5 | 85.0 | 1.46× faster |
| pow | 3 elements | 472.7 | 315.4 | 1.50× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,451.9 | 2,301.0 | 1.50× faster |
| power | 3 elements | 472.3 | 314.2 | 1.50× faster |
| sqrt | 1,024 elements | 1,134.8 | 753.3 | 1.51× faster |
| Output reuse: signbit | 512 × 3, float64 | 650.0 | 430.0 | 1.51× faster |
| Output reuse: log2 | 8 × 3, float64 | 580.0 | 380.0 | 1.53× faster |
| Output reuse: sinh | 8 × 3, float64 | 580.0 | 380.0 | 1.53× faster |
| iterable | 1,024 elements | 131.5 | 85.5 | 1.54× faster |
| add | 3 elements | 413.8 | 268.6 | 1.54× faster |
| trunc | 1,024 elements | 763.5 | 492.5 | 1.55× faster |
| Output reuse: expm1 | 8 × 3, float64 | 530.0 | 340.0 | 1.56× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| multiply | 3 elements | 426.7 | 270.7 | 1.58× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,992.9 | 2,523.7 | 1.58× faster |
| sqrt out | 512 elements | 780.0 | 490.0 | 1.59× faster |
| Arguments: empty like shape | 8 × 3, float64 | 410.0 | 255.0 | 1.61× faster |
| Output reuse: arcsin | 8 × 3, float64 | 550.0 | 340.0 | 1.62× faster |
| Array method: ravel | 3 elements | 151.6 | 93.5 | 1.62× faster |
| Output reuse: power | 8 × 3, float64 | 1,080.0 | 665.0 | 1.62× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,900.0 | 2,400.0 | 1.62× faster |
| Array method: ravel | 1,024 elements | 151.8 | 92.7 | 1.64× faster |
| isfinite | 1,024 elements | 767.0 | 466.0 | 1.65× faster |
| ceil | 1,024 elements | 723.6 | 438.7 | 1.65× faster |
| Output reuse: log1p | 8 × 3, float64 | 570.0 | 345.0 | 1.65× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,750.0 | 1,050.0 | 1.67× faster |
| fmin | 1,024 elements | 886.5 | 531.0 | 1.67× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,220.0 | 730.0 | 1.67× faster |
| Output reuse: log10 | 8 × 3, float64 | 510.0 | 305.0 | 1.67× faster |
| nvarray | 3 elements | 187.0 | 110.6 | 1.69× faster |
| minimum | 1,024 elements | 801.1 | 473.1 | 1.69× faster |
| remainder | 3 elements | 460.0 | 271.4 | 1.69× faster |
| Output reuse: divide | 512 × 3, float64 | 1,470.0 | 865.0 | 1.70× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,000.0 | 1.70× faster |
| floor | 1,024 elements | 731.2 | 430.0 | 1.70× faster |
| zeros | 3 elements | 191.4 | 112.3 | 1.70× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,500.0 | 2,050.0 | 1.71× faster |
| mod | 3 elements | 464.5 | 271.8 | 1.71× faster |
| integer abs | 1,024 elements, int64 | 1,050.0 | 612.9 | 1.71× faster |
| subtract | 3 elements | 424.8 | 247.8 | 1.71× faster |
| Output reuse: arctan | 8 × 3, float64 | 515.0 | 300.0 | 1.72× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,885.0 | 15,075.0 | 1.72× faster |
| empty | 3 elements | 183.5 | 106.2 | 1.73× faster |
| linalg.norm | 1,024 elements | 1,485.4 | 858.2 | 1.73× faster |
| maximum | 1,024 elements | 829.6 | 476.3 | 1.74× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| Output reuse: isinf | 512 × 3, float64 | 700.0 | 400.0 | 1.75× faster |
| integer minimum | 1,024 elements, int64 | 892.3 | 509.5 | 1.75× faster |
| Output reuse: clip | 512 × 3, float64 | 2,780.0 | 1,585.0 | 1.75× faster |
| Output reuse: log | 8 × 3, float64 | 510.0 | 290.0 | 1.76× faster |
| Output reuse: exp | 8 × 3, float64 | 510.0 | 290.0 | 1.76× faster |
| negative | 1,024 elements | 683.5 | 387.1 | 1.77× faster |
| fmin.different | 1,024 elements | 876.0 | 495.5 | 1.77× faster |
| Arguments: empty like shape | 512 × 3, float64 | 460.0 | 260.0 | 1.77× faster |
| Array protocol: unpickle | 3 int64 elements | 3,587.3 | 2,026.3 | 1.77× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| integer absolute | 1,024 elements, int64 | 1,113.3 | 623.0 | 1.79× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 26,705.0 | 14,850.0 | 1.80× faster |
| Array protocol: pickle | 1,024 int64 elements | 6,836.6 | 3,797.8 | 1.80× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 26,485.0 | 14,695.0 | 1.80× faster |
| true divide | 1,024 elements | 1,008.9 | 557.0 | 1.81× faster |
| trunc | 3 elements | 408.0 | 225.0 | 1.81× faster |
| Output reuse: isfinite | 512 × 3, float64 | 700.0 | 385.0 | 1.82× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,550.0 | 1,400.0 | 1.82× faster |
| ndim | 1,024 elements | 201.0 | 110.0 | 1.83× faster |
| Output reuse: arccos | 8 × 3, float64 | 530.0 | 290.0 | 1.83× faster |
| size | 3 elements | 235.0 | 128.5 | 1.83× faster |
| ndim | 3 elements | 206.5 | 112.5 | 1.84× faster |
| fmax | 1,024 elements | 948.5 | 516.5 | 1.84× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,900.0 | 1.84× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,900.0 | 1.84× faster |
| divide | 1,024 elements | 1,013.8 | 550.0 | 1.84× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,100.0 | 3,300.0 | 1.85× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 2,000.0 | 1.85× faster |
| Output reuse: tan | 8 × 3, float64 | 500.0 | 270.0 | 1.85× faster |
| fabs | 3 elements | 423.5 | 228.5 | 1.85× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,900.0 | 2,100.0 | 1.86× faster |
| integer divide | 1,024 elements, int64 | 2,768.5 | 1,490.3 | 1.86× faster |
| size | 1,024 elements | 239.5 | 128.5 | 1.86× faster |
| integer true divide | 1,024 elements, int64 | 2,784.7 | 1,493.6 | 1.86× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,600.0 | 850.0 | 1.88× faster |
| 3D vector addition | pre-existing rows | 467.1 | 247.8 | 1.88× faster |
| zeros | 1,024 elements | 345.4 | 183.1 | 1.89× faster |
| logical and | 1,024 elements | 1,554.0 | 819.7 | 1.90× faster |
| abs | 1,024 elements | 724.6 | 381.5 | 1.90× faster |
| absolute | 1,024 elements | 726.9 | 382.7 | 1.90× faster |
| floor divide | 3 elements | 466.6 | 245.2 | 1.90× faster |
| interp.periodic | 1,024 elements | 51,322.5 | 26,952.0 | 1.90× faster |
| empty like | 3 elements | 331.5 | 174.0 | 1.91× faster |
| Output reuse: negative | 512 × 3, float64 | 765.0 | 400.0 | 1.91× faster |
| 2D vector addition | pre-existing rows | 460.4 | 240.6 | 1.91× faster |
| in-place floor divide | 1,024 elements | 2,300.0 | 1,200.0 | 1.92× faster |
| Array method: min | 1,024 elements | 940.7 | 490.1 | 1.92× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,810.4 | 1,461.8 | 1.92× faster |
| expm1 | 3 elements | 422.5 | 219.0 | 1.93× faster |
| Output reuse: degrees | 8 × 3, float64 | 425.0 | 220.0 | 1.93× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| mod | 1,024 elements | 14,562.0 | 7,503.6 | 1.94× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,010.0 | 520.0 | 1.94× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,340.0 | 1,200.0 | 1.95× faster |
| Output reuse: abs | 512 × 3, float64 | 800.0 | 410.0 | 1.95× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,100.0 | 2,100.0 | 1.95× faster |
| arcsinh | 3 elements | 456.0 | 233.5 | 1.95× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,640.0 | 1,350.0 | 1.96× faster |
| isscalar | 1,024 elements | 649.5 | 331.0 | 1.96× faster |
| Array method: max | 1,024 elements | 922.9 | 470.3 | 1.96× faster |
| not equal | 1,024 elements | 718.8 | 365.8 | 1.97× faster |
| normalize | 1,024 elements | 3,155.0 | 1,601.5 | 1.97× faster |
| integer power | 1,024 elements, int64 | 2,241.0 | 1,135.4 | 1.97× faster |
| isscalar | 3 elements | 652.0 | 329.0 | 1.98× faster |
| logical xor | 3 elements | 429.1 | 215.5 | 1.99× faster |
| 2D vector component-wise multiplication | pre-existing rows | 462.3 | 232.1 | 1.99× faster |
| remainder | 1,024 elements | 14,509.0 | 7,265.9 | 2.00× faster |
| integer pow | 1,024 elements, int64 | 2,226.1 | 1,114.6 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,800.0 | 900.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,900.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| Output reuse: square | 8 × 3, float64 | 400.0 | 200.0 | 2.00× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 940.0 | 470.0 | 2.00× faster |
| 3D vector component-wise multiplication | pre-existing rows | 472.7 | 236.2 | 2.00× faster |
| fromiter | 3 elements | 657.0 | 328.0 | 2.00× faster |
| array | 3 elements | 373.4 | 186.4 | 2.00× faster |
| integer add | 3 elements, int64 | 429.9 | 214.0 | 2.01× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,147.2 | 570.5 | 2.01× faster |
| less equal | 1,024 elements | 726.8 | 361.3 | 2.01× faster |
| signbit | 1,024 elements | 736.5 | 365.5 | 2.02× faster |
| nvarray | 1,024 elements | 330.3 | 163.5 | 2.02× faster |
| Output reuse: concatenate | 8 × 3, float64 | 890.0 | 440.0 | 2.02× faster |
| empty | 1,024 elements | 231.9 | 114.5 | 2.03× faster |
| Arguments: fromiter count | 8 Python integers | 750.0 | 370.0 | 2.03× faster |
| frombuffer.writable | 3 elements | 259.5 | 127.5 | 2.04× faster |
| Output reuse: remainder | 512 × 3, float64 | 23,030.0 | 11,315.0 | 2.04× faster |
| 3D vector subtraction | pre-existing rows | 465.8 | 228.8 | 2.04× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,700.0 | 2,300.0 | 2.04× faster |
| Output reuse: radians | 8 × 3, float64 | 430.0 | 210.0 | 2.05× faster |
| left shift | 3 elements | 412.3 | 201.2 | 2.05× faster |
| sin out | 8 elements | 410.0 | 200.0 | 2.05× faster |
| Output reuse: trunc | 8 × 3, float64 | 410.0 | 200.0 | 2.05× faster |
| frombuffer.writable | 1,024 elements | 258.5 | 126.0 | 2.05× faster |
| sinh | 3 elements | 430.0 | 209.5 | 2.05× faster |
| power | 1,024 elements | 17,534.5 | 8,521.1 | 2.06× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,300.0 | 1,600.0 | 2.06× faster |
| log2 | 3 elements | 428.0 | 207.5 | 2.06× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,000.0 | 9,200.0 | 2.07× faster |
| multiply | 1,024 elements | 801.5 | 387.7 | 2.07× faster |
| 2D vector subtraction | pre-existing rows | 473.0 | 228.2 | 2.07× faster |
| Array protocol: pickle | 3 int64 elements | 5,791.3 | 2,791.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,400.0 | 2,600.0 | 2.08× faster |
| rint | 3 elements | 403.0 | 194.0 | 2.08× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,310.0 | 630.0 | 2.08× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,500.0 | 1,200.0 | 2.08× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,375.0 | 2,580.0 | 2.08× faster |
| right shift | 3 elements | 415.0 | 198.9 | 2.09× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,100.0 | 3,400.0 | 2.09× faster |
| arcsin | 3 elements | 425.5 | 203.5 | 2.09× faster |
| logical or | 3 elements | 419.0 | 200.2 | 2.09× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,100.0 | 2,900.0 | 2.10× faster |
| pow | 1,024 elements | 17,583.5 | 8,351.7 | 2.11× faster |
| exp | 3 elements | 409.5 | 194.5 | 2.11× faster |
| equal | 1,024 elements | 709.4 | 336.7 | 2.11× faster |
| log1p | 3 elements | 413.0 | 195.0 | 2.12× faster |
| integer operator.power | 1,024 elements, int64 | 2,330.8 | 1,100.1 | 2.12× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 427.3 | 201.4 | 2.12× faster |
| arctan2 | 1,024 elements | 13,577.0 | 6,393.6 | 2.12× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,700.0 | 800.0 | 2.12× faster |
| square | 3 elements | 432.5 | 203.5 | 2.13× faster |
| integer multiply | 3 elements, int64 | 443.2 | 208.4 | 2.13× faster |
| Array method: astype | 1,024 elements | 1,065.1 | 500.6 | 2.13× faster |
| Output reuse: sin | 8 × 3, float64 | 470.0 | 220.0 | 2.14× faster |
| Output reuse: cos | 8 × 3, float64 | 470.0 | 220.0 | 2.14× faster |
| arctan | 3 elements | 404.5 | 189.0 | 2.14× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,300.0 | 3,400.0 | 2.15× faster |
| less | 1,024 elements | 718.1 | 334.1 | 2.15× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 2,000.0 | 2.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,600.0 | 2,600.0 | 2.15× faster |
| Output reuse: rint | 512 × 3, float64 | 840.0 | 390.0 | 2.15× faster |
| subtract | 1,024 elements | 818.3 | 378.9 | 2.16× faster |
| log | 3 elements | 404.5 | 187.0 | 2.16× faster |
| greater | 1,024 elements | 724.5 | 334.7 | 2.16× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,500.0 | 3,000.0 | 2.17× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,500.0 | 9,000.0 | 2.17× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,600.0 | 9,500.0 | 2.17× faster |
| deg2rad | 3 elements | 375.2 | 173.0 | 2.17× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,200.0 | 4,700.0 | 2.17× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,800.0 | 9,100.0 | 2.18× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,400.0 | 3,400.0 | 2.18× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,700.0 | 2.18× faster |
| Arguments: transpose axes | 8 × 3, float64 | 480.0 | 220.0 | 2.18× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,550.0 | 3,000.0 | 2.18× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,750.0 | 800.0 | 2.19× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,600.0 | 2.19× faster |
| Output reuse: square | 512 × 3, float64 | 810.0 | 370.0 | 2.19× faster |
| greater equal | 1,024 elements | 727.9 | 332.4 | 2.19× faster |
| integer maximum | 1,024 elements, int64 | 829.3 | 378.4 | 2.19× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,700.0 | 2,600.0 | 2.19× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,535.0 | 700.0 | 2.19× faster |
| radians | 3 elements | 377.2 | 172.0 | 2.19× faster |
| integer subtract | 3 elements, int64 | 434.7 | 198.2 | 2.19× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,800.0 | 3,100.0 | 2.19× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,100.0 | 4,600.0 | 2.20× faster |
| rad2deg | 3 elements | 378.8 | 172.4 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,150.0 | 8,250.0 | 2.20× faster |
| Array method: flatten | 3 elements | 302.5 | 137.3 | 2.20× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,500.0 | 3,400.0 | 2.21× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,550.0 | 8,400.0 | 2.21× faster |
| log10 | 3 elements | 423.0 | 191.5 | 2.21× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,460.0 | 660.0 | 2.21× faster |
| integer floor divide | 3 elements, int64 | 452.7 | 204.6 | 2.21× faster |
| Arguments: transpose axes | 512 × 3, float64 | 510.0 | 230.0 | 2.22× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 7,100.0 | 3,200.0 | 2.22× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,550.0 | 1,600.0 | 2.22× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 2,000.0 | 900.0 | 2.22× faster |
| where(condition): 1d | 8 elements | 400.0 | 180.0 | 2.22× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,490.0 | 670.0 | 2.22× faster |
| bitwise xor | 3 elements | 409.9 | 184.3 | 2.22× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 580.0 | 260.0 | 2.23× faster |
| argmax | 1,024 elements | 1,262.0 | 565.0 | 2.23× faster |
| arctan2 | 3 elements | 450.6 | 201.2 | 2.24× faster |
| empty like | 1,024 elements | 378.0 | 168.5 | 2.24× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,620.0 | 720.0 | 2.25× faster |
| degrees | 3 elements | 384.5 | 170.8 | 2.25× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,850.0 | 8,800.0 | 2.26× faster |
| where(condition): 1d | 512 elements | 1,940.0 | 860.0 | 2.26× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,500.0 | 4,650.0 | 2.26× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 610.0 | 270.0 | 2.26× faster |
| Array method: copy | 3 elements | 307.1 | 135.8 | 2.26× faster |
| integer operator.add | 3 elements, int64 | 471.4 | 208.4 | 2.26× faster |
| nanmax | 1,024 elements, finite/NaN | 3,259.0 | 1,440.5 | 2.26× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,020.0 | 450.0 | 2.27× faster |
| Output reuse: greater | 512 × 3, float64 | 930.0 | 410.0 | 2.27× faster |
| integer power | 3 elements, int64 | 428.5 | 188.7 | 2.27× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 500.0 | 220.0 | 2.27× faster |
| Output reuse: greater equal | 512 × 3, float64 | 910.0 | 400.0 | 2.27× faster |
| Output reuse: isnan | 512 × 3, float64 | 660.0 | 290.0 | 2.28× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,350.0 | 8,500.0 | 2.28× faster |
| frombuffer | 3 elements | 275.5 | 121.0 | 2.28× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 10,250.0 | 4,500.0 | 2.28× faster |
| integer greater | 1,024 elements, int64 | 819.8 | 359.3 | 2.28× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,050.0 | 460.0 | 2.28× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,920.0 | 840.0 | 2.29× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 27,350.0 | 11,950.0 | 2.29× faster |
| Output reuse: rint | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| Output reuse: invert | 8 × 3, int64 | 390.0 | 170.0 | 2.29× faster |
| copysign | 3 elements | 442.5 | 192.5 | 2.30× faster |
| cumprod | 1,024 elements | 5,185.8 | 2,255.2 | 2.30× faster |
| nanmin | 1,024 elements, finite/NaN | 3,284.5 | 1,428.0 | 2.30× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 27,400.0 | 11,900.0 | 2.30× faster |
| Output reuse: amax | 512 × 3, float64 | 15,755.0 | 6,840.0 | 2.30× faster |
| Output reuse: logical not | 8 × 3, float64 | 415.0 | 180.0 | 2.31× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 6,000.0 | 2,600.0 | 2.31× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 6,000.0 | 2,600.0 | 2.31× faster |
| frombuffer | 1,024 elements | 280.5 | 121.5 | 2.31× faster |
| bitwise and | 3 elements | 424.7 | 183.8 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| isinf | 1,024 elements | 784.0 | 338.5 | 2.32× faster |
| integer greater equal | 1,024 elements, int64 | 840.1 | 362.7 | 2.32× faster |
| sqrt out | 8 elements | 395.0 | 170.0 | 2.32× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 300.0 | 2.33× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 490.0 | 210.0 | 2.33× faster |
| Output reuse: sign | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| Output reuse: isnan | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 27,800.0 | 11,900.0 | 2.34× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 27,800.0 | 11,900.0 | 2.34× faster |
| integer mod | 1,024 elements, int64 | 8,362.1 | 3,579.2 | 2.34× faster |
| integer less equal | 1,024 elements, int64 | 851.7 | 364.3 | 2.34× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,750.0 | 1,600.0 | 2.34× faster |
| dot | 1,024 elements | 827.0 | 352.8 | 2.34× faster |
| integer remainder | 1,024 elements, int64 | 8,396.2 | 3,575.0 | 2.35× faster |
| integer mod | 3 elements, int64 | 457.4 | 194.7 | 2.35× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,715.0 | 730.0 | 2.35× faster |
| Output reuse: less equal | 512 × 3, float64 | 940.0 | 400.0 | 2.35× faster |
| matmul | 1,024 elements | 1,090.2 | 463.5 | 2.35× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,000.0 | 1,700.0 | 2.35× faster |
| Output reuse: signbit | 8 × 3, float64 | 400.0 | 170.0 | 2.35× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,366.7 | 3,548.1 | 2.36× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,675.0 | 710.0 | 2.36× faster |
| integer equal | 3 elements, int64 | 432.4 | 183.1 | 2.36× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,820.0 | 770.0 | 2.36× faster |
| column stack | 1,024 elements | 3,502.5 | 1,481.0 | 2.36× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 27,200.0 | 11,500.0 | 2.37× faster |
| where(condition): 2d | 8 × 2 | 710.0 | 300.0 | 2.37× faster |
| floor | 3 elements | 384.2 | 162.3 | 2.37× faster |
| bitwise or | 3 elements | 435.7 | 183.7 | 2.37× faster |
| concatenate | 3 elements | 796.0 | 335.5 | 2.37× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,850.0 | 2.38× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 5,000.0 | 2,100.0 | 2.38× faster |
| integer pow | 3 elements, int64 | 449.8 | 188.9 | 2.38× faster |
| integer less | 1,024 elements, int64 | 850.5 | 356.7 | 2.38× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,800.0 | 2.39× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 2,050.0 | 2.39× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,800.0 | 11,200.0 | 2.39× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 26,800.0 | 11,200.0 | 2.39× faster |
| Output reuse: ptp | 512 × 3, float64 | 31,535.0 | 13,175.0 | 2.39× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,900.0 | 3,300.0 | 2.39× faster |
| integer remainder | 3 elements, int64 | 460.7 | 192.4 | 2.39× faster |
| where(condition): 2d | 512 × 2 | 6,470.0 | 2,700.0 | 2.40× faster |
| count nonzero | 3 elements | 302.0 | 126.0 | 2.40× faster |
| floor divide | 1,024 elements | 14,598.0 | 6,088.1 | 2.40× faster |
| rint | 1,024 elements | 791.5 | 330.0 | 2.40× faster |
| integer greater equal | 3 elements, int64 | 437.5 | 182.4 | 2.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,400.0 | 1,000.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,600.0 | 1,500.0 | 2.40× faster |
| equal | 3 elements | 425.0 | 176.9 | 2.40× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,850.0 | 1,600.0 | 2.41× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,060.0 | 440.0 | 2.41× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,700.0 | 2.41× faster |
| Output reuse: negative | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| Output reuse: isfinite | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| greater | 3 elements | 426.8 | 176.8 | 2.41× faster |
| integer not equal | 3 elements, int64 | 442.5 | 183.3 | 2.41× faster |
| greater equal | 3 elements | 426.0 | 176.4 | 2.41× faster |
| not equal | 3 elements | 432.7 | 179.0 | 2.42× faster |
| isfinite | 3 elements | 438.0 | 181.0 | 2.42× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,600.0 | 1,900.0 | 2.42× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,600.0 | 1,900.0 | 2.42× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,600.0 | 1,900.0 | 2.42× faster |
| hypot | 3 elements | 417.5 | 172.4 | 2.42× faster |
| ceil | 3 elements | 393.9 | 162.6 | 2.42× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 700.0 | 2.43× faster |
| 3D vector component-wise division | pre-existing rows | 466.7 | 192.1 | 2.43× faster |
| logical and | 3 elements | 417.3 | 171.6 | 2.43× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,600.0 | 2,300.0 | 2.43× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 27,300.0 | 11,200.0 | 2.44× faster |
| less equal | 3 elements | 427.1 | 175.2 | 2.44× faster |
| integer negative | 1,024 elements, int64 | 745.3 | 305.1 | 2.44× faster |
| around.decimals | 3 elements | 2,588.5 | 1,059.0 | 2.44× faster |
| Arguments: stack dtype | 512 × 3, float64 | 5,430.0 | 2,220.0 | 2.45× faster |
| 2D vector component-wise division | pre-existing rows | 457.3 | 186.8 | 2.45× faster |
| inner | 1,024 elements | 1,056.5 | 429.5 | 2.46× faster |
| less | 3 elements | 437.3 | 177.4 | 2.47× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,700.0 | 2.47× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,700.0 | 2.47× faster |
| Arguments: astype dtype | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| Output reuse: abs | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,700.0 | 1,900.0 | 2.47× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,700.0 | 1,900.0 | 2.47× faster |
| integer less | 3 elements, int64 | 446.5 | 180.2 | 2.48× faster |
| nonzero | 3 elements | 581.5 | 234.5 | 2.48× faster |
| logical or | 1,024 elements | 1,613.7 | 650.1 | 2.48× faster |
| integer greater | 3 elements, int64 | 443.2 | 178.4 | 2.48× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,330.0 | 1,340.0 | 2.49× faster |
| signbit | 3 elements | 433.5 | 174.0 | 2.49× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,520.0 | 610.0 | 2.49× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 800.0 | 2.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,750.0 | 700.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 750.0 | 300.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 750.0 | 300.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 200.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 500.0 | 200.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 200.0 | 2.50× faster |
| in-place power | 3 elements | 500.0 | 200.0 | 2.50× faster |
| reshape | 1,024 elements | 717.0 | 286.5 | 2.50× faster |
| Output reuse: add | 512 × 3, float64 | 1,180.0 | 470.0 | 2.51× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,350.0 | 2.52× faster |
| integer less equal | 3 elements, int64 | 458.6 | 181.8 | 2.52× faster |
| Array method: astype | 3 elements | 406.5 | 161.0 | 2.52× faster |
| operator.left shift | 3 elements | 478.4 | 189.2 | 2.53× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,700.0 | 2.53× faster |
| round.decimals | 3 elements | 2,678.0 | 1,057.0 | 2.53× faster |
| isnan | 3 elements | 442.5 | 174.5 | 2.54× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,600.0 | 2,600.0 | 2.54× faster |
| integer equal | 1,024 elements, int64 | 789.6 | 310.7 | 2.54× faster |
| integer not equal | 1,024 elements, int64 | 789.6 | 310.6 | 2.54× faster |
| isinf | 3 elements | 438.5 | 172.0 | 2.55× faster |
| transpose | 1 × 3 | 396.5 | 155.5 | 2.55× faster |
| Output reuse: amin | 512 × 3, float64 | 15,695.0 | 6,155.0 | 2.55× faster |
| minimum | 3 elements | 430.8 | 168.8 | 2.55× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,000.0 | 4,700.0 | 2.55× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 21,200.0 | 8,300.0 | 2.55× faster |
| operator.right shift | 3 elements | 481.5 | 188.5 | 2.55× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,900.0 | 2,700.0 | 2.56× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,800.0 | 2.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,300.0 | 900.0 | 2.56× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,300.0 | 900.0 | 2.56× faster |
| integer operator.multiply | 3 elements, int64 | 492.0 | 192.4 | 2.56× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,600.0 | 2.56× faster |
| Output reuse: positive | 8 × 3, float64 | 410.0 | 160.0 | 2.56× faster |
| Output reuse: sqrt | 8 × 3, float64 | 410.0 | 160.0 | 2.56× faster |
| Output reuse: floor | 8 × 3, float64 | 410.0 | 160.0 | 2.56× faster |
| Output reuse: ceil | 8 × 3, float64 | 410.0 | 160.0 | 2.56× faster |
| Arguments: searchsorted right | 512 elements | 1,090.0 | 425.0 | 2.56× faster |
| sin | 3 elements | 374.3 | 145.9 | 2.57× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,900.0 | 7,350.0 | 2.57× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,900.0 | 1,900.0 | 2.58× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,900.0 | 8,100.0 | 2.58× faster |
| Output reuse: not equal | 512 × 3, float64 | 930.0 | 360.0 | 2.58× faster |
| logical not | 1,024 elements | 1,176.8 | 453.6 | 2.59× faster |
| arccos | 3 elements | 398.0 | 153.4 | 2.59× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,500.0 | 2.60× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,300.0 | 500.0 | 2.60× faster |
| operator.divmod | 3 elements | 1,290.4 | 496.2 | 2.60× faster |
| squeeze | 1 × 16 × 64 | 381.0 | 146.5 | 2.60× faster |
| tan | 3 elements | 383.9 | 147.5 | 2.60× faster |
| maximum | 3 elements | 430.1 | 165.2 | 2.60× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 12,500.0 | 4,800.0 | 2.60× faster |
| bitwise invert | 3 elements | 382.9 | 147.0 | 2.60× faster |
| operator.floordiv | 3 elements | 498.7 | 191.4 | 2.61× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,800.0 | 2.61× faster |
| indices | 32 × 32 | 4,019.5 | 1,536.5 | 2.62× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,500.0 | 2,100.0 | 2.62× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,500.0 | 2,100.0 | 2.62× faster |
| squared length | 1,024 elements | 887.4 | 338.8 | 2.62× faster |
| bitwise not | 3 elements | 394.6 | 150.5 | 2.62× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 4,200.0 | 1,600.0 | 2.62× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 4,200.0 | 1,600.0 | 2.62× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 2,100.0 | 800.0 | 2.62× faster |
| result type | 1,024 elements | 214.5 | 81.7 | 2.63× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,350.0 | 10,000.0 | 2.63× faster |
| unravel index | 3 elements | 930.5 | 353.0 | 2.64× faster |
| result type | 3 elements | 214.6 | 81.4 | 2.64× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,000.0 | 7,200.0 | 2.64× faster |
| Output reuse: equal | 512 × 3, float64 | 950.0 | 360.0 | 2.64× faster |
| operator.matmul | 1,024 elements | 1,058.5 | 401.0 | 2.64× faster |
| atleast 1d | 3 elements | 302.0 | 114.0 | 2.65× faster |
| integer operator.subtract | 3 elements, int64 | 490.2 | 184.9 | 2.65× faster |
| atleast 1d | 1,024 elements | 301.0 | 113.5 | 2.65× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,010.0 | 380.0 | 2.66× faster |
| integer positive | 3 elements, int64 | 390.7 | 146.7 | 2.66× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,730.0 | 1,400.0 | 2.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,800.0 | 1,800.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 4,000.0 | 1,500.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| Output reuse: less | 512 × 3, float64 | 960.0 | 360.0 | 2.67× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,430.0 | 1,660.0 | 2.67× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 27,250.0 | 10,200.0 | 2.67× faster |
| logical xor | 1,024 elements | 2,072.8 | 775.6 | 2.67× faster |
| shape | 1,024 elements | 228.5 | 85.5 | 2.67× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 1,900.0 | 2.68× faster |
| Output reuse: sign | 512 × 3, float64 | 1,530.0 | 570.0 | 2.68× faster |
| invert | 3 elements | 382.6 | 142.5 | 2.68× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 3,330.0 | 1,240.0 | 2.69× faster |
| shape | 3 elements | 231.0 | 86.0 | 2.69× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 4,300.0 | 1,600.0 | 2.69× faster |
| fmin | 3 elements | 454.5 | 169.0 | 2.69× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,260.0 | 840.0 | 2.69× faster |
| integer operator.greater equal | 1,024 elements, int64 | 890.4 | 330.9 | 2.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,500.0 | 1,300.0 | 2.69× faster |
| sign | 3 elements | 401.0 | 148.9 | 2.69× faster |
| copy | 3 elements | 566.0 | 210.0 | 2.70× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 1,150.0 | 2.70× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,400.0 | 2,000.0 | 2.70× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,350.0 | 500.0 | 2.70× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 438.0 | 162.0 | 2.70× faster |
| integer operator.less | 1,024 elements, int64 | 913.3 | 337.4 | 2.71× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,700.0 | 2,100.0 | 2.71× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 700.0 | 2.71× faster |
| Arguments: tobytes order | 8 × 3, float64 | 435.0 | 160.0 | 2.72× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,400.0 | 7,500.0 | 2.72× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 27,200.0 | 10,000.0 | 2.72× faster |
| integer maximum | 3 elements, int64 | 441.2 | 162.1 | 2.72× faster |
| diagonal | 32 × 32 | 693.0 | 254.5 | 2.72× faster |
| fmax | 3 elements | 483.5 | 177.5 | 2.72× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 27,250.0 | 10,000.0 | 2.72× faster |
| integer negative | 3 elements, int64 | 402.6 | 147.7 | 2.73× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,450.0 | 7,500.0 | 2.73× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 1,650.0 | 2.73× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 655.0 | 240.0 | 2.73× faster |
| cos | 3 elements | 393.1 | 144.0 | 2.73× faster |
| atleast 2d | 1,024 elements | 554.5 | 203.0 | 2.73× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 2,050.0 | 2.73× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,120.0 | 410.0 | 2.73× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,650.0 | 1,700.0 | 2.74× faster |
| atleast 2d | 3 elements | 554.0 | 202.5 | 2.74× faster |
| positive | 3 elements | 383.8 | 140.2 | 2.74× faster |
| integer operator.negative | 1,024 elements, int64 | 762.8 | 278.6 | 2.74× faster |
| operator.xor | 3 elements | 478.8 | 174.6 | 2.74× faster |
| integer operator.greater | 1,024 elements, int64 | 904.4 | 329.7 | 2.74× faster |
| integer divmod | 3 elements, int64 | 1,212.2 | 441.2 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,800.0 | 3,200.0 | 2.75× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,600.0 | 2.75× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,600.0 | 2.75× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,600.0 | 2.75× faster |
| in-place floor divide | 3 elements | 1,100.0 | 400.0 | 2.75× faster |
| integer abs | 3 elements, int64 | 390.7 | 141.8 | 2.76× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,200.0 | 6,600.0 | 2.76× faster |
| Arguments: interp period | 512 elements | 21,215.0 | 7,690.0 | 2.76× faster |
| interp.unordered | 1,024 elements | 42,715.5 | 15,481.0 | 2.76× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,380.0 | 500.0 | 2.76× faster |
| integer minimum | 3 elements, int64 | 438.6 | 158.9 | 2.76× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,700.0 | 1,700.0 | 2.76× faster |
| integer operator.power | 3 elements, int64 | 470.9 | 170.3 | 2.77× faster |
| reshape | 3 elements | 740.0 | 267.5 | 2.77× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,500.0 | 900.0 | 2.78× faster |
| integer operator.less equal | 1,024 elements, int64 | 940.9 | 338.3 | 2.78× faster |
| integer operator.remainder | 3 elements, int64 | 500.2 | 179.8 | 2.78× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,350.0 | 5,500.0 | 2.79× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,150.0 | 6,500.0 | 2.79× faster |
| integer operator.bitwise or | 3 elements, int64 | 491.9 | 176.1 | 2.79× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,750.0 | 1,700.0 | 2.79× faster |
| Array method: flatten | 1,024 elements | 568.7 | 203.4 | 2.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,400.0 | 500.0 | 2.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,300.0 | 2,250.0 | 2.80× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,400.0 | 500.0 | 2.80× faster |
| integer absolute | 3 elements, int64 | 400.7 | 142.7 | 2.81× faster |
| Output reuse: isinf | 8 × 3, float64 | 450.0 | 160.0 | 2.81× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 26,500.0 | 9,400.0 | 2.82× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,800.0 | 1,700.0 | 2.82× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 600.0 | 2.83× faster |
| Array method: copy | 1,024 elements | 569.6 | 201.0 | 2.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,400.0 | 1,900.0 | 2.84× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,400.0 | 1,900.0 | 2.84× faster |
| add | 1,024 elements | 784.5 | 275.9 | 2.84× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,505.0 | 880.0 | 2.85× faster |
| divide | 3 elements | 402.8 | 141.5 | 2.85× faster |
| diagonal | 1 × 3 | 707.5 | 248.5 | 2.85× faster |
| integer operator.bitwise and | 3 elements, int64 | 493.2 | 172.9 | 2.85× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 700.0 | 2.86× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,230.0 | 780.0 | 2.86× faster |
| true divide | 3 elements | 406.2 | 141.9 | 2.86× faster |
| Arguments: bincount weights | 8 elements | 630.0 | 220.0 | 2.86× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,500.0 | 2.87× faster |
| Output reuse: fabs | 8 × 3, float64 | 430.0 | 150.0 | 2.87× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,700.0 | 9,300.0 | 2.87× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,900.0 | 1,700.0 | 2.88× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,900.0 | 1,700.0 | 2.88× faster |
| squared distance | 1,024 elements | 1,932.1 | 669.2 | 2.89× faster |
| variable-count repeat | 512 elements, int64, reversed | 16,900.0 | 5,850.0 | 2.89× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,800.0 | 2.89× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,500.0 | 1,900.0 | 2.89× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,500.0 | 1,900.0 | 2.89× faster |
| variable-count repeat | 512 elements, float64, reversed | 16,800.0 | 5,800.0 | 2.90× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,350.0 | 1,500.0 | 2.90× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,450.0 | 500.0 | 2.90× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 27,050.0 | 9,300.0 | 2.91× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 990.0 | 340.0 | 2.91× faster |
| Output reuse: fmax | 8 × 3, float64 | 670.0 | 230.0 | 2.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,750.0 | 600.0 | 2.92× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,750.0 | 600.0 | 2.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,200.0 | 2.92× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 700.0 | 240.0 | 2.92× faster |
| Array protocol: contains | 1,024 int64 elements | 2,244.1 | 769.2 | 2.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,400.0 | 1,500.0 | 2.93× faster |
| integer operator.not equal | 3 elements, int64 | 468.3 | 159.6 | 2.93× faster |
| square | 1,024 elements | 813.5 | 277.0 | 2.94× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,350.0 | 800.0 | 2.94× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,000.0 | 1,700.0 | 2.94× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,795.0 | 950.0 | 2.94× faster |
| integer operator.greater | 3 elements, int64 | 467.9 | 158.9 | 2.94× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,600.0 | 1,900.0 | 2.95× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,600.0 | 1,900.0 | 2.95× faster |
| Output reuse: add | 8 × 3, float64 | 650.0 | 220.0 | 2.95× faster |
| linspace: dtype=float64 | 512 samples | 6,130.0 | 2,070.0 | 2.96× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,950.0 | 9,100.0 | 2.96× faster |
| integer operator.not equal | 1,024 elements, int64 | 848.4 | 286.4 | 2.96× faster |
| integer operator.less equal | 3 elements, int64 | 496.7 | 167.5 | 2.97× faster |
| integer subtract | 1,024 elements, int64 | 1,141.7 | 384.7 | 2.97× faster |
| integer operator.greater equal | 3 elements, int64 | 473.9 | 159.5 | 2.97× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 12,500.0 | 4,200.0 | 2.98× faster |
| random.rand | 1,024 elements | 7,222.0 | 2,420.5 | 2.98× faster |
| sqrt | 3 elements | 374.7 | 125.4 | 2.99× faster |
| integer operator.equal | 1,024 elements, int64 | 837.9 | 280.4 | 2.99× faster |
| isnan | 1,024 elements | 768.5 | 257.0 | 2.99× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,850.0 | 5,300.0 | 2.99× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,200.0 | 400.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,400.0 | 1,800.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 1,800.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,700.0 | 1,900.0 | 3.00× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,400.0 | 1,800.0 | 3.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 1,500.0 | 3.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 1,400.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| in-place power | 1,024 elements | 1,200.0 | 400.0 | 3.00× faster |
| Output reuse: fmin | 8 × 3, float64 | 690.0 | 230.0 | 3.00× faster |
| integer operator.less | 3 elements, int64 | 494.8 | 164.5 | 3.01× faster |
| flip | 1,024 elements | 466.5 | 154.5 | 3.02× faster |
| absolute | 3 elements | 395.8 | 131.0 | 3.02× faster |
| diff | 3 elements | 1,984.0 | 656.5 | 3.02× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,496.2 | 494.0 | 3.03× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,650.0 | 3.03× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,700.0 | 1,550.0 | 3.03× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,163.0 | 382.2 | 3.04× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 700.0 | 230.0 | 3.04× faster |
| abs | 3 elements | 398.3 | 130.7 | 3.05× faster |
| negative | 3 elements | 396.2 | 129.7 | 3.05× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.0 | 1,800.0 | 3.06× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,500.0 | 1,800.0 | 3.06× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,600.0 | 1,500.0 | 3.07× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 1,500.0 | 3.07× faster |
| Output reuse: clip | 8 × 3, float64 | 1,935.0 | 630.0 | 3.07× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,185.0 | 1,360.0 | 3.08× faster |
| column stack | 3 elements | 2,202.5 | 715.0 | 3.08× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,550.0 | 1,800.0 | 3.08× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,700.0 | 1,200.0 | 3.08× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,960.0 | 960.0 | 3.08× faster |
| bincount | 3 elements | 479.5 | 155.5 | 3.08× faster |
| array equal | 3 elements | 1,497.0 | 485.0 | 3.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,950.0 | 1,600.0 | 3.09× faster |
| 3D vector absolute value | pre-existing rows | 395.5 | 127.8 | 3.09× faster |
| Output reuse: divide | 8 × 3, float64 | 650.0 | 210.0 | 3.10× faster |
| argmin | 1,024 elements | 1,302.0 | 420.5 | 3.10× faster |
| 2D vector absolute value | pre-existing rows | 393.7 | 127.0 | 3.10× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,550.0 | 500.0 | 3.10× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,200.0 | 2,000.0 | 3.10× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,550.0 | 500.0 | 3.10× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,550.0 | 500.0 | 3.10× faster |
| logical not | 3 elements | 386.2 | 124.5 | 3.10× faster |
| Output reuse: cumprod | 512 × 3, float64 | 6,875.0 | 2,210.0 | 3.11× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,600.0 | 1,800.0 | 3.11× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 450.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,050.0 | 1,300.0 | 3.12× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,300.0 | 1,700.0 | 3.12× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,300.0 | 1,700.0 | 3.12× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 5,000.0 | 1,600.0 | 3.12× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 5,000.0 | 1,600.0 | 3.12× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,600.0 | 3.12× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,600.0 | 3.12× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,700.0 | 1,500.0 | 3.13× faster |
| Array method: prod | 1,024 elements | 1,836.5 | 585.5 | 3.14× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,600.0 | 2,100.0 | 3.14× faster |
| Output reuse: subtract | 8 × 3, float64 | 660.0 | 210.0 | 3.14× faster |
| array equiv | 3 elements | 1,965.0 | 625.0 | 3.14× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,350.0 | 1,700.0 | 3.15× faster |
| Arguments: index range | 512 × 3, float64 | 27,805.0 | 8,820.0 | 3.15× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,300.0 | 3.15× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,100.0 | 1,300.0 | 3.15× faster |
| fmin.different | 3 elements | 443.5 | 140.5 | 3.16× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 1,900.0 | 3.16× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,950.0 | 2,200.0 | 3.16× faster |
| Output reuse: argmin | 8 × 3, float64 | 980.0 | 310.0 | 3.16× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,700.0 | 1,800.0 | 3.17× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,800.0 | 1,200.0 | 3.17× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,600.0 | 3,030.0 | 3.17× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,000.0 | 630.0 | 3.17× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,430.0 | 1,080.0 | 3.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,400.0 | 1,700.0 | 3.18× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,700.0 | 3.18× faster |
| frombuffer.offset | 3 elements | 581.5 | 183.0 | 3.18× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,320.0 | 730.0 | 3.18× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,100.0 | 3.18× faster |
| where | 1,024 elements | 2,346.7 | 737.5 | 3.18× faster |
| integer operator.negative | 3 elements, int64 | 430.4 | 135.1 | 3.19× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 5,100.0 | 1,600.0 | 3.19× faster |
| Output reuse: argmax | 8 × 3, float64 | 990.0 | 310.0 | 3.19× faster |
| integer operator.invert | 3 elements, int64 | 409.7 | 128.2 | 3.20× faster |
| flip | 3 elements | 494.0 | 154.5 | 3.20× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,000.0 | 1,250.0 | 3.20× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,600.0 | 500.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,850.0 | 4,000.0 | 3.21× faster |
| concatenate | 1,024 elements | 1,571.0 | 489.0 | 3.21× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,800.0 | 1,800.0 | 3.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,800.0 | 1,800.0 | 3.22× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,800.0 | 1,800.0 | 3.22× faster |
| squeeze | 1 × 3 | 369.0 | 114.5 | 3.22× faster |
| bool | scalar 3 | 282.0 | 87.5 | 3.22× faster |
| arange | 3 elements | 452.0 | 140.1 | 3.23× faster |
| bitwise or | 1,024 elements | 1,088.7 | 337.3 | 3.23× faster |
| Array method: prod | 3 elements | 737.0 | 228.0 | 3.23× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,500.0 | 1,700.0 | 3.24× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,500.0 | 1,700.0 | 3.24× faster |
| around.decimals | 1,024 elements | 4,125.5 | 1,274.0 | 3.24× faster |
| bitwise xor | 1,024 elements | 1,084.2 | 334.5 | 3.24× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,780.0 | 2,090.0 | 3.24× faster |
| operator.divmod | 1,024 elements | 9,475.9 | 2,919.0 | 3.25× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,500.0 | 460.0 | 3.26× faster |
| frombuffer.offset | 1,024 elements | 562.5 | 172.5 | 3.26× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,550.0 | 1,700.0 | 3.26× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,900.0 | 1,500.0 | 3.27× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,450.0 | 750.0 | 3.27× faster |
| Arguments: fromiter count | 512 Python integers | 8,755.0 | 2,680.0 | 3.27× faster |
| bitwise and | 1,024 elements | 1,106.4 | 338.2 | 3.27× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 550.0 | 3.27× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,600.0 | 1,100.0 | 3.27× faster |
| Output reuse: multiply | 8 × 3, float64 | 655.0 | 200.0 | 3.27× faster |
| linspace: retstep=True | 512 samples | 5,610.0 | 1,710.0 | 3.28× faster |
| Output reuse: copysign | 8 × 3, float64 | 690.0 | 210.0 | 3.29× faster |
| diag | 3 elements | 1,155.0 | 351.0 | 3.29× faster |
| unique: return counts | 512 elements | 13,580.0 | 4,125.0 | 3.29× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,600.0 | 1,700.0 | 3.29× faster |
| divmod | 1,024 elements | 14,024.0 | 4,256.9 | 3.29× faster |
| bool | scalar 1,024 | 285.0 | 86.5 | 3.29× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,450.0 | 440.0 | 3.30× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,890.0 | 1,180.0 | 3.30× faster |
| count nonzero | 1,024 elements | 1,027.0 | 311.5 | 3.30× faster |
| 3D vector unary plus | pre-existing rows | 413.3 | 125.3 | 3.30× faster |
| fliplr | 3 elements | 402.5 | 122.0 | 3.30× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,650.0 | 500.0 | 3.30× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,650.0 | 500.0 | 3.30× faster |
| copy | 1,024 elements | 875.0 | 264.5 | 3.31× faster |
| integer divmod | 1,024 elements, int64 | 9,479.2 | 2,862.2 | 3.31× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 1,600.0 | 3.31× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,300.0 | 1,600.0 | 3.31× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,300.0 | 1,900.0 | 3.32× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,650.0 | 1,100.0 | 3.32× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,100.0 | 4,550.0 | 3.32× faster |
| Output reuse: positive | 512 × 3, float64 | 930.0 | 280.0 | 3.32× faster |
| moveaxis | 1 × 3 | 2,336.0 | 703.0 | 3.32× faster |
| 2D vector unary plus | pre-existing rows | 414.4 | 124.6 | 3.33× faster |
| linspace: dtype=int64 | 512 samples | 7,890.0 | 2,370.0 | 3.33× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 899.3 | 270.0 | 3.33× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,000.0 | 1,500.0 | 3.33× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,500.0 | 1,950.0 | 3.33× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,000.0 | 3,900.0 | 3.33× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,000.0 | 4,200.0 | 3.33× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,300.0 | 390.0 | 3.33× faster |
| array equal | 1,024 elements | 2,179.5 | 652.5 | 3.34× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,270.0 | 380.0 | 3.34× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,700.0 | 3,200.0 | 3.34× faster |
| moveaxis | 16 × 64 | 2,374.5 | 710.0 | 3.34× faster |
| integer operator.equal | 3 elements, int64 | 487.8 | 145.7 | 3.35× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,750.0 | 1,120.0 | 3.35× faster |
| integer operator.positive | 3 elements, int64 | 430.1 | 128.4 | 3.35× faster |
| Array method: min | 3 elements | 697.8 | 208.3 | 3.35× faster |
| fliplr | 1,024 elements | 402.0 | 120.0 | 3.35× faster |
| linspace: dtype=bool | 512 samples | 7,405.0 | 2,210.0 | 3.35× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,700.0 | 1,700.0 | 3.35× faster |
| isclose | 1,024 elements | 19,218.0 | 5,728.5 | 3.35× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,100.0 | 4,200.0 | 3.36× faster |
| integer operator.absolute | 3 elements, int64 | 424.5 | 126.4 | 3.36× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,480.0 | 440.0 | 3.36× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,400.0 | 1,900.0 | 3.37× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,670.0 | 790.0 | 3.38× faster |
| round.decimals | 1,024 elements | 4,228.5 | 1,250.0 | 3.38× faster |
| sort | 3 elements, non-monotonic | 1,015.0 | 300.0 | 3.38× faster |
| Array method: sum | 1,024 elements | 974.4 | 287.8 | 3.39× faster |
| eye | 32 × 32 | 1,645.5 | 485.5 | 3.39× faster |
| 2D vector addition | indexed row, tuple as right operand | 969.5 | 285.9 | 3.39× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 500.0 | 3.40× faster |
| Output reuse: minimum | 8 × 3, float64 | 680.0 | 200.0 | 3.40× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 680.0 | 200.0 | 3.40× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,530.0 | 450.0 | 3.40× faster |
| Output reuse: invert | 512 × 3, int64 | 1,190.0 | 350.0 | 3.40× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,600.0 | 3,700.0 | 3.41× faster |
| 2D vector addition | indexed row, tuple as left operand | 934.2 | 274.2 | 3.41× faster |
| array equiv | 1,024 elements | 2,715.5 | 796.5 | 3.41× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,100.0 | 1,200.0 | 3.42× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 939.3 | 274.6 | 3.42× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,800.0 | 1,400.0 | 3.43× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,130.0 | 620.0 | 3.44× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,445.0 | 420.0 | 3.44× faster |
| Array method: all | 1,024 elements | 2,733.6 | 793.7 | 3.44× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,900.0 | 2,000.0 | 3.45× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,070.0 | 600.0 | 3.45× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,800.0 | 1,100.0 | 3.45× faster |
| fromiter | 1,024 elements | 18,020.0 | 5,201.0 | 3.46× faster |
| vecdot | 1,024 elements | 975.5 | 281.5 | 3.47× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 1,500.0 | 3.47× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,600.0 | 1,900.0 | 3.47× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 960.6 | 276.3 | 3.48× faster |
| diag | 32 elements | 1,538.0 | 441.0 | 3.49× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,300.0 | 4,100.0 | 3.49× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 977.4 | 280.2 | 3.49× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,850.0 | 1,100.0 | 3.50× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 1,400.0 | 3.50× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,900.0 | 1,400.0 | 3.50× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,000.0 | 4,000.0 | 3.50× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 400.0 | 3.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 400.0 | 3.50× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 400.0 | 3.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,100.0 | 600.0 | 3.50× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 369.5 | 105.5 | 3.50× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,980.0 | 850.0 | 3.51× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,630.0 | 750.0 | 3.51× faster |
| random.uniform | 1,024 elements | 9,340.5 | 2,663.5 | 3.51× faster |
| integer floor divide | 1,024 elements, int64 | 8,187.1 | 2,333.9 | 3.51× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,000.0 | 3,700.0 | 3.51× faster |
| ix  | 1,024 elements | 2,123.9 | 604.1 | 3.52× faster |
| vstack | 3 elements | 2,408.5 | 684.5 | 3.52× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,400.0 | 2,100.0 | 3.52× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 6,000.0 | 1,700.0 | 3.53× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,300.0 | 1,500.0 | 3.53× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,300.0 | 1,500.0 | 3.53× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,500.0 | 4,100.0 | 3.54× faster |
| Array method: max | 3 elements | 721.7 | 203.8 | 3.54× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 976.9 | 275.7 | 3.54× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| Output reuse: maximum | 8 × 3, float64 | 675.0 | 190.0 | 3.55× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 987.5 | 277.8 | 3.55× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,400.0 | 1,800.0 | 3.56× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,400.0 | 1,800.0 | 3.56× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,400.0 | 1,800.0 | 3.56× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,280.0 | 360.0 | 3.56× faster |
| ix  | 3 elements | 2,103.3 | 591.2 | 3.56× faster |
| operator.floordiv | 1,024 elements | 8,257.0 | 2,319.8 | 3.56× faster |
| integer multiply | 1,024 elements, int64 | 1,188.5 | 333.8 | 3.56× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,002.6 | 281.3 | 3.56× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,000.0 | 4,200.0 | 3.57× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,500.0 | 700.0 | 3.57× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,032.7 | 288.6 | 3.58× faster |
| Output reuse: not equal | 8 × 3, float64 | 680.0 | 190.0 | 3.58× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 956.8 | 267.3 | 3.58× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,900.0 | 3,600.0 | 3.58× faster |
| Array protocol: reversed | 1,024 int64 elements | 32,106.0 | 8,946.6 | 3.59× faster |
| 3D vector addition | indexed row, tuple as left operand | 999.0 | 277.8 | 3.60× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,400.0 | 1,500.0 | 3.60× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,600.0 | 3,500.0 | 3.60× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,400.0 | 1,500.0 | 3.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| Output reuse: equal | 8 × 3, float64 | 685.0 | 190.0 | 3.61× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,500.0 | 1,800.0 | 3.61× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,011.6 | 280.1 | 3.61× faster |
| Output reuse: stack | 8 × 3, float64 | 2,500.0 | 690.0 | 3.62× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 1,017.6 | 280.8 | 3.62× faster |
| Output reuse: cumsum | 512 × 3, float64 | 7,140.0 | 1,970.0 | 3.62× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| random.rand | 3 elements | 707.0 | 195.0 | 3.63× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,445.0 | 950.0 | 3.63× faster |
| ptp | 1,024 elements | 2,967.0 | 815.5 | 3.64× faster |
| allclose | 1,024 elements | 21,099.5 | 5,797.5 | 3.64× faster |
| linspace: endpoint=False | 512 samples | 5,060.0 | 1,390.0 | 3.64× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,200.0 | 1,700.0 | 3.65× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,000.0 | 4,100.0 | 3.66× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 998.6 | 272.8 | 3.66× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,500.0 | 1,500.0 | 3.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 600.0 | 3.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,500.0 | 1,500.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| cumsum | 1,024 elements | 4,320.5 | 1,177.0 | 3.67× faster |
| vstack | 1,024 elements | 3,442.5 | 933.0 | 3.69× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,800.0 | 1,300.0 | 3.69× faster |
| Arguments: index range | 8 × 3, float64 | 2,440.0 | 660.0 | 3.70× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,550.0 | 1,500.0 | 3.70× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,056.8 | 285.2 | 3.71× faster |
| distance | 1,024 elements | 2,706.5 | 730.0 | 3.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,600.0 | 700.0 | 3.71× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,300.0 | 350.0 | 3.71× faster |
| intp | scalar 3 | 309.5 | 83.0 | 3.73× faster |
| copysign | 1,024 elements | 2,674.5 | 717.0 | 3.73× faster |
| flatnonzero | 3 elements | 1,175.0 | 315.0 | 3.73× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 1,500.0 | 3.73× faster |
| int64 | scalar 3 | 308.0 | 82.5 | 3.73× faster |
| broadcast arrays | 3 elements | 1,271.5 | 340.5 | 3.73× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,400.0 | 910.0 | 3.74× faster |
| Output reuse: greater | 8 × 3, float64 | 710.0 | 190.0 | 3.74× faster |
| Arguments: take clip | 8 × 3, float64 | 1,160.0 | 310.0 | 3.74× faster |
| operator.xor | 1,024 elements | 1,236.8 | 330.1 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,200.0 | 320.0 | 3.75× faster |
| integer add | 1,024 elements, int64 | 1,186.6 | 316.4 | 3.75× faster |
| invert | 1,024 elements | 1,019.4 | 271.8 | 3.75× faster |
| intp | scalar 1,024 | 319.0 | 85.0 | 3.75× faster |
| int64 | scalar 1,024 | 311.5 | 83.0 | 3.75× faster |
| outer | 1,024 elements | 16,522.0 | 4,396.5 | 3.76× faster |
| bitwise not | 1,024 elements | 1,020.5 | 271.1 | 3.76× faster |
| 3D vector negation | pre-existing rows | 426.0 | 112.8 | 3.78× faster |
| sign | 1,024 elements | 1,640.2 | 434.3 | 3.78× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 10,200.0 | 2,700.0 | 3.78× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,800.0 | 1,800.0 | 3.78× faster |
| broadcast arrays | 1,024 elements | 1,268.0 | 335.5 | 3.78× faster |
| amin | 1,024 elements | 1,562.5 | 412.4 | 3.79× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,450.0 | 1,700.0 | 3.79× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,860.0 | 490.0 | 3.80× faster |
| bincount | 1,024 elements | 1,537.5 | 405.0 | 3.80× faster |
| Output reuse: sum | 512 × 3, float64 | 6,950.0 | 1,830.0 | 3.80× faster |
| bitwise invert | 1,024 elements | 1,067.6 | 281.1 | 3.80× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,700.0 | 1,500.0 | 3.80× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,900.0 | 500.0 | 3.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,900.0 | 500.0 | 3.80× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,900.0 | 500.0 | 3.80× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 2,100.0 | 550.0 | 3.82× faster |
| 2D vector negation | pre-existing rows | 431.1 | 112.5 | 3.83× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 1,800.0 | 3.83× faster |
| Output reuse: less | 8 × 3, float64 | 690.0 | 180.0 | 3.83× faster |
| Output reuse: less equal | 8 × 3, float64 | 690.0 | 180.0 | 3.83× faster |
| Output reuse: greater equal | 8 × 3, float64 | 690.0 | 180.0 | 3.83× faster |
| take | 3 elements | 982.0 | 256.0 | 3.84× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,200.0 | 2,650.0 | 3.85× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,400.0 | 2,700.0 | 3.85× faster |
| unique: return index | 512 elements | 15,975.0 | 4,145.0 | 3.85× faster |
| rollaxis | 1 × 3 | 726.5 | 188.5 | 3.85× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,700.0 | 700.0 | 3.86× faster |
| trace | 32 × 32 | 1,275.5 | 330.5 | 3.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 750.0 | 3.87× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,800.0 | 1,500.0 | 3.87× faster |
| eye | 2 × 2 | 1,430.5 | 369.5 | 3.87× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,200.0 | 3,150.0 | 3.87× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,620.0 | 675.0 | 3.88× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 3,460.0 | 890.0 | 3.89× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,000.0 | 1,800.0 | 3.89× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,500.0 | 2,700.0 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,000.0 | 1,800.0 | 3.89× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,000.0 | 1,800.0 | 3.89× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,750.0 | 450.0 | 3.89× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,286.9 | 330.8 | 3.89× faster |
| stack | 1,024 elements | 3,157.7 | 810.9 | 3.89× faster |
| Array protocol: iter | 1,024 int64 elements | 33,018.0 | 8,466.9 | 3.90× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,800.0 | 2,000.0 | 3.90× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,222.8 | 313.1 | 3.91× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,500.0 | 3,200.0 | 3.91× faster |
| integer operator.add | 1,024 elements, int64 | 1,177.3 | 301.1 | 3.91× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,700.0 | 3,500.0 | 3.91× faster |
| Array method: any | 3 elements | 1,556.5 | 397.5 | 3.92× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,350.0 | 600.0 | 3.92× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,700.0 | 1,200.0 | 3.92× faster |
| arange | 1,024 elements | 811.6 | 206.8 | 3.92× faster |
| Output reuse: round | 512 × 3, float64 | 1,610.0 | 410.0 | 3.93× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,500.0 | 1,400.0 | 3.93× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,750.0 | 700.0 | 3.93× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,750.0 | 3,500.0 | 3.93× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,500.0 | 1,400.0 | 3.93× faster |
| Arguments: searchsorted right | 8 elements | 1,100.0 | 280.0 | 3.93× faster |
| positive | 1,024 elements | 816.6 | 207.8 | 3.93× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,200.0 | 3,100.0 | 3.94× faster |
| divmod | 3 elements | 1,213.1 | 308.1 | 3.94× faster |
| clip | 1,024 elements | 2,756.8 | 700.1 | 3.94× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,305.0 | 331.0 | 3.94× faster |
| amax | 1,024 elements | 1,575.3 | 399.5 | 3.94× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 750.0 | 190.0 | 3.95× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,270.0 | 320.0 | 3.97× faster |
| Array protocol: iter | 3 int64 elements | 616.7 | 155.2 | 3.97× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,610.0 | 1,160.0 | 3.97× faster |
| diff | 1,024 elements | 2,785.5 | 698.0 | 3.99× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,430.0 | 1,110.0 | 3.99× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,710.0 | 1,430.0 | 3.99× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,800.0 | 1,700.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,800.0 | 1,700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,800.0 | 1,700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,600.0 | 1,400.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,600.0 | 3,400.0 | 4.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,800.0 | 3,450.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 450.0 | 4.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 1,500.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,400.0 | 1,600.0 | 4.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 2,000.0 | 500.0 | 4.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 2,000.0 | 500.0 | 4.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 2,000.0 | 500.0 | 4.00× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| in-place left shift | 1,024 elements | 1,600.0 | 400.0 | 4.00× faster |
| in-place right shift | 1,024 elements | 2,000.0 | 500.0 | 4.00× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,800.0 | 450.0 | 4.00× faster |
| Output reuse: right shift | 8 × 3, int64 | 720.0 | 180.0 | 4.00× faster |
| trace | 1 × 3 | 1,203.5 | 300.5 | 4.00× faster |
| 2D vector addition | existing row, tuple as right operand | 771.4 | 192.2 | 4.01× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,690.0 | 420.0 | 4.02× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,050.0 | 1,250.0 | 4.04× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,200.0 | 5,000.0 | 4.04× faster |
| rollaxis | 16 × 64 | 728.0 | 180.0 | 4.04× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 21,450.0 | 5,300.0 | 4.05× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,700.0 | 420.0 | 4.05× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,300.0 | 1,800.0 | 4.06× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 810.5 | 199.4 | 4.06× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,700.0 | 1,400.0 | 4.07× faster |
| Arguments: reshape copy | 512 × 3, float64 | 2,120.0 | 520.0 | 4.08× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,750.0 | 1,900.0 | 4.08× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,900.0 | 1,200.0 | 4.08× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,250.0 | 3,000.0 | 4.08× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,450.0 | 600.0 | 4.08× faster |
| cross | 1,024 × 3 | 27,573.5 | 6,741.1 | 4.09× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,550.0 | 1,600.0 | 4.09× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,300.0 | 3,000.0 | 4.10× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,750.0 | 1,400.0 | 4.11× faster |
| 3D vector subtraction | existing row, tuple as left operand | 829.8 | 202.0 | 4.11× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 740.0 | 180.0 | 4.11× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 740.0 | 180.0 | 4.11× faster |
| 3D vector addition | existing row, tuple as left operand | 813.5 | 197.8 | 4.11× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,000.0 | 1,700.0 | 4.12× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 769.3 | 186.7 | 4.12× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 19,800.0 | 4,800.0 | 4.12× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,650.0 | 400.0 | 4.12× faster |
| 3D vector addition | existing row, tuple as right operand | 814.7 | 197.5 | 4.13× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 14,155.0 | 3,430.0 | 4.13× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,100.0 | 750.0 | 4.13× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,000.0 | 2,900.0 | 4.14× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,900.0 | 700.0 | 4.14× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,550.0 | 3,500.0 | 4.16× faster |
| identity | 2 × 2 | 1,712.5 | 411.5 | 4.16× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,700.0 | 1,850.0 | 4.16× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,000.0 | 1,200.0 | 4.17× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,000.0 | 1,200.0 | 4.17× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,500.0 | 1,800.0 | 4.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 20,000.0 | 4,800.0 | 4.17× faster |
| Output reuse: left shift | 8 × 3, int64 | 750.0 | 180.0 | 4.17× faster |
| 2D vector subtraction | existing row, tuple as right operand | 770.5 | 184.8 | 4.17× faster |
| integer operator.invert | 1,024 elements, int64 | 1,081.2 | 259.3 | 4.17× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,710.0 | 410.0 | 4.17× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,100.0 | 1,700.0 | 4.18× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,220.0 | 770.0 | 4.18× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,645.0 | 1,110.0 | 4.18× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 21,400.0 | 5,100.0 | 4.20× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,200.0 | 1,000.0 | 4.20× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,260.0 | 300.0 | 4.20× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 811.5 | 192.9 | 4.21× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,560.0 | 370.0 | 4.22× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 772.0 | 183.1 | 4.22× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,900.0 | 450.0 | 4.22× faster |
| Output reuse: hypot | 8 × 3, float64 | 760.0 | 180.0 | 4.22× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 22,400.0 | 5,300.0 | 4.23× faster |
| isneginf | 1,024 elements | 2,862.0 | 674.5 | 4.24× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 400.0 | 4.25× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 400.0 | 4.25× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 400.0 | 4.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 400.0 | 4.25× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 400.0 | 4.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 400.0 | 4.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 400.0 | 4.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 400.0 | 4.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 400.0 | 4.25× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 400.0 | 4.25× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,700.0 | 400.0 | 4.25× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| identity | 32 × 32 | 2,249.5 | 529.0 | 4.25× faster |
| 2D vector addition | existing row, tuple as left operand | 774.6 | 181.0 | 4.28× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,370.0 | 320.0 | 4.28× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,370.0 | 320.0 | 4.28× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 804.7 | 187.8 | 4.28× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 350.0 | 4.29× faster |
| full | 3 elements | 858.5 | 200.0 | 4.29× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 783.7 | 182.5 | 4.29× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,300.0 | 1,000.0 | 4.30× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,185.0 | 1,670.0 | 4.30× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 650.0 | 4.31× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,650.0 | 3,400.0 | 4.31× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 766.2 | 177.3 | 4.32× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,800.0 | 3,400.0 | 4.35× faster |
| 2D vector subtraction | existing row, tuple as left operand | 798.4 | 183.4 | 4.35× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,570.0 | 360.0 | 4.36× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,750.0 | 400.0 | 4.38× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 3,500.0 | 800.0 | 4.38× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,200.0 | 2,100.0 | 4.38× faster |
| expand dims | 1,024 elements | 1,443.5 | 328.5 | 4.39× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,200.0 | 500.0 | 4.40× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,100.0 | 250.0 | 4.40× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,925.0 | 2,480.0 | 4.41× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,730.0 | 845.0 | 4.41× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,300.0 | 1,200.0 | 4.42× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,370.0 | 310.0 | 4.42× faster |
| 3D vector subtraction | existing row, tuple as right operand | 837.8 | 189.4 | 4.42× faster |
| Arguments: take clip | 512 × 3, float64 | 6,260.0 | 1,415.0 | 4.42× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,050.0 | 3,400.0 | 4.43× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,330.0 | 1,430.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,100.0 | 700.0 | 4.43× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 3,100.0 | 700.0 | 4.43× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 923.0 | 208.1 | 4.44× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,000.0 | 900.0 | 4.44× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,450.0 | 1,000.0 | 4.45× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 802.9 | 180.3 | 4.45× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,300.0 | 5,000.0 | 4.46× faster |
| stack | 3 elements | 2,338.5 | 524.2 | 4.46× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,650.0 | 5,300.0 | 4.46× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,350.0 | 750.0 | 4.47× faster |
| full like | 3 elements | 1,153.0 | 258.0 | 4.47× faster |
| expand dims | 3 elements | 1,446.5 | 323.5 | 4.47× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,400.0 | 5,000.0 | 4.48× faster |
| determinant | 32 × 32 | 10,968.0 | 2,439.2 | 4.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,300.0 | 1,400.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,300.0 | 1,400.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,300.0 | 1,400.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,400.0 | 5,200.0 | 4.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 400.0 | 4.50× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,050.0 | 900.0 | 4.50× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,800.0 | 400.0 | 4.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,800.0 | 400.0 | 4.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 200.0 | 4.50× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,420.0 | 1,420.0 | 4.52× faster |
| ravel multi index | 3 elements | 1,200.0 | 265.0 | 4.53× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,550.0 | 5,200.0 | 4.53× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,800.0 | 1,500.0 | 4.53× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,760.0 | 1,050.0 | 4.53× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,600.0 | 5,200.0 | 4.54× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,600.0 | 5,200.0 | 4.54× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,900.0 | 1,300.0 | 4.54× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,000.0 | 1,100.0 | 4.55× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,370.0 | 520.0 | 4.56× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,800.0 | 5,000.0 | 4.56× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| rad2deg | 1,024 elements | 1,998.4 | 437.0 | 4.57× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 23,350.0 | 5,100.0 | 4.58× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,150.0 | 4,400.0 | 4.58× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,500.0 | 1,200.0 | 4.58× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,150.0 | 5,050.0 | 4.58× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,850.0 | 5,200.0 | 4.59× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,800.0 | 1,700.0 | 4.59× faster |
| meshgrid | two 32-element vectors | 13,269.0 | 2,891.5 | 4.59× faster |
| integer divide | 3 elements, int64 | 1,069.2 | 232.6 | 4.60× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 1,500.0 | 4.60× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,000.0 | 4.60× faster |
| integer true divide | 3 elements, int64 | 1,055.5 | 229.4 | 4.60× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 19,800.0 | 4,300.0 | 4.60× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,320.0 | 720.0 | 4.61× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,700.0 | 2,100.0 | 4.62× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 24,100.0 | 5,200.0 | 4.63× faster |
| searchsorted | 1,024 elements | 15,490.5 | 3,342.0 | 4.64× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 10,200.0 | 2,200.0 | 4.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 6,500.0 | 1,400.0 | 4.64× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,720.0 | 370.0 | 4.65× faster |
| prod | 1,024 elements | 2,612.0 | 560.5 | 4.66× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,900.0 | 4,900.0 | 4.67× faster |
| vecdot | 3 elements | 921.5 | 197.0 | 4.68× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,150.0 | 1,100.0 | 4.68× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,150.0 | 1,100.0 | 4.68× faster |
| degrees | 1,024 elements | 2,012.7 | 429.0 | 4.69× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,645.0 | 350.0 | 4.70× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| all | 1,024 elements | 3,366.8 | 712.3 | 4.73× faster |
| interp.unordered | 3 elements | 960.0 | 203.0 | 4.73× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,700.0 | 4,800.0 | 4.73× faster |
| linalg.det | 32 × 32 | 11,424.5 | 2,415.3 | 4.73× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,100.0 | 1,500.0 | 4.73× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,050.0 | 1,700.0 | 4.74× faster |
| repeat | 3 elements | 962.0 | 203.0 | 4.74× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,300.0 | 4,900.0 | 4.76× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 9,670.0 | 2,030.0 | 4.76× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 650.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,200.0 | 1,300.0 | 4.77× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 650.0 | 4.77× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,200.0 | 1,300.0 | 4.77× faster |
| broadcast shapes | 3 elements | 1,331.5 | 279.0 | 4.77× faster |
| broadcast shapes | 1,024 elements | 1,318.0 | 276.0 | 4.78× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,300.0 | 900.0 | 4.78× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,450.0 | 1,350.0 | 4.78× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,250.0 | 680.0 | 4.78× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 5,800.0 | 1,200.0 | 4.83× faster |
| flatnonzero | 1,024 elements | 4,991.0 | 1,032.0 | 4.84× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,300.0 | 1,300.0 | 4.85× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,300.0 | 1,300.0 | 4.85× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,800.0 | 1,400.0 | 4.86× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 7,300.0 | 1,500.0 | 4.87× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,850.0 | 4,900.0 | 4.87× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,800.0 | 1,600.0 | 4.88× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,900.0 | 800.0 | 4.88× faster |
| interp | 3 elements | 1,034.0 | 212.0 | 4.88× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,000.0 | 4,300.0 | 4.88× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,790.0 | 570.0 | 4.89× faster |
| nonzero | 1,024 elements | 4,643.0 | 947.5 | 4.90× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,400.0 | 1,300.0 | 4.92× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,400.0 | 1,300.0 | 4.92× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,400.0 | 1,300.0 | 4.92× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,400.0 | 1,300.0 | 4.92× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,900.0 | 1,400.0 | 4.93× faster |
| Output reuse: std | 512 × 3, float64 | 29,215.0 | 5,920.0 | 4.93× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,080.0 | 420.0 | 4.95× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,080.0 | 420.0 | 4.95× faster |
| full | 1,024 elements | 1,191.5 | 240.5 | 4.95× faster |
| broadcast to | 1,024 elements | 2,341.5 | 472.5 | 4.96× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,450.0 | 1,300.0 | 4.96× faster |
| around | 1,024 elements | 1,670.0 | 336.5 | 4.96× faster |
| full like | 1,024 elements | 1,496.5 | 301.5 | 4.96× faster |
| broadcast to | 3 elements | 2,288.5 | 460.0 | 4.97× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 20,400.0 | 4,100.0 | 4.98× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,500.0 | 1,300.0 | 5.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,500.0 | 900.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 300.0 | 5.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 300.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| in-place mod | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise and | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise or | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place left shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place right shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| Arguments: prod dtype | 512 × 3, float64 | 8,710.0 | 1,730.0 | 5.03× faster |
| integer positive | 1,024 elements, int64 | 1,079.8 | 214.1 | 5.04× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,350.0 | 1,450.0 | 5.07× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,100.0 | 1,400.0 | 5.07× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,600.0 | 1,300.0 | 5.08× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,050.0 | 600.0 | 5.08× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,600.0 | 1,100.0 | 5.09× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 7,630.0 | 1,495.0 | 5.10× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,600.0 | 900.0 | 5.11× faster |
| Output reuse: stack | 512 × 3, float64 | 7,570.0 | 1,480.0 | 5.11× faster |
| searchsorted | 3 elements | 996.5 | 194.0 | 5.14× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,200.0 | 1,200.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| round | 1,024 elements | 1,586.1 | 306.6 | 5.17× faster |
| Array method: mean | 1,024 elements | 2,662.0 | 514.0 | 5.18× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,270.0 | 630.0 | 5.19× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,400.0 | 1,800.0 | 5.22× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,400.0 | 1,800.0 | 5.22× faster |
| Array protocol: repr | 1,024 int64 elements | 31,943.5 | 6,115.3 | 5.22× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 13,600.0 | 2,600.0 | 5.23× faster |
| Output reuse: radians | 512 × 3, float64 | 2,620.0 | 500.0 | 5.24× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,700.0 | 1,850.0 | 5.24× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,300.0 | 1,200.0 | 5.25× faster |
| matmul | 3 elements | 972.6 | 184.9 | 5.26× faster |
| Arguments: std correction | 512 × 3, float64 | 29,810.0 | 5,660.0 | 5.27× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 21,600.0 | 4,100.0 | 5.27× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 550.0 | 5.27× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,800.0 | 1,100.0 | 5.27× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,700.0 | 700.0 | 5.29× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,110.0 | 210.0 | 5.29× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,300.0 | 1,000.0 | 5.30× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,300.0 | 1,000.0 | 5.30× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,300.0 | 1,000.0 | 5.30× faster |
| integer operator.positive | 1,024 elements, int64 | 1,063.9 | 200.5 | 5.31× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,405.0 | 640.0 | 5.32× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,340.0 | 5,700.0 | 5.32× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,600.0 | 1,800.0 | 5.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 300.0 | 5.33× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 14,400.0 | 2,700.0 | 5.33× faster |
| in-place bitwise and | 1,024 elements | 1,600.0 | 300.0 | 5.33× faster |
| in-place bitwise or | 1,024 elements | 1,600.0 | 300.0 | 5.33× faster |
| in-place bitwise xor | 1,024 elements | 1,600.0 | 300.0 | 5.33× faster |
| hstack | 1,024 elements | 2,456.4 | 459.3 | 5.35× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,900.0 | 1,100.0 | 5.36× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 10,585.0 | 1,970.0 | 5.37× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,300.0 | 800.0 | 5.38× faster |
| Output reuse: var | 512 × 3, float64 | 28,240.0 | 5,245.0 | 5.38× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,000.0 | 1,300.0 | 5.38× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| isposinf | 1,024 elements | 3,521.5 | 647.5 | 5.44× faster |
| hypot | 1,024 elements | 5,207.3 | 956.9 | 5.44× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 10,290.0 | 1,890.0 | 5.44× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,660.0 | 670.0 | 5.46× faster |
| fabs | 1,024 elements | 2,709.5 | 496.0 | 5.46× faster |
| argmax | 3 elements | 1,007.0 | 183.5 | 5.49× faster |
| right shift | 1,024 elements | 1,843.1 | 335.8 | 5.49× faster |
| Arguments: std dtype | 512 × 3, float64 | 31,560.0 | 5,750.0 | 5.49× faster |
| Arguments: index memoryview | 512 × 3, float64 | 8,235.0 | 1,500.0 | 5.49× faster |
| Output reuse: prod | 512 × 3, float64 | 6,510.0 | 1,185.0 | 5.49× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,500.0 | 1,000.0 | 5.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 2,200.0 | 5.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,500.0 | 1,000.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,100.0 | 200.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,100.0 | 200.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,100.0 | 200.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,100.0 | 200.0 | 5.50× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 20,400.0 | 3,700.0 | 5.51× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,370.0 | 790.0 | 5.53× faster |
| where | 3 elements | 1,076.4 | 193.9 | 5.55× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 13,350.0 | 2,400.0 | 5.56× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,670.0 | 480.0 | 5.56× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,900.0 | 700.0 | 5.57× faster |
| Array method: sum | 3 elements | 645.7 | 115.8 | 5.58× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,940.0 | 5,180.0 | 5.59× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,350.0 | 4,000.0 | 5.59× faster |
| Arguments: var correction | 512 × 3, float64 | 28,220.0 | 5,050.0 | 5.59× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,550.0 | 810.0 | 5.62× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,500.0 | 800.0 | 5.62× faster |
| integer operator.true divide | 3 elements, int64 | 1,111.1 | 197.2 | 5.63× faster |
| sum | 1,024 elements | 1,672.6 | 296.3 | 5.64× faster |
| sum function: out | 8 × 4 × 3, float64 | 3,200.0 | 565.0 | 5.66× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 20,400.0 | 3,600.0 | 5.67× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,700.0 | 300.0 | 5.67× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,700.0 | 300.0 | 5.67× faster |
| Output reuse: round | 8 × 3, float64 | 1,020.0 | 180.0 | 5.67× faster |
| random.randint | 1,024 elements | 12,338.5 | 2,175.0 | 5.67× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 14,800.0 | 2,600.0 | 5.69× faster |
| interp | 1,024 elements | 7,846.5 | 1,377.5 | 5.70× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,850.0 | 500.0 | 5.70× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 22,800.0 | 4,000.0 | 5.70× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,335.0 | 760.0 | 5.70× faster |
| Output reuse: mean | 512 × 3, float64 | 10,590.0 | 1,850.0 | 5.72× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,325.0 | 2,130.0 | 5.79× faster |
| around | 3 elements | 1,112.5 | 192.0 | 5.79× faster |
| argmin | 3 elements | 1,086.5 | 187.5 | 5.79× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 15,100.0 | 2,600.0 | 5.81× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,300.0 | 1,600.0 | 5.81× faster |
| meshgrid | two 3-element vectors | 11,699.0 | 2,006.0 | 5.83× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 15,200.0 | 2,600.0 | 5.85× faster |
| Output reuse: copysign | 512 × 3, float64 | 3,640.0 | 620.0 | 5.87× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,400.0 | 1,600.0 | 5.88× faster |
| left shift | 1,024 elements | 1,600.0 | 271.8 | 5.89× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,300.0 | 900.0 | 5.89× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 15,900.0 | 2,700.0 | 5.89× faster |
| argsort | 3 elements, non-monotonic | 1,253.0 | 212.5 | 5.90× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,950.0 | 500.0 | 5.90× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,950.0 | 500.0 | 5.90× faster |
| integer operator.matmul | 3 elements, int64 | 977.1 | 165.1 | 5.92× faster |
| split | 1,024 elements | 7,404.5 | 1,250.5 | 5.92× faster |
| array split | 1,024 elements | 6,652.5 | 1,117.5 | 5.95× faster |
| take | 1,024 elements | 4,488.0 | 753.0 | 5.96× faster |
| 2D vector cross product | pre-existing rows | 478.3 | 80.2 | 5.96× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 15,600.0 | 2,600.0 | 6.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,800.0 | 300.0 | 6.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,400.0 | 900.0 | 6.00× faster |
| Arguments: var dtype | 512 × 3, float64 | 30,410.0 | 5,060.0 | 6.01× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,505.0 | 3,235.0 | 6.03× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,700.0 | 1,600.0 | 6.06× faster |
| Arguments: unique equal nan | 512 elements | 15,040.0 | 2,480.0 | 6.06× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,600.0 | 2,900.0 | 6.07× faster |
| split | 3 elements | 6,423.0 | 1,057.0 | 6.08× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 75,395.0 | 12,400.0 | 6.08× faster |
| Output reuse: divmod | 512 × 3, float64 | 21,735.0 | 3,570.0 | 6.09× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,785.0 | 950.0 | 6.09× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,922.0 | 3,417.0 | 6.12× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 25,750.0 | 4,200.0 | 6.13× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,100.0 | 3,600.0 | 6.14× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,990.0 | 975.0 | 6.14× faster |
| zeros like: dtype=bool | 8 elements | 1,230.0 | 200.0 | 6.15× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,800.0 | 2,700.0 | 6.22× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,200.0 | 2,900.0 | 6.28× faster |
| array split | 3 elements | 5,830.5 | 929.0 | 6.28× faster |
| Output reuse: hypot | 512 × 3, float64 | 7,550.0 | 1,200.0 | 6.29× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,480.0 | 710.0 | 6.31× faster |
| ravel multi index | 1,024 elements | 6,269.5 | 992.5 | 6.32× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,365.0 | 3,065.0 | 6.32× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,700.0 | 900.0 | 6.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,900.0 | 300.0 | 6.33× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 28,065.0 | 4,400.0 | 6.38× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,510.0 | 550.0 | 6.38× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 73,265.0 | 11,480.0 | 6.38× faster |
| array | 1,024 elements | 36,462.0 | 5,697.2 | 6.40× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,600.0 | 1,500.0 | 6.40× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 62,970.0 | 9,820.0 | 6.41× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 25,332.5 | 3,939.5 | 6.43× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,800.0 | 900.0 | 6.44× faster |
| radians | 1,024 elements | 1,991.8 | 306.5 | 6.50× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 5,850.0 | 900.0 | 6.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,600.0 | 400.0 | 6.50× faster |
| Array method: mean | 3 elements | 2,231.0 | 342.5 | 6.51× faster |
| operator.right shift | 1,024 elements | 2,170.8 | 332.0 | 6.54× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,350.0 | 2,800.0 | 6.55× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 69,470.0 | 10,590.0 | 6.56× faster |
| zeros like: dtype=float | 8 elements | 1,250.0 | 190.0 | 6.58× faster |
| Output reuse: floor divide | 512 × 3, float64 | 23,670.0 | 3,595.0 | 6.58× faster |
| zeros like: dtype=bool | 512 elements | 1,320.0 | 200.0 | 6.60× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,560.0 | 690.0 | 6.61× faster |
| argwhere | 1,024 elements | 7,322.6 | 1,108.0 | 6.61× faster |
| operator.left shift | 1,024 elements | 1,778.1 | 268.3 | 6.63× faster |
| zeros like: dtype=int | 8 elements | 1,260.0 | 190.0 | 6.63× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 7,295.0 | 1,100.0 | 6.63× faster |
| unique with inverse indices | 512 elements, int64, reversed | 28,200.0 | 4,250.0 | 6.64× faster |
| Output reuse: argmin | 512 × 3, float64 | 5,870.0 | 880.0 | 6.67× faster |
| Arguments: argsort descending | 512 × 3, float64 | 13,810.0 | 2,070.0 | 6.67× faster |
| deg2rad | 1,024 elements | 2,000.6 | 299.5 | 6.68× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,130.0 | 465.0 | 6.73× faster |
| Output reuse: amin | 8 × 3, float64 | 2,290.0 | 340.0 | 6.74× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 10,800.0 | 1,600.0 | 6.75× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 800.0 | 6.75× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 4,120.0 | 610.0 | 6.75× faster |
| Arguments: sort descending | 512 × 3, float64 | 14,080.0 | 2,080.0 | 6.77× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,130.0 | 460.0 | 6.80× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 19,800.0 | 2,900.0 | 6.83× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,470.0 | 360.0 | 6.86× faster |
| ones | 1,024 elements | 1,237.7 | 180.2 | 6.87× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,750.0 | 400.0 | 6.88× faster |
| nansum | 1,024 elements, finite/NaN | 10,173.0 | 1,471.5 | 6.91× faster |
| Array method: any | 1,024 elements | 2,771.0 | 400.0 | 6.93× faster |
| unique: return index, return counts, return inverse | 512 elements | 32,285.0 | 4,660.0 | 6.93× faster |
| Array method: all | 3 elements | 1,468.8 | 211.4 | 6.95× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,300.0 | 1,050.0 | 6.95× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 18,100.0 | 2,600.0 | 6.96× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 23,000.0 | 3,300.0 | 6.97× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,280.0 | 900.0 | 6.98× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 19,035.0 | 2,720.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,200.0 | 600.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| zeros like: dtype=int | 512 elements | 1,470.0 | 210.0 | 7.00× faster |
| zeros like: dtype=float | 512 elements | 1,470.0 | 210.0 | 7.00× faster |
| Output reuse: amax | 8 × 3, float64 | 2,310.0 | 330.0 | 7.00× faster |
| inner | 3 elements | 930.0 | 132.5 | 7.02× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,100.0 | 2,700.0 | 7.07× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 20,600.0 | 2,900.0 | 7.10× faster |
| prod | 3 elements | 1,353.5 | 190.0 | 7.12× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,850.0 | 400.0 | 7.12× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,710.0 | 240.0 | 7.12× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,300.0 | 600.0 | 7.17× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,170.0 | 860.0 | 7.17× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,200.0 | 1,000.0 | 7.20× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 23,800.0 | 3,300.0 | 7.21× faster |
| Arguments: unique options | 512 elements | 33,565.0 | 4,640.0 | 7.23× faster |
| ones like | 1,024 elements | 1,690.0 | 233.5 | 7.24× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| operator.matmul | 3 elements | 982.5 | 135.5 | 7.25× faster |
| ones like | 3 elements | 1,353.5 | 185.5 | 7.30× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,300.0 | 1,000.0 | 7.30× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,300.0 | 1,000.0 | 7.30× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,950.0 | 400.0 | 7.38× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,060.0 | 680.0 | 7.44× faster |
| Output reuse: sum | 8 × 3, float64 | 2,010.0 | 270.0 | 7.44× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,500.0 | 600.0 | 7.50× faster |
| round | 3 elements | 1,072.5 | 142.6 | 7.52× faster |
| cos | 1,024 elements | 4,190.0 | 555.5 | 7.54× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,010.0 | 265.0 | 7.58× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,670.0 | 220.0 | 7.59× faster |
| ones | 3 elements | 919.8 | 120.9 | 7.61× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 22,100.0 | 2,900.0 | 7.62× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,405.0 | 835.0 | 7.67× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 319,450.0 | 41,615.0 | 7.68× faster |
| sin | 1,024 elements | 4,252.7 | 553.4 | 7.68× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 350.0 | 7.71× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,100.0 | 400.0 | 7.75× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,395.0 | 180.0 | 7.75× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,095.0 | 270.0 | 7.76× faster |
| Output reuse: prod | 8 × 3, float64 | 1,950.0 | 250.0 | 7.80× faster |
| Arguments: interp period | 8 elements | 10,880.0 | 1,385.0 | 7.86× faster |
| zeros like | 1,024 elements | 1,503.7 | 191.0 | 7.87× faster |
| clip | 3 elements | 1,999.1 | 253.3 | 7.89× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 5,140.0 | 650.0 | 7.91× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,785.0 | 605.0 | 7.91× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,120.0 | 900.0 | 7.91× faster |
| indices | 2 × 2 | 2,706.0 | 340.5 | 7.95× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 350.0 | 8.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,200.0 | 400.0 | 8.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,200.0 | 900.0 | 8.00× faster |
| Output reuse: take | 8 × 3, float64 | 1,680.0 | 210.0 | 8.00× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,360.0 | 420.0 | 8.00× faster |
| mean | 1,024 elements | 3,208.5 | 401.0 | 8.00× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,290.0 | 410.0 | 8.02× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,010.0 | 245.0 | 8.20× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,265.0 | 640.0 | 8.23× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,300.0 | 400.0 | 8.25× faster |
| cumsum | 3 elements | 1,633.0 | 196.0 | 8.33× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 25,050.0 | 3,000.0 | 8.35× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,350.0 | 400.0 | 8.38× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 26,900.0 | 3,200.0 | 8.41× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 17,800.0 | 2,100.0 | 8.48× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 400.0 | 8.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 400.0 | 8.50× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,300.0 | 1,800.0 | 8.50× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,615.0 | 190.0 | 8.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 350.0 | 8.57× faster |
| repeat | 1,024 elements | 6,717.0 | 779.5 | 8.62× faster |
| linspace | 1,024 elements | 6,268.0 | 726.6 | 8.63× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,990.0 | 230.0 | 8.65× faster |
| unique: return index | 8 elements | 5,545.0 | 640.0 | 8.66× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 28,745.0 | 3,295.0 | 8.72× faster |
| hstack | 3 elements | 1,682.6 | 192.6 | 8.74× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 400.0 | 8.75× faster |
| diagflat | 32 elements | 4,764.0 | 544.0 | 8.76× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 14,900.0 | 1,700.0 | 8.76× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,400.0 | 500.0 | 8.80× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,290.0 | 600.0 | 8.82× faster |
| linspace: dtype=int64 | 8 samples | 6,350.0 | 720.0 | 8.82× faster |
| zeros like | 3 elements | 1,147.6 | 129.9 | 8.83× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,240.0 | 590.0 | 8.88× faster |
| dot | 3 elements | 723.7 | 81.3 | 8.90× faster |
| random.uniform | 3 elements | 2,117.5 | 237.0 | 8.93× faster |
| tile | 1,024 elements | 3,129.5 | 349.5 | 8.95× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| isneginf | 3 elements | 1,535.0 | 170.0 | 9.03× faster |
| interp.periodic | 3 elements | 11,363.0 | 1,255.5 | 9.05× faster |
| amin | 3 elements | 1,291.0 | 142.4 | 9.07× faster |
| any | 3 elements | 2,331.5 | 257.0 | 9.07× faster |
| 3D vector dot product | pre-existing rows | 708.7 | 78.1 | 9.07× faster |
| Output reuse: all | 8 × 3, float64 | 2,270.0 | 250.0 | 9.08× faster |
| Output reuse: logical xor | 8 × 3, float64 | 2,000.0 | 220.0 | 9.09× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 58,105.0 | 6,370.0 | 9.12× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 54,550.0 | 5,975.0 | 9.13× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,750.0 | 300.0 | 9.17× faster |
| 2D vector dot product | pre-existing rows | 722.7 | 77.7 | 9.30× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,770.0 | 190.0 | 9.32× faster |
| amax | 3 elements | 1,338.1 | 142.6 | 9.38× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,800.0 | 400.0 | 9.50× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 56,445.0 | 5,940.0 | 9.50× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,230.0 | 550.0 | 9.51× faster |
| Output reuse: any | 8 × 3, float64 | 2,290.0 | 240.0 | 9.54× faster |
| ptp | 3 elements | 2,444.5 | 256.0 | 9.55× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 55,965.0 | 5,855.0 | 9.56× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,440.0 | 6,400.0 | 9.60× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,850.0 | 400.0 | 9.62× faster |
| outer | 3 elements | 2,475.0 | 256.0 | 9.67× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,900.0 | 400.0 | 9.75× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,820.0 | 6,130.0 | 9.76× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,710.0 | 175.0 | 9.77× faster |
| Output reuse: take | 512 × 3, float64 | 5,980.0 | 610.0 | 9.80× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,950.0 | 300.0 | 9.83× faster |
| linspace: dtype=float64 | 8 samples | 5,510.0 | 560.0 | 9.84× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 58,265.0 | 5,920.0 | 9.84× faster |
| std | 1,024 elements | 12,251.5 | 1,244.0 | 9.85× faster |
| var | 1,024 elements | 11,564.5 | 1,168.0 | 9.90× faster |
| diagflat | 3 elements | 4,236.0 | 424.5 | 9.98× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,000.0 | 200.0 | 10.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 3,000.0 | 300.0 | 10.00× faster |
| Output reuse: logical or | 8 × 3, float64 | 2,010.0 | 200.0 | 10.05× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 20,510.0 | 2,030.0 | 10.10× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 19,735.0 | 1,950.0 | 10.12× faster |
| sum | 3 elements | 1,388.9 | 137.0 | 10.14× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,220.0 | 510.0 | 10.24× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,145.0 | 1,960.0 | 10.28× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 300.0 | 10.33× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 24,800.0 | 2,400.0 | 10.33× faster |
| nansum | 3 elements, finite/NaN | 4,199.0 | 405.5 | 10.36× faster |
| cumprod | 3 elements | 1,550.8 | 149.6 | 10.37× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,785.0 | 460.0 | 10.40× faster |
| tan | 1,024 elements | 6,173.3 | 590.8 | 10.45× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 25,350.0 | 2,400.0 | 10.56× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,750.0 | 1,300.0 | 10.58× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,300.0 | 500.0 | 10.60× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,800.0 | 1,300.0 | 10.62× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 7,285.0 | 680.0 | 10.71× faster |
| arccos | 1,024 elements | 6,523.0 | 607.3 | 10.74× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,205.0 | 390.0 | 10.78× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,200.0 | 1,500.0 | 10.80× faster |
| unique with inverse indices | 512 elements, float64, reversed | 28,150.0 | 2,600.0 | 10.83× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,120.0 | 380.0 | 10.84× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,100.0 | 1,300.0 | 10.85× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,280.0 | 210.0 | 10.86× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 26,100.0 | 2,400.0 | 10.88× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,400.0 | 1,500.0 | 10.93× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 17,000.0 | 1,550.0 | 10.97× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 64,175.0 | 5,850.0 | 10.97× faster |
| linspace: dtype=bool | 8 samples | 5,940.0 | 540.0 | 11.00× faster |
| squared length | 3 elements | 793.3 | 71.1 | 11.16× faster |
| Output reuse: all | 512 × 3, float64 | 9,855.0 | 880.0 | 11.20× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 51,600.0 | 4,600.0 | 11.22× faster |
| 3D vector squared length | pre-existing rows | 770.9 | 68.7 | 11.22× faster |
| mean | 3 elements | 2,608.5 | 229.5 | 11.37× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,850.0 | 1,300.0 | 11.42× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 17,200.0 | 1,500.0 | 11.47× faster |
| 2D vector squared length | pre-existing rows | 767.4 | 66.9 | 11.47× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 52,000.0 | 4,500.0 | 11.56× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,000.0 | 1,200.0 | 11.67× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,390.0 | 290.0 | 11.69× faster |
| unique: axis=0, return counts | 512 × 2 | 221,975.0 | 18,790.0 | 11.81× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,105.0 | 260.0 | 11.94× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,630.0 | 220.0 | 11.95× faster |
| linspace: endpoint=False | 8 samples | 4,610.0 | 380.0 | 12.13× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,900.0 | 400.0 | 12.25× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,700.0 | 1,200.0 | 12.25× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,400.0 | 1,250.0 | 12.32× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 16,385.0 | 1,320.0 | 12.41× faster |
| linspace: retstep=True | 8 samples | 5,095.0 | 410.0 | 12.43× faster |
| isposinf | 3 elements | 2,064.5 | 166.0 | 12.44× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,540.0 | 280.0 | 12.64× faster |
| unravel index | 1,024 elements | 15,160.5 | 1,195.0 | 12.69× faster |
| unique: axis=0, return index | 512 × 2 | 240,235.0 | 18,875.0 | 12.73× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 23,100.0 | 1,800.0 | 12.83× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,250.0 | 1,100.0 | 12.95× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,200.0 | 400.0 | 13.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 12,600.0 | 950.0 | 13.26× faster |
| tile | 3 elements | 2,599.5 | 195.5 | 13.30× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,215.0 | 540.0 | 13.36× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 261,000.0 | 19,460.0 | 13.41× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 23,600.0 | 1,750.0 | 13.49× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,400.0 | 400.0 | 13.50× faster |
| 2D vector squared distance | pre-existing rows | 1,222.9 | 87.0 | 14.06× faster |
| 3D vector squared distance | pre-existing rows | 1,263.1 | 89.3 | 14.14× faster |
| 3D vector length (norm) | pre-existing rows | 1,345.9 | 94.7 | 14.21× faster |
| any | 1,024 elements | 3,671.5 | 257.0 | 14.29× faster |
| distance | 3 elements | 1,994.1 | 139.2 | 14.33× faster |
| linalg.norm | 3 elements | 1,326.7 | 92.6 | 14.33× faster |
| random.seed | seed value | 1,426.0 | 99.5 | 14.33× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 60,795.0 | 4,210.0 | 14.44× faster |
| mean method: out | 512 × 4 × 3, float64 | 60,800.0 | 4,210.0 | 14.44× faster |
| linspace: array endpoints, axis=1 | 512 samples | 25,605.0 | 1,770.0 | 14.47× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,860.0 | 260.0 | 14.85× faster |
| 3D vector distance | pre-existing rows | 1,991.2 | 132.8 | 14.99× faster |
| squared distance | 3 elements | 1,309.5 | 87.2 | 15.02× faster |
| all | 3 elements | 2,210.2 | 146.8 | 15.06× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,880.0 | 190.0 | 15.16× faster |
| argwhere | 3 elements | 2,289.5 | 151.0 | 15.16× faster |
| 2D vector distance | pre-existing rows | 1,999.7 | 130.7 | 15.30× faster |
| 2D vector length (norm) | pre-existing rows | 1,366.5 | 89.2 | 15.32× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 300.0 | 15.33× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 12,300.0 | 800.0 | 15.37× faster |
| nanmax | 3 elements, finite/NaN | 2,807.0 | 181.5 | 15.47× faster |
| mean function: out | 512 × 4 × 3, float64 | 58,600.0 | 3,770.0 | 15.54× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,700.0 | 300.0 | 15.67× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 58,845.0 | 3,740.0 | 15.73× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,300.0 | 400.0 | 15.75× faster |
| roll | 1,024 elements | 8,250.0 | 523.0 | 15.77× faster |
| nanmin | 3 elements, finite/NaN | 2,856.0 | 176.5 | 16.18× faster |
| Output reuse: mean | 8 × 3, float64 | 4,370.0 | 270.0 | 16.19× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,500.0 | 400.0 | 16.25× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,000.0 | 800.0 | 16.25× faster |
| determinant | 3 × 3 | 2,986.9 | 182.9 | 16.33× faster |
| linalg.det | 3 × 3 | 3,005.5 | 183.0 | 16.42× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,300.0 | 800.0 | 16.62× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,300.0 | 800.0 | 16.62× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 5,000.0 | 300.0 | 16.67× faster |
| in-place mod | 1,024 elements | 8,350.0 | 500.0 | 16.70× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,360.0 | 200.0 | 16.80× faster |
| normalize | 3 elements | 2,165.3 | 127.6 | 16.97× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,600.0 | 800.0 | 17.00× faster |
| 3D vector normalization | pre-existing rows | 2,276.6 | 129.9 | 17.53× faster |
| roll | 3 elements | 7,217.0 | 411.0 | 17.56× faster |
| unique | 1,024 elements | 14,268.0 | 811.8 | 17.58× faster |
| 2D vector normalization | pre-existing rows | 2,252.4 | 128.1 | 17.58× faster |
| Output reuse: var | 8 × 3, float64 | 10,880.0 | 610.0 | 17.84× faster |
| Output reuse: std | 8 × 3, float64 | 11,250.0 | 630.0 | 17.86× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,350.0 | 800.0 | 17.94× faster |
| random.randint | 3 elements | 5,087.5 | 283.5 | 17.95× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,750.0 | 800.0 | 18.44× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,750.0 | 800.0 | 18.44× faster |
| unique: return counts | 8 elements | 9,900.0 | 520.0 | 19.04× faster |
| sum function: out | 512 × 4 × 3, float64 | 57,750.0 | 2,970.0 | 19.44× faster |
| Output reuse: any | 512 × 3, float64 | 9,375.0 | 480.0 | 19.53× faster |
| linspace | 3 elements | 4,882.0 | 247.5 | 19.73× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,900.0 | 600.0 | 19.83× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,050.0 | 700.0 | 20.07× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 14,180.0 | 690.0 | 20.55× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 76,715.0 | 3,730.0 | 20.57× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 71,745.0 | 3,485.0 | 20.59× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,400.0 | 600.0 | 20.67× faster |
| linspace: array endpoints, axis=1 | 8 samples | 15,370.0 | 740.0 | 20.77× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,910.0 | 520.0 | 20.98× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,455.0 | 260.0 | 20.98× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,650.0 | 600.0 | 21.08× faster |
| unique: return index, return counts, return inverse | 8 elements | 18,695.0 | 880.0 | 21.24× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,800.0 | 600.0 | 21.33× faster |
| sum method: out | 512 × 4 × 3, float64 | 54,040.0 | 2,530.0 | 21.36× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 82,855.0 | 3,810.0 | 21.75× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 13,100.0 | 600.0 | 21.83× faster |
| unique with inverse indices | 8 elements, int64, reversed | 13,100.0 | 600.0 | 21.83× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,500.0 | 650.0 | 22.31× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 54,560.0 | 2,440.0 | 22.36× faster |
| Arguments: unique equal nan | 8 elements | 10,095.0 | 450.0 | 22.43× faster |
| Arguments: var correction | 8 × 3, float64 | 10,770.0 | 480.0 | 22.44× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,600.0 | 650.0 | 22.46× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 58,180.0 | 2,590.0 | 22.46× faster |
| Array protocol: contains | 3 int64 elements | 1,623.9 | 69.6 | 23.33× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 80,205.0 | 3,415.0 | 23.49× faster |
| Arguments: unique options | 8 elements | 18,450.0 | 780.0 | 23.65× faster |
| Output reuse: logical or | 512 × 3, float64 | 5,085.0 | 210.0 | 24.21× faster |
| Arguments: std correction | 8 × 3, float64 | 11,300.0 | 450.0 | 25.11× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,510.0 | 450.0 | 25.58× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,860.0 | 420.0 | 25.86× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,405.0 | 430.0 | 26.52× faster |
| unique | 3 elements | 7,700.0 | 276.9 | 27.81× faster |
| isclose | 3 elements | 14,602.0 | 433.0 | 33.72× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 41,220.0 | 980.0 | 42.06× faster |
| std | 3 elements | 10,242.0 | 223.5 | 45.83× faster |
| unique: axis=0, return index | 8 × 2 | 31,260.0 | 650.0 | 48.09× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 48,475.0 | 890.0 | 54.47× faster |
| unique: axis=0, return counts | 8 × 2 | 36,920.0 | 660.0 | 55.94× faster |
| var | 3 elements | 9,679.5 | 165.5 | 58.49× faster |
| allclose | 3 elements | 16,505.5 | 258.0 | 63.97× faster |
| cross | 3 elements | 18,171.0 | 141.3 | 128.60× faster |
| 3D vector cross product | pre-existing rows | 17,864.0 | 131.7 | 135.64× faster |
| Array protocol: repr | 3 int64 elements | 21,395.0 | 105.4 | 202.99× faster |
| coplanar | 4 points | 23,570.0 | 71.5 | 329.65× faster |
| coplanar | 1,024 points | 1,442,540.0 | 2,153.0 | 670.01× faster |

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
