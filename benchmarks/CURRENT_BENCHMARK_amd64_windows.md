# nvarray full benchmark (amd64, windows)

**2026-12-16 08:39 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1990/1997**
Median nvarray vs NumPy: **3.50× faster** · Average nvarray vs NumPy: **5.62× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: tan **NumPy wins** | 512 × 3, float64 | 6,260.0 | 7,310.0 | 1.17× slower |
| asarray **NumPy wins** | 3 elements | 92.0 | 97.5 | 1.06× slower |
| asarray **NumPy wins** | 1,024 elements | 92.0 | 97.5 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 92.0 | 95.0 | 1.03× slower |
| Array method: tobytes **NumPy wins** | 1,024 elements | 266.3 | 273.5 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 92.5 | 94.0 | 1.02× slower |
| Output reuse: exp **NumPy wins** | 512 × 3, float64 | 7,240.0 | 7,270.0 | 1.00× slower |
| Array protocol: len | 3 int64 elements | 52.8 | 52.7 | 1.00× faster |
| Array protocol: len | 1,024 int64 elements | 52.8 | 52.7 | 1.00× faster |
| Output reuse: power | 512 × 3, float64 | 26,475.0 | 26,375.0 | 1.00× faster |
| Output reuse: log2 | 512 × 3, float64 | 12,865.0 | 12,790.0 | 1.01× faster |
| Output reuse: expm1 | 512 × 3, float64 | 8,930.0 | 8,760.0 | 1.02× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 19,460.0 | 19,085.0 | 1.02× faster |
| Output reuse: log10 | 512 × 3, float64 | 8,080.0 | 7,870.0 | 1.03× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,520.0 | 9,040.0 | 1.05× faster |
| Output reuse: log | 512 × 3, float64 | 7,790.0 | 7,385.0 | 1.05× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 27,260.0 | 25,840.0 | 1.05× faster |
| Output reuse: sinh | 512 × 3, float64 | 12,230.0 | 11,520.0 | 1.06× faster |
| log2 | 1,024 elements | 9,153.0 | 8,382.0 | 1.09× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,025.0 | 8,240.0 | 1.10× faster |
| arcsin | 1,024 elements | 6,776.0 | 6,105.5 | 1.11× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,000.0 | 1,800.0 | 1.11× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 135.0 | 1.11× faster |
| Output reuse: arctan | 512 × 3, float64 | 7,770.0 | 6,985.0 | 1.11× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 91,603.5 | 82,020.0 | 1.12× faster |
| Array method: tolist | 3 elements | 144.1 | 128.9 | 1.12× faster |
| expm1 | 1,024 elements | 6,528.5 | 5,822.5 | 1.12× faster |
| Array method: tobytes | 3 elements | 114.2 | 101.6 | 1.12× faster |
| Array method: tolist | 1,024 elements | 18,712.0 | 16,610.0 | 1.13× faster |
| sinh | 1,024 elements | 8,962.0 | 7,941.5 | 1.13× faster |
| arcsinh | 1,024 elements | 19,091.0 | 16,881.5 | 1.13× faster |
| log1p | 1,024 elements | 7,897.5 | 6,981.0 | 1.13× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 78,974.5 | 69,124.5 | 1.14× faster |
| Output reuse: log1p | 512 × 3, float64 | 10,990.0 | 9,570.0 | 1.15× faster |
| log10 | 1,024 elements | 6,157.0 | 5,357.0 | 1.15× faster |
| Array protocol: reversed | 3 int64 elements | 307.3 | 267.0 | 1.15× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: astype copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| log | 1,024 elements | 5,848.0 | 5,042.0 | 1.16× faster |
| Output reuse: cos | 512 × 3, float64 | 4,535.0 | 3,850.0 | 1.18× faster |
| sin out | 512 elements | 3,110.0 | 2,640.0 | 1.18× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,757.5 | 2,325.0 | 1.19× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 56,647.5 | 47,313.5 | 1.20× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 70,902.5 | 59,151.5 | 1.20× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| Array method: reshape | 1,024 elements | 221.4 | 183.2 | 1.21× faster |
| Array method: tolist.rows | 3 × 3 float64 | 215.0 | 176.5 | 1.22× faster |
| exp | 1,024 elements | 5,912.5 | 4,801.0 | 1.23× faster |
| Arguments: astype copy | 8 × 3, float64 | 150.0 | 120.0 | 1.25× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,615.0 | 1,270.0 | 1.27× faster |
| arctan | 1,024 elements | 6,227.5 | 4,884.5 | 1.27× faster |
| Array method: transpose | 1,024 elements | 260.5 | 203.5 | 1.28× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| Array method: transpose | 3 elements | 260.5 | 202.0 | 1.29× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 14,110.0 | 10,750.0 | 1.31× faster |
| vector norm: ord=3, axis=0 | 512 elements | 13,855.0 | 10,500.0 | 1.32× faster |
| Output reuse: sin | 512 × 3, float64 | 4,940.0 | 3,740.0 | 1.32× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 750.0 | 1.33× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 178.0 | 132.5 | 1.34× faster |
| Output reuse: trunc | 512 × 3, float64 | 860.0 | 640.0 | 1.34× faster |
| Array method: reshape | 3 elements | 221.9 | 163.3 | 1.36× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,600.0 | 1,900.0 | 1.37× faster |
| Output reuse: floor | 512 × 3, float64 | 825.0 | 600.0 | 1.38× faster |
| Arguments: bincount weights | 512 elements | 1,190.0 | 860.0 | 1.38× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 790.0 | 560.0 | 1.41× faster |
| float64 | scalar 3 | 132.5 | 93.0 | 1.42× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| Output reuse: signbit | 512 × 3, float64 | 660.0 | 460.0 | 1.43× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,434.6 | 2,380.7 | 1.44× faster |
| float64 | scalar 1,024 | 133.5 | 92.5 | 1.44× faster |
| Output reuse: ceil | 512 × 3, float64 | 840.0 | 580.0 | 1.45× faster |
| iterable | 1,024 elements | 129.0 | 87.5 | 1.47× faster |
| add | 3 elements | 396.1 | 267.7 | 1.48× faster |
| iterable | 3 elements | 129.0 | 87.0 | 1.48× faster |
| sqrt | 1,024 elements | 1,129.2 | 753.3 | 1.50× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 750.0 | 500.0 | 1.50× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| pow | 3 elements | 453.4 | 293.8 | 1.54× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,700.0 | 1,100.0 | 1.55× faster |
| subtract | 3 elements | 388.9 | 251.0 | 1.55× faster |
| trunc | 1,024 elements | 780.5 | 501.0 | 1.56× faster |
| multiply | 3 elements | 397.4 | 254.0 | 1.56× faster |
| Output reuse: log2 | 8 × 3, float64 | 580.0 | 370.0 | 1.57× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,210.0 | 770.0 | 1.57× faster |
| Array method: ravel | 3 elements | 160.0 | 101.3 | 1.58× faster |
| power | 3 elements | 464.8 | 293.7 | 1.58× faster |
| Output reuse: sinh | 8 × 3, float64 | 570.0 | 360.0 | 1.58× faster |
| integer maximum | 1,024 elements, int64 | 850.1 | 534.4 | 1.59× faster |
| Output reuse: expm1 | 8 × 3, float64 | 510.0 | 320.0 | 1.59× faster |
| sqrt out | 512 elements | 820.0 | 510.0 | 1.61× faster |
| Output reuse: clip | 512 × 3, float64 | 2,880.0 | 1,780.0 | 1.62× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 2,800.0 | 1.64× faster |
| in-place floor divide | 1,024 elements | 2,300.0 | 1,400.0 | 1.64× faster |
| Output reuse: log1p | 8 × 3, float64 | 560.0 | 340.0 | 1.65× faster |
| Output reuse: divide | 512 × 3, float64 | 1,500.0 | 910.0 | 1.65× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,610.0 | 2,190.0 | 1.65× faster |
| mod | 3 elements | 430.3 | 257.4 | 1.67× faster |
| remainder | 3 elements | 428.0 | 254.9 | 1.68× faster |
| Arguments: empty like shape | 8 × 3, float64 | 420.0 | 250.0 | 1.68× faster |
| floor | 1,024 elements | 684.2 | 407.0 | 1.68× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,762.7 | 2,234.1 | 1.68× faster |
| Output reuse: arcsin | 8 × 3, float64 | 540.0 | 320.0 | 1.69× faster |
| fmin | 1,024 elements | 907.5 | 535.0 | 1.70× faster |
| integer absolute | 1,024 elements, int64 | 1,063.8 | 625.4 | 1.70× faster |
| Array method: ravel | 1,024 elements | 159.9 | 93.9 | 1.70× faster |
| Output reuse: exp | 8 × 3, float64 | 495.0 | 290.0 | 1.71× faster |
| ceil | 1,024 elements | 691.3 | 404.3 | 1.71× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,800.0 | 2,800.0 | 1.71× faster |
| nvarray | 3 elements | 192.8 | 112.0 | 1.72× faster |
| fmax | 1,024 elements | 900.5 | 523.0 | 1.72× faster |
| fmin.different | 1,024 elements | 881.5 | 510.0 | 1.73× faster |
| Output reuse: log | 8 × 3, float64 | 520.0 | 300.0 | 1.73× faster |
| Output reuse: log10 | 8 × 3, float64 | 520.0 | 300.0 | 1.73× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,900.0 | 1.74× faster |
| Output reuse: negative | 512 × 3, float64 | 750.0 | 430.0 | 1.74× faster |
| 3D vector addition | pre-existing rows | 472.6 | 270.8 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| Output reuse: power | 8 × 3, float64 | 1,070.0 | 610.0 | 1.75× faster |
| empty | 3 elements | 179.0 | 102.0 | 1.75× faster |
| true divide | 1,024 elements | 961.8 | 547.8 | 1.76× faster |
| divide | 1,024 elements | 965.7 | 549.6 | 1.76× faster |
| minimum | 1,024 elements | 782.1 | 444.8 | 1.76× faster |
| 2D vector addition | pre-existing rows | 468.5 | 266.3 | 1.76× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,700.0 | 2,100.0 | 1.76× faster |
| zeros | 3 elements | 188.1 | 106.0 | 1.77× faster |
| integer abs | 1,024 elements, int64 | 1,111.8 | 626.0 | 1.78× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| 2D vector subtraction | pre-existing rows | 472.9 | 264.2 | 1.79× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 27,460.0 | 15,340.0 | 1.79× faster |
| fabs | 3 elements | 405.0 | 226.0 | 1.79× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,066.4 | 594.5 | 1.79× faster |
| zeros | 1,024 elements | 325.1 | 181.1 | 1.80× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,800.0 | 1,000.0 | 1.80× faster |
| trunc | 3 elements | 413.5 | 229.5 | 1.80× faster |
| 3D vector subtraction | pre-existing rows | 477.7 | 264.7 | 1.80× faster |
| greater equal | 1,024 elements | 661.3 | 366.2 | 1.81× faster |
| isfinite | 1,024 elements | 710.0 | 393.0 | 1.81× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 27,650.0 | 15,290.0 | 1.81× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,800.0 | 3,750.0 | 1.81× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,900.0 | 3,800.0 | 1.82× faster |
| integer true divide | 1,024 elements, int64 | 2,544.7 | 1,398.1 | 1.82× faster |
| maximum | 1,024 elements | 795.8 | 437.0 | 1.82× faster |
| negative | 1,024 elements | 661.9 | 363.4 | 1.82× faster |
| integer divide | 1,024 elements, int64 | 2,549.1 | 1,398.1 | 1.82× faster |
| 2D vector component-wise multiplication | pre-existing rows | 473.5 | 259.6 | 1.82× faster |
| Output reuse: arctan | 8 × 3, float64 | 530.0 | 290.0 | 1.83× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| isscalar | 3 elements | 649.0 | 354.0 | 1.83× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,000.0 | 3,800.0 | 1.84× faster |
| Output reuse: isfinite | 512 × 3, float64 | 700.0 | 380.0 | 1.84× faster |
| 3D vector component-wise multiplication | pre-existing rows | 475.7 | 257.7 | 1.85× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,250.0 | 2,300.0 | 1.85× faster |
| rint | 3 elements | 409.5 | 221.5 | 1.85× faster |
| greater | 1,024 elements | 680.8 | 367.7 | 1.85× faster |
| Output reuse: tan | 8 × 3, float64 | 500.0 | 270.0 | 1.85× faster |
| logical and | 1,024 elements | 1,463.8 | 789.0 | 1.86× faster |
| empty like | 3 elements | 330.5 | 178.0 | 1.86× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,900.0 | 2,100.0 | 1.86× faster |
| Array protocol: pickle | 1,024 int64 elements | 6,636.2 | 3,563.4 | 1.86× faster |
| integer remainder | 1,024 elements, int64 | 7,757.6 | 4,151.6 | 1.87× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,010.0 | 540.0 | 1.87× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| floor divide | 3 elements | 439.7 | 234.0 | 1.88× faster |
| integer mod | 1,024 elements, int64 | 7,754.1 | 4,114.1 | 1.88× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,660.0 | 880.0 | 1.89× faster |
| Output reuse: rint | 512 × 3, float64 | 830.0 | 440.0 | 1.89× faster |
| interp.periodic | 1,024 elements | 52,057.5 | 27,596.0 | 1.89× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,700.0 | 900.0 | 1.89× faster |
| isscalar | 1,024 elements | 664.0 | 351.5 | 1.89× faster |
| Output reuse: arccos | 8 × 3, float64 | 530.0 | 280.0 | 1.89× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 1,900.0 | 1.89× faster |
| ndim | 1,024 elements | 209.5 | 110.5 | 1.90× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,800.0 | 2,000.0 | 1.90× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,781.2 | 1,463.4 | 1.90× faster |
| linalg.norm | 1,024 elements | 1,530.5 | 805.3 | 1.90× faster |
| abs | 1,024 elements | 680.3 | 356.6 | 1.91× faster |
| Output reuse: degrees | 8 × 3, float64 | 420.0 | 220.0 | 1.91× faster |
| ndim | 3 elements | 210.0 | 110.0 | 1.91× faster |
| Output reuse: remainder | 512 × 3, float64 | 22,595.0 | 11,825.0 | 1.91× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,250.0 | 1,700.0 | 1.91× faster |
| expm1 | 3 elements | 450.5 | 235.5 | 1.91× faster |
| equal | 1,024 elements | 652.9 | 341.2 | 1.91× faster |
| Arguments: empty like shape | 512 × 3, float64 | 480.0 | 250.0 | 1.92× faster |
| absolute | 1,024 elements | 684.4 | 355.9 | 1.92× faster |
| size | 1,024 elements | 250.0 | 130.0 | 1.92× faster |
| size | 3 elements | 250.5 | 130.0 | 1.93× faster |
| Output reuse: isinf | 512 × 3, float64 | 725.0 | 375.0 | 1.93× faster |
| Array protocol: unpickle | 3 int64 elements | 3,481.9 | 1,793.8 | 1.94× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 1,800.0 | 1.94× faster |
| Output reuse: abs | 512 × 3, float64 | 840.0 | 430.0 | 1.95× faster |
| arcsinh | 3 elements | 474.0 | 242.5 | 1.95× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,430.0 | 1,240.0 | 1.96× faster |
| sinh | 3 elements | 447.5 | 227.0 | 1.97× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,197.5 | 4,149.8 | 1.98× faster |
| Array method: min | 1,024 elements | 1,025.4 | 517.8 | 1.98× faster |
| frombuffer.writable | 3 elements | 264.5 | 133.5 | 1.98× faster |
| integer add | 3 elements, int64 | 455.4 | 229.1 | 1.99× faster |
| empty | 1,024 elements | 220.0 | 110.5 | 1.99× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,100.0 | 1,550.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,600.0 | 1,300.0 | 2.00× faster |
| Arguments: fromiter count | 8 Python integers | 760.0 | 380.0 | 2.00× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,280.0 | 640.0 | 2.00× faster |
| Output reuse: square | 8 × 3, float64 | 400.0 | 200.0 | 2.00× faster |
| arctan | 3 elements | 410.5 | 205.0 | 2.00× faster |
| nvarray | 1,024 elements | 341.2 | 170.2 | 2.00× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,310.0 | 2,640.0 | 2.01× faster |
| remainder | 1,024 elements | 13,823.0 | 6,852.0 | 2.02× faster |
| frombuffer.writable | 1,024 elements | 260.5 | 129.0 | 2.02× faster |
| mod | 1,024 elements | 13,804.5 | 6,830.9 | 2.02× faster |
| rint | 1,024 elements | 793.5 | 390.5 | 2.03× faster |
| log2 | 3 elements | 436.0 | 214.0 | 2.04× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,700.0 | 2,300.0 | 2.04× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 940.0 | 460.0 | 2.04× faster |
| normalize | 1,024 elements | 3,413.2 | 1,665.8 | 2.05× faster |
| signbit | 1,024 elements | 732.0 | 357.0 | 2.05× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,550.0 | 2,700.0 | 2.06× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,800.0 | 2.06× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,800.0 | 2.06× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,800.0 | 2.06× faster |
| power | 1,024 elements | 16,509.0 | 8,011.7 | 2.06× faster |
| arcsin | 3 elements | 421.5 | 204.5 | 2.06× faster |
| rad2deg | 3 elements | 358.6 | 173.8 | 2.06× faster |
| left shift | 3 elements | 386.4 | 187.0 | 2.07× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| log1p | 3 elements | 413.5 | 200.0 | 2.07× faster |
| exp | 3 elements | 440.5 | 213.0 | 2.07× faster |
| Array method: copy | 3 elements | 287.2 | 138.7 | 2.07× faster |
| Array method: flatten | 3 elements | 303.0 | 145.9 | 2.08× faster |
| integer multiply | 3 elements, int64 | 444.7 | 213.9 | 2.08× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,350.0 | 9,300.0 | 2.08× faster |
| subtract | 1,024 elements | 757.4 | 363.5 | 2.08× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 439.8 | 211.0 | 2.08× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,700.0 | 4,650.0 | 2.09× faster |
| Output reuse: equal | 512 × 3, float64 | 940.0 | 450.0 | 2.09× faster |
| Output reuse: sin | 8 × 3, float64 | 460.0 | 220.0 | 2.09× faster |
| logical xor | 3 elements | 408.3 | 195.0 | 2.09× faster |
| pow | 1,024 elements | 16,602.0 | 7,926.2 | 2.09× faster |
| sin out | 8 elements | 440.0 | 210.0 | 2.10× faster |
| Output reuse: radians | 8 × 3, float64 | 420.0 | 200.0 | 2.10× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,450.0 | 690.0 | 2.10× faster |
| Output reuse: square | 512 × 3, float64 | 820.0 | 390.0 | 2.10× faster |
| Output reuse: trunc | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| log10 | 3 elements | 425.5 | 202.0 | 2.11× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,900.0 | 2,800.0 | 2.11× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 2,800.0 | 2.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,900.0 | 900.0 | 2.11× faster |
| arctan2 | 1,024 elements | 12,643.0 | 5,988.0 | 2.11× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,700.0 | 1,750.0 | 2.11× faster |
| not equal | 1,024 elements | 670.0 | 316.3 | 2.12× faster |
| right shift | 3 elements | 388.2 | 182.9 | 2.12× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 490.0 | 230.0 | 2.13× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,400.0 | 3,000.0 | 2.13× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,500.0 | 2.13× faster |
| log | 3 elements | 430.0 | 201.5 | 2.13× faster |
| Output reuse: cos | 8 × 3, float64 | 470.0 | 220.0 | 2.14× faster |
| logical or | 3 elements | 407.4 | 190.6 | 2.14× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,680.0 | 785.0 | 2.14× faster |
| fromiter | 3 elements | 704.5 | 329.0 | 2.14× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| integer subtract | 3 elements, int64 | 400.5 | 186.9 | 2.14× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,440.0 | 670.0 | 2.15× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 2,000.0 | 2.15× faster |
| integer floor divide | 3 elements, int64 | 426.8 | 198.5 | 2.15× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 9,900.0 | 4,600.0 | 2.15× faster |
| square | 3 elements | 412.5 | 191.5 | 2.15× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,400.0 | 2,500.0 | 2.16× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,080.0 | 500.0 | 2.16× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,620.0 | 750.0 | 2.16× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,200.0 | 2,400.0 | 2.17× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,500.0 | 3,000.0 | 2.17× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,900.0 | 1,800.0 | 2.17× faster |
| Array method: max | 1,024 elements | 1,296.1 | 596.6 | 2.17× faster |
| Output reuse: ptp | 512 × 3, float64 | 30,945.0 | 14,230.0 | 2.17× faster |
| frombuffer | 3 elements | 279.5 | 128.5 | 2.18× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,700.0 | 2.18× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,700.0 | 1,700.0 | 2.18× faster |
| Output reuse: add | 512 × 3, float64 | 1,090.0 | 500.0 | 2.18× faster |
| array | 3 elements | 376.0 | 172.4 | 2.18× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,400.0 | 1,100.0 | 2.18× faster |
| less equal | 1,024 elements | 681.0 | 312.1 | 2.18× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 590.0 | 270.0 | 2.19× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 590.0 | 270.0 | 2.19× faster |
| frombuffer | 1,024 elements | 278.0 | 127.0 | 2.19× faster |
| where(condition): 2d | 512 × 2 | 6,635.0 | 3,030.0 | 2.19× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 3,150.0 | 2.19× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,500.0 | 8,900.0 | 2.19× faster |
| radians | 3 elements | 350.9 | 160.0 | 2.19× faster |
| deg2rad | 3 elements | 353.0 | 160.9 | 2.19× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,470.0 | 670.0 | 2.19× faster |
| arctan2 | 3 elements | 422.3 | 192.0 | 2.20× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,500.0 | 2,500.0 | 2.20× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,300.0 | 1,500.0 | 2.20× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,860.0 | 1,300.0 | 2.20× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 20,050.0 | 9,100.0 | 2.20× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,080.0 | 490.0 | 2.20× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,400.0 | 2,900.0 | 2.21× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,850.0 | 8,500.0 | 2.22× faster |
| multiply | 1,024 elements | 732.8 | 330.3 | 2.22× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 2,000.0 | 900.0 | 2.22× faster |
| isinf | 1,024 elements | 667.0 | 299.5 | 2.23× faster |
| Arguments: transpose axes | 8 × 3, float64 | 490.0 | 220.0 | 2.23× faster |
| 3D vector component-wise division | pre-existing rows | 467.4 | 209.8 | 2.23× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,350.0 | 9,100.0 | 2.24× faster |
| where(condition): 1d | 8 elements | 425.0 | 190.0 | 2.24× faster |
| where(condition): 1d | 512 elements | 1,980.0 | 885.0 | 2.24× faster |
| Output reuse: amax | 512 × 3, float64 | 15,375.0 | 6,870.0 | 2.24× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,600.0 | 2,500.0 | 2.24× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,200.0 | 4,550.0 | 2.24× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,100.0 | 4,500.0 | 2.24× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 26,750.0 | 11,900.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D vector component-wise division | pre-existing rows | 463.7 | 205.9 | 2.25× faster |
| matmul | 1,024 elements | 1,091.1 | 484.4 | 2.25× faster |
| logical and | 3 elements | 407.7 | 179.7 | 2.27× faster |
| degrees | 3 elements | 353.1 | 155.6 | 2.27× faster |
| less | 1,024 elements | 754.6 | 332.3 | 2.27× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,850.0 | 8,300.0 | 2.27× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 27,300.0 | 12,000.0 | 2.27× faster |
| Output reuse: amin | 512 × 3, float64 | 15,630.0 | 6,870.0 | 2.28× faster |
| Output reuse: sign | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| Output reuse: logical not | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| nanmin | 1,024 elements, finite/NaN | 3,363.5 | 1,476.0 | 2.28× faster |
| integer mod | 3 elements, int64 | 422.4 | 185.2 | 2.28× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,650.0 | 1,600.0 | 2.28× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,990.0 | 1,310.0 | 2.28× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 27,200.0 | 11,900.0 | 2.29× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,800.0 | 2,100.0 | 2.29× faster |
| integer less equal | 1,024 elements, int64 | 824.4 | 360.3 | 2.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,500.0 | 2,400.0 | 2.29× faster |
| Output reuse: invert | 8 × 3, int64 | 390.0 | 170.0 | 2.29× faster |
| integer minimum | 1,024 elements, int64 | 854.9 | 372.2 | 2.30× faster |
| integer less | 1,024 elements, int64 | 830.1 | 360.8 | 2.30× faster |
| bitwise and | 3 elements | 389.9 | 169.2 | 2.30× faster |
| integer greater | 1,024 elements, int64 | 841.9 | 365.3 | 2.30× faster |
| integer remainder | 3 elements, int64 | 424.5 | 184.1 | 2.31× faster |
| bitwise xor | 3 elements | 389.5 | 168.5 | 2.31× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,700.0 | 1,600.0 | 2.31× faster |
| argmax | 1,024 elements | 1,305.5 | 564.5 | 2.31× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 36,460.0 | 15,765.0 | 2.31× faster |
| integer greater equal | 1,024 elements, int64 | 837.0 | 361.8 | 2.31× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,400.0 | 1,900.0 | 2.32× faster |
| Output reuse: greater equal | 512 × 3, float64 | 950.0 | 410.0 | 2.32× faster |
| Arguments: transpose axes | 512 × 3, float64 | 510.0 | 220.0 | 2.32× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 1,550.0 | 2.32× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 11,850.0 | 5,100.0 | 2.32× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,750.0 | 8,500.0 | 2.32× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 5,000.0 | 2,150.0 | 2.33× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 27,800.0 | 11,950.0 | 2.33× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,900.0 | 8,550.0 | 2.33× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,800.0 | 11,500.0 | 2.33× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| sqrt out | 8 elements | 420.0 | 180.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,850.0 | 11,500.0 | 2.33× faster |
| Array protocol: pickle | 3 int64 elements | 6,595.8 | 2,823.4 | 2.34× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 26,750.0 | 11,450.0 | 2.34× faster |
| integer pow | 3 elements, int64 | 414.9 | 177.2 | 2.34× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 26,700.0 | 11,400.0 | 2.34× faster |
| Output reuse: isnan | 512 × 3, float64 | 680.0 | 290.0 | 2.34× faster |
| Arguments: stack dtype | 512 × 3, float64 | 5,120.0 | 2,180.0 | 2.35× faster |
| Array method: astype | 3 elements | 384.3 | 163.6 | 2.35× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,700.0 | 2,000.0 | 2.35× faster |
| isnan | 3 elements | 383.5 | 163.0 | 2.35× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,700.0 | 2.35× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,700.0 | 2.35× faster |
| Arguments: tobytes order | 8 × 3, float64 | 400.0 | 170.0 | 2.35× faster |
| cumprod | 1,024 elements | 5,115.6 | 2,173.1 | 2.35× faster |
| integer not equal | 3 elements, int64 | 422.8 | 179.0 | 2.36× faster |
| integer power | 1,024 elements, int64 | 2,117.4 | 896.4 | 2.36× faster |
| nanmax | 1,024 elements, finite/NaN | 3,400.5 | 1,439.0 | 2.36× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 520.0 | 220.0 | 2.36× faster |
| Output reuse: greater | 512 × 3, float64 | 970.0 | 410.0 | 2.37× faster |
| logical or | 1,024 elements | 1,465.3 | 619.0 | 2.37× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,500.0 | 1,900.0 | 2.37× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,900.0 | 2.37× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,500.0 | 1,900.0 | 2.37× faster |
| integer pow | 1,024 elements, int64 | 2,104.6 | 887.3 | 2.37× faster |
| dot | 1,024 elements | 807.6 | 340.3 | 2.37× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,800.0 | 1,600.0 | 2.38× faster |
| bitwise or | 3 elements | 405.1 | 170.2 | 2.38× faster |
| hypot | 3 elements | 391.6 | 164.5 | 2.38× faster |
| integer operator.add | 3 elements, int64 | 468.2 | 196.4 | 2.38× faster |
| copy | 3 elements | 519.0 | 217.5 | 2.39× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,700.0 | 2,800.0 | 2.39× faster |
| floor divide | 1,024 elements | 13,941.0 | 5,815.8 | 2.40× faster |
| copysign | 3 elements | 449.5 | 187.5 | 2.40× faster |
| squeeze | 1 × 16 × 64 | 379.0 | 158.0 | 2.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,400.0 | 1,000.0 | 2.40× faster |
| integer greater | 3 elements, int64 | 439.8 | 182.9 | 2.40× faster |
| floor | 3 elements | 362.9 | 150.7 | 2.41× faster |
| less | 3 elements | 448.1 | 186.0 | 2.41× faster |
| integer power | 3 elements, int64 | 426.7 | 177.1 | 2.41× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,700.0 | 2.41× faster |
| integer greater equal | 3 elements, int64 | 443.6 | 183.7 | 2.41× faster |
| bincount | 3 elements | 502.5 | 208.0 | 2.42× faster |
| integer equal | 3 elements, int64 | 417.8 | 172.8 | 2.42× faster |
| integer less equal | 3 elements, int64 | 443.0 | 182.9 | 2.42× faster |
| integer less | 3 elements, int64 | 439.4 | 181.3 | 2.42× faster |
| ceil | 3 elements | 371.9 | 153.3 | 2.43× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,600.0 | 2.44× faster |
| Output reuse: abs | 8 × 3, float64 | 415.0 | 170.0 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,200.0 | 900.0 | 2.44× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,800.0 | 2.44× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,800.0 | 2.44× faster |
| Arguments: bincount weights | 8 elements | 660.0 | 270.0 | 2.44× faster |
| integer negative | 1,024 elements, int64 | 703.6 | 287.6 | 2.45× faster |
| isinf | 3 elements | 383.0 | 156.5 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 2,000.0 | 2.45× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,055.0 | 430.0 | 2.45× faster |
| equal | 3 elements | 407.0 | 165.2 | 2.46× faster |
| where(condition): 2d | 8 × 2 | 740.0 | 300.0 | 2.47× faster |
| signbit | 3 elements | 408.5 | 165.5 | 2.47× faster |
| Arguments: astype dtype | 8 × 3, float64 | 395.0 | 160.0 | 2.47× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,450.0 | 1,800.0 | 2.47× faster |
| less equal | 3 elements | 405.5 | 163.6 | 2.48× faster |
| greater | 3 elements | 410.5 | 165.2 | 2.48× faster |
| column stack | 1,024 elements | 3,602.5 | 1,447.0 | 2.49× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,700.0 | 7,500.0 | 2.49× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,000.0 | 400.0 | 2.50× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 500.0 | 200.0 | 2.50× faster |
| in-place power | 3 elements | 500.0 | 200.0 | 2.50× faster |
| Output reuse: sqrt | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| Output reuse: floor | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| Output reuse: sign | 512 × 3, float64 | 1,500.0 | 600.0 | 2.50× faster |
| integer operator.greater equal | 1,024 elements, int64 | 923.6 | 369.2 | 2.50× faster |
| round.decimals | 3 elements | 2,688.0 | 1,068.0 | 2.52× faster |
| not equal | 3 elements | 416.8 | 165.6 | 2.52× faster |
| integer operator.power | 1,024 elements, int64 | 2,238.9 | 887.2 | 2.52× faster |
| integer operator.multiply | 3 elements, int64 | 486.0 | 192.5 | 2.52× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,790.0 | 1,500.0 | 2.53× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 11,500.0 | 4,550.0 | 2.53× faster |
| Output reuse: signbit | 8 × 3, float64 | 405.0 | 160.0 | 2.53× faster |
| integer divmod | 3 elements, int64 | 1,049.8 | 414.6 | 2.53× faster |
| operator.divmod | 3 elements | 1,176.2 | 464.5 | 2.53× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,890.0 | 1,140.0 | 2.54× faster |
| Output reuse: less | 512 × 3, float64 | 940.0 | 370.0 | 2.54× faster |
| Output reuse: less equal | 512 × 3, float64 | 940.0 | 370.0 | 2.54× faster |
| Output reuse: negative | 8 × 3, float64 | 420.0 | 165.0 | 2.55× faster |
| Output reuse: not equal | 512 × 3, float64 | 945.0 | 370.0 | 2.55× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,300.0 | 900.0 | 2.56× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,650.0 | 2,600.0 | 2.56× faster |
| Output reuse: positive | 8 × 3, float64 | 410.0 | 160.0 | 2.56× faster |
| Output reuse: ceil | 8 × 3, float64 | 410.0 | 160.0 | 2.56× faster |
| Output reuse: rint | 8 × 3, float64 | 410.0 | 160.0 | 2.56× faster |
| Output reuse: concatenate | 8 × 3, float64 | 1,000.0 | 390.0 | 2.56× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 26,300.0 | 10,250.0 | 2.57× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,310.0 | 510.0 | 2.57× faster |
| operator.left shift | 3 elements | 471.0 | 183.3 | 2.57× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| greater equal | 3 elements | 423.3 | 164.6 | 2.57× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 27,300.0 | 10,600.0 | 2.58× faster |
| transpose | 1 × 3 | 421.5 | 163.5 | 2.58× faster |
| operator.matmul | 1,024 elements | 1,092.5 | 423.5 | 2.58× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,800.0 | 10,000.0 | 2.58× faster |
| logical not | 1,024 elements | 1,121.6 | 434.6 | 2.58× faster |
| operator.right shift | 3 elements | 475.2 | 184.0 | 2.58× faster |
| isfinite | 3 elements | 390.0 | 151.0 | 2.58× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,700.0 | 2.59× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,270.0 | 490.0 | 2.59× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,090.0 | 420.0 | 2.60× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 1,500.0 | 2.60× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,300.0 | 500.0 | 2.60× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,300.0 | 500.0 | 2.60× faster |
| arccos | 3 elements | 371.0 | 142.6 | 2.60× faster |
| interp.unordered | 1,024 elements | 38,765.5 | 14,899.0 | 2.60× faster |
| sin | 3 elements | 358.9 | 137.8 | 2.60× faster |
| tan | 3 elements | 361.3 | 138.7 | 2.60× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,950.0 | 1,900.0 | 2.61× faster |
| inner | 1,024 elements | 1,113.5 | 427.0 | 2.61× faster |
| fmin | 3 elements | 465.5 | 178.5 | 2.61× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 600.0 | 230.0 | 2.61× faster |
| nonzero | 3 elements | 603.0 | 231.0 | 2.61× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 1,800.0 | 2.61× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,800.0 | 2.61× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,800.0 | 2.61× faster |
| integer operator.subtract | 3 elements, int64 | 484.2 | 185.4 | 2.61× faster |
| operator.floordiv | 3 elements | 492.1 | 188.2 | 2.61× faster |
| Array method: copy | 1,024 elements | 542.9 | 207.6 | 2.62× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 11,900.0 | 4,550.0 | 2.62× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 27,200.0 | 10,400.0 | 2.62× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 650.0 | 2.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 1,300.0 | 2.62× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,020.0 | 390.0 | 2.62× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,700.0 | 10,200.0 | 2.62× faster |
| around.decimals | 3 elements | 2,769.0 | 1,056.5 | 2.62× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,050.0 | 400.0 | 2.62× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,200.0 | 1,600.0 | 2.62× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,600.0 | 2.62× faster |
| cos | 3 elements | 358.4 | 136.4 | 2.63× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 27,100.0 | 10,300.0 | 2.63× faster |
| integer not equal | 1,024 elements, int64 | 816.7 | 310.4 | 2.63× faster |
| minimum | 3 elements | 413.4 | 156.9 | 2.63× faster |
| concatenate | 3 elements | 786.5 | 298.5 | 2.63× faster |
| integer operator.greater | 1,024 elements, int64 | 884.6 | 335.3 | 2.64× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,750.0 | 1,800.0 | 2.64× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,700.0 | 1,400.0 | 2.64× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 436.5 | 165.0 | 2.65× faster |
| Array method: astype | 1,024 elements | 1,100.9 | 415.9 | 2.65× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,700.0 | 2.65× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,300.0 | 2,000.0 | 2.65× faster |
| transpose | 16 × 64 | 424.0 | 160.0 | 2.65× faster |
| integer operator.less | 1,024 elements, int64 | 871.8 | 328.8 | 2.65× faster |
| isnan | 1,024 elements | 638.5 | 240.5 | 2.65× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 21,650.0 | 8,150.0 | 2.66× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,400.0 | 7,300.0 | 2.66× faster |
| Arguments: interp period | 512 elements | 21,555.0 | 8,110.0 | 2.66× faster |
| result type | 3 elements | 219.1 | 82.4 | 2.66× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,340.0 | 880.0 | 2.66× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 1,800.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| result type | 1,024 elements | 219.4 | 82.2 | 2.67× faster |
| maximum | 3 elements | 419.4 | 157.0 | 2.67× faster |
| logical xor | 1,024 elements | 1,984.5 | 742.2 | 2.67× faster |
| sign | 3 elements | 362.7 | 135.6 | 2.67× faster |
| integer operator.negative | 1,024 elements, int64 | 719.0 | 268.8 | 2.67× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 21,850.0 | 8,150.0 | 2.68× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,900.0 | 2.68× faster |
| atleast 1d | 3 elements | 302.0 | 112.5 | 2.68× faster |
| Array method: flatten | 1,024 elements | 598.1 | 222.6 | 2.69× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,600.0 | 2.69× faster |
| Output reuse: fabs | 8 × 3, float64 | 430.0 | 160.0 | 2.69× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 21,000.0 | 7,800.0 | 2.69× faster |
| integer operator.less equal | 1,024 elements, int64 | 890.9 | 330.6 | 2.69× faster |
| invert | 3 elements | 357.5 | 132.6 | 2.70× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,350.0 | 500.0 | 2.70× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,350.0 | 500.0 | 2.70× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,400.0 | 2,000.0 | 2.70× faster |
| bitwise not | 3 elements | 358.3 | 132.6 | 2.70× faster |
| integer equal | 1,024 elements, int64 | 745.0 | 275.4 | 2.71× faster |
| atleast 1d | 1,024 elements | 304.5 | 112.5 | 2.71× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,850.0 | 7,700.0 | 2.71× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,550.0 | 9,800.0 | 2.71× faster |
| shape | 3 elements | 238.5 | 88.0 | 2.71× faster |
| bitwise invert | 3 elements | 358.9 | 132.4 | 2.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 700.0 | 2.71× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,900.0 | 700.0 | 2.71× faster |
| unravel index | 3 elements | 916.5 | 337.5 | 2.72× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,800.0 | 2,500.0 | 2.72× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 26,800.0 | 9,850.0 | 2.72× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 550.0 | 2.73× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,650.0 | 2.73× faster |
| shape | 1,024 elements | 237.5 | 87.0 | 2.73× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,850.0 | 6,900.0 | 2.73× faster |
| Output reuse: isinf | 8 × 3, float64 | 410.0 | 150.0 | 2.73× faster |
| Output reuse: isfinite | 8 × 3, float64 | 410.0 | 150.0 | 2.73× faster |
| integer operator.remainder | 3 elements, int64 | 492.6 | 180.1 | 2.74× faster |
| integer maximum | 3 elements, int64 | 449.4 | 164.1 | 2.74× faster |
| diagonal | 32 × 32 | 720.5 | 262.5 | 2.74× faster |
| integer negative | 3 elements, int64 | 412.3 | 150.2 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 2,000.0 | 2.75× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,650.0 | 600.0 | 2.75× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,650.0 | 600.0 | 2.75× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 550.0 | 200.0 | 2.75× faster |
| fmax | 3 elements | 478.5 | 174.0 | 2.75× faster |
| integer minimum | 3 elements, int64 | 449.4 | 163.2 | 2.75× faster |
| integer subtract | 1,024 elements, int64 | 1,118.5 | 405.5 | 2.76× faster |
| integer absolute | 3 elements, int64 | 392.7 | 142.2 | 2.76× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,700.0 | 2.76× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,700.0 | 2.76× faster |
| count nonzero | 3 elements | 312.5 | 113.0 | 2.77× faster |
| Arguments: searchsorted right | 512 elements | 1,190.0 | 430.0 | 2.77× faster |
| integer positive | 3 elements, int64 | 408.2 | 147.5 | 2.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,600.0 | 1,300.0 | 2.77× faster |
| Output reuse: invert | 512 × 3, int64 | 1,220.0 | 440.0 | 2.77× faster |
| reshape | 3 elements | 741.5 | 267.0 | 2.78× faster |
| reshape | 1,024 elements | 805.5 | 290.0 | 2.78× faster |
| operator.xor | 3 elements | 470.5 | 169.3 | 2.78× faster |
| integer operator.greater equal | 3 elements, int64 | 473.9 | 169.9 | 2.79× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,300.0 | 1,900.0 | 2.79× faster |
| positive | 3 elements | 364.9 | 130.7 | 2.79× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,450.0 | 6,600.0 | 2.80× faster |
| squared length | 1,024 elements | 991.4 | 354.4 | 2.80× faster |
| bitwise invert | 1,024 elements | 965.9 | 345.1 | 2.80× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,500.0 | 2.80× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 1,500.0 | 2.80× faster |
| Output reuse: isnan | 8 × 3, float64 | 420.0 | 150.0 | 2.80× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,740.0 | 620.0 | 2.81× faster |
| integer operator.power | 3 elements, int64 | 470.2 | 167.3 | 2.81× faster |
| integer operator.bitwise and | 3 elements, int64 | 470.9 | 167.5 | 2.81× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,600.0 | 2.81× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 1,700.0 | 2.82× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 1,700.0 | 2.82× faster |
| integer abs | 3 elements, int64 | 402.3 | 142.2 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,700.0 | 600.0 | 2.83× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,250.0 | 1,850.0 | 2.84× faster |
| diagonal | 1 × 3 | 727.0 | 256.0 | 2.84× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,400.0 | 1,900.0 | 2.84× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,400.0 | 1,900.0 | 2.84× faster |
| bitwise not | 1,024 elements | 956.2 | 336.2 | 2.84× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,700.0 | 2,000.0 | 2.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,700.0 | 2,000.0 | 2.85× faster |
| add | 1,024 elements | 734.4 | 257.3 | 2.85× faster |
| in-place right shift | 1,024 elements | 2,000.0 | 700.0 | 2.86× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,500.0 | 2.87× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,150.0 | 400.0 | 2.88× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,600.0 | 2.88× faster |
| integer operator.bitwise or | 3 elements, int64 | 476.8 | 165.7 | 2.88× faster |
| linspace: dtype=float64 | 512 samples | 7,050.0 | 2,445.0 | 2.88× faster |
| invert | 1,024 elements | 974.9 | 337.9 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,500.0 | 1,900.0 | 2.89× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,500.0 | 1,900.0 | 2.89× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,810.0 | 970.0 | 2.90× faster |
| empty like | 1,024 elements | 494.0 | 170.5 | 2.90× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,800.0 | 2,000.0 | 2.90× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,350.0 | 1,500.0 | 2.90× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,450.0 | 500.0 | 2.90× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 550.0 | 2.91× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 960.0 | 330.0 | 2.91× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,250.0 | 1,800.0 | 2.92× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,750.0 | 600.0 | 2.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,550.0 | 1,900.0 | 2.92× faster |
| integer operator.less | 3 elements, int64 | 473.8 | 161.9 | 2.93× faster |
| true divide | 3 elements | 386.7 | 131.8 | 2.93× faster |
| integer operator.less equal | 3 elements, int64 | 473.6 | 161.3 | 2.94× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 1,600.0 | 2.94× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 5,000.0 | 1,700.0 | 2.94× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 1,800.0 | 2.94× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,800.0 | 2.94× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,800.0 | 2.94× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,800.0 | 2.94× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,800.0 | 2.94× faster |
| argmin | 1,024 elements | 1,321.5 | 448.5 | 2.95× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,458.0 | 494.2 | 2.95× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,190.0 | 1,420.0 | 2.95× faster |
| square | 1,024 elements | 773.5 | 262.0 | 2.95× faster |
| Output reuse: divide | 8 × 3, float64 | 650.0 | 220.0 | 2.95× faster |
| 2D vector absolute value | pre-existing rows | 409.4 | 138.4 | 2.96× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,510.0 | 510.0 | 2.96× faster |
| divide | 3 elements | 383.8 | 129.5 | 2.96× faster |
| sqrt | 3 elements | 351.7 | 118.4 | 2.97× faster |
| variable-count repeat | 512 elements, float64, reversed | 18,150.0 | 6,100.0 | 2.98× faster |
| atleast 2d | 3 elements | 612.5 | 205.5 | 2.98× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,445.0 | 820.0 | 2.98× faster |
| 3D vector absolute value | pre-existing rows | 406.5 | 136.3 | 2.98× faster |
| integer operator.equal | 1,024 elements, int64 | 842.6 | 282.5 | 2.98× faster |
| atleast 2d | 1,024 elements | 611.5 | 205.0 | 2.98× faster |
| random.rand | 1,024 elements | 7,222.0 | 2,417.5 | 2.99× faster |
| integer operator.equal | 3 elements, int64 | 472.6 | 157.8 | 2.99× faster |
| integer operator.greater | 3 elements, int64 | 470.7 | 156.9 | 3.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,500.0 | 500.0 | 3.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,500.0 | 1,500.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,700.0 | 1,900.0 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,800.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,800.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 2,100.0 | 700.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,400.0 | 800.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 200.0 | 3.00× faster |
| in-place floor divide | 3 elements | 1,200.0 | 400.0 | 3.00× faster |
| in-place power | 1,024 elements | 1,200.0 | 400.0 | 3.00× faster |
| Output reuse: argmin | 8 × 3, float64 | 990.0 | 330.0 | 3.00× faster |
| integer operator.not equal | 3 elements, int64 | 472.0 | 157.2 | 3.00× faster |
| integer operator.not equal | 1,024 elements, int64 | 850.2 | 282.9 | 3.01× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,475.0 | 490.0 | 3.01× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,090.0 | 360.0 | 3.03× faster |
| variable-count repeat | 512 elements, int64, reversed | 18,200.0 | 6,000.0 | 3.03× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,450.0 | 3.03× faster |
| Output reuse: subtract | 8 × 3, float64 | 670.0 | 220.0 | 3.05× faster |
| where | 1,024 elements | 2,181.9 | 715.9 | 3.05× faster |
| abs | 3 elements | 376.2 | 123.3 | 3.05× faster |
| variable-count repeat | 512 elements, float64, contiguous | 17,400.0 | 5,700.0 | 3.05× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,500.0 | 1,800.0 | 3.06× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,010.0 | 330.0 | 3.06× faster |
| Output reuse: fmax | 8 × 3, float64 | 705.0 | 230.0 | 3.07× faster |
| concatenate | 1,024 elements | 1,524.0 | 497.0 | 3.07× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,940.0 | 1,610.0 | 3.07× faster |
| sort | 3 elements, non-monotonic | 996.5 | 324.0 | 3.08× faster |
| 3D vector unary plus | pre-existing rows | 424.0 | 137.7 | 3.08× faster |
| squared distance | 1,024 elements | 2,137.6 | 694.2 | 3.08× faster |
| array equiv | 3 elements | 1,907.0 | 618.5 | 3.08× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,850.0 | 600.0 | 3.08× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,250.0 | 1,700.0 | 3.09× faster |
| absolute | 3 elements | 372.4 | 120.5 | 3.09× faster |
| Output reuse: add | 8 × 3, float64 | 680.0 | 220.0 | 3.09× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,450.0 | 3.10× faster |
| variable-count repeat | 512 elements, int64, contiguous | 17,400.0 | 5,600.0 | 3.11× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,600.0 | 1,800.0 | 3.11× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,800.0 | 900.0 | 3.11× faster |
| 2D vector unary plus | pre-existing rows | 425.9 | 136.8 | 3.11× faster |
| integer operator.invert | 1,024 elements, int64 | 1,085.2 | 348.2 | 3.12× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,700.0 | 3.12× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,300.0 | 1,700.0 | 3.12× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,000.0 | 1,600.0 | 3.12× faster |
| fmin.different | 3 elements | 437.5 | 140.0 | 3.12× faster |
| Output reuse: fmin | 8 × 3, float64 | 720.0 | 230.0 | 3.13× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,700.0 | 1,500.0 | 3.13× faster |
| logical not | 3 elements | 362.9 | 115.5 | 3.14× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 700.0 | 3.14× faster |
| frombuffer.offset | 1,024 elements | 569.0 | 180.5 | 3.15× faster |
| linspace: retstep=True | 512 samples | 6,535.0 | 2,070.0 | 3.16× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 1,900.0 | 3.16× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 1,900.0 | 3.16× faster |
| Arguments: index range | 512 × 3, float64 | 28,880.0 | 9,135.0 | 3.16× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,700.0 | 1,800.0 | 3.17× faster |
| negative | 3 elements | 384.5 | 121.3 | 3.17× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,400.0 | 1,700.0 | 3.18× faster |
| Array method: prod | 3 elements | 710.0 | 223.5 | 3.18× faster |
| linspace: dtype=bool | 512 samples | 8,105.0 | 2,550.0 | 3.18× faster |
| bool | scalar 3 | 284.5 | 89.5 | 3.18× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 700.0 | 220.0 | 3.18× faster |
| integer operator.positive | 3 elements, int64 | 412.6 | 129.3 | 3.19× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,230.1 | 384.6 | 3.20× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,800.0 | 1,500.0 | 3.20× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,800.0 | 1,500.0 | 3.20× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| Array method: prod | 1,024 elements | 1,897.0 | 592.5 | 3.20× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,140.0 | 980.0 | 3.20× faster |
| around.decimals | 1,024 elements | 4,082.0 | 1,272.0 | 3.21× faster |
| integer operator.negative | 3 elements, int64 | 437.2 | 136.0 | 3.21× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,800.0 | 1,800.0 | 3.22× faster |
| integer divmod | 1,024 elements, int64 | 8,783.3 | 2,723.9 | 3.22× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 710.0 | 220.0 | 3.23× faster |
| integer operator.invert | 3 elements, int64 | 417.1 | 129.2 | 3.23× faster |
| bitwise and | 1,024 elements | 1,017.1 | 314.9 | 3.23× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,500.0 | 1,700.0 | 3.24× faster |
| frombuffer.offset | 3 elements | 594.0 | 183.5 | 3.24× faster |
| Output reuse: multiply | 8 × 3, float64 | 680.0 | 210.0 | 3.24× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,560.0 | 2,020.0 | 3.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,200.0 | 1,600.0 | 3.25× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,600.0 | 3.25× faster |
| linspace: dtype=int64 | 512 samples | 8,905.0 | 2,740.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,900.0 | 1,200.0 | 3.25× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,550.0 | 1,090.0 | 3.26× faster |
| array equal | 3 elements | 1,479.0 | 454.0 | 3.26× faster |
| bool | scalar 1,024 | 288.5 | 88.5 | 3.26× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,550.0 | 1,700.0 | 3.26× faster |
| array equiv | 1,024 elements | 2,618.5 | 802.0 | 3.26× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,630.0 | 1,110.0 | 3.27× faster |
| operator.divmod | 1,024 elements | 9,470.8 | 2,895.1 | 3.27× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 550.0 | 3.27× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 550.0 | 3.27× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,600.0 | 1,100.0 | 3.27× faster |
| round.decimals | 1,024 elements | 4,126.0 | 1,260.5 | 3.27× faster |
| indices | 32 × 32 | 4,314.0 | 1,317.5 | 3.27× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,490.0 | 760.0 | 3.28× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,180.0 | 360.0 | 3.28× faster |
| moveaxis | 1 × 3 | 2,396.5 | 730.5 | 3.28× faster |
| copy | 1,024 elements | 896.5 | 273.0 | 3.28× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,600.0 | 1,400.0 | 3.29× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 1,700.0 | 3.29× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,650.0 | 500.0 | 3.30× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,650.0 | 500.0 | 3.30× faster |
| flip | 3 elements | 518.5 | 157.0 | 3.30× faster |
| flip | 1,024 elements | 521.0 | 157.5 | 3.31× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,300.0 | 1,600.0 | 3.31× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,300.0 | 1,600.0 | 3.31× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,300.0 | 1,900.0 | 3.32× faster |
| Array method: all | 1,024 elements | 2,613.0 | 787.1 | 3.32× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,460.0 | 740.0 | 3.32× faster |
| unique: return counts | 512 elements | 14,435.0 | 4,340.0 | 3.33× faster |
| squeeze | 1 × 3 | 373.0 | 112.0 | 3.33× faster |
| divmod | 1,024 elements | 13,334.5 | 4,002.4 | 3.33× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 300.0 | 3.33× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 300.0 | 3.33× faster |
| bitwise xor | 1,024 elements | 1,058.9 | 317.4 | 3.34× faster |
| Output reuse: clip | 8 × 3, float64 | 2,070.0 | 620.0 | 3.34× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,350.0 | 1,900.0 | 3.34× faster |
| integer operator.absolute | 3 elements, int64 | 412.4 | 123.3 | 3.34× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,700.0 | 2,000.0 | 3.35× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,430.0 | 725.0 | 3.35× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,700.0 | 1,700.0 | 3.35× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 1,400.0 | 3.36× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 1,400.0 | 3.36× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,700.0 | 1,400.0 | 3.36× faster |
| array equal | 1,024 elements | 2,190.0 | 652.0 | 3.36× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,700.0 | 1,100.0 | 3.36× faster |
| Arguments: fromiter count | 512 Python integers | 8,645.0 | 2,570.0 | 3.36× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,400.0 | 1,900.0 | 3.37× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,400.0 | 1,900.0 | 3.37× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,400.0 | 1,600.0 | 3.38× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,400.0 | 1,600.0 | 3.38× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,400.0 | 1,600.0 | 3.38× faster |
| divmod | 3 elements | 1,041.2 | 307.9 | 3.38× faster |
| moveaxis | 16 × 64 | 2,537.0 | 750.0 | 3.38× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,165.0 | 640.0 | 3.38× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 650.0 | 3.38× faster |
| bitwise or | 1,024 elements | 1,076.4 | 318.0 | 3.38× faster |
| eye | 32 × 32 | 1,654.5 | 487.5 | 3.39× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 1,650.0 | 3.39× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,460.0 | 430.0 | 3.40× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,460.0 | 430.0 | 3.40× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,100.0 | 1,500.0 | 3.40× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,700.0 | 500.0 | 3.40× faster |
| Array protocol: reversed | 1,024 int64 elements | 29,954.0 | 8,795.4 | 3.41× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,750.0 | 1,100.0 | 3.41× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,500.0 | 440.0 | 3.41× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,330.0 | 390.0 | 3.41× faster |
| Output reuse: copysign | 8 × 3, float64 | 720.0 | 210.0 | 3.43× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,985.0 | 870.0 | 3.43× faster |
| arange | 3 elements | 438.8 | 127.8 | 3.43× faster |
| column stack | 3 elements | 2,279.0 | 663.0 | 3.44× faster |
| Array method: sum | 1,024 elements | 1,092.9 | 317.4 | 3.44× faster |
| Array method: max | 3 elements | 713.5 | 207.0 | 3.45× faster |
| Output reuse: minimum | 8 × 3, float64 | 690.0 | 200.0 | 3.45× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,800.0 | 1,100.0 | 3.45× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 6,050.0 | 1,750.0 | 3.46× faster |
| 3D vector negation | pre-existing rows | 447.0 | 129.0 | 3.47× faster |
| count nonzero | 1,024 elements | 1,059.0 | 305.5 | 3.47× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,605.0 | 2,770.0 | 3.47× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 385.0 | 111.0 | 3.47× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,900.0 | 1,700.0 | 3.47× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,250.0 | 1,800.0 | 3.47× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 7,650.0 | 2,200.0 | 3.48× faster |
| Output reuse: isposinf | 512 × 3, float64 | 3,005.0 | 860.0 | 3.49× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,000.0 | 2,000.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,600.0 | 1,600.0 | 3.50× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,700.0 | 4,200.0 | 3.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,750.0 | 500.0 | 3.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,750.0 | 500.0 | 3.50× faster |
| Output reuse: maximum | 8 × 3, float64 | 700.0 | 200.0 | 3.50× faster |
| Output reuse: positive | 512 × 3, float64 | 980.0 | 280.0 | 3.50× faster |
| random.uniform | 1,024 elements | 9,329.0 | 2,664.0 | 3.50× faster |
| integer floor divide | 1,024 elements, int64 | 7,739.4 | 2,196.7 | 3.52× faster |
| vecdot | 1,024 elements | 1,036.0 | 294.0 | 3.52× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 1,500.0 | 3.53× faster |
| isclose | 1,024 elements | 20,512.0 | 5,805.0 | 3.53× faster |
| Array method: min | 3 elements | 766.3 | 216.4 | 3.54× faster |
| Output reuse: round | 512 × 3, float64 | 1,630.0 | 460.0 | 3.54× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| fliplr | 1,024 elements | 456.0 | 128.5 | 3.55× faster |
| Array protocol: iter | 1,024 int64 elements | 29,889.0 | 8,421.3 | 3.55× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,100.0 | 2,000.0 | 3.55× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,250.0 | 4,000.0 | 3.56× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,700.0 | 1,600.0 | 3.56× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 13,200.0 | 3,700.0 | 3.57× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,200.0 | 3,700.0 | 3.57× faster |
| operator.floordiv | 1,024 elements | 8,091.9 | 2,267.4 | 3.57× faster |
| 2D vector addition | indexed row, tuple as right operand | 994.5 | 278.6 | 3.57× faster |
| random.rand | 3 elements | 666.0 | 186.5 | 3.57× faster |
| fliplr | 3 elements | 454.5 | 127.0 | 3.58× faster |
| Output reuse: less | 8 × 3, float64 | 680.0 | 190.0 | 3.58× faster |
| Output reuse: less equal | 8 × 3, float64 | 680.0 | 190.0 | 3.58× faster |
| bincount | 1,024 elements | 1,710.5 | 477.0 | 3.59× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,100.0 | 1,700.0 | 3.59× faster |
| linspace: endpoint=False | 512 samples | 5,555.0 | 1,545.0 | 3.60× faster |
| fromiter | 1,024 elements | 17,962.5 | 4,993.5 | 3.60× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,750.0 | 4,100.0 | 3.60× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,400.0 | 1,500.0 | 3.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,400.0 | 1,500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,450.0 | 4,000.0 | 3.61× faster |
| Output reuse: sum | 512 × 3, float64 | 7,270.0 | 2,010.0 | 3.62× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 1,007.9 | 277.4 | 3.63× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 1,012.7 | 278.6 | 3.63× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,000.0 | 1,100.0 | 3.64× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,220.0 | 610.0 | 3.64× faster |
| flatnonzero | 3 elements | 1,132.5 | 311.0 | 3.64× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,031.5 | 283.2 | 3.64× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 999.8 | 274.3 | 3.64× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 997.9 | 273.1 | 3.65× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,120.0 | 580.0 | 3.66× faster |
| 2D vector negation | pre-existing rows | 446.8 | 122.2 | 3.66× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,014.0 | 277.0 | 3.66× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 997.6 | 272.3 | 3.66× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,600.0 | 1,800.0 | 3.67× faster |
| 2D vector addition | indexed row, tuple as left operand | 1,011.8 | 275.8 | 3.67× faster |
| diag | 3 elements | 1,333.5 | 362.5 | 3.68× faster |
| eye | 2 × 2 | 1,447.5 | 392.5 | 3.69× faster |
| sign | 1,024 elements | 1,449.0 | 392.8 | 3.69× faster |
| Arguments: index range | 8 × 3, float64 | 2,370.0 | 640.0 | 3.70× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,042.4 | 281.4 | 3.70× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,300.0 | 1,700.0 | 3.71× faster |
| Output reuse: equal | 8 × 3, float64 | 705.0 | 190.0 | 3.71× faster |
| ptp | 1,024 elements | 3,042.0 | 819.5 | 3.71× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,490.0 | 940.0 | 3.71× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 1,400.0 | 3.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,600.0 | 700.0 | 3.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,600.0 | 700.0 | 3.71× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 780.0 | 210.0 | 3.71× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,700.0 | 1,800.0 | 3.72× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,041.1 | 279.5 | 3.72× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,140.0 | 1,110.0 | 3.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,600.0 | 1,500.0 | 3.73× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,041.2 | 278.5 | 3.74× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,500.0 | 2,000.0 | 3.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,186.0 | 316.1 | 3.75× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,590.0 | 690.0 | 3.75× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,520.0 | 1,470.0 | 3.76× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,240.0 | 330.0 | 3.76× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,033.2 | 274.5 | 3.76× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,400.0 | 1,700.0 | 3.76× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,400.0 | 1,700.0 | 3.76× faster |
| vstack | 1,024 elements | 3,473.5 | 921.5 | 3.77× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,200.0 | 3,500.0 | 3.77× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,058.0 | 280.3 | 3.77× faster |
| Output reuse: greater | 8 × 3, float64 | 680.0 | 180.0 | 3.78× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,850.0 | 3,400.0 | 3.78× faster |
| Arguments: take clip | 8 × 3, float64 | 1,210.0 | 320.0 | 3.78× faster |
| Output reuse: greater equal | 8 × 3, float64 | 700.0 | 185.0 | 3.78× faster |
| diag | 32 elements | 1,756.5 | 464.0 | 3.79× faster |
| vstack | 3 elements | 2,559.5 | 675.0 | 3.79× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,900.0 | 500.0 | 3.80× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,825.0 | 480.0 | 3.80× faster |
| intp | scalar 1,024 | 329.0 | 86.5 | 3.80× faster |
| ix  | 1,024 elements | 2,075.3 | 543.9 | 3.82× faster |
| variable-count repeat | 8 elements, int64, reversed | 2,100.0 | 550.0 | 3.82× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,750.0 | 3,600.0 | 3.82× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,350.0 | 1,400.0 | 3.82× faster |
| intp | scalar 3 | 329.5 | 86.0 | 3.83× faster |
| operator.xor | 1,024 elements | 1,250.9 | 326.2 | 3.83× faster |
| Output reuse: cumprod | 512 × 3, float64 | 6,980.0 | 1,820.0 | 3.84× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 999.6 | 259.8 | 3.85× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,700.0 | 3,300.0 | 3.85× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,250.0 | 3,700.0 | 3.85× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,850.0 | 740.0 | 3.85× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,100.0 | 3,400.0 | 3.85× faster |
| Array method: any | 3 elements | 1,418.5 | 368.0 | 3.85× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,700.0 | 700.0 | 3.86× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,450.0 | 4,000.0 | 3.86× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 5,800.0 | 1,500.0 | 3.87× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,200.0 | 1,600.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,950.0 | 3,600.0 | 3.88× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,600.0 | 1,700.0 | 3.88× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,600.0 | 1,700.0 | 3.88× faster |
| take | 3 elements | 1,058.5 | 272.5 | 3.88× faster |
| int64 | scalar 3 | 328.5 | 84.5 | 3.89× faster |
| int64 | scalar 1,024 | 328.5 | 84.5 | 3.89× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,600.0 | 4,000.0 | 3.90× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,755.0 | 450.0 | 3.90× faster |
| unique: return index | 512 elements | 16,555.0 | 4,240.0 | 3.90× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,900.0 | 3,550.0 | 3.92× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,700.0 | 1,200.0 | 3.92× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,820.0 | 720.0 | 3.92× faster |
| diff | 3 elements | 2,268.0 | 578.5 | 3.92× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,300.0 | 3,900.0 | 3.92× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,610.0 | 410.0 | 3.93× faster |
| ix  | 3 elements | 2,070.8 | 527.2 | 3.93× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 1,400.0 | 3.93× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,248.2 | 317.7 | 3.93× faster |
| trace | 32 × 32 | 1,323.0 | 336.5 | 3.93× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,038.2 | 264.0 | 3.93× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,900.0 | 1,500.0 | 3.93× faster |
| integer multiply | 1,024 elements, int64 | 1,189.1 | 302.3 | 3.93× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,600.0 | 3,200.0 | 3.94× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,700.0 | 1,700.0 | 3.94× faster |
| copysign | 1,024 elements | 2,873.0 | 728.5 | 3.94× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,540.0 | 390.0 | 3.95× faster |
| allclose | 1,024 elements | 22,495.5 | 5,681.5 | 3.96× faster |
| Arguments: searchsorted right | 8 elements | 1,110.0 | 280.0 | 3.96× faster |
| amin | 1,024 elements | 1,535.5 | 387.0 | 3.97× faster |
| Array protocol: iter | 3 int64 elements | 568.1 | 142.6 | 3.98× faster |
| clip | 1,024 elements | 2,680.9 | 672.8 | 3.98× faster |
| 2D vector addition | existing row, tuple as right operand | 783.0 | 196.4 | 3.99× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,550.0 | 3,900.0 | 3.99× faster |
| variable-count repeat | 8 elements, float64, reversed | 2,000.0 | 500.0 | 4.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,000.0 | 500.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 1,800.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,200.0 | 1,800.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 650.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,800.0 | 1,700.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,800.0 | 3,200.0 | 4.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,000.0 | 1,500.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 350.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,400.0 | 350.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 2,000.0 | 500.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| in-place left shift | 1,024 elements | 1,600.0 | 400.0 | 4.00× faster |
| integer operator.add | 1,024 elements, int64 | 1,215.2 | 301.7 | 4.03× faster |
| Output reuse: hypot | 8 × 3, float64 | 770.0 | 190.0 | 4.05× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,300.0 | 1,800.0 | 4.06× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,900.0 | 1,700.0 | 4.06× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,900.0 | 1,700.0 | 4.06× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,900.0 | 1,700.0 | 4.06× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,900.0 | 1,700.0 | 4.06× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,150.0 | 2,500.0 | 4.06× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,000.0 | 3,200.0 | 4.06× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,200.0 | 3,000.0 | 4.07× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 1,400.0 | 4.07× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 876.3 | 215.2 | 4.07× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,269.5 | 311.6 | 4.07× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,640.0 | 2,365.0 | 4.08× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,000.0 | 2,450.0 | 4.08× faster |
| positive | 1,024 elements | 807.6 | 197.6 | 4.09× faster |
| searchsorted | 1,024 elements | 15,842.0 | 3,872.5 | 4.09× faster |
| cumsum | 1,024 elements | 4,324.5 | 1,056.5 | 4.09× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,100.0 | 1,000.0 | 4.10× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 4,100.0 | 1,000.0 | 4.10× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,420.0 | 590.0 | 4.10× faster |
| distance | 1,024 elements | 2,804.3 | 683.2 | 4.10× faster |
| amax | 1,024 elements | 1,525.1 | 371.4 | 4.11× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,400.0 | 1,800.0 | 4.11× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,245.0 | 3,220.0 | 4.11× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,400.0 | 340.0 | 4.12× faster |
| determinant | 32 × 32 | 12,056.0 | 2,924.7 | 4.12× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,900.0 | 2,400.0 | 4.12× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,320.0 | 320.0 | 4.12× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,450.0 | 3,500.0 | 4.13× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 785.0 | 190.0 | 4.13× faster |
| identity | 2 × 2 | 1,678.0 | 406.0 | 4.13× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 750.0 | 4.13× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,900.0 | 700.0 | 4.14× faster |
| stack | 1,024 elements | 3,396.9 | 817.8 | 4.15× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,650.0 | 1,600.0 | 4.16× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,650.0 | 1,600.0 | 4.16× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 790.0 | 190.0 | 4.16× faster |
| Output reuse: right shift | 8 × 3, int64 | 790.0 | 190.0 | 4.16× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,200.0 | 2,450.0 | 4.16× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,000.0 | 1,200.0 | 4.17× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,500.0 | 3,000.0 | 4.17× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,700.0 | 1,600.0 | 4.19× faster |
| Output reuse: cumsum | 512 × 3, float64 | 6,895.0 | 1,645.0 | 4.19× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,150.0 | 1,700.0 | 4.21× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,150.0 | 3,600.0 | 4.21× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,590.0 | 1,090.0 | 4.21× faster |
| ravel multi index | 3 elements | 1,141.5 | 271.0 | 4.21× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,950.0 | 700.0 | 4.21× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,900.0 | 450.0 | 4.22× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,800.0 | 3,500.0 | 4.23× faster |
| 2D vector subtraction | existing row, tuple as left operand | 790.5 | 186.6 | 4.24× faster |
| arange | 1,024 elements | 889.9 | 210.0 | 4.24× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 785.6 | 185.2 | 4.24× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,715.0 | 1,110.0 | 4.25× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 778.9 | 183.3 | 4.25× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,250.0 | 1,000.0 | 4.25× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,800.0 | 1,600.0 | 4.25× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,800.0 | 1,600.0 | 4.25× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,550.0 | 600.0 | 4.25× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 400.0 | 4.25× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,550.0 | 600.0 | 4.25× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| identity | 32 × 32 | 2,259.0 | 531.5 | 4.25× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 777.0 | 182.5 | 4.26× faster |
| 2D vector addition | existing row, tuple as left operand | 785.9 | 184.3 | 4.26× faster |
| linalg.det | 32 × 32 | 13,355.0 | 3,123.6 | 4.28× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,670.0 | 390.0 | 4.28× faster |
| trace | 1 × 3 | 1,315.5 | 307.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| Output reuse: not equal | 8 × 3, float64 | 815.0 | 190.0 | 4.29× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,600.0 | 3,400.0 | 4.29× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,370.0 | 550.0 | 4.31× faster |
| broadcast arrays | 1,024 elements | 1,496.0 | 347.0 | 4.31× faster |
| expand dims | 1,024 elements | 1,600.5 | 371.0 | 4.31× faster |
| 3D vector addition | existing row, tuple as right operand | 817.6 | 189.3 | 4.32× faster |
| broadcast arrays | 3 elements | 1,500.0 | 347.0 | 4.32× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,500.0 | 1,500.0 | 4.33× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,500.0 | 1,500.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| Output reuse: left shift | 8 × 3, int64 | 780.0 | 180.0 | 4.33× faster |
| Array protocol: contains | 1,024 int64 elements | 2,490.6 | 573.9 | 4.34× faster |
| integer true divide | 3 elements, int64 | 957.7 | 220.4 | 4.35× faster |
| 2D vector subtraction | existing row, tuple as right operand | 786.1 | 180.7 | 4.35× faster |
| integer divide | 3 elements, int64 | 960.7 | 220.7 | 4.35× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,720.0 | 395.0 | 4.35× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,350.0 | 310.0 | 4.35× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,050.0 | 700.0 | 4.36× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 14,600.0 | 3,350.0 | 4.36× faster |
| rollaxis | 1 × 3 | 822.0 | 188.5 | 4.36× faster |
| 3D vector subtraction | existing row, tuple as left operand | 824.7 | 189.1 | 4.36× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,800.0 | 1,100.0 | 4.36× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 813.1 | 186.2 | 4.37× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 820.7 | 187.7 | 4.37× faster |
| vecdot | 3 elements | 833.0 | 190.5 | 4.37× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,200.0 | 2,100.0 | 4.38× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,700.0 | 1,300.0 | 4.38× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,840.0 | 875.0 | 4.39× faster |
| cross | 1,024 × 3 | 25,531.0 | 5,811.3 | 4.39× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,350.0 | 990.0 | 4.39× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,400.0 | 1,000.0 | 4.40× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,320.0 | 300.0 | 4.40× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 811.8 | 184.1 | 4.41× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 775.7 | 175.8 | 4.41× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,650.0 | 600.0 | 4.42× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,650.0 | 600.0 | 4.42× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,650.0 | 600.0 | 4.42× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 3,100.0 | 700.0 | 4.43× faster |
| rollaxis | 16 × 64 | 815.0 | 184.0 | 4.43× faster |
| Arguments: take clip | 512 × 3, float64 | 6,170.0 | 1,390.0 | 4.44× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 800.0 | 180.0 | 4.44× faster |
| Output reuse: stack | 8 × 3, float64 | 2,845.0 | 640.0 | 4.45× faster |
| integer positive | 1,024 elements, int64 | 953.6 | 214.4 | 4.45× faster |
| meshgrid | two 32-element vectors | 14,395.5 | 3,232.5 | 4.45× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,845.0 | 2,430.0 | 4.46× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 834.7 | 187.0 | 4.46× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,600.0 | 1,700.0 | 4.47× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 20,800.0 | 4,650.0 | 4.47× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,265.0 | 1,400.0 | 4.48× faster |
| integer add | 1,024 elements, int64 | 1,278.1 | 285.4 | 4.48× faster |
| 3D vector addition | existing row, tuple as left operand | 836.1 | 186.5 | 4.48× faster |
| isneginf | 1,024 elements | 2,691.5 | 598.5 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,150.0 | 700.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,350.0 | 300.0 | 4.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,350.0 | 300.0 | 4.50× faster |
| around | 1,024 elements | 1,690.0 | 375.0 | 4.51× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 21,200.0 | 4,700.0 | 4.51× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,650.0 | 2,800.0 | 4.52× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,210.0 | 710.0 | 4.52× faster |
| 3D vector subtraction | existing row, tuple as right operand | 827.6 | 183.0 | 4.52× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,805.0 | 620.0 | 4.52× faster |
| expand dims | 3 elements | 1,503.5 | 331.0 | 4.54× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,270.0 | 1,380.0 | 4.54× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,000.0 | 1,100.0 | 4.55× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,000.0 | 1,100.0 | 4.55× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,460.0 | 980.0 | 4.55× faster |
| degrees | 1,024 elements | 1,897.6 | 416.8 | 4.55× faster |
| broadcast to | 1,024 elements | 2,446.0 | 537.0 | 4.55× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,100.0 | 900.0 | 4.56× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,100.0 | 900.0 | 4.56× faster |
| all | 1,024 elements | 3,016.2 | 660.1 | 4.57× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,850.0 | 5,000.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,600.0 | 2,100.0 | 4.57× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,950.0 | 4,800.0 | 4.57× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,830.0 | 400.0 | 4.58× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,830.0 | 400.0 | 4.58× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,750.0 | 600.0 | 4.58× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,750.0 | 600.0 | 4.58× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 22,000.0 | 4,800.0 | 4.58× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 1,500.0 | 4.60× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,900.0 | 1,500.0 | 4.60× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,000.0 | 4.60× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,250.0 | 5,050.0 | 4.60× faster |
| full | 3 elements | 903.0 | 196.0 | 4.61× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 23,050.0 | 5,000.0 | 4.61× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,600.0 | 4,900.0 | 4.61× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 3,700.0 | 800.0 | 4.62× faster |
| Output reuse: divmod | 512 × 3, float64 | 21,470.0 | 4,640.0 | 4.63× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,600.0 | 5,100.0 | 4.63× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,150.0 | 5,000.0 | 4.63× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,300.0 | 4,600.0 | 4.63× faster |
| prod | 1,024 elements | 2,596.0 | 560.0 | 4.64× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 1,100.0 | 4.64× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,500.0 | 1,400.0 | 4.64× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,160.0 | 465.0 | 4.65× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,700.0 | 5,100.0 | 4.65× faster |
| rad2deg | 1,024 elements | 2,156.2 | 463.3 | 4.65× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,100.0 | 4,950.0 | 4.67× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 21,000.0 | 4,500.0 | 4.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 300.0 | 4.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,500.0 | 320.0 | 4.69× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,950.0 | 5,100.0 | 4.70× faster |
| full like | 3 elements | 1,203.0 | 255.5 | 4.71× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 9,900.0 | 2,100.0 | 4.71× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,150.0 | 4,900.0 | 4.72× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,200.0 | 1,100.0 | 4.73× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,300.0 | 4,500.0 | 4.73× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,565.0 | 2,020.0 | 4.74× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 3,100.0 | 4.74× faster |
| round | 1,024 elements | 1,481.5 | 312.0 | 4.75× faster |
| stack | 3 elements | 2,609.4 | 549.5 | 4.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,700.0 | 1,200.0 | 4.75× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,750.0 | 1,000.0 | 4.75× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,850.0 | 600.0 | 4.75× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,900.0 | 400.0 | 4.75× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,900.0 | 400.0 | 4.75× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,700.0 | 1,200.0 | 4.75× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,400.0 | 4,500.0 | 4.76× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,100.0 | 1,700.0 | 4.76× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,200.0 | 1,300.0 | 4.77× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,850.0 | 5,000.0 | 4.77× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 14,800.0 | 3,100.0 | 4.77× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,300.0 | 900.0 | 4.78× faster |
| inner | 3 elements | 1,021.5 | 212.0 | 4.82× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 24,100.0 | 5,000.0 | 4.82× faster |
| outer | 1,024 elements | 17,610.0 | 3,653.5 | 4.82× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 9,325.0 | 1,930.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,800.0 | 1,200.0 | 4.83× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,190.0 | 660.0 | 4.83× faster |
| diff | 1,024 elements | 3,229.0 | 668.0 | 4.83× faster |
| broadcast shapes | 3 elements | 1,408.5 | 290.0 | 4.86× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,300.0 | 1,500.0 | 4.87× faster |
| nonzero | 1,024 elements | 4,718.0 | 969.0 | 4.87× faster |
| Output reuse: std | 512 × 3, float64 | 29,465.0 | 6,050.0 | 4.87× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,510.0 | 310.0 | 4.87× faster |
| broadcast to | 3 elements | 2,387.5 | 490.0 | 4.87× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,900.0 | 800.0 | 4.88× faster |
| Output reuse: radians | 512 × 3, float64 | 2,540.0 | 520.0 | 4.88× faster |
| integer operator.positive | 1,024 elements, int64 | 950.7 | 194.6 | 4.89× faster |
| flatnonzero | 1,024 elements | 5,133.5 | 1,050.5 | 4.89× faster |
| broadcast shapes | 1,024 elements | 1,423.0 | 290.5 | 4.90× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 550.0 | 4.91× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,950.0 | 600.0 | 4.92× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,540.0 | 720.0 | 4.92× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,900.0 | 1,200.0 | 4.92× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 5,900.0 | 1,200.0 | 4.92× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,175.0 | 440.0 | 4.94× faster |
| matmul | 3 elements | 950.0 | 192.0 | 4.95× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,900.0 | 4,200.0 | 4.98× faster |
| interp.unordered | 3 elements | 996.0 | 199.5 | 4.99× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,500.0 | 1,300.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,500.0 | 1,300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,500.0 | 900.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,000.0 | 1,400.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 1,200.0 | 5.00× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 15,500.0 | 3,100.0 | 5.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,000.0 | 1,200.0 | 5.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,000.0 | 800.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,000.0 | 200.0 | 5.00× faster |
| Output reuse: var | 512 × 3, float64 | 28,185.0 | 5,635.0 | 5.00× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,550.0 | 4,700.0 | 5.01× faster |
| full like | 1,024 elements | 1,537.0 | 306.0 | 5.02× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,550.0 | 1,300.0 | 5.04× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,700.0 | 4,500.0 | 5.04× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,100.0 | 2,200.0 | 5.05× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 21,200.0 | 4,200.0 | 5.05× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 24,000.0 | 4,750.0 | 5.05× faster |
| Array method: sum | 3 elements | 690.5 | 136.5 | 5.06× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,300.0 | 4,600.0 | 5.07× faster |
| Arguments: prod dtype | 512 × 3, float64 | 7,960.0 | 1,570.0 | 5.07× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 21,300.0 | 4,200.0 | 5.07× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,600.0 | 1,300.0 | 5.08× faster |
| right shift | 1,024 elements | 1,808.9 | 356.1 | 5.08× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,850.0 | 4,300.0 | 5.08× faster |
| interp | 3 elements | 1,116.0 | 219.5 | 5.08× faster |
| where | 3 elements | 951.6 | 186.8 | 5.09× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,430.0 | 670.0 | 5.12× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,550.0 | 4,400.0 | 5.12× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 15,900.0 | 3,100.0 | 5.13× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 22,100.0 | 4,300.0 | 5.14× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 21,600.0 | 4,200.0 | 5.14× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,600.0 | 4,200.0 | 5.14× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,600.0 | 700.0 | 5.14× faster |
| full | 1,024 elements | 1,231.0 | 239.0 | 5.15× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 8,250.0 | 1,600.0 | 5.16× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,000.0 | 3,100.0 | 5.16× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,200.0 | 1,200.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,605.0 | 5,730.0 | 5.17× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,465.0 | 670.0 | 5.17× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,585.0 | 1,460.0 | 5.20× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,150.0 | 600.0 | 5.25× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,300.0 | 1,200.0 | 5.25× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,200.0 | 800.0 | 5.25× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,200.0 | 800.0 | 5.25× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,800.0 | 3,200.0 | 5.25× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,050.0 | 200.0 | 5.25× faster |
| Output reuse: mean | 512 × 3, float64 | 10,720.0 | 2,040.0 | 5.25× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 2,300.0 | 5.26× faster |
| Arguments: unique equal nan | 512 elements | 14,195.0 | 2,690.0 | 5.28× faster |
| left shift | 1,024 elements | 1,489.4 | 281.8 | 5.29× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,700.0 | 700.0 | 5.29× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,350.0 | 1,200.0 | 5.29× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,400.0 | 1,200.0 | 5.33× faster |
| in-place bitwise and | 1,024 elements | 1,600.0 | 300.0 | 5.33× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,615.0 | 5,365.0 | 5.33× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 15,500.0 | 2,900.0 | 5.34× faster |
| Arguments: var correction | 512 × 3, float64 | 28,385.0 | 5,300.0 | 5.36× faster |
| searchsorted | 3 elements | 1,092.0 | 203.5 | 5.37× faster |
| isposinf | 1,024 elements | 3,294.5 | 613.5 | 5.37× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,560.0 | 5,500.0 | 5.37× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,500.0 | 1,200.0 | 5.42× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,500.0 | 1,200.0 | 5.42× faster |
| Output reuse: stack | 512 × 3, float64 | 7,695.0 | 1,410.0 | 5.46× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 13,100.0 | 2,400.0 | 5.46× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,300.0 | 1,700.0 | 5.47× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,265.0 | 2,240.0 | 5.48× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,350.0 | 1,700.0 | 5.50× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,500.0 | 1,000.0 | 5.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,600.0 | 1,200.0 | 5.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,600.0 | 1,200.0 | 5.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 200.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,100.0 | 200.0 | 5.50× faster |
| in-place mod | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise and | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise or | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise xor | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place left shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place right shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| operator.right shift | 1,024 elements | 2,050.0 | 372.3 | 5.51× faster |
| hypot | 1,024 elements | 4,971.7 | 901.1 | 5.52× faster |
| integer operator.matmul | 3 elements, int64 | 944.3 | 170.9 | 5.53× faster |
| 2D vector cross product | pre-existing rows | 474.4 | 85.6 | 5.54× faster |
| interp | 1,024 elements | 8,003.5 | 1,442.5 | 5.55× faster |
| fabs | 1,024 elements | 2,596.0 | 467.5 | 5.55× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,955.0 | 5,200.0 | 5.57× faster |
| integer operator.true divide | 3 elements, int64 | 1,089.0 | 195.3 | 5.58× faster |
| Array protocol: repr | 1,024 int64 elements | 34,218.0 | 6,136.0 | 5.58× faster |
| hstack | 1,024 elements | 2,384.5 | 426.3 | 5.59× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,600.0 | 1,000.0 | 5.60× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,780.0 | 675.0 | 5.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,600.0 | 1,000.0 | 5.60× faster |
| argmin | 3 elements | 1,084.5 | 193.0 | 5.62× faster |
| Arguments: std correction | 512 × 3, float64 | 29,545.0 | 5,255.0 | 5.62× faster |
| array | 1,024 elements | 33,825.5 | 6,014.6 | 5.62× faster |
| around | 3 elements | 1,167.0 | 207.5 | 5.62× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,200.0 | 1,100.0 | 5.64× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,600.0 | 1,700.0 | 5.65× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,600.0 | 1,700.0 | 5.65× faster |
| in-place bitwise or | 1,024 elements | 1,700.0 | 300.0 | 5.67× faster |
| in-place bitwise xor | 1,024 elements | 1,700.0 | 300.0 | 5.67× faster |
| argmax | 3 elements | 1,072.5 | 189.0 | 5.67× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,490.0 | 790.0 | 5.68× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,615.0 | 460.0 | 5.68× faster |
| Array method: mean | 1,024 elements | 2,915.5 | 512.5 | 5.69× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,970.0 | 520.0 | 5.71× faster |
| argsort | 3 elements, non-monotonic | 1,250.5 | 218.5 | 5.72× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,300.0 | 1,100.0 | 5.73× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,415.0 | 770.0 | 5.73× faster |
| repeat | 3 elements | 1,148.0 | 199.5 | 5.75× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,350.0 | 1,100.0 | 5.77× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,250.0 | 730.0 | 5.82× faster |
| Output reuse: copysign | 512 × 3, float64 | 3,610.0 | 620.0 | 5.82× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,300.0 | 900.0 | 5.89× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,335.0 | 1,245.0 | 5.89× faster |
| sum | 1,024 elements | 1,795.3 | 304.3 | 5.90× faster |
| random.randint | 1,024 elements | 12,679.5 | 2,140.5 | 5.92× faster |
| Output reuse: hypot | 512 × 3, float64 | 7,410.0 | 1,250.0 | 5.93× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,750.0 | 800.0 | 5.94× faster |
| Output reuse: prod | 512 × 3, float64 | 6,295.0 | 1,060.0 | 5.94× faster |
| Output reuse: round | 8 × 3, float64 | 1,075.0 | 180.0 | 5.97× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,670.0 | 3,290.0 | 5.98× faster |
| meshgrid | two 3-element vectors | 12,771.0 | 2,125.0 | 6.01× faster |
| Output reuse: amax | 8 × 3, float64 | 2,175.0 | 360.0 | 6.04× faster |
| zeros like: dtype=bool | 8 elements | 1,275.0 | 210.0 | 6.07× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,500.0 | 900.0 | 6.11× faster |
| Output reuse: amin | 8 × 3, float64 | 2,205.0 | 360.0 | 6.13× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,200.0 | 1,500.0 | 6.13× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,200.0 | 1,500.0 | 6.13× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 25,714.5 | 4,192.5 | 6.13× faster |
| take | 1,024 elements | 4,542.0 | 740.5 | 6.13× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 20,900.0 | 3,400.0 | 6.15× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,550.0 | 900.0 | 6.17× faster |
| array split | 1,024 elements | 7,419.0 | 1,201.0 | 6.18× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,340.0 | 540.0 | 6.19× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| split | 1,024 elements | 8,145.5 | 1,313.0 | 6.20× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 17,700.0 | 2,850.0 | 6.21× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 850.0 | 6.24× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,200.0 | 2,900.0 | 6.28× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,650.0 | 900.0 | 6.28× faster |
| zeros like: dtype=float | 8 elements | 1,260.0 | 200.0 | 6.30× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,850.0 | 2,030.0 | 6.33× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 19,000.0 | 3,000.0 | 6.33× faster |
| zeros like: dtype=bool | 512 elements | 1,330.0 | 210.0 | 6.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,900.0 | 300.0 | 6.33× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,700.0 | 900.0 | 6.33× faster |
| sort | 1,024 elements, non-monotonic, repeated | 21,734.0 | 3,420.5 | 6.35× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 74,335.0 | 11,685.0 | 6.36× faster |
| Output reuse: nanmax | 512 × 3, float64 | 18,910.0 | 2,970.0 | 6.37× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,530.0 | 240.0 | 6.38× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,410.0 | 690.0 | 6.39× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,600.0 | 1,500.0 | 6.40× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,600.0 | 1,500.0 | 6.40× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| deg2rad | 1,024 elements | 1,882.8 | 293.9 | 6.41× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 10,300.0 | 1,600.0 | 6.44× faster |
| Arguments: sort descending | 512 × 3, float64 | 13,455.0 | 2,080.0 | 6.47× faster |
| Array method: any | 1,024 elements | 2,481.5 | 383.5 | 6.47× faster |
| zeros like: dtype=int | 512 elements | 1,490.0 | 230.0 | 6.48× faster |
| Array method: all | 3 elements | 1,380.2 | 212.7 | 6.49× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 75,520.0 | 11,625.0 | 6.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,200.0 | 800.0 | 6.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,600.0 | 400.0 | 6.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,950.0 | 300.0 | 6.50× faster |
| radians | 1,024 elements | 1,879.5 | 288.7 | 6.51× faster |
| split | 3 elements | 7,116.0 | 1,084.5 | 6.56× faster |
| Output reuse: argmin | 512 × 3, float64 | 5,850.0 | 890.0 | 6.57× faster |
| array split | 3 elements | 6,558.0 | 992.5 | 6.61× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 17,945.0 | 2,710.0 | 6.62× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 17,300.0 | 2,600.0 | 6.65× faster |
| Output reuse: sum | 8 × 3, float64 | 1,930.0 | 290.0 | 6.66× faster |
| operator.matmul | 3 elements | 957.5 | 143.5 | 6.67× faster |
| Output reuse: prod | 8 × 3, float64 | 1,870.0 | 280.0 | 6.68× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 20,100.0 | 3,000.0 | 6.70× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,090.0 | 460.0 | 6.72× faster |
| ravel multi index | 1,024 elements | 6,268.5 | 932.0 | 6.73× faster |
| zeros like: dtype=float | 512 elements | 1,480.0 | 220.0 | 6.73× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,400.0 | 1,100.0 | 6.73× faster |
| zeros like: dtype=int | 8 elements | 1,280.0 | 190.0 | 6.74× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,070.0 | 455.0 | 6.75× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,400.0 | 800.0 | 6.75× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 66,520.0 | 9,845.0 | 6.76× faster |
| operator.left shift | 1,024 elements | 1,716.3 | 253.7 | 6.77× faster |
| Array method: mean | 3 elements | 2,527.0 | 373.5 | 6.77× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 70,595.0 | 10,400.0 | 6.79× faster |
| Arguments: array split axis | 512 × 3, float64 | 6,450.0 | 950.0 | 6.79× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 22,500.0 | 3,300.0 | 6.82× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,500.0 | 1,100.0 | 6.82× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,000.0 | 3,950.0 | 6.84× faster |
| Arguments: array split axis | 8 × 3, float64 | 6,510.0 | 950.0 | 6.85× faster |
| argwhere | 1,024 elements | 6,995.2 | 1,013.2 | 6.90× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,600.0 | 1,100.0 | 6.91× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,225.0 | 900.0 | 6.92× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 28,835.0 | 4,120.0 | 7.00× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,200.0 | 600.0 | 7.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 800.0 | 7.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| nansum | 1,024 elements, finite/NaN | 10,305.0 | 1,472.0 | 7.00× faster |
| ones | 1,024 elements | 1,301.3 | 183.6 | 7.09× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,220.0 | 450.0 | 7.16× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,240.0 | 870.0 | 7.17× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 25,850.0 | 3,600.0 | 7.18× faster |
| zeros like | 1,024 elements | 1,397.8 | 193.9 | 7.21× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,970.0 | 550.0 | 7.22× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 7,090.0 | 980.0 | 7.23× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| unique: return index, return counts, return inverse | 512 elements | 34,395.0 | 4,735.0 | 7.26× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,300.0 | 1,000.0 | 7.30× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 26,650.0 | 3,600.0 | 7.40× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 24,500.0 | 3,300.0 | 7.42× faster |
| sin | 1,024 elements | 3,917.9 | 527.1 | 7.43× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,530.0 | 340.0 | 7.44× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,420.0 | 860.0 | 7.47× faster |
| cos | 1,024 elements | 3,924.0 | 525.3 | 7.47× faster |
| Arguments: unique options | 512 elements | 33,630.0 | 4,495.0 | 7.48× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,500.0 | 1,000.0 | 7.50× faster |
| prod | 3 elements | 1,417.0 | 188.5 | 7.52× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,400.0 | 1,900.0 | 7.58× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,040.0 | 665.0 | 7.58× faster |
| unique with inverse indices | 512 elements, int64, reversed | 30,000.0 | 3,950.0 | 7.59× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,750.0 | 2,600.0 | 7.60× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,900.0 | 250.0 | 7.60× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 25,200.0 | 3,300.0 | 7.64× faster |
| round | 3 elements | 1,046.2 | 136.8 | 7.65× faster |
| ones like | 3 elements | 1,442.0 | 188.5 | 7.65× faster |
| Output reuse: all | 8 × 3, float64 | 2,090.0 | 270.0 | 7.74× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 311,885.0 | 40,125.0 | 7.77× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,035.0 | 260.0 | 7.83× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,700.0 | 600.0 | 7.83× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,300.0 | 420.0 | 7.86× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,890.0 | 240.0 | 7.88× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,815.0 | 230.0 | 7.89× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,800.0 | 350.0 | 8.00× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,160.0 | 270.0 | 8.00× faster |
| Arguments: interp period | 8 elements | 11,005.0 | 1,370.0 | 8.03× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,990.0 | 620.0 | 8.05× faster |
| cumsum | 3 elements | 1,597.5 | 198.0 | 8.07× faster |
| Output reuse: floor divide | 512 × 3, float64 | 23,805.0 | 2,920.0 | 8.15× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,100.0 | 1,850.0 | 8.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,500.0 | 550.0 | 8.18× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,240.0 | 640.0 | 8.19× faster |
| ones like | 1,024 elements | 1,917.5 | 234.0 | 8.19× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 4,100.0 | 500.0 | 8.20× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,300.0 | 400.0 | 8.25× faster |
| ones | 3 elements | 1,001.4 | 120.6 | 8.30× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,100.0 | 250.0 | 8.40× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,945.0 | 230.0 | 8.46× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,440.0 | 170.0 | 8.47× faster |
| Output reuse: any | 8 × 3, float64 | 2,205.0 | 260.0 | 8.48× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 400.0 | 8.50× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,770.0 | 910.0 | 8.54× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,300.0 | 500.0 | 8.60× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 5,200.0 | 600.0 | 8.67× faster |
| indices | 2 × 2 | 2,992.5 | 344.5 | 8.69× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,500.0 | 400.0 | 8.75× faster |
| zeros like | 3 elements | 1,099.2 | 125.0 | 8.79× faster |
| mean | 1,024 elements | 3,440.0 | 391.0 | 8.80× faster |
| isneginf | 3 elements | 1,448.5 | 164.0 | 8.83× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,650.0 | 300.0 | 8.83× faster |
| clip | 3 elements | 1,996.5 | 224.5 | 8.89× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,690.0 | 190.0 | 8.89× faster |
| repeat | 1,024 elements | 6,978.0 | 784.0 | 8.90× faster |
| hstack | 3 elements | 1,667.8 | 185.8 | 8.98× faster |
| Output reuse: take | 8 × 3, float64 | 1,895.0 | 210.0 | 9.02× faster |
| 3D vector dot product | pre-existing rows | 754.2 | 83.3 | 9.05× faster |
| any | 3 elements | 2,176.0 | 240.0 | 9.07× faster |
| unique: return index | 8 elements | 5,840.0 | 640.0 | 9.12× faster |
| random.uniform | 3 elements | 2,132.5 | 233.0 | 9.15× faster |
| linspace | 1,024 elements | 6,752.7 | 734.3 | 9.20× faster |
| dot | 3 elements | 706.0 | 76.4 | 9.24× faster |
| 2D vector dot product | pre-existing rows | 762.9 | 82.0 | 9.30× faster |
| outer | 3 elements | 2,276.5 | 244.0 | 9.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 300.0 | 9.33× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,680.0 | 180.0 | 9.33× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,615.0 | 600.0 | 9.36× faster |
| interp.periodic | 3 elements | 11,815.0 | 1,256.5 | 9.40× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,790.0 | 610.0 | 9.49× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,850.0 | 300.0 | 9.50× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,655.0 | 490.0 | 9.50× faster |
| diagflat | 32 elements | 5,159.5 | 541.0 | 9.54× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 30,680.0 | 3,210.0 | 9.56× faster |
| ptp | 3 elements | 2,507.5 | 261.5 | 9.59× faster |
| Output reuse: all | 512 × 3, float64 | 9,295.0 | 960.0 | 9.68× faster |
| amax | 3 elements | 1,251.7 | 129.0 | 9.70× faster |
| Output reuse: take | 512 × 3, float64 | 6,240.0 | 635.0 | 9.83× faster |
| var | 1,024 elements | 12,016.5 | 1,212.5 | 9.91× faster |
| tile | 1,024 elements | 3,569.0 | 359.0 | 9.94× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 300.0 | 10.00× faster |
| linspace: dtype=int64 | 8 samples | 7,100.0 | 710.0 | 10.00× faster |
| amin | 3 elements | 1,273.7 | 126.8 | 10.04× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 25,200.0 | 2,500.0 | 10.08× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,655.0 | 560.0 | 10.10× faster |
| cumprod | 3 elements | 1,485.7 | 147.0 | 10.11× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 4,100.0 | 400.0 | 10.25× faster |
| unique: axis=0, return counts | 512 × 2 | 229,635.0 | 22,245.0 | 10.32× faster |
| sum | 3 elements | 1,398.3 | 135.4 | 10.33× faster |
| unravel index | 1,024 elements | 15,591.5 | 1,502.0 | 10.38× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 26,000.0 | 2,500.0 | 10.40× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,440.0 | 1,950.0 | 10.48× faster |
| tan | 1,024 elements | 5,885.1 | 560.1 | 10.51× faster |
| diagflat | 3 elements | 4,647.5 | 440.0 | 10.56× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 56,390.0 | 5,300.0 | 10.64× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,995.0 | 1,970.0 | 10.66× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,345.0 | 220.0 | 10.66× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,750.0 | 350.0 | 10.71× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 57,095.0 | 5,295.0 | 10.78× faster |
| arccos | 1,024 elements | 6,111.2 | 566.5 | 10.79× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,870.0 | 540.0 | 10.87× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 53,600.0 | 4,900.0 | 10.94× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,190.0 | 200.0 | 10.95× faster |
| std | 1,024 elements | 12,812.0 | 1,170.0 | 10.95× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,515.0 | 5,420.0 | 10.98× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,160.0 | 5,450.0 | 11.04× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,810.0 | 5,560.0 | 11.12× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,950.0 | 2,500.0 | 11.18× faster |
| linspace: dtype=float64 | 8 samples | 6,380.0 | 570.0 | 11.19× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,800.0 | 160.0 | 11.25× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,390.0 | 300.0 | 11.30× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 59,940.0 | 5,290.0 | 11.33× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 54,550.0 | 4,800.0 | 11.36× faster |
| unique: axis=0, return index | 512 × 2 | 253,410.0 | 22,270.0 | 11.38× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,885.0 | 600.0 | 11.47× faster |
| linspace: dtype=bool | 8 samples | 6,760.0 | 585.0 | 11.56× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 60,330.0 | 5,205.0 | 11.59× faster |
| 3D vector squared length | pre-existing rows | 837.5 | 71.7 | 11.68× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,390.0 | 290.0 | 11.69× faster |
| unique with inverse indices | 512 elements, float64, reversed | 30,500.0 | 2,600.0 | 11.73× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,100.0 | 1,200.0 | 11.75× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,580.0 | 5,240.0 | 11.75× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 275,315.0 | 23,395.0 | 11.77× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,600.0 | 390.0 | 11.79× faster |
| squared length | 3 elements | 868.4 | 73.5 | 11.81× faster |
| isposinf | 3 elements | 1,887.0 | 159.5 | 11.83× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,750.0 | 400.0 | 11.88× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,300.0 | 1,200.0 | 11.92× faster |
| 2D vector squared length | pre-existing rows | 848.7 | 70.9 | 11.97× faster |
| nansum | 3 elements, finite/NaN | 4,440.5 | 366.0 | 12.13× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,600.0 | 1,200.0 | 12.17× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,100.0 | 1,400.0 | 12.21× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,900.0 | 400.0 | 12.25× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,725.0 | 220.0 | 12.39× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 36,625.0 | 2,950.0 | 12.42× faster |
| linspace: endpoint=False | 8 samples | 5,045.0 | 400.0 | 12.61× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 12,700.0 | 1,000.0 | 12.70× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,200.0 | 1,100.0 | 12.91× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,365.0 | 260.0 | 12.94× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,250.0 | 1,100.0 | 12.95× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 23,700.0 | 1,800.0 | 13.17× faster |
| linspace: retstep=True | 8 samples | 5,670.0 | 430.0 | 13.19× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,300.0 | 1,300.0 | 13.31× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,470.0 | 560.0 | 13.34× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 18,170.0 | 1,350.0 | 13.46× faster |
| mean | 3 elements | 2,999.0 | 220.5 | 13.60× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,450.0 | 400.0 | 13.62× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,600.0 | 1,800.0 | 13.67× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,350.0 | 1,100.0 | 13.95× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 12,600.0 | 900.0 | 14.00× faster |
| all | 3 elements | 1,922.0 | 136.6 | 14.07× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,500.0 | 1,100.0 | 14.09× faster |
| random.seed | seed value | 1,426.5 | 100.5 | 14.19× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 17,100.0 | 1,200.0 | 14.25× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,740.0 | 260.0 | 14.38× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,850.0 | 1,100.0 | 14.41× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 17,500.0 | 1,200.0 | 14.58× faster |
| any | 1,024 elements | 3,524.5 | 240.0 | 14.69× faster |
| mean method: out | 512 × 4 × 3, float64 | 60,210.0 | 4,030.0 | 14.94× faster |
| linspace: array endpoints, axis=1 | 512 samples | 26,965.0 | 1,800.0 | 14.98× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 60,725.0 | 4,030.0 | 15.07× faster |
| tile | 3 elements | 3,006.5 | 199.0 | 15.11× faster |
| Output reuse: any | 512 × 3, float64 | 8,655.0 | 570.0 | 15.18× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,350.0 | 350.0 | 15.29× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 300.0 | 15.33× faster |
| mean function: out | 512 × 4 × 3, float64 | 61,160.0 | 3,950.0 | 15.48× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 61,090.0 | 3,935.0 | 15.52× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,000.0 | 900.0 | 15.56× faster |
| distance | 3 elements | 2,020.4 | 129.6 | 15.59× faster |
| linalg.norm | 3 elements | 1,350.4 | 86.2 | 15.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 300.0 | 15.67× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,700.0 | 300.0 | 15.67× faster |
| 3D vector distance | pre-existing rows | 2,184.6 | 138.3 | 15.80× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,160.0 | 200.0 | 15.80× faster |
| 2D vector distance | pre-existing rows | 2,157.9 | 136.3 | 15.83× faster |
| Output reuse: mean | 8 × 3, float64 | 4,615.0 | 290.0 | 15.91× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,600.0 | 850.0 | 16.00× faster |
| 2D vector length (norm) | pre-existing rows | 1,488.0 | 92.5 | 16.09× faster |
| squared distance | 3 elements | 1,450.3 | 90.0 | 16.11× faster |
| 3D vector length (norm) | pre-existing rows | 1,509.1 | 92.5 | 16.31× faster |
| 3D vector squared distance | pre-existing rows | 1,449.1 | 88.6 | 16.36× faster |
| sum function: out | 512 × 4 × 3, float64 | 57,530.0 | 3,495.0 | 16.46× faster |
| roll | 1,024 elements | 9,361.0 | 566.5 | 16.52× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 5,000.0 | 300.0 | 16.67× faster |
| 2D vector squared distance | pre-existing rows | 1,447.3 | 86.6 | 16.71× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,500.0 | 800.0 | 16.88× faster |
| Output reuse: var | 8 × 3, float64 | 10,860.0 | 640.0 | 16.97× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,700.0 | 800.0 | 17.12× faster |
| random.randint | 3 elements | 5,045.5 | 294.0 | 17.16× faster |
| in-place mod | 1,024 elements | 8,900.0 | 500.0 | 17.80× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,700.0 | 800.0 | 18.38× faster |
| linalg.det | 3 × 3 | 3,558.7 | 193.6 | 18.38× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,800.0 | 800.0 | 18.50× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,885.0 | 210.0 | 18.50× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,850.0 | 800.0 | 18.56× faster |
| unique | 1,024 elements | 15,413.0 | 821.2 | 18.77× faster |
| nanmax | 3 elements, finite/NaN | 2,968.5 | 158.0 | 18.79× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 15,100.0 | 800.0 | 18.88× faster |
| nanmin | 3 elements, finite/NaN | 2,990.5 | 158.0 | 18.93× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,560.0 | 240.0 | 19.00× faster |
| normalize | 3 elements | 2,506.6 | 129.4 | 19.37× faster |
| 3D vector normalization | pre-existing rows | 2,509.1 | 129.4 | 19.39× faster |
| determinant | 3 × 3 | 3,771.7 | 193.2 | 19.52× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 73,780.0 | 3,750.0 | 19.67× faster |
| Output reuse: std | 8 × 3, float64 | 11,815.0 | 600.0 | 19.69× faster |
| 2D vector normalization | pre-existing rows | 2,524.1 | 126.5 | 19.95× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,810.0 | 290.0 | 20.03× faster |
| roll | 3 elements | 8,439.0 | 419.5 | 20.12× faster |
| unique with inverse indices | 8 elements, int64, reversed | 14,100.0 | 700.0 | 20.14× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 57,625.0 | 2,860.0 | 20.15× faster |
| linspace | 3 elements | 5,213.8 | 258.3 | 20.19× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 76,895.0 | 3,770.0 | 20.40× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 16,350.0 | 800.0 | 20.44× faster |
| unique: return counts | 8 elements | 10,940.0 | 530.0 | 20.64× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,450.0 | 600.0 | 20.75× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,600.0 | 600.0 | 21.00× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,800.0 | 600.0 | 21.33× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 56,255.0 | 2,590.0 | 21.72× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 14,825.0 | 680.0 | 21.80× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 14,200.0 | 650.0 | 21.85× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 81,950.0 | 3,740.0 | 21.91× faster |
| unique: return index, return counts, return inverse | 8 elements | 20,265.0 | 920.0 | 22.03× faster |
| sum method: out | 512 × 4 × 3, float64 | 56,585.0 | 2,560.0 | 22.10× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,900.0 | 485.0 | 22.47× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 15,750.0 | 700.0 | 22.50× faster |
| unique with inverse indices | 8 elements, float64, reversed | 15,800.0 | 700.0 | 22.57× faster |
| linspace: array endpoints, axis=1 | 8 samples | 17,170.0 | 760.0 | 22.59× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 83,125.0 | 3,640.0 | 22.84× faster |
| argwhere | 3 elements | 3,675.9 | 156.9 | 23.43× faster |
| Arguments: unique equal nan | 8 elements | 10,260.0 | 430.0 | 23.86× faster |
| Arguments: var correction | 8 × 3, float64 | 11,020.0 | 455.0 | 24.22× faster |
| Arguments: unique options | 8 elements | 19,570.0 | 780.0 | 25.09× faster |
| Array protocol: contains | 3 int64 elements | 1,752.1 | 69.3 | 25.28× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,990.0 | 420.0 | 26.17× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,605.0 | 440.0 | 26.37× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 13,700.0 | 500.0 | 27.40× faster |
| Arguments: std correction | 8 × 3, float64 | 11,475.0 | 410.0 | 27.99× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,435.0 | 400.0 | 28.59× faster |
| unique | 3 elements | 8,800.0 | 294.2 | 29.91× faster |
| isclose | 3 elements | 15,560.5 | 429.5 | 36.23× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 43,965.0 | 950.0 | 46.28× faster |
| std | 3 elements | 10,669.0 | 216.5 | 49.28× faster |
| unique: axis=0, return index | 8 × 2 | 35,380.0 | 670.0 | 52.81× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 53,285.0 | 910.0 | 58.55× faster |
| var | 3 elements | 9,873.0 | 161.0 | 61.32× faster |
| unique: axis=0, return counts | 8 × 2 | 41,950.0 | 660.0 | 63.56× faster |
| allclose | 3 elements | 17,643.5 | 264.5 | 66.71× faster |
| cross | 3 elements | 16,626.0 | 131.4 | 126.53× faster |
| 3D vector cross product | pre-existing rows | 18,225.0 | 139.3 | 130.83× faster |
| Array protocol: repr | 3 int64 elements | 22,004.0 | 100.2 | 219.60× faster |
| coplanar | 4 points | 24,889.0 | 72.5 | 343.30× faster |
| coplanar | 1,024 points | 1,573,924.0 | 2,107.5 | 746.82× faster |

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
