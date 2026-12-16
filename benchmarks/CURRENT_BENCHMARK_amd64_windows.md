# nvarray full benchmark (amd64, windows)

**2026-12-16 11:25 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1992/1997**
Median nvarray vs NumPy: **3.58× faster** · Average nvarray vs NumPy: **5.73× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| ascontiguousarray **NumPy wins** | 3 elements | 83.5 | 87.0 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 84.5 | 87.5 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 85.0 | 87.0 | 1.02× slower |
| asarray **NumPy wins** | 1,024 elements | 85.5 | 87.5 | 1.02× slower |
| Output reuse: exp **NumPy wins** | 512 × 3, float64 | 7,250.0 | 7,390.0 | 1.02× slower |
| Array protocol: len | 1,024 int64 elements | 53.0 | 52.7 | 1.01× faster |
| Array protocol: len | 3 int64 elements | 53.6 | 52.5 | 1.02× faster |
| deg2rad | 3 elements | 416.2 | 405.9 | 1.03× faster |
| Array method: tobytes | 3 elements | 107.2 | 102.5 | 1.05× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,805.0 | 9,260.0 | 1.06× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 20,065.0 | 18,870.0 | 1.06× faster |
| Output reuse: power | 512 × 3, float64 | 27,660.0 | 25,975.0 | 1.06× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Array protocol: reversed | 3 int64 elements | 337.8 | 315.1 | 1.07× faster |
| Output reuse: log2 | 512 × 3, float64 | 13,390.0 | 12,450.0 | 1.08× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 88,774.0 | 82,350.5 | 1.08× faster |
| Array method: tolist | 3 elements | 141.3 | 131.0 | 1.08× faster |
| Output reuse: log10 | 512 × 3, float64 | 8,490.0 | 7,855.0 | 1.08× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 27,855.0 | 25,700.0 | 1.08× faster |
| Output reuse: sinh | 512 × 3, float64 | 12,510.0 | 11,510.0 | 1.09× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,270.0 | 8,490.0 | 1.09× faster |
| Output reuse: expm1 | 512 × 3, float64 | 9,590.0 | 8,735.0 | 1.10× faster |
| Output reuse: log | 512 × 3, float64 | 8,025.0 | 7,255.0 | 1.11× faster |
| log1p | 1,024 elements | 7,741.5 | 6,978.0 | 1.11× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 135.0 | 1.11× faster |
| arcsinh | 1,024 elements | 18,698.5 | 16,816.0 | 1.11× faster |
| arcsin | 1,024 elements | 6,802.5 | 6,105.0 | 1.11× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 68,953.0 | 61,823.0 | 1.12× faster |
| log2 | 1,024 elements | 9,269.5 | 8,197.0 | 1.13× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 76,446.0 | 67,533.5 | 1.13× faster |
| log10 | 1,024 elements | 6,029.5 | 5,326.5 | 1.13× faster |
| sinh | 1,024 elements | 8,813.0 | 7,778.5 | 1.13× faster |
| Output reuse: arctan | 512 × 3, float64 | 7,950.0 | 7,010.0 | 1.13× faster |
| sin out | 512 elements | 2,930.0 | 2,580.0 | 1.14× faster |
| Output reuse: log1p | 512 × 3, float64 | 11,075.0 | 9,725.0 | 1.14× faster |
| Output reuse: tan | 512 × 3, float64 | 6,560.0 | 5,740.0 | 1.14× faster |
| Array method: tolist | 1,024 elements | 17,286.0 | 15,014.0 | 1.15× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Array method: tobytes | 1,024 elements | 277.6 | 239.0 | 1.16× faster |
| expm1 | 1,024 elements | 6,651.0 | 5,720.5 | 1.16× faster |
| log | 1,024 elements | 5,807.0 | 4,990.5 | 1.16× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,100.0 | 1,800.0 | 1.17× faster |
| Array method: transpose | 3 elements | 242.5 | 204.0 | 1.19× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,708.1 | 2,258.2 | 1.20× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| sqrt | 1,024 elements | 1,370.0 | 1,138.7 | 1.20× faster |
| arctan | 1,024 elements | 5,994.5 | 4,964.5 | 1.21× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 55,957.0 | 46,135.0 | 1.21× faster |
| Output reuse: ceil | 512 × 3, float64 | 850.0 | 700.0 | 1.21× faster |
| Array method: tolist.rows | 3 × 3 float64 | 215.0 | 177.0 | 1.21× faster |
| exp | 1,024 elements | 5,888.5 | 4,816.0 | 1.22× faster |
| Output reuse: floor | 512 × 3, float64 | 860.0 | 700.0 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Output reuse: cos | 512 × 3, float64 | 4,770.0 | 3,865.0 | 1.23× faster |
| Array method: transpose | 1,024 elements | 247.5 | 199.0 | 1.24× faster |
| Array method: reshape | 1,024 elements | 225.2 | 180.6 | 1.25× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 950.0 | 1.26× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,620.0 | 1,280.0 | 1.27× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| floor | 3 elements | 398.3 | 303.2 | 1.31× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 14,310.0 | 10,860.0 | 1.32× faster |
| Output reuse: sin | 512 × 3, float64 | 4,990.0 | 3,760.0 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 120.0 | 1.33× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 810.0 | 600.0 | 1.35× faster |
| vector norm: ord=3, axis=0 | 512 elements | 14,040.0 | 10,380.0 | 1.35× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| ceil | 1,024 elements | 743.4 | 530.4 | 1.40× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,324.2 | 2,363.6 | 1.41× faster |
| Output reuse: trunc | 512 × 3, float64 | 890.0 | 630.0 | 1.41× faster |
| Array method: reshape | 3 elements | 225.3 | 159.4 | 1.41× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,700.0 | 1,900.0 | 1.42× faster |
| float64 | scalar 1,024 | 133.0 | 93.5 | 1.42× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| float64 | scalar 3 | 133.5 | 92.0 | 1.45× faster |
| iterable | 3 elements | 132.0 | 90.5 | 1.46× faster |
| iterable | 1,024 elements | 134.0 | 91.5 | 1.46× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| add | 3 elements | 433.6 | 288.8 | 1.50× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 198.5 | 131.0 | 1.52× faster |
| pow | 3 elements | 470.6 | 308.9 | 1.52× faster |
| power | 3 elements | 470.9 | 308.8 | 1.52× faster |
| Output reuse: sinh | 8 × 3, float64 | 580.0 | 380.0 | 1.53× faster |
| trunc | 1,024 elements | 782.5 | 504.5 | 1.55× faster |
| Array method: ravel | 3 elements | 153.3 | 98.5 | 1.56× faster |
| floor | 1,024 elements | 817.6 | 523.3 | 1.56× faster |
| Output reuse: log2 | 8 × 3, float64 | 600.0 | 380.0 | 1.58× faster |
| Output reuse: log1p | 8 × 3, float64 | 570.0 | 360.0 | 1.58× faster |
| multiply | 3 elements | 420.0 | 263.1 | 1.60× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| Array method: ravel | 1,024 elements | 153.5 | 95.8 | 1.60× faster |
| sqrt out | 512 elements | 805.0 | 500.0 | 1.61× faster |
| Arguments: empty like shape | 8 × 3, float64 | 420.0 | 260.0 | 1.62× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,800.0 | 1,100.0 | 1.64× faster |
| mod | 3 elements | 459.5 | 280.1 | 1.64× faster |
| Output reuse: arcsin | 8 × 3, float64 | 560.0 | 340.0 | 1.65× faster |
| Output reuse: divide | 512 × 3, float64 | 1,520.0 | 920.0 | 1.65× faster |
| divide | 1,024 elements | 988.5 | 598.2 | 1.65× faster |
| Arguments: bincount weights | 512 elements | 1,260.0 | 760.0 | 1.66× faster |
| Output reuse: signbit | 512 × 3, float64 | 680.0 | 410.0 | 1.66× faster |
| subtract | 3 elements | 423.8 | 255.5 | 1.66× faster |
| Output reuse: expm1 | 8 × 3, float64 | 550.0 | 330.0 | 1.67× faster |
| remainder | 3 elements | 459.0 | 275.3 | 1.67× faster |
| Output reuse: arctan | 8 × 3, float64 | 540.0 | 320.0 | 1.69× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,000.0 | 1.70× faster |
| Output reuse: exp | 8 × 3, float64 | 510.0 | 300.0 | 1.70× faster |
| fmax | 1,024 elements | 881.5 | 518.0 | 1.70× faster |
| minimum | 1,024 elements | 816.0 | 477.5 | 1.71× faster |
| Output reuse: log10 | 8 × 3, float64 | 530.0 | 310.0 | 1.71× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,600.0 | 2,100.0 | 1.71× faster |
| nvarray | 3 elements | 193.2 | 112.7 | 1.71× faster |
| zeros | 3 elements | 191.9 | 111.4 | 1.72× faster |
| integer abs | 1,024 elements, int64 | 1,114.1 | 643.3 | 1.73× faster |
| Output reuse: log | 8 × 3, float64 | 520.0 | 300.0 | 1.73× faster |
| fabs | 3 elements | 394.0 | 227.0 | 1.74× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,203.6 | 2,419.3 | 1.74× faster |
| integer true divide | 1,024 elements, int64 | 2,630.5 | 1,512.2 | 1.74× faster |
| Output reuse: negative | 512 × 3, float64 | 750.0 | 430.0 | 1.74× faster |
| empty | 3 elements | 188.0 | 107.6 | 1.75× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| fmin.different | 1,024 elements | 846.5 | 482.5 | 1.75× faster |
| isfinite | 1,024 elements | 701.5 | 399.0 | 1.76× faster |
| integer divide | 1,024 elements, int64 | 2,634.1 | 1,493.6 | 1.76× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,500.0 | 850.0 | 1.76× faster |
| in-place floor divide | 1,024 elements | 2,300.0 | 1,300.0 | 1.77× faster |
| integer absolute | 1,024 elements, int64 | 1,087.3 | 613.8 | 1.77× faster |
| trunc | 3 elements | 420.0 | 234.0 | 1.79× faster |
| fmin | 1,024 elements | 945.0 | 526.5 | 1.79× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,081.2 | 601.1 | 1.80× faster |
| Output reuse: arccos | 8 × 3, float64 | 540.0 | 300.0 | 1.80× faster |
| Output reuse: clip | 512 × 3, float64 | 2,990.0 | 1,660.0 | 1.80× faster |
| negative | 1,024 elements | 711.7 | 394.3 | 1.80× faster |
| Output reuse: power | 8 × 3, float64 | 1,120.0 | 620.0 | 1.81× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,800.0 | 2,100.0 | 1.81× faster |
| 3D vector addition | pre-existing rows | 468.4 | 258.8 | 1.81× faster |
| absolute | 1,024 elements | 726.7 | 401.3 | 1.81× faster |
| true divide | 1,024 elements | 1,019.8 | 562.7 | 1.81× faster |
| maximum | 1,024 elements | 854.6 | 471.2 | 1.81× faster |
| floor divide | 3 elements | 458.7 | 252.6 | 1.82× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,694.3 | 1,474.1 | 1.83× faster |
| 2D vector addition | pre-existing rows | 466.3 | 255.0 | 1.83× faster |
| Array protocol: pickle | 1,024 int64 elements | 7,123.6 | 3,862.7 | 1.84× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,600.0 | 1,400.0 | 1.86× faster |
| zeros | 1,024 elements | 341.4 | 183.8 | 1.86× faster |
| Output reuse: rint | 512 × 3, float64 | 830.0 | 445.0 | 1.87× faster |
| ndim | 3 elements | 204.5 | 109.5 | 1.87× faster |
| ndim | 1,024 elements | 204.5 | 109.5 | 1.87× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 26,405.0 | 14,115.0 | 1.87× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,750.0 | 3,600.0 | 1.88× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| size | 1,024 elements | 248.5 | 132.5 | 1.88× faster |
| linalg.norm | 1,024 elements | 1,597.0 | 849.6 | 1.88× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,950.0 | 2,100.0 | 1.88× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,700.0 | 900.0 | 1.89× faster |
| Arguments: empty like shape | 512 × 3, float64 | 510.0 | 270.0 | 1.89× faster |
| Output reuse: tan | 8 × 3, float64 | 510.0 | 270.0 | 1.89× faster |
| logical and | 1,024 elements | 1,551.9 | 820.3 | 1.89× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 27,360.0 | 14,460.0 | 1.89× faster |
| empty like | 3 elements | 300.0 | 157.5 | 1.90× faster |
| less equal | 1,024 elements | 696.7 | 365.1 | 1.91× faster |
| 3D vector component-wise multiplication | pre-existing rows | 472.9 | 247.4 | 1.91× faster |
| rint | 1,024 elements | 791.0 | 413.5 | 1.91× faster |
| arctan2 | 1,024 elements | 15,647.0 | 8,174.1 | 1.91× faster |
| isscalar | 3 elements | 644.5 | 335.5 | 1.92× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,480.0 | 1,290.0 | 1.92× faster |
| Arguments: fromiter count | 8 Python integers | 810.0 | 420.0 | 1.93× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,080.0 | 560.0 | 1.93× faster |
| integer power | 1,024 elements, int64 | 2,209.3 | 1,145.1 | 1.93× faster |
| interp.periodic | 1,024 elements | 51,586.5 | 26,731.5 | 1.93× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 27,235.0 | 14,100.0 | 1.93× faster |
| 2D vector component-wise multiplication | pre-existing rows | 470.5 | 243.3 | 1.93× faster |
| integer pow | 1,024 elements, int64 | 2,222.1 | 1,147.9 | 1.94× faster |
| size | 3 elements | 258.5 | 133.5 | 1.94× faster |
| Output reuse: isfinite | 512 × 3, float64 | 740.0 | 380.0 | 1.95× faster |
| Array method: max | 1,024 elements | 958.6 | 491.8 | 1.95× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 570.0 | 290.0 | 1.97× faster |
| Array protocol: unpickle | 3 int64 elements | 3,885.0 | 1,974.4 | 1.97× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,695.0 | 860.0 | 1.97× faster |
| Array method: min | 1,024 elements | 938.1 | 475.6 | 1.97× faster |
| not equal | 1,024 elements | 713.1 | 361.4 | 1.97× faster |
| Output reuse: isinf | 512 × 3, float64 | 760.0 | 385.0 | 1.97× faster |
| mod | 1,024 elements | 14,694.0 | 7,432.6 | 1.98× faster |
| integer add | 3 elements, int64 | 421.8 | 212.5 | 1.98× faster |
| 3D vector subtraction | pre-existing rows | 477.7 | 240.6 | 1.99× faster |
| remainder | 1,024 elements | 14,721.0 | 7,410.4 | 1.99× faster |
| arcsinh | 3 elements | 472.5 | 237.5 | 1.99× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| sin out | 8 elements | 420.0 | 210.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,700.0 | 1,850.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 350.0 | 2.00× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,480.0 | 740.0 | 2.00× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,390.0 | 695.0 | 2.00× faster |
| Output reuse: radians | 8 × 3, float64 | 440.0 | 220.0 | 2.00× faster |
| Output reuse: degrees | 8 × 3, float64 | 440.0 | 220.0 | 2.00× faster |
| Output reuse: square | 8 × 3, float64 | 420.0 | 210.0 | 2.00× faster |
| frombuffer.writable | 3 elements | 259.5 | 129.5 | 2.00× faster |
| sinh | 3 elements | 436.0 | 217.0 | 2.01× faster |
| abs | 1,024 elements | 806.5 | 400.9 | 2.01× faster |
| nvarray | 1,024 elements | 337.0 | 167.1 | 2.02× faster |
| isscalar | 1,024 elements | 660.5 | 327.5 | 2.02× faster |
| Output reuse: abs | 512 × 3, float64 | 850.0 | 420.0 | 2.02× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,050.0 | 2,000.0 | 2.02× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,440.0 | 710.0 | 2.03× faster |
| integer multiply | 3 elements, int64 | 430.4 | 212.0 | 2.03× faster |
| arctan | 3 elements | 421.0 | 206.5 | 2.04× faster |
| empty | 1,024 elements | 240.2 | 117.8 | 2.04× faster |
| equal | 1,024 elements | 692.3 | 338.7 | 2.04× faster |
| exp | 3 elements | 437.0 | 213.5 | 2.05× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,850.0 | 900.0 | 2.06× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,800.0 | 2.06× faster |
| Output reuse: remainder | 512 × 3, float64 | 23,695.0 | 11,525.0 | 2.06× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,900.0 | 1,410.0 | 2.06× faster |
| logical xor | 3 elements | 419.0 | 203.7 | 2.06× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 990.0 | 480.0 | 2.06× faster |
| frombuffer.writable | 1,024 elements | 262.0 | 127.0 | 2.06× faster |
| arcsin | 3 elements | 438.0 | 212.0 | 2.07× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 620.0 | 300.0 | 2.07× faster |
| cumprod | 1,024 elements | 5,141.6 | 2,484.0 | 2.07× faster |
| integer operator.power | 1,024 elements, int64 | 2,333.0 | 1,126.9 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,800.0 | 2,800.0 | 2.07× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,305.0 | 630.0 | 2.07× faster |
| right shift | 3 elements | 414.0 | 199.8 | 2.07× faster |
| pow | 1,024 elements | 17,331.5 | 8,362.2 | 2.07× faster |
| left shift | 3 elements | 416.0 | 200.3 | 2.08× faster |
| less | 1,024 elements | 700.0 | 336.5 | 2.08× faster |
| normalize | 1,024 elements | 3,346.2 | 1,606.3 | 2.08× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,500.0 | 1,200.0 | 2.08× faster |
| power | 1,024 elements | 17,522.5 | 8,392.6 | 2.09× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,900.0 | 3,300.0 | 2.09× faster |
| signbit | 1,024 elements | 711.5 | 339.5 | 2.10× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,560.0 | 2,650.0 | 2.10× faster |
| Output reuse: trunc | 8 × 3, float64 | 420.0 | 200.0 | 2.10× faster |
| log10 | 3 elements | 437.0 | 208.0 | 2.10× faster |
| square | 3 elements | 417.5 | 198.5 | 2.10× faster |
| integer floor divide | 3 elements, int64 | 449.1 | 213.2 | 2.11× faster |
| cos | 3 elements | 401.3 | 190.5 | 2.11× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,900.0 | 2,800.0 | 2.11× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,900.0 | 2,800.0 | 2.11× faster |
| log1p | 3 elements | 413.0 | 196.0 | 2.11× faster |
| Output reuse: cos | 8 × 3, float64 | 485.0 | 230.0 | 2.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,900.0 | 900.0 | 2.11× faster |
| fromiter | 3 elements | 686.5 | 325.0 | 2.11× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| greater equal | 1,024 elements | 710.2 | 335.0 | 2.12× faster |
| log2 | 3 elements | 445.0 | 209.5 | 2.12× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| Arguments: transpose axes | 8 × 3, float64 | 510.0 | 240.0 | 2.12× faster |
| sin | 3 elements | 386.1 | 181.6 | 2.13× faster |
| Output reuse: sin | 8 × 3, float64 | 490.0 | 230.0 | 2.13× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,250.0 | 3,400.0 | 2.13× faster |
| logical or | 3 elements | 427.0 | 199.9 | 2.14× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,200.0 | 2,900.0 | 2.14× faster |
| integer subtract | 3 elements, int64 | 428.5 | 200.4 | 2.14× faster |
| 2D vector subtraction | pre-existing rows | 505.7 | 236.4 | 2.14× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,300.0 | 3,400.0 | 2.15× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 439.1 | 204.5 | 2.15× faster |
| greater | 1,024 elements | 717.5 | 333.9 | 2.15× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 10,100.0 | 4,700.0 | 2.15× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,350.0 | 9,000.0 | 2.15× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,600.0 | 2,600.0 | 2.15× faster |
| array | 3 elements | 401.1 | 185.4 | 2.16× faster |
| arctan2 | 3 elements | 494.5 | 228.5 | 2.16× faster |
| subtract | 1,024 elements | 787.8 | 363.6 | 2.17× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| integer operator.add | 3 elements, int64 | 466.8 | 215.3 | 2.17× faster |
| rad2deg | 3 elements | 393.8 | 181.5 | 2.17× faster |
| degrees | 3 elements | 392.6 | 180.9 | 2.17× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,500.0 | 690.0 | 2.17× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,400.0 | 3,400.0 | 2.18× faster |
| log | 3 elements | 445.5 | 204.5 | 2.18× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,400.0 | 8,900.0 | 2.18× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,000.0 | 3,200.0 | 2.19× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,500.0 | 1,600.0 | 2.19× faster |
| Array protocol: pickle | 3 int64 elements | 6,258.0 | 2,860.5 | 2.19× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,300.0 | 1,500.0 | 2.20× faster |
| Array method: copy | 3 elements | 283.6 | 128.8 | 2.20× faster |
| bitwise xor | 3 elements | 429.6 | 195.0 | 2.20× faster |
| argmax | 1,024 elements | 1,295.5 | 588.0 | 2.20× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,750.0 | 1,700.0 | 2.21× faster |
| 2D vector component-wise division | pre-existing rows | 433.6 | 196.3 | 2.21× faster |
| where(condition): 1d | 8 elements | 420.0 | 190.0 | 2.21× faster |
| Output reuse: logical not | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,400.0 | 4,700.0 | 2.21× faster |
| integer minimum | 1,024 elements, int64 | 829.2 | 374.5 | 2.21× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 510.0 | 230.0 | 2.22× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 20,000.0 | 9,000.0 | 2.22× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,450.0 | 4,700.0 | 2.22× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,900.0 | 8,500.0 | 2.22× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,250.0 | 9,100.0 | 2.23× faster |
| Output reuse: isnan | 512 × 3, float64 | 690.0 | 310.0 | 2.23× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,900.0 | 2,200.0 | 2.23× faster |
| integer remainder | 1,024 elements, int64 | 8,119.0 | 3,641.4 | 2.23× faster |
| Arguments: stack dtype | 512 × 3, float64 | 5,110.0 | 2,290.0 | 2.23× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,700.0 | 2.24× faster |
| integer mod | 1,024 elements, int64 | 8,153.6 | 3,641.4 | 2.24× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,500.0 | 2,900.0 | 2.24× faster |
| integer greater | 1,024 elements, int64 | 818.5 | 364.9 | 2.24× faster |
| integer maximum | 1,024 elements, int64 | 854.7 | 380.8 | 2.24× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| where(condition): 1d | 512 elements | 1,980.0 | 880.0 | 2.25× faster |
| frombuffer | 3 elements | 271.5 | 120.5 | 2.25× faster |
| 3D vector component-wise division | pre-existing rows | 455.4 | 202.0 | 2.25× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,500.0 | 1,550.0 | 2.26× faster |
| Arguments: transpose axes | 512 × 3, float64 | 520.0 | 230.0 | 2.26× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,000.0 | 8,400.0 | 2.26× faster |
| Output reuse: greater equal | 512 × 3, float64 | 950.0 | 420.0 | 2.26× faster |
| Output reuse: sign | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| Array method: flatten | 3 elements | 289.1 | 127.7 | 2.26× faster |
| matmul | 1,024 elements | 1,120.4 | 494.7 | 2.26× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,110.0 | 490.0 | 2.27× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 3,400.0 | 1,500.0 | 2.27× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 750.0 | 2.27× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,500.0 | 8,600.0 | 2.27× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,141.1 | 3,590.1 | 2.27× faster |
| Output reuse: square | 512 × 3, float64 | 840.0 | 370.0 | 2.27× faster |
| Arguments: astype dtype | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| integer mod | 3 elements, int64 | 442.9 | 194.2 | 2.28× faster |
| integer power | 3 elements, int64 | 428.8 | 187.7 | 2.28× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 700.0 | 2.29× faster |
| integer pow | 3 elements, int64 | 428.6 | 187.4 | 2.29× faster |
| isinf | 1,024 elements | 672.0 | 293.5 | 2.29× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 1,700.0 | 2.29× faster |
| bitwise and | 3 elements | 469.4 | 204.2 | 2.30× faster |
| integer less equal | 1,024 elements, int64 | 831.5 | 361.7 | 2.30× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,300.0 | 1,000.0 | 2.30× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,300.0 | 1,000.0 | 2.30× faster |
| Output reuse: add | 512 × 3, float64 | 1,150.0 | 500.0 | 2.30× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 27,150.0 | 11,800.0 | 2.30× faster |
| integer remainder | 3 elements, int64 | 446.3 | 193.9 | 2.30× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 1,650.0 | 2.30× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 27,300.0 | 11,850.0 | 2.30× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 530.0 | 230.0 | 2.30× faster |
| where(condition): 2d | 512 × 2 | 6,515.0 | 2,820.0 | 2.31× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,900.0 | 2,550.0 | 2.31× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,195.0 | 1,380.0 | 2.32× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,400.0 | 1,900.0 | 2.32× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,750.0 | 2,050.0 | 2.32× faster |
| Output reuse: less equal | 512 × 3, float64 | 950.0 | 410.0 | 2.32× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,800.0 | 2,500.0 | 2.32× faster |
| integer less | 1,024 elements, int64 | 832.3 | 358.4 | 2.32× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 1,550.0 | 2.32× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,950.0 | 1,700.0 | 2.32× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,700.0 | 4,600.0 | 2.33× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 27,450.0 | 11,800.0 | 2.33× faster |
| Output reuse: ptp | 512 × 3, float64 | 32,175.0 | 13,800.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 2,100.0 | 2.33× faster |
| sqrt out | 8 elements | 420.0 | 180.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 300.0 | 2.33× faster |
| bitwise or | 3 elements | 454.8 | 194.7 | 2.34× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 26,400.0 | 11,300.0 | 2.34× faster |
| integer greater equal | 1,024 elements, int64 | 837.2 | 358.2 | 2.34× faster |
| Output reuse: rint | 8 × 3, float64 | 410.0 | 175.0 | 2.34× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,500.0 | 11,300.0 | 2.35× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,700.0 | 2.35× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,600.0 | 11,300.0 | 2.35× faster |
| Array method: astype | 3 elements | 380.8 | 161.7 | 2.35× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,800.0 | 8,400.0 | 2.36× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,650.0 | 700.0 | 2.36× faster |
| logical or | 1,024 elements | 1,535.2 | 651.2 | 2.36× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,770.0 | 750.0 | 2.36× faster |
| equal | 3 elements | 422.7 | 178.8 | 2.36× faster |
| multiply | 1,024 elements | 792.3 | 335.0 | 2.37× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,550.0 | 1,500.0 | 2.37× faster |
| where(condition): 2d | 8 × 2 | 710.0 | 300.0 | 2.37× faster |
| integer equal | 3 elements, int64 | 433.1 | 183.0 | 2.37× faster |
| frombuffer | 1,024 elements | 275.0 | 116.0 | 2.37× faster |
| ceil | 3 elements | 402.1 | 169.5 | 2.37× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 27,300.0 | 11,500.0 | 2.37× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 26,600.0 | 11,200.0 | 2.38× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,400.0 | 1,850.0 | 2.38× faster |
| integer not equal | 3 elements, int64 | 437.9 | 184.0 | 2.38× faster |
| hypot | 3 elements | 422.0 | 177.2 | 2.38× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,100.0 | 3,400.0 | 2.38× faster |
| integer less equal | 3 elements, int64 | 436.5 | 183.2 | 2.38× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,150.0 | 900.0 | 2.39× faster |
| Output reuse: abs | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| floor divide | 1,024 elements | 14,798.0 | 6,178.5 | 2.40× faster |
| integer greater | 3 elements, int64 | 440.3 | 183.7 | 2.40× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,400.0 | 1,000.0 | 2.40× faster |
| greater | 3 elements | 430.0 | 179.1 | 2.40× faster |
| integer less | 3 elements, int64 | 441.9 | 184.0 | 2.40× faster |
| Output reuse: greater | 512 × 3, float64 | 1,010.0 | 420.0 | 2.40× faster |
| integer greater equal | 3 elements, int64 | 439.7 | 182.8 | 2.41× faster |
| less equal | 3 elements | 430.6 | 179.0 | 2.41× faster |
| greater equal | 3 elements | 427.7 | 177.5 | 2.41× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,100.0 | 1,700.0 | 2.41× faster |
| rint | 3 elements | 421.5 | 174.5 | 2.42× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,160.0 | 480.0 | 2.42× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,600.0 | 1,900.0 | 2.42× faster |
| column stack | 1,024 elements | 3,572.5 | 1,472.5 | 2.43× faster |
| copysign | 3 elements | 446.5 | 184.0 | 2.43× faster |
| tan | 3 elements | 419.5 | 172.8 | 2.43× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 700.0 | 2.43× faster |
| integer divmod | 3 elements, int64 | 1,087.9 | 447.3 | 2.43× faster |
| dot | 1,024 elements | 924.3 | 379.5 | 2.44× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| Output reuse: amax | 512 × 3, float64 | 16,075.0 | 6,590.0 | 2.44× faster |
| operator.divmod | 3 elements | 1,148.0 | 470.0 | 2.44× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,800.0 | 2.44× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,370.0 | 560.0 | 2.45× faster |
| not equal | 3 elements | 436.2 | 178.2 | 2.45× faster |
| squeeze | 1 × 16 × 64 | 379.5 | 155.0 | 2.45× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,900.0 | 2,000.0 | 2.45× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 2,700.0 | 1,100.0 | 2.45× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,610.0 | 1,470.0 | 2.46× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,750.0 | 2.46× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,750.0 | 2.46× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 650.0 | 2.46× faster |
| transpose | 1 × 3 | 405.0 | 164.5 | 2.46× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,500.0 | 2.47× faster |
| logical and | 3 elements | 431.3 | 174.7 | 2.47× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 1,700.0 | 2.47× faster |
| Output reuse: positive | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| Output reuse: sqrt | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| Output reuse: floor | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| Output reuse: ceil | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| Output reuse: isnan | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| Output reuse: invert | 8 × 3, int64 | 420.0 | 170.0 | 2.47× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,700.0 | 1,900.0 | 2.47× faster |
| integer negative | 1,024 elements, int64 | 717.6 | 289.8 | 2.48× faster |
| less | 3 elements | 441.9 | 177.1 | 2.50× faster |
| signbit | 3 elements | 426.0 | 170.5 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,500.0 | 2,200.0 | 2.50× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,000.0 | 800.0 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,250.0 | 500.0 | 2.50× faster |
| in-place power | 3 elements | 500.0 | 200.0 | 2.50× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,800.0 | 720.0 | 2.50× faster |
| isfinite | 3 elements | 385.5 | 154.0 | 2.50× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,955.0 | 1,180.0 | 2.50× faster |
| transpose | 16 × 64 | 406.0 | 162.0 | 2.51× faster |
| operator.right shift | 3 elements | 481.0 | 191.9 | 2.51× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,580.0 | 630.0 | 2.51× faster |
| interp.unordered | 1,024 elements | 38,461.5 | 15,261.5 | 2.52× faster |
| copy | 3 elements | 518.0 | 205.5 | 2.52× faster |
| Output reuse: amin | 512 × 3, float64 | 16,080.0 | 6,365.0 | 2.53× faster |
| Output reuse: negative | 8 × 3, float64 | 430.0 | 170.0 | 2.53× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 4,050.0 | 1,600.0 | 2.53× faster |
| integer equal | 1,024 elements, int64 | 792.1 | 312.4 | 2.54× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,070.0 | 420.0 | 2.55× faster |
| integer operator.multiply | 3 elements, int64 | 491.4 | 192.5 | 2.55× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,900.0 | 2,700.0 | 2.56× faster |
| logical not | 1,024 elements | 1,212.1 | 473.2 | 2.56× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,600.0 | 2.56× faster |
| Output reuse: isinf | 8 × 3, float64 | 410.0 | 160.0 | 2.56× faster |
| reshape | 1,024 elements | 732.5 | 285.5 | 2.57× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 2,100.0 | 2.57× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| around.decimals | 3 elements | 2,612.0 | 1,015.5 | 2.57× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,900.0 | 1,900.0 | 2.58× faster |
| nonzero | 3 elements | 588.5 | 228.0 | 2.58× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,650.0 | 1,800.0 | 2.58× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 620.0 | 240.0 | 2.58× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 2,050.0 | 2.59× faster |
| expm1 | 3 elements | 527.5 | 204.0 | 2.59× faster |
| operator.floordiv | 3 elements | 504.3 | 194.9 | 2.59× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,700.0 | 2.59× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,700.0 | 2.59× faster |
| integer operator.less | 1,024 elements, int64 | 876.1 | 338.4 | 2.59× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 25,900.0 | 10,000.0 | 2.59× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,000.0 | 2,700.0 | 2.59× faster |
| round.decimals | 3 elements | 2,720.0 | 1,047.0 | 2.60× faster |
| integer not equal | 1,024 elements, int64 | 809.8 | 311.5 | 2.60× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 2,000.0 | 2.60× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,300.0 | 500.0 | 2.60× faster |
| arccos | 3 elements | 407.5 | 156.7 | 2.60× faster |
| operator.left shift | 3 elements | 478.4 | 183.9 | 2.60× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,640.0 | 630.0 | 2.60× faster |
| nanmin | 1,024 elements, finite/NaN | 3,356.5 | 1,288.0 | 2.61× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,700.0 | 1,800.0 | 2.61× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,500.0 | 2,100.0 | 2.62× faster |
| isinf | 3 elements | 394.5 | 150.5 | 2.62× faster |
| Output reuse: not equal | 512 × 3, float64 | 970.0 | 370.0 | 2.62× faster |
| maximum | 3 elements | 437.6 | 166.9 | 2.62× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,050.0 | 400.0 | 2.62× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,050.0 | 400.0 | 2.62× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,600.0 | 2.62× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,600.0 | 2.62× faster |
| Arguments: tobytes order | 8 × 3, float64 | 420.0 | 160.0 | 2.62× faster |
| Output reuse: isfinite | 8 × 3, float64 | 420.0 | 160.0 | 2.62× faster |
| Output reuse: signbit | 8 × 3, float64 | 420.0 | 160.0 | 2.62× faster |
| integer operator.negative | 1,024 elements, int64 | 731.8 | 278.5 | 2.63× faster |
| invert | 3 elements | 385.7 | 146.6 | 2.63× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 433.5 | 164.5 | 2.64× faster |
| integer negative | 3 elements, int64 | 401.7 | 152.4 | 2.64× faster |
| integer operator.subtract | 3 elements, int64 | 475.8 | 180.4 | 2.64× faster |
| shape | 1,024 elements | 228.5 | 86.5 | 2.64× faster |
| bitwise invert | 3 elements | 388.6 | 147.1 | 2.64× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,700.0 | 1,400.0 | 2.64× faster |
| minimum | 3 elements | 461.2 | 174.4 | 2.64× faster |
| squared length | 1,024 elements | 932.1 | 352.2 | 2.65× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,500.0 | 1,700.0 | 2.65× faster |
| integer operator.less equal | 1,024 elements, int64 | 926.0 | 349.5 | 2.65× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,060.0 | 400.0 | 2.65× faster |
| Output reuse: concatenate | 8 × 3, float64 | 1,060.0 | 400.0 | 2.65× faster |
| isnan | 3 elements | 404.5 | 152.5 | 2.65× faster |
| logical xor | 1,024 elements | 2,102.0 | 791.0 | 2.66× faster |
| result type | 3 elements | 218.8 | 82.3 | 2.66× faster |
| result type | 1,024 elements | 219.7 | 82.6 | 2.66× faster |
| Output reuse: sign | 512 × 3, float64 | 1,570.0 | 590.0 | 2.66× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 985.0 | 370.0 | 2.66× faster |
| bitwise not | 3 elements | 388.3 | 145.8 | 2.66× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,305.0 | 490.0 | 2.66× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 27,300.0 | 10,250.0 | 2.66× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 21,850.0 | 8,200.0 | 2.66× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 2,100.0 | 2.67× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 21,600.0 | 8,100.0 | 2.67× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,500.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| atleast 1d | 1,024 elements | 301.5 | 113.0 | 2.67× faster |
| integer minimum | 3 elements, int64 | 432.0 | 161.8 | 2.67× faster |
| integer operator.greater equal | 1,024 elements, int64 | 908.5 | 340.2 | 2.67× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 27,250.0 | 10,200.0 | 2.67× faster |
| concatenate | 3 elements | 793.5 | 297.0 | 2.67× faster |
| count nonzero | 3 elements | 315.5 | 118.0 | 2.67× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 12,300.0 | 4,600.0 | 2.67× faster |
| Output reuse: equal | 512 × 3, float64 | 990.0 | 370.0 | 2.68× faster |
| fmin | 3 elements | 467.0 | 174.5 | 2.68× faster |
| atleast 1d | 3 elements | 302.5 | 113.0 | 2.68× faster |
| Array method: astype | 1,024 elements | 1,113.7 | 415.3 | 2.68× faster |
| Array method: copy | 1,024 elements | 538.6 | 200.7 | 2.68× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 27,400.0 | 10,200.0 | 2.69× faster |
| Output reuse: fabs | 8 × 3, float64 | 430.0 | 160.0 | 2.69× faster |
| inner | 1,024 elements | 1,124.5 | 418.0 | 2.69× faster |
| Output reuse: less | 512 × 3, float64 | 970.0 | 360.0 | 2.69× faster |
| integer maximum | 3 elements, int64 | 439.6 | 163.1 | 2.70× faster |
| unravel index | 3 elements | 892.5 | 331.0 | 2.70× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 2,000.0 | 2.70× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,400.0 | 2,000.0 | 2.70× faster |
| integer operator.greater | 1,024 elements, int64 | 921.0 | 340.6 | 2.70× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,700.0 | 2.71× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,700.0 | 2.71× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,550.0 | 2.71× faster |
| Arguments: searchsorted right | 512 elements | 1,220.0 | 450.0 | 2.71× faster |
| operator.matmul | 1,024 elements | 1,125.5 | 415.0 | 2.71× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 700.0 | 2.71× faster |
| Array method: flatten | 1,024 elements | 538.5 | 198.3 | 2.72× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 27,700.0 | 10,200.0 | 2.72× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,350.0 | 1,600.0 | 2.72× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,600.0 | 7,200.0 | 2.72× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 12,300.0 | 4,500.0 | 2.73× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,100.0 | 1,500.0 | 2.73× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,200.0 | 1,900.0 | 2.74× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,200.0 | 1,900.0 | 2.74× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,200.0 | 1,900.0 | 2.74× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,200.0 | 1,900.0 | 2.74× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,200.0 | 1,900.0 | 2.74× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,410.0 | 880.0 | 2.74× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 21,100.0 | 7,700.0 | 2.74× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 21,150.0 | 7,700.0 | 2.75× faster |
| isnan | 1,024 elements | 636.0 | 231.5 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,600.0 | 2.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,300.0 | 1,200.0 | 2.75× faster |
| fmax | 3 elements | 475.0 | 172.5 | 2.75× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,130.0 | 410.0 | 2.76× faster |
| integer operator.remainder | 3 elements, int64 | 491.8 | 178.0 | 2.76× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,700.0 | 2.76× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,850.0 | 9,700.0 | 2.77× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,600.0 | 9,600.0 | 2.77× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,900.0 | 6,800.0 | 2.78× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,700.0 | 9,600.0 | 2.78× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,450.0 | 1,600.0 | 2.78× faster |
| Arguments: interp period | 512 elements | 22,000.0 | 7,910.0 | 2.78× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,300.0 | 1,900.0 | 2.79× faster |
| Arguments: bincount weights | 8 elements | 670.0 | 240.0 | 2.79× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,550.0 | 7,000.0 | 2.79× faster |
| integer operator.bitwise and | 3 elements, int64 | 478.8 | 171.4 | 2.79× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,000.0 | 6,800.0 | 2.79× faster |
| integer operator.power | 3 elements, int64 | 488.5 | 174.8 | 2.79× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,400.0 | 500.0 | 2.80× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,600.0 | 2,000.0 | 2.80× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,500.0 | 2.80× faster |
| diagonal | 32 × 32 | 722.5 | 258.0 | 2.80× faster |
| shape | 3 elements | 239.5 | 85.5 | 2.80× faster |
| radians | 3 elements | 544.3 | 194.1 | 2.80× faster |
| reshape | 3 elements | 746.0 | 266.0 | 2.80× faster |
| sign | 3 elements | 403.9 | 144.0 | 2.80× faster |
| integer abs | 3 elements, int64 | 403.9 | 144.0 | 2.80× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 730.0 | 260.0 | 2.81× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 730.0 | 260.0 | 2.81× faster |
| integer absolute | 3 elements, int64 | 394.0 | 140.3 | 2.81× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,200.0 | 1,850.0 | 2.81× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,600.0 | 2.81× faster |
| integer positive | 3 elements, int64 | 392.0 | 139.0 | 2.82× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 1,700.0 | 2.82× faster |
| nanmax | 1,024 elements, finite/NaN | 3,506.0 | 1,241.0 | 2.83× faster |
| positive | 3 elements | 397.7 | 140.6 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 600.0 | 2.83× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 5,020.0 | 1,770.0 | 2.84× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,400.0 | 1,900.0 | 2.84× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,630.0 | 925.0 | 2.84× faster |
| true divide | 3 elements | 410.5 | 144.3 | 2.84× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,700.0 | 1,300.0 | 2.85× faster |
| integer operator.bitwise or | 3 elements, int64 | 488.1 | 170.8 | 2.86× faster |
| integer subtract | 1,024 elements, int64 | 1,150.7 | 401.9 | 2.86× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,500.0 | 2.87× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,500.0 | 2.87× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,300.0 | 800.0 | 2.88× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,900.0 | 1,700.0 | 2.88× faster |
| operator.xor | 3 elements | 493.6 | 171.2 | 2.88× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 450.0 | 2.89× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 450.0 | 2.89× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,800.0 | 2.89× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,600.0 | 900.0 | 2.89× faster |
| variable-count repeat | 512 elements, int64, reversed | 16,800.0 | 5,800.0 | 2.90× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,450.0 | 500.0 | 2.90× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,450.0 | 500.0 | 2.90× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,450.0 | 500.0 | 2.90× faster |
| diagonal | 1 × 3 | 745.5 | 257.0 | 2.90× faster |
| empty like | 1,024 elements | 444.5 | 152.0 | 2.92× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,500.0 | 5,300.0 | 2.92× faster |
| integer operator.not equal | 1,024 elements, int64 | 854.9 | 292.3 | 2.92× faster |
| concatenate | 1,024 elements | 1,450.0 | 495.5 | 2.93× faster |
| variable-count repeat | 512 elements, float64, reversed | 17,000.0 | 5,800.0 | 2.93× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,500.0 | 2.93× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 1,600.0 | 2.94× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 1,600.0 | 2.94× faster |
| square | 1,024 elements | 770.5 | 262.0 | 2.94× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 1,700.0 | 2.94× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,700.0 | 2.94× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,800.0 | 2.94× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,300.0 | 1,800.0 | 2.94× faster |
| integer operator.less equal | 3 elements, int64 | 483.8 | 164.1 | 2.95× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,900.0 | 2,000.0 | 2.95× faster |
| integer operator.not equal | 3 elements, int64 | 486.4 | 164.5 | 2.96× faster |
| integer operator.less | 3 elements, int64 | 485.1 | 164.0 | 2.96× faster |
| sqrt | 3 elements | 417.1 | 140.9 | 2.96× faster |
| integer operator.greater | 3 elements, int64 | 489.7 | 165.2 | 2.96× faster |
| abs | 3 elements | 408.6 | 137.7 | 2.97× faster |
| random.rand | 1,024 elements | 7,248.0 | 2,442.5 | 2.97× faster |
| 2D vector absolute value | pre-existing rows | 403.3 | 135.9 | 2.97× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,900.0 | 5,350.0 | 2.97× faster |
| absolute | 3 elements | 400.0 | 134.5 | 2.97× faster |
| integer operator.equal | 1,024 elements, int64 | 869.2 | 292.0 | 2.98× faster |
| add | 1,024 elements | 836.8 | 281.0 | 2.98× faster |
| integer operator.greater equal | 3 elements, int64 | 491.3 | 164.7 | 2.98× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,370.0 | 1,460.0 | 2.99× faster |
| 3D vector absolute value | pre-existing rows | 405.7 | 135.5 | 2.99× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,800.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,800.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,280.0 | 760.0 | 3.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,500.0 | 500.0 | 3.00× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,500.0 | 500.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,100.0 | 700.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 200.0 | 3.00× faster |
| in-place floor divide | 3 elements | 1,200.0 | 400.0 | 3.00× faster |
| in-place power | 1,024 elements | 1,200.0 | 400.0 | 3.00× faster |
| integer operator.equal | 3 elements, int64 | 491.5 | 163.8 | 3.00× faster |
| Array protocol: contains | 1,024 int64 elements | 2,369.6 | 789.0 | 3.00× faster |
| Array method: prod | 3 elements | 715.0 | 237.5 | 3.01× faster |
| atleast 2d | 1,024 elements | 614.0 | 203.5 | 3.02× faster |
| atleast 2d | 3 elements | 615.0 | 203.5 | 3.02× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,480.0 | 820.0 | 3.02× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,450.0 | 1,800.0 | 3.03× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,000.0 | 330.0 | 3.03× faster |
| Output reuse: fmax | 8 × 3, float64 | 730.0 | 240.0 | 3.04× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 13,400.0 | 4,400.0 | 3.05× faster |
| negative | 3 elements | 409.5 | 134.3 | 3.05× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 1,800.0 | 3.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,500.0 | 1,800.0 | 3.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,200.0 | 1,700.0 | 3.06× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,015.0 | 330.0 | 3.08× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,454.6 | 472.7 | 3.08× faster |
| squared distance | 1,024 elements | 2,124.6 | 689.3 | 3.08× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,700.0 | 1,200.0 | 3.08× faster |
| divide | 3 elements | 436.7 | 141.3 | 3.09× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 1,100.0 | 3.09× faster |
| Output reuse: add | 8 × 3, float64 | 680.0 | 220.0 | 3.09× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,550.0 | 500.0 | 3.10× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,550.0 | 500.0 | 3.10× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,550.0 | 500.0 | 3.10× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,550.0 | 500.0 | 3.10× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 1,900.0 | 3.11× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,180.0 | 380.0 | 3.11× faster |
| logical not | 3 elements | 401.9 | 129.4 | 3.11× faster |
| rad2deg | 1,024 elements | 2,075.7 | 668.0 | 3.11× faster |
| frombuffer.offset | 3 elements | 573.5 | 184.5 | 3.11× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,600.0 | 1,800.0 | 3.11× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 450.0 | 3.11× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,600.0 | 1,800.0 | 3.11× faster |
| where | 1,024 elements | 2,204.6 | 707.2 | 3.12× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 1,700.0 | 3.12× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,700.0 | 3.12× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,700.0 | 3.12× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,625.0 | 840.0 | 3.12× faster |
| Output reuse: divide | 8 × 3, float64 | 720.0 | 230.0 | 3.13× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,700.0 | 1,500.0 | 3.13× faster |
| bitwise and | 1,024 elements | 1,152.8 | 366.4 | 3.15× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 1,900.0 | 3.16× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,640.0 | 1,150.0 | 3.17× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| squeeze | 1 × 3 | 363.0 | 114.5 | 3.17× faster |
| argmin | 1,024 elements | 1,344.0 | 423.5 | 3.17× faster |
| Output reuse: fmin | 8 × 3, float64 | 730.0 | 230.0 | 3.17× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 1,700.0 | 3.18× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,400.0 | 1,700.0 | 3.18× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 1,700.0 | 3.18× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,400.0 | 1,700.0 | 3.18× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,100.0 | 3.18× faster |
| Output reuse: invert | 512 × 3, int64 | 1,210.0 | 380.0 | 3.18× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,600.0 | 3.19× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,600.0 | 3.19× faster |
| integer operator.invert | 3 elements, int64 | 423.8 | 132.8 | 3.19× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,110.0 | 660.0 | 3.20× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,800.0 | 1,500.0 | 3.20× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| Array method: all | 1,024 elements | 2,550.9 | 797.0 | 3.20× faster |
| integer operator.negative | 3 elements, int64 | 436.6 | 136.1 | 3.21× faster |
| sort | 3 elements, non-monotonic | 963.5 | 300.0 | 3.21× faster |
| fmin.different | 3 elements | 438.5 | 136.5 | 3.21× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,750.0 | 2,100.0 | 3.21× faster |
| moveaxis | 1 × 3 | 2,416.0 | 750.5 | 3.22× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,237.2 | 383.4 | 3.23× faster |
| flip | 3 elements | 510.0 | 158.0 | 3.23× faster |
| operator.divmod | 1,024 elements | 9,369.6 | 2,902.2 | 3.23× faster |
| bool | scalar 1,024 | 282.5 | 87.5 | 3.23× faster |
| flip | 1,024 elements | 509.0 | 157.5 | 3.23× faster |
| bincount | 3 elements | 494.5 | 153.0 | 3.23× faster |
| Array method: prod | 1,024 elements | 1,853.5 | 572.5 | 3.24× faster |
| integer divmod | 1,024 elements, int64 | 9,295.1 | 2,864.7 | 3.24× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,590.0 | 490.0 | 3.24× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,300.0 | 400.0 | 3.25× faster |
| linspace: dtype=float64 | 512 samples | 6,940.0 | 2,130.0 | 3.26× faster |
| bool | scalar 3 | 280.5 | 86.0 | 3.26× faster |
| eye | 32 × 32 | 1,598.5 | 490.0 | 3.26× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,900.0 | 1,500.0 | 3.27× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,400.0 | 1,650.0 | 3.27× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,600.0 | 1,100.0 | 3.27× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,730.0 | 2,055.0 | 3.27× faster |
| bitwise or | 1,024 elements | 1,149.3 | 350.9 | 3.28× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,600.0 | 1,400.0 | 3.29× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,140.0 | 1,260.0 | 3.29× faster |
| Output reuse: subtract | 8 × 3, float64 | 690.0 | 210.0 | 3.29× faster |
| bitwise xor | 1,024 elements | 1,129.8 | 343.8 | 3.29× faster |
| array equal | 3 elements | 1,474.0 | 447.5 | 3.29× faster |
| moveaxis | 16 × 64 | 2,524.5 | 766.0 | 3.30× faster |
| frombuffer.offset | 1,024 elements | 572.0 | 173.5 | 3.30× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,650.0 | 500.0 | 3.30× faster |
| array equiv | 1,024 elements | 2,592.0 | 785.0 | 3.30× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,800.0 | 1,450.0 | 3.31× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,300.0 | 1,900.0 | 3.32× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,650.0 | 1,100.0 | 3.32× faster |
| around.decimals | 1,024 elements | 4,140.0 | 1,247.5 | 3.32× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,125.0 | 940.0 | 3.32× faster |
| integer operator.absolute | 3 elements, int64 | 418.9 | 125.9 | 3.33× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,000.0 | 1,500.0 | 3.33× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 450.0 | 3.33× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 5,000.0 | 1,500.0 | 3.33× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 300.0 | 3.33× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 300.0 | 3.33× faster |
| in-place right shift | 1,024 elements | 2,000.0 | 600.0 | 3.33× faster |
| divmod | 1,024 elements | 14,552.5 | 4,364.8 | 3.33× faster |
| indices | 32 × 32 | 4,301.0 | 1,289.5 | 3.34× faster |
| copy | 1,024 elements | 915.5 | 274.0 | 3.34× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,910.0 | 870.0 | 3.34× faster |
| Arguments: fromiter count | 512 Python integers | 9,200.0 | 2,750.0 | 3.35× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,700.0 | 2,000.0 | 3.35× faster |
| round.decimals | 1,024 elements | 4,239.5 | 1,265.0 | 3.35× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,700.0 | 1,400.0 | 3.36× faster |
| Output reuse: clip | 8 × 3, float64 | 2,150.0 | 640.0 | 3.36× faster |
| isclose | 1,024 elements | 20,009.0 | 5,952.5 | 3.36× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,630.0 | 780.0 | 3.37× faster |
| arange | 3 elements | 479.5 | 142.2 | 3.37× faster |
| vecdot | 1,024 elements | 996.5 | 295.5 | 3.37× faster |
| Array method: min | 3 elements | 698.1 | 207.0 | 3.37× faster |
| Arguments: index range | 512 × 3, float64 | 30,195.0 | 8,950.0 | 3.37× faster |
| 2D vector unary plus | pre-existing rows | 425.2 | 125.9 | 3.38× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,100.0 | 2,100.0 | 3.38× faster |
| 3D vector unary plus | pre-existing rows | 423.8 | 125.3 | 3.38× faster |
| count nonzero | 1,024 elements | 1,051.5 | 310.0 | 3.39× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,070.0 | 610.0 | 3.39× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,100.0 | 1,500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,700.0 | 500.0 | 3.40× faster |
| integer floor divide | 1,024 elements, int64 | 8,078.8 | 2,372.5 | 3.41× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,300.0 | 1,850.0 | 3.41× faster |
| Array method: max | 3 elements | 712.9 | 209.3 | 3.41× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,210.0 | 355.0 | 3.41× faster |
| array equiv | 3 elements | 1,864.5 | 547.0 | 3.41× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,750.0 | 1,100.0 | 3.41× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,100.0 | 1,200.0 | 3.42× faster |
| array equal | 1,024 elements | 2,096.5 | 612.5 | 3.42× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 1,400.0 | 3.43× faster |
| Output reuse: multiply | 8 × 3, float64 | 720.0 | 210.0 | 3.43× faster |
| Output reuse: minimum | 8 × 3, float64 | 720.0 | 210.0 | 3.43× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,930.0 | 2,895.0 | 3.43× faster |
| integer operator.positive | 3 elements, int64 | 431.6 | 125.8 | 3.43× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,580.0 | 460.0 | 3.43× faster |
| fromiter | 1,024 elements | 18,102.5 | 5,249.0 | 3.45× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,900.0 | 2,000.0 | 3.45× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,800.0 | 1,100.0 | 3.45× faster |
| random.uniform | 1,024 elements | 9,377.5 | 2,711.5 | 3.46× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,490.0 | 430.0 | 3.47× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,200.0 | 1,500.0 | 3.47× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,560.0 | 450.0 | 3.47× faster |
| column stack | 3 elements | 2,323.5 | 670.0 | 3.47× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,600.0 | 1,900.0 | 3.47× faster |
| Output reuse: maximum | 8 × 3, float64 | 730.0 | 210.0 | 3.48× faster |
| unique: return counts | 512 elements | 14,555.0 | 4,170.0 | 3.49× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,900.0 | 1,400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,900.0 | 1,400.0 | 3.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,750.0 | 500.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,050.0 | 300.0 | 3.50× faster |
| integer multiply | 1,024 elements, int64 | 1,152.6 | 327.8 | 3.52× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,000.0 | 1,700.0 | 3.53× faster |
| Arguments: index range | 8 × 3, float64 | 2,400.0 | 680.0 | 3.53× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,300.0 | 1,500.0 | 3.53× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 1,500.0 | 3.53× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 1,030.8 | 291.7 | 3.53× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,520.0 | 430.0 | 3.53× faster |
| Output reuse: positive | 512 × 3, float64 | 990.0 | 280.0 | 3.54× faster |
| linspace: dtype=int64 | 512 samples | 8,595.0 | 2,430.0 | 3.54× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 1,011.2 | 285.1 | 3.55× faster |
| fliplr | 3 elements | 447.5 | 126.0 | 3.55× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,350.0 | 380.0 | 3.55× faster |
| linspace: dtype=bool | 512 samples | 8,065.0 | 2,270.0 | 3.55× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,400.0 | 1,800.0 | 3.56× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,400.0 | 1,800.0 | 3.56× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,400.0 | 1,800.0 | 3.56× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 450.0 | 3.56× faster |
| divmod | 3 elements | 1,166.0 | 327.5 | 3.56× faster |
| operator.floordiv | 1,024 elements | 8,664.7 | 2,433.6 | 3.56× faster |
| linspace: retstep=True | 512 samples | 6,445.0 | 1,810.0 | 3.56× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,350.0 | 1,500.0 | 3.57× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,320.0 | 930.0 | 3.57× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,500.0 | 700.0 | 3.57× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,500.0 | 700.0 | 3.57× faster |
| Output reuse: copysign | 8 × 3, float64 | 750.0 | 210.0 | 3.57× faster |
| 3D vector negation | pre-existing rows | 438.3 | 122.6 | 3.58× faster |
| trace | 32 × 32 | 1,246.0 | 348.0 | 3.58× faster |
| 2D vector addition | indexed row, tuple as right operand | 1,035.2 | 289.0 | 3.58× faster |
| diag | 32 elements | 1,720.0 | 480.0 | 3.58× faster |
| 2D vector negation | pre-existing rows | 437.2 | 121.9 | 3.59× faster |
| random.rand | 3 elements | 679.5 | 189.0 | 3.60× faster |
| sign | 1,024 elements | 1,532.2 | 426.1 | 3.60× faster |
| fliplr | 1,024 elements | 451.5 | 125.5 | 3.60× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| Array method: sum | 1,024 elements | 1,007.6 | 279.8 | 3.60× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 1,008.5 | 280.0 | 3.60× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,890.0 | 1,080.0 | 3.60× faster |
| diag | 3 elements | 1,269.0 | 352.0 | 3.61× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,053.5 | 291.5 | 3.61× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,100.0 | 3,900.0 | 3.62× faster |
| Array method: any | 3 elements | 1,447.5 | 400.0 | 3.62× faster |
| Output reuse: isposinf | 512 × 3, float64 | 3,115.0 | 860.0 | 3.62× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,050.7 | 289.9 | 3.62× faster |
| isneginf | 1,024 elements | 2,289.0 | 630.5 | 3.63× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,000.0 | 1,100.0 | 3.64× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,385.0 | 930.0 | 3.64× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 6,200.0 | 1,700.0 | 3.65× faster |
| integer add | 1,024 elements, int64 | 1,165.4 | 319.5 | 3.65× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,600.0 | 4,000.0 | 3.65× faster |
| 2D vector addition | indexed row, tuple as left operand | 1,020.7 | 279.0 | 3.66× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,050.0 | 560.0 | 3.66× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 600.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,100.0 | 300.0 | 3.67× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 3,190.0 | 870.0 | 3.67× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,223.1 | 333.5 | 3.67× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,210.8 | 329.6 | 3.67× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,048.7 | 284.5 | 3.69× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,950.0 | 800.0 | 3.69× faster |
| vstack | 3 elements | 2,512.0 | 680.5 | 3.69× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,800.0 | 1,300.0 | 3.69× faster |
| Array protocol: reversed | 1,024 int64 elements | 33,505.0 | 9,064.3 | 3.70× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,950.0 | 3,500.0 | 3.70× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,950.0 | 3,500.0 | 3.70× faster |
| Output reuse: greater | 8 × 3, float64 | 740.0 | 200.0 | 3.70× faster |
| ptp | 1,024 elements | 3,044.0 | 822.5 | 3.70× faster |
| flatnonzero | 3 elements | 1,169.5 | 316.0 | 3.70× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,300.0 | 1,700.0 | 3.71× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,350.0 | 3,600.0 | 3.71× faster |
| Arguments: searchsorted right | 8 elements | 1,150.0 | 310.0 | 3.71× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 1,039.5 | 279.9 | 3.71× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 1,400.0 | 3.71× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 5,950.0 | 1,600.0 | 3.72× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,700.0 | 1,800.0 | 3.72× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,700.0 | 1,800.0 | 3.72× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 1,450.0 | 3.72× faster |
| cumsum | 1,024 elements | 4,014.5 | 1,076.0 | 3.73× faster |
| invert | 1,024 elements | 1,049.0 | 280.9 | 3.73× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,270.0 | 340.0 | 3.74× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,200.0 | 3,800.0 | 3.74× faster |
| allclose | 1,024 elements | 22,272.0 | 5,953.0 | 3.74× faster |
| bitwise invert | 1,024 elements | 1,047.9 | 280.0 | 3.74× faster |
| Output reuse: not equal | 8 × 3, float64 | 730.0 | 195.0 | 3.74× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 1,018.9 | 272.1 | 3.74× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 400.0 | 3.75× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,068.0 | 283.6 | 3.77× faster |
| operator.xor | 1,024 elements | 1,238.2 | 328.4 | 3.77× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,810.0 | 480.0 | 3.77× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,200.0 | 3,500.0 | 3.77× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,925.0 | 510.0 | 3.77× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,800.0 | 1,800.0 | 3.78× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 450.0 | 3.78× faster |
| bitwise not | 1,024 elements | 1,052.1 | 278.3 | 3.78× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 387.5 | 102.5 | 3.78× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,650.0 | 700.0 | 3.79× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 1,400.0 | 3.79× faster |
| Output reuse: equal | 8 × 3, float64 | 720.0 | 190.0 | 3.79× faster |
| vstack | 1,024 elements | 3,571.5 | 942.0 | 3.79× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,900.0 | 500.0 | 3.80× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,330.0 | 350.0 | 3.80× faster |
| Arguments: take clip | 8 × 3, float64 | 1,255.0 | 330.0 | 3.80× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,086.4 | 284.4 | 3.82× faster |
| ix  | 1,024 elements | 2,268.7 | 593.8 | 3.82× faster |
| Output reuse: round | 512 × 3, float64 | 1,720.0 | 450.0 | 3.82× faster |
| bincount | 1,024 elements | 1,619.0 | 423.5 | 3.82× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,500.0 | 1,700.0 | 3.82× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,500.0 | 1,700.0 | 3.82× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,900.0 | 1,800.0 | 3.83× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,750.0 | 1,500.0 | 3.83× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,600.0 | 1,200.0 | 3.83× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,049.8 | 273.8 | 3.83× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 1,058.8 | 275.9 | 3.84× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,214.0 | 316.1 | 3.84× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,099.1 | 286.1 | 3.84× faster |
| Output reuse: less | 8 × 3, float64 | 730.0 | 190.0 | 3.84× faster |
| Output reuse: greater equal | 8 × 3, float64 | 730.0 | 190.0 | 3.84× faster |
| Array protocol: iter | 1,024 int64 elements | 33,411.0 | 8,684.1 | 3.85× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,400.0 | 3.86× faster |
| distance | 1,024 elements | 2,914.2 | 755.0 | 3.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 750.0 | 3.87× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 1,500.0 | 3.87× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,100.0 | 3,900.0 | 3.87× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,090.1 | 281.5 | 3.87× faster |
| Output reuse: cumprod | 512 × 3, float64 | 7,225.0 | 1,865.0 | 3.87× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,950.0 | 3,600.0 | 3.88× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,550.0 | 400.0 | 3.88× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,790.0 | 720.0 | 3.88× faster |
| integer operator.add | 1,024 elements, int64 | 1,191.5 | 306.9 | 3.88× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,100.0 | 2,600.0 | 3.88× faster |
| amax | 1,024 elements | 1,644.4 | 423.0 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,000.0 | 1,800.0 | 3.89× faster |
| amin | 1,024 elements | 1,604.1 | 412.2 | 3.89× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,400.0 | 1,900.0 | 3.89× faster |
| Output reuse: less equal | 8 × 3, float64 | 740.0 | 190.0 | 3.89× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,910.0 | 490.0 | 3.90× faster |
| int64 | scalar 1,024 | 330.0 | 84.5 | 3.91× faster |
| ix  | 3 elements | 2,264.9 | 579.9 | 3.91× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,700.0 | 3,500.0 | 3.91× faster |
| linspace: endpoint=False | 512 samples | 5,505.0 | 1,405.0 | 3.92× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,705.0 | 690.0 | 3.92× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,100.0 | 1,300.0 | 3.92× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,300.0 | 3,900.0 | 3.92× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 5,100.0 | 1,300.0 | 3.92× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,685.0 | 1,445.0 | 3.93× faster |
| trace | 1 × 3 | 1,254.0 | 318.0 | 3.94× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,100.0 | 1,800.0 | 3.94× faster |
| int64 | scalar 3 | 333.5 | 84.5 | 3.95× faster |
| stack | 1,024 elements | 3,309.0 | 838.3 | 3.95× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,500.0 | 1,900.0 | 3.95× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,500.0 | 1,900.0 | 3.95× faster |
| diff | 3 elements | 2,217.0 | 561.5 | 3.95× faster |
| intp | scalar 1,024 | 336.0 | 85.0 | 3.95× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 15,450.0 | 3,900.0 | 3.96× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,500.0 | 2,650.0 | 3.96× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,550.0 | 1,400.0 | 3.96× faster |
| take | 3 elements | 1,065.5 | 268.5 | 3.97× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,700.0 | 3,200.0 | 3.97× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,700.0 | 3,200.0 | 3.97× faster |
| eye | 2 × 2 | 1,368.5 | 344.0 | 3.98× faster |
| arange | 1,024 elements | 828.5 | 207.9 | 3.99× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 14,070.0 | 3,530.0 | 3.99× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,390.0 | 1,100.0 | 3.99× faster |
| unique: return index | 512 elements | 17,185.0 | 4,300.0 | 4.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,200.0 | 1,800.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 750.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,800.0 | 1,700.0 | 4.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,400.0 | 1,600.0 | 4.00× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 4,000.0 | 1,000.0 | 4.00× faster |
| intp | scalar 3 | 338.0 | 84.5 | 4.00× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,290.0 | 1,070.0 | 4.01× faster |
| 2D vector addition | existing row, tuple as right operand | 777.9 | 193.3 | 4.02× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,300.0 | 3,800.0 | 4.03× faster |
| Output reuse: sum | 512 × 3, float64 | 7,410.0 | 1,840.0 | 4.03× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,050.0 | 1,500.0 | 4.03× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,300.0 | 2,550.0 | 4.04× faster |
| diff | 1,024 elements | 2,777.5 | 687.5 | 4.04× faster |
| integer operator.invert | 1,024 elements, int64 | 1,082.3 | 267.4 | 4.05× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 810.0 | 200.0 | 4.05× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,900.0 | 1,700.0 | 4.06× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,000.0 | 3,200.0 | 4.06× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,600.0 | 3,100.0 | 4.06× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,600.0 | 3,100.0 | 4.06× faster |
| clip | 1,024 elements | 2,883.5 | 708.5 | 4.07× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,850.0 | 700.0 | 4.07× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,700.0 | 1,400.0 | 4.07× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,100.0 | 3,700.0 | 4.08× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,900.0 | 3,400.0 | 4.09× faster |
| Array protocol: iter | 3 int64 elements | 628.2 | 153.6 | 4.09× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,100.0 | 4.09× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,000.0 | 2,200.0 | 4.09× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,100.0 | 3,200.0 | 4.09× faster |
| broadcast arrays | 3 elements | 1,493.5 | 364.5 | 4.10× faster |
| Output reuse: hypot | 8 × 3, float64 | 820.0 | 200.0 | 4.10× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,680.0 | 1,140.0 | 4.11× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,000.0 | 1,700.0 | 4.12× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 10,300.0 | 2,500.0 | 4.12× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,800.0 | 1,650.0 | 4.12× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,650.0 | 400.0 | 4.12× faster |
| in-place left shift | 1,024 elements | 1,650.0 | 400.0 | 4.12× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,800.0 | 1,400.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,900.0 | 700.0 | 4.14× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 11,010.0 | 2,650.0 | 4.15× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,000.0 | 1,200.0 | 4.17× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,000.0 | 1,200.0 | 4.17× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,000.0 | 1,200.0 | 4.17× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,500.0 | 1,800.0 | 4.17× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,000.0 | 1,200.0 | 4.17× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,250.0 | 300.0 | 4.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,500.0 | 600.0 | 4.17× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,250.0 | 300.0 | 4.17× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,250.0 | 300.0 | 4.17× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,250.0 | 300.0 | 4.17× faster |
| positive | 1,024 elements | 867.8 | 207.9 | 4.17× faster |
| degrees | 1,024 elements | 2,138.4 | 511.0 | 4.18× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,100.0 | 740.0 | 4.19× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,200.0 | 1,000.0 | 4.20× faster |
| meshgrid | two 32-element vectors | 14,050.5 | 3,343.0 | 4.20× faster |
| 3D vector addition | existing row, tuple as right operand | 823.8 | 196.0 | 4.20× faster |
| identity | 2 × 2 | 1,718.0 | 408.5 | 4.21× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 878.2 | 208.7 | 4.21× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,950.0 | 700.0 | 4.21× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,500.0 | 3,200.0 | 4.22× faster |
| ravel multi index | 3 elements | 1,133.0 | 268.5 | 4.22× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,695.0 | 875.0 | 4.22× faster |
| integer true divide | 3 elements, int64 | 985.7 | 232.6 | 4.24× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 400.0 | 4.25× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,900.0 | 3,500.0 | 4.26× faster |
| integer divide | 3 elements, int64 | 988.2 | 232.1 | 4.26× faster |
| rollaxis | 16 × 64 | 794.5 | 186.5 | 4.26× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 798.1 | 187.3 | 4.26× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,790.0 | 420.0 | 4.26× faster |
| Output reuse: left shift | 8 × 3, int64 | 810.0 | 190.0 | 4.26× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,500.0 | 3,400.0 | 4.26× faster |
| identity | 32 × 32 | 2,254.5 | 528.0 | 4.27× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,850.0 | 1,600.0 | 4.28× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 785.9 | 183.5 | 4.28× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| Output reuse: cumsum | 512 × 3, float64 | 7,030.0 | 1,640.0 | 4.29× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 815.0 | 190.0 | 4.29× faster |
| broadcast arrays | 1,024 elements | 1,495.0 | 348.5 | 4.29× faster |
| 2D vector subtraction | existing row, tuple as left operand | 791.9 | 184.5 | 4.29× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,500.0 | 2,900.0 | 4.31× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,380.0 | 320.0 | 4.31× faster |
| rollaxis | 1 × 3 | 824.0 | 191.0 | 4.31× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 820.0 | 190.0 | 4.32× faster |
| 2D vector subtraction | existing row, tuple as right operand | 798.1 | 184.9 | 4.32× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 300.0 | 4.33× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 300.0 | 4.33× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,900.0 | 900.0 | 4.33× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,750.0 | 3,400.0 | 4.34× faster |
| cross | 1,024 × 3 | 27,181.5 | 6,255.9 | 4.34× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,350.0 | 1,000.0 | 4.35× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,350.0 | 310.0 | 4.35× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,050.0 | 700.0 | 4.36× faster |
| 2D vector addition | existing row, tuple as left operand | 800.5 | 183.5 | 4.36× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,550.0 | 1,500.0 | 4.37× faster |
| Output reuse: right shift | 8 × 3, int64 | 830.0 | 190.0 | 4.37× faster |
| around | 1,024 elements | 1,619.0 | 370.0 | 4.38× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,640.0 | 1,060.0 | 4.38× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 832.5 | 190.1 | 4.38× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,700.0 | 1,300.0 | 4.38× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 816.6 | 186.2 | 4.39× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,200.0 | 500.0 | 4.40× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,400.0 | 1,000.0 | 4.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,600.0 | 1,500.0 | 4.40× faster |
| copysign | 1,024 elements | 2,821.0 | 640.5 | 4.40× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 10,620.0 | 2,410.0 | 4.41× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 795.5 | 180.5 | 4.41× faster |
| 3D vector subtraction | existing row, tuple as right operand | 827.7 | 187.8 | 4.41× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,100.0 | 3,400.0 | 4.44× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,000.0 | 900.0 | 4.44× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,470.0 | 330.0 | 4.45× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 784.0 | 175.9 | 4.46× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,630.0 | 590.0 | 4.46× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,700.0 | 1,500.0 | 4.47× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 822.0 | 183.9 | 4.47× faster |
| prod | 1,024 elements | 2,535.0 | 567.0 | 4.47× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,395.0 | 1,430.0 | 4.47× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 9,850.0 | 2,200.0 | 4.48× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,705.0 | 380.0 | 4.49× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,750.0 | 390.0 | 4.49× faster |
| full | 3 elements | 785.5 | 175.0 | 4.49× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,150.0 | 700.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,150.0 | 700.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 800.0 | 4.50× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,800.0 | 400.0 | 4.50× faster |
| 3D vector addition | existing row, tuple as left operand | 840.1 | 186.3 | 4.51× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,800.0 | 1,500.0 | 4.53× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,800.0 | 1,500.0 | 4.53× faster |
| full like | 3 elements | 1,080.5 | 238.0 | 4.54× faster |
| Output reuse: stack | 8 × 3, float64 | 3,000.0 | 660.0 | 4.55× faster |
| isposinf | 1,024 elements | 2,930.0 | 644.0 | 4.55× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 21,400.0 | 4,700.0 | 4.55× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,200.0 | 1,800.0 | 4.56× faster |
| determinant | 32 × 32 | 11,029.0 | 2,413.6 | 4.57× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 350.0 | 4.57× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,600.0 | 2,100.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,750.0 | 600.0 | 4.58× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,750.0 | 600.0 | 4.58× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,600.0 | 1,000.0 | 4.60× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,900.0 | 1,500.0 | 4.60× faster |
| vecdot | 3 elements | 851.5 | 185.0 | 4.60× faster |
| integer positive | 1,024 elements, int64 | 941.0 | 204.4 | 4.60× faster |
| 3D vector subtraction | existing row, tuple as left operand | 862.8 | 187.4 | 4.60× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,100.0 | 4,800.0 | 4.60× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 650.0 | 4.62× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,800.0 | 390.0 | 4.62× faster |
| expand dims | 1,024 elements | 1,525.0 | 329.5 | 4.63× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 831.7 | 179.7 | 4.63× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 6,250.0 | 1,350.0 | 4.63× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,500.0 | 540.0 | 4.63× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,100.0 | 1,100.0 | 4.64× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,100.0 | 1,100.0 | 4.64× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,100.0 | 1,100.0 | 4.64× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,900.0 | 4,500.0 | 4.64× faster |
| Arguments: take clip | 512 × 3, float64 | 6,460.0 | 1,390.0 | 4.65× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,850.0 | 4,900.0 | 4.66× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,200.0 | 900.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,000.0 | 1,500.0 | 4.67× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,600.0 | 2,700.0 | 4.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,200.0 | 900.0 | 4.67× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,540.0 | 330.0 | 4.67× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,480.0 | 530.0 | 4.68× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,400.0 | 5,000.0 | 4.68× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,650.0 | 4,400.0 | 4.69× faster |
| Arguments: full like shape | 512 × 3, float64 | 2,020.0 | 430.0 | 4.70× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 19,750.0 | 4,200.0 | 4.70× faster |
| expand dims | 3 elements | 1,545.0 | 328.5 | 4.70× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,050.0 | 4,900.0 | 4.70× faster |
| all | 1,024 elements | 3,398.5 | 722.2 | 4.71× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 800.0 | 170.0 | 4.71× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,600.0 | 1,400.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,600.0 | 5,000.0 | 4.72× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,300.0 | 4,300.0 | 4.72× faster |
| linalg.det | 32 × 32 | 11,407.0 | 2,414.7 | 4.72× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,615.0 | 1,400.0 | 4.73× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 34,500.0 | 7,300.0 | 4.73× faster |
| interp.unordered | 3 elements | 988.0 | 208.5 | 4.74× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,175.0 | 670.0 | 4.74× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,700.0 | 5,000.0 | 4.74× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 20,900.0 | 4,400.0 | 4.75× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,900.0 | 400.0 | 4.75× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,900.0 | 400.0 | 4.75× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,700.0 | 1,200.0 | 4.75× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,300.0 | 4,900.0 | 4.76× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 23,350.0 | 4,900.0 | 4.77× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,500.0 | 2,200.0 | 4.77× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 24,350.0 | 5,100.0 | 4.77× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 23,900.0 | 5,000.0 | 4.78× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 20,600.0 | 4,300.0 | 4.79× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 24,000.0 | 5,000.0 | 4.80× faster |
| stack | 3 elements | 2,531.6 | 526.8 | 4.81× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 20,200.0 | 4,200.0 | 4.81× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 24,100.0 | 5,000.0 | 4.82× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 24,100.0 | 5,000.0 | 4.82× faster |
| broadcast shapes | 3 elements | 1,372.5 | 284.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,300.0 | 4,200.0 | 4.83× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 5,800.0 | 1,200.0 | 4.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,300.0 | 1,300.0 | 4.85× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,150.0 | 650.0 | 4.85× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,700.0 | 350.0 | 4.86× faster |
| full | 1,024 elements | 1,082.0 | 222.0 | 4.87× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,900.0 | 800.0 | 4.88× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,900.0 | 800.0 | 4.88× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,900.0 | 800.0 | 4.88× faster |
| round | 1,024 elements | 1,674.8 | 343.5 | 4.88× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,450.0 | 4,600.0 | 4.88× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 8,300.0 | 1,700.0 | 4.88× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,400.0 | 900.0 | 4.89× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,200.0 | 450.0 | 4.89× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 550.0 | 4.91× faster |
| broadcast shapes | 1,024 elements | 1,396.5 | 284.0 | 4.92× faster |
| matmul | 3 elements | 957.3 | 194.5 | 4.92× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,400.0 | 1,300.0 | 4.92× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,400.0 | 1,300.0 | 4.92× faster |
| Arguments: ones like shape | 512 × 3, float64 | 2,020.0 | 410.0 | 4.93× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,650.0 | 4,800.0 | 4.93× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,530.0 | 310.0 | 4.94× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,480.0 | 705.0 | 4.94× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,450.0 | 1,300.0 | 4.96× faster |
| interp | 3 elements | 1,093.5 | 220.0 | 4.97× faster |
| right shift | 1,024 elements | 1,890.6 | 379.8 | 4.98× faster |
| Output reuse: divmod | 512 × 3, float64 | 21,680.0 | 4,355.0 | 4.98× faster |
| nonzero | 1,024 elements | 4,547.5 | 910.5 | 4.99× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,500.0 | 1,300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,500.0 | 900.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,500.0 | 500.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 2,000.0 | 400.0 | 5.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 200.0 | 5.00× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 10,220.0 | 2,040.0 | 5.01× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,205.0 | 440.0 | 5.01× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,260.0 | 650.0 | 5.02× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,550.0 | 1,300.0 | 5.04× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,550.0 | 1,300.0 | 5.04× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,200.0 | 4,600.0 | 5.04× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,600.0 | 1,900.0 | 5.05× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,750.0 | 4,700.0 | 5.05× faster |
| Output reuse: std | 512 × 3, float64 | 30,680.0 | 6,070.0 | 5.05× faster |
| integer operator.positive | 1,024 elements, int64 | 969.7 | 191.0 | 5.08× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 20,850.0 | 4,100.0 | 5.09× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,600.0 | 1,100.0 | 5.09× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,550.0 | 500.0 | 5.10× faster |
| broadcast to | 3 elements | 2,405.5 | 471.5 | 5.10× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,700.0 | 1,900.0 | 5.11× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,700.0 | 1,900.0 | 5.11× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,000.0 | 4,100.0 | 5.12× faster |
| where | 3 elements | 966.6 | 188.2 | 5.14× faster |
| Arguments: std dtype | 512 × 3, float64 | 30,450.0 | 5,920.0 | 5.14× faster |
| broadcast to | 1,024 elements | 2,487.0 | 483.5 | 5.14× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,840.0 | 5,990.0 | 5.15× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 20,600.0 | 4,000.0 | 5.15× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,700.0 | 1,300.0 | 5.15× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,700.0 | 1,300.0 | 5.15× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,700.0 | 1,300.0 | 5.15× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,745.0 | 1,500.0 | 5.16× faster |
| outer | 1,024 elements | 16,933.0 | 3,279.0 | 5.16× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| Output reuse: radians | 512 × 3, float64 | 2,690.0 | 520.0 | 5.17× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 14,500.0 | 2,800.0 | 5.18× faster |
| searchsorted | 1,024 elements | 15,862.5 | 3,062.5 | 5.18× faster |
| flatnonzero | 1,024 elements | 5,267.0 | 1,016.5 | 5.18× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,700.0 | 1,100.0 | 5.18× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 20,750.0 | 4,000.0 | 5.19× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 28,050.0 | 5,400.0 | 5.19× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,370.0 | 840.0 | 5.20× faster |
| Array protocol: repr | 1,024 int64 elements | 32,601.0 | 6,262.8 | 5.21× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,900.0 | 1,900.0 | 5.21× faster |
| full like | 1,024 elements | 1,505.5 | 288.5 | 5.22× faster |
| Arguments: prod dtype | 512 × 3, float64 | 8,570.0 | 1,640.0 | 5.23× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 8,000.0 | 1,530.0 | 5.23× faster |
| fabs | 1,024 elements | 2,591.5 | 491.0 | 5.28× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,650.0 | 500.0 | 5.30× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,650.0 | 500.0 | 5.30× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,650.0 | 500.0 | 5.30× faster |
| integer operator.true divide | 3 elements, int64 | 1,039.6 | 195.9 | 5.31× faster |
| hstack | 1,024 elements | 2,511.7 | 471.1 | 5.33× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,400.0 | 1,200.0 | 5.33× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,400.0 | 1,200.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| in-place bitwise or | 1,024 elements | 1,600.0 | 300.0 | 5.33× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,535.0 | 660.0 | 5.36× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,750.0 | 700.0 | 5.36× faster |
| Output reuse: var | 512 × 3, float64 | 28,955.0 | 5,400.0 | 5.36× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,450.0 | 1,200.0 | 5.38× faster |
| hypot | 1,024 elements | 5,226.0 | 968.8 | 5.39× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,500.0 | 1,200.0 | 5.42× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,250.0 | 600.0 | 5.42× faster |
| Output reuse: stack | 512 × 3, float64 | 7,920.0 | 1,460.0 | 5.42× faster |
| Arguments: std correction | 512 × 3, float64 | 31,465.0 | 5,780.0 | 5.44× faster |
| integer operator.matmul | 3 elements, int64 | 940.4 | 172.6 | 5.45× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 15,000.0 | 2,750.0 | 5.45× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,000.0 | 1,100.0 | 5.45× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,750.0 | 500.0 | 5.50× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,500.0 | 1,000.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,100.0 | 200.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,100.0 | 200.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,100.0 | 200.0 | 5.50× faster |
| in-place mod | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise and | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise or | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise xor | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place left shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place right shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| argmax | 3 elements | 1,036.0 | 185.5 | 5.58× faster |
| searchsorted | 3 elements | 1,128.5 | 202.0 | 5.59× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,910.0 | 520.0 | 5.60× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,600.0 | 1,000.0 | 5.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,600.0 | 1,000.0 | 5.60× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,375.0 | 780.0 | 5.61× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,350.0 | 2,200.0 | 5.61× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,750.0 | 1,200.0 | 5.62× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,965.0 | 5,325.0 | 5.63× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 15,200.0 | 2,700.0 | 5.63× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 9,740.0 | 1,730.0 | 5.63× faster |
| operator.right shift | 1,024 elements | 2,137.5 | 379.3 | 5.64× faster |
| Output reuse: mean | 512 × 3, float64 | 10,660.0 | 1,890.0 | 5.64× faster |
| argmin | 3 elements | 1,093.0 | 193.5 | 5.65× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,260.0 | 1,285.0 | 5.65× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 13,000.0 | 2,300.0 | 5.65× faster |
| Array method: mean | 1,024 elements | 2,938.5 | 519.5 | 5.66× faster |
| in-place bitwise and | 1,024 elements | 1,700.0 | 300.0 | 5.67× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,665.0 | 2,235.0 | 5.67× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,310.0 | 760.0 | 5.67× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 15,350.0 | 2,700.0 | 5.69× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,850.0 | 500.0 | 5.70× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,700.0 | 1,000.0 | 5.70× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,850.0 | 1,200.0 | 5.71× faster |
| Output reuse: prod | 512 × 3, float64 | 6,590.0 | 1,150.0 | 5.73× faster |
| left shift | 1,024 elements | 1,597.5 | 278.7 | 5.73× faster |
| argsort | 3 elements, non-monotonic | 1,250.0 | 218.0 | 5.73× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,260.0 | 740.0 | 5.76× faster |
| Arguments: unique equal nan | 512 elements | 14,600.0 | 2,530.0 | 5.77× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,660.0 | 460.0 | 5.78× faster |
| sum | 1,024 elements | 1,731.1 | 299.3 | 5.78× faster |
| 2D vector cross product | pre-existing rows | 483.8 | 83.6 | 5.79× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| interp | 1,024 elements | 8,007.5 | 1,379.5 | 5.80× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 66,255.0 | 11,410.0 | 5.81× faster |
| Arguments: var correction | 512 × 3, float64 | 30,550.0 | 5,250.0 | 5.82× faster |
| take | 1,024 elements | 4,557.5 | 782.5 | 5.82× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 15,800.0 | 2,700.0 | 5.85× faster |
| zeros like: dtype=bool | 8 elements | 1,230.0 | 210.0 | 5.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,950.0 | 500.0 | 5.90× faster |
| random.randint | 1,024 elements | 12,680.0 | 2,148.0 | 5.90× faster |
| Arguments: var dtype | 512 × 3, float64 | 30,115.0 | 5,070.0 | 5.94× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 16,100.0 | 2,700.0 | 5.96× faster |
| radians | 1,024 elements | 2,275.7 | 381.6 | 5.96× faster |
| meshgrid | two 3-element vectors | 12,512.5 | 2,094.5 | 5.97× faster |
| Array method: sum | 3 elements | 684.9 | 114.6 | 5.98× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 16,150.0 | 2,700.0 | 5.98× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| in-place bitwise xor | 1,024 elements | 1,800.0 | 300.0 | 6.00× faster |
| array split | 1,024 elements | 7,333.5 | 1,202.5 | 6.10× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,100.0 | 1,000.0 | 6.10× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,050.0 | 500.0 | 6.10× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,500.0 | 900.0 | 6.11× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 900.0 | 6.11× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,600.0 | 2,700.0 | 6.15× faster |
| Output reuse: round | 8 × 3, float64 | 1,110.0 | 180.0 | 6.17× faster |
| around | 3 elements | 1,162.5 | 188.5 | 6.17× faster |
| zeros like: dtype=int | 8 elements | 1,235.0 | 200.0 | 6.17× faster |
| Output reuse: nanmin | 512 × 3, float64 | 20,005.0 | 3,235.0 | 6.18× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,600.0 | 900.0 | 6.22× faster |
| Array method: all | 3 elements | 1,352.5 | 216.4 | 6.25× faster |
| split | 1,024 elements | 8,133.5 | 1,298.5 | 6.26× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,965.0 | 3,180.0 | 6.28× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 73,975.0 | 11,780.0 | 6.28× faster |
| zeros like: dtype=bool | 512 elements | 1,320.0 | 210.0 | 6.29× faster |
| operator.left shift | 1,024 elements | 1,721.3 | 273.8 | 6.29× faster |
| Arguments: array split axis | 8 × 3, float64 | 6,555.0 | 1,040.0 | 6.30× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,900.0 | 300.0 | 6.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,900.0 | 300.0 | 6.33× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,900.0 | 300.0 | 6.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,900.0 | 300.0 | 6.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,900.0 | 300.0 | 6.33× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,520.0 | 240.0 | 6.33× faster |
| Output reuse: hypot | 512 × 3, float64 | 7,615.0 | 1,200.0 | 6.35× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 17,800.0 | 2,800.0 | 6.36× faster |
| Arguments: argsort descending | 512 × 3, float64 | 13,820.0 | 2,170.0 | 6.37× faster |
| array | 1,024 elements | 36,164.5 | 5,678.4 | 6.37× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 76,315.0 | 11,980.0 | 6.37× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,200.0 | 1,600.0 | 6.38× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,650.0 | 1,500.0 | 6.43× faster |
| Output reuse: copysign | 512 × 3, float64 | 3,995.0 | 620.0 | 6.44× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,800.0 | 900.0 | 6.44× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,800.0 | 900.0 | 6.44× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,000.0 | 1,550.0 | 6.45× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 25,850.0 | 4,000.0 | 6.46× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,100.0 | 170.0 | 6.47× faster |
| zeros like: dtype=float | 8 elements | 1,230.0 | 190.0 | 6.47× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 18,150.0 | 2,800.0 | 6.48× faster |
| Arguments: sort descending | 512 × 3, float64 | 13,815.0 | 2,130.0 | 6.49× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,310.0 | 510.0 | 6.49× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,600.0 | 400.0 | 6.50× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,300.0 | 2,800.0 | 6.54× faster |
| ravel multi index | 1,024 elements | 6,266.5 | 958.5 | 6.54× faster |
| split | 3 elements | 7,414.5 | 1,125.5 | 6.59× faster |
| Output reuse: amax | 8 × 3, float64 | 2,240.0 | 340.0 | 6.59× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,900.0 | 1,500.0 | 6.60× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| operator.matmul | 3 elements | 962.5 | 145.5 | 6.62× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 6,000.0 | 900.0 | 6.67× faster |
| Output reuse: amin | 8 × 3, float64 | 2,270.0 | 340.0 | 6.68× faster |
| Output reuse: argmin | 512 × 3, float64 | 6,010.0 | 900.0 | 6.68× faster |
| array split | 3 elements | 6,545.0 | 980.0 | 6.68× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,830.0 | 1,020.0 | 6.70× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,900.0 | 2,800.0 | 6.75× faster |
| nansum | 1,024 elements, finite/NaN | 10,467.0 | 1,536.5 | 6.81× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,500.0 | 1,100.0 | 6.82× faster |
| Array method: mean | 3 elements | 2,453.0 | 359.5 | 6.82× faster |
| argwhere | 1,024 elements | 7,676.0 | 1,124.9 | 6.82× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 17,750.0 | 2,600.0 | 6.83× faster |
| ones | 1,024 elements | 1,276.1 | 186.6 | 6.84× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 19,220.0 | 2,800.0 | 6.86× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,845.0 | 560.0 | 6.87× faster |
| Arguments: array split axis | 512 × 3, float64 | 6,610.0 | 960.0 | 6.89× faster |
| Array method: any | 1,024 elements | 2,757.5 | 400.0 | 6.89× faster |
| cos | 1,024 elements | 4,280.3 | 620.0 | 6.90× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,245.0 | 470.0 | 6.90× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 20,800.0 | 3,000.0 | 6.93× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| deg2rad | 1,024 elements | 2,561.1 | 365.1 | 7.01× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 69,555.0 | 9,890.0 | 7.03× faster |
| unique with inverse indices | 512 elements, int64, reversed | 28,850.0 | 4,100.0 | 7.04× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,280.0 | 465.0 | 7.05× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 18,400.0 | 2,600.0 | 7.08× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,370.0 | 900.0 | 7.08× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,890.0 | 690.0 | 7.09× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,100.0 | 1,000.0 | 7.10× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,320.0 | 890.0 | 7.10× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,200.0 | 450.0 | 7.11× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 10,700.0 | 1,500.0 | 7.13× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 20,000.0 | 2,800.0 | 7.14× faster |
| zeros like: dtype=int | 512 elements | 1,500.0 | 210.0 | 7.14× faster |
| zeros like: dtype=float | 512 elements | 1,510.0 | 210.0 | 7.19× faster |
| ones like | 3 elements | 1,249.0 | 173.5 | 7.20× faster |
| prod | 3 elements | 1,404.0 | 194.5 | 7.22× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,600.0 | 360.0 | 7.22× faster |
| Arguments: unique options | 512 elements | 34,535.0 | 4,775.0 | 7.23× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| unique: return index, return counts, return inverse | 512 elements | 34,875.0 | 4,780.0 | 7.30× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,300.0 | 1,000.0 | 7.30× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,400.0 | 600.0 | 7.33× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,210.0 | 300.0 | 7.37× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,400.0 | 1,000.0 | 7.40× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,960.0 | 670.0 | 7.40× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 350.0 | 7.43× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,450.0 | 1,000.0 | 7.45× faster |
| Output reuse: sum | 8 × 3, float64 | 2,020.0 | 270.0 | 7.48× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,500.0 | 600.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| Output reuse: prod | 8 × 3, float64 | 1,980.0 | 260.0 | 7.62× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 32,165.0 | 4,220.0 | 7.62× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,050.0 | 400.0 | 7.62× faster |
| Arguments: interp period | 8 elements | 11,445.0 | 1,500.0 | 7.63× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,890.0 | 640.0 | 7.64× faster |
| zeros like | 1,024 elements | 1,422.3 | 186.1 | 7.64× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,690.0 | 220.0 | 7.68× faster |
| ones like | 1,024 elements | 1,687.0 | 219.0 | 7.70× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,320.0 | 430.0 | 7.72× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,905.0 | 1,020.0 | 7.75× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,170.0 | 280.0 | 7.75× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 318,730.0 | 40,830.0 | 7.81× faster |
| sort | 1,024 elements, non-monotonic, repeated | 21,168.0 | 2,701.0 | 7.84× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 25,100.0 | 3,200.0 | 7.84× faster |
| repeat | 3 elements | 1,537.5 | 196.0 | 7.84× faster |
| inner | 3 elements | 1,010.0 | 128.5 | 7.86× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,380.0 | 430.0 | 7.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,150.0 | 400.0 | 7.88× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 25,200.0 | 3,200.0 | 7.88× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,150.0 | 400.0 | 7.88× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 24,500.0 | 3,100.0 | 7.90× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,065.0 | 640.0 | 7.91× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,730.0 | 850.0 | 7.92× faster |
| cumsum | 3 elements | 1,597.0 | 201.0 | 7.95× faster |
| round | 3 elements | 1,199.5 | 150.7 | 7.96× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 25,834.5 | 3,245.5 | 7.96× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,070.0 | 260.0 | 7.96× faster |
| sin | 1,024 elements | 5,061.8 | 634.9 | 7.97× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,200.0 | 400.0 | 8.00× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,940.0 | 240.0 | 8.08× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 13,800.0 | 1,700.0 | 8.12× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 19,100.0 | 2,350.0 | 8.13× faster |
| ones | 3 elements | 994.1 | 122.1 | 8.14× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 400.0 | 8.25× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 400.0 | 8.25× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 26,400.0 | 3,200.0 | 8.25× faster |
| Output reuse: floor divide | 512 × 3, float64 | 24,075.0 | 2,915.0 | 8.26× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,200.0 | 500.0 | 8.40× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 400.0 | 8.50× faster |
| any | 3 elements | 2,152.0 | 251.5 | 8.56× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,970.0 | 230.0 | 8.57× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 5,090.0 | 590.0 | 8.63× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,600.0 | 300.0 | 8.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| Output reuse: all | 8 × 3, float64 | 2,170.0 | 250.0 | 8.68× faster |
| zeros like | 3 elements | 1,113.7 | 128.1 | 8.69× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 400.0 | 8.75× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 400.0 | 8.75× faster |
| unique: return index | 8 elements | 5,690.0 | 650.0 | 8.75× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,490.0 | 170.0 | 8.76× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,625.0 | 640.0 | 8.79× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,400.0 | 500.0 | 8.80× faster |
| hstack | 3 elements | 1,741.3 | 196.9 | 8.84× faster |
| clip | 3 elements | 2,146.9 | 242.3 | 8.86× faster |
| Output reuse: take | 8 × 3, float64 | 1,950.0 | 220.0 | 8.86× faster |
| mean | 1,024 elements | 3,493.5 | 394.0 | 8.87× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 16,850.0 | 1,900.0 | 8.87× faster |
| indices | 2 × 2 | 3,040.5 | 342.5 | 8.88× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,000.0 | 450.0 | 8.89× faster |
| repeat | 1,024 elements | 6,944.0 | 774.5 | 8.97× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 57,200.0 | 6,360.0 | 8.99× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 400.0 | 9.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,700.0 | 300.0 | 9.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,700.0 | 300.0 | 9.00× faster |
| random.uniform | 3 elements | 2,134.0 | 235.5 | 9.06× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 30,810.0 | 3,395.0 | 9.08× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,725.0 | 190.0 | 9.08× faster |
| Output reuse: any | 8 × 3, float64 | 2,270.0 | 250.0 | 9.08× faster |
| diagflat | 32 elements | 5,026.5 | 549.5 | 9.15× faster |
| amin | 3 elements | 1,328.5 | 144.7 | 9.18× faster |
| isneginf | 3 elements | 1,409.5 | 153.5 | 9.18× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,750.0 | 190.0 | 9.21× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 55,965.0 | 6,070.0 | 9.22× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 400.0 | 9.25× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,565.0 | 600.0 | 9.28× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 300.0 | 9.33× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,960.0 | 210.0 | 9.33× faster |
| outer | 3 elements | 2,320.0 | 247.0 | 9.39× faster |
| amax | 3 elements | 1,355.6 | 144.2 | 9.40× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,425.0 | 6,275.0 | 9.47× faster |
| ptp | 3 elements | 2,521.5 | 266.0 | 9.48× faster |
| dot | 3 elements | 796.8 | 83.9 | 9.50× faster |
| 2D vector dot product | pre-existing rows | 767.5 | 80.8 | 9.50× faster |
| 3D vector dot product | pre-existing rows | 776.6 | 81.5 | 9.53× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,570.0 | 6,460.0 | 9.53× faster |
| interp.periodic | 3 elements | 11,971.0 | 1,254.0 | 9.55× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 300.0 | 9.67× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 300.0 | 9.67× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 25,300.0 | 2,600.0 | 9.73× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 58,455.0 | 6,000.0 | 9.74× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,950.0 | 300.0 | 9.83× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,950.0 | 300.0 | 9.83× faster |
| Output reuse: take | 512 × 3, float64 | 6,345.0 | 645.0 | 9.84× faster |
| linspace | 1,024 elements | 7,429.5 | 751.2 | 9.89× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,935.0 | 6,015.0 | 9.96× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,000.0 | 600.0 | 10.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 300.0 | 10.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 300.0 | 10.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 4,000.0 | 400.0 | 10.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 4,000.0 | 400.0 | 10.00× faster |
| mean function: out | 8 × 4 × 3, float64 | 6,010.0 | 600.0 | 10.02× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 60,245.0 | 5,975.0 | 10.08× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,415.0 | 5,990.0 | 10.09× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,745.0 | 470.0 | 10.10× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,550.0 | 350.0 | 10.14× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 25,400.0 | 2,500.0 | 10.16× faster |
| sum | 3 elements | 1,385.4 | 136.2 | 10.17× faster |
| linspace: dtype=int64 | 8 samples | 7,035.0 | 690.0 | 10.20× faster |
| cumprod | 3 elements | 1,527.1 | 148.8 | 10.26× faster |
| tile | 1,024 elements | 3,717.5 | 362.0 | 10.27× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 3,100.0 | 300.0 | 10.33× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,530.0 | 630.0 | 10.37× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,660.0 | 1,990.0 | 10.38× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 21,160.0 | 2,030.0 | 10.42× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,295.0 | 220.0 | 10.43× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,700.0 | 1,600.0 | 10.44× faster |
| tan | 1,024 elements | 6,876.4 | 656.9 | 10.47× faster |
| unique: axis=0, return counts | 512 × 2 | 231,940.0 | 21,980.0 | 10.55× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 6,020.0 | 570.0 | 10.56× faster |
| linspace: dtype=float64 | 8 samples | 6,220.0 | 585.0 | 10.63× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,100.0 | 1,600.0 | 10.69× faster |
| arccos | 1,024 elements | 6,560.2 | 613.0 | 10.70× faster |
| diagflat | 3 elements | 4,636.5 | 432.0 | 10.73× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,830.0 | 170.0 | 10.76× faster |
| var | 1,024 elements | 12,041.5 | 1,116.5 | 10.79× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 21,095.0 | 1,935.0 | 10.90× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,200.0 | 200.0 | 11.00× faster |
| std | 1,024 elements | 12,887.0 | 1,168.0 | 11.03× faster |
| unique: axis=0, return index | 512 × 2 | 247,755.0 | 22,380.0 | 11.07× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 16,900.0 | 1,500.0 | 11.27× faster |
| Output reuse: all | 512 × 3, float64 | 10,035.0 | 890.0 | 11.28× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 53,300.0 | 4,700.0 | 11.34× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,700.0 | 500.0 | 11.40× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 17,250.0 | 1,500.0 | 11.50× faster |
| squared length | 3 elements | 845.2 | 73.1 | 11.56× faster |
| isposinf | 3 elements | 1,886.5 | 161.5 | 11.68× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 55,300.0 | 4,700.0 | 11.77× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,760.0 | 400.0 | 11.90× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,470.0 | 290.0 | 11.97× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 271,900.0 | 22,560.0 | 12.05× faster |
| linspace: dtype=bool | 8 samples | 6,650.0 | 550.0 | 12.09× faster |
| 2D vector squared length | pre-existing rows | 861.2 | 70.7 | 12.18× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,640.0 | 380.0 | 12.21× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,550.0 | 290.0 | 12.24× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 25,800.0 | 2,100.0 | 12.29× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,750.0 | 1,200.0 | 12.29× faster |
| 3D vector squared length | pre-existing rows | 871.3 | 70.8 | 12.31× faster |
| nansum | 3 elements, finite/NaN | 4,518.0 | 366.5 | 12.33× faster |
| unique with inverse indices | 512 elements, float64, reversed | 28,400.0 | 2,300.0 | 12.35× faster |
| unravel index | 1,024 elements | 15,383.5 | 1,241.5 | 12.39× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,480.0 | 200.0 | 12.40× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 12,400.0 | 1,000.0 | 12.40× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,000.0 | 400.0 | 12.50× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,410.0 | 270.0 | 12.63× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,000.0 | 1,100.0 | 12.73× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,000.0 | 1,100.0 | 12.73× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,100.0 | 400.0 | 12.75× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,050.0 | 1,100.0 | 12.77× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,400.0 | 500.0 | 12.80× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 23,700.0 | 1,850.0 | 12.81× faster |
| mean | 3 elements | 2,845.0 | 222.0 | 12.82× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,150.0 | 1,100.0 | 12.86× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,050.0 | 700.0 | 12.93× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,900.0 | 300.0 | 13.00× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,885.0 | 600.0 | 13.14× faster |
| linspace: retstep=True | 8 samples | 5,540.0 | 420.0 | 13.19× faster |
| linspace: endpoint=False | 8 samples | 5,190.0 | 390.0 | 13.31× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,880.0 | 290.0 | 13.38× faster |
| all | 3 elements | 2,081.4 | 153.9 | 13.52× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,600.0 | 1,800.0 | 13.67× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,150.0 | 1,100.0 | 13.77× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,550.0 | 400.0 | 13.88× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,550.0 | 400.0 | 13.88× faster |
| any | 1,024 elements | 3,518.5 | 252.5 | 13.93× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 59,805.0 | 4,290.0 | 13.94× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,350.0 | 1,100.0 | 13.95× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,450.0 | 1,100.0 | 14.05× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 12,700.0 | 900.0 | 14.11× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 18,775.0 | 1,330.0 | 14.12× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,370.0 | 4,415.0 | 14.13× faster |
| random.seed | seed value | 1,432.0 | 101.0 | 14.18× faster |
| mean function: out | 512 × 4 × 3, float64 | 59,120.0 | 4,140.0 | 14.28× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 300.0 | 14.67× faster |
| mean method: out | 512 × 4 × 3, float64 | 60,025.0 | 4,080.0 | 14.71× faster |
| tile | 3 elements | 2,988.0 | 199.5 | 14.98× faster |
| linspace: array endpoints, axis=1 | 512 samples | 27,000.0 | 1,770.0 | 15.25× faster |
| linalg.norm | 3 elements | 1,490.7 | 96.9 | 15.38× faster |
| distance | 3 elements | 2,187.9 | 142.2 | 15.39× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,200.0 | 400.0 | 15.50× faster |
| 2D vector distance | pre-existing rows | 2,208.7 | 138.4 | 15.96× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,800.0 | 300.0 | 16.00× faster |
| 3D vector distance | pre-existing rows | 2,252.9 | 140.8 | 16.00× faster |
| squared distance | 3 elements | 1,466.2 | 90.3 | 16.24× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,500.0 | 400.0 | 16.25× faster |
| 3D vector length (norm) | pre-existing rows | 1,510.7 | 92.7 | 16.30× faster |
| 3D vector squared distance | pre-existing rows | 1,454.5 | 88.6 | 16.42× faster |
| linalg.det | 3 × 3 | 3,024.3 | 182.9 | 16.54× faster |
| 2D vector length (norm) | pre-existing rows | 1,514.0 | 91.4 | 16.56× faster |
| determinant | 3 × 3 | 3,054.3 | 182.8 | 16.71× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,180.0 | 190.0 | 16.74× faster |
| Output reuse: mean | 8 × 3, float64 | 4,715.0 | 280.0 | 16.84× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,800.0 | 400.0 | 17.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,600.0 | 800.0 | 17.00× faster |
| 2D vector squared distance | pre-existing rows | 1,460.1 | 85.8 | 17.02× faster |
| argwhere | 3 elements | 2,628.0 | 154.1 | 17.05× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,650.0 | 800.0 | 17.06× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,750.0 | 800.0 | 17.19× faster |
| unique | 1,024 elements | 14,297.5 | 822.7 | 17.38× faster |
| in-place mod | 1,024 elements | 8,700.0 | 500.0 | 17.40× faster |
| random.randint | 3 elements | 5,078.0 | 291.5 | 17.42× faster |
| roll | 1,024 elements | 9,724.5 | 558.0 | 17.43× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,000.0 | 800.0 | 17.50× faster |
| Output reuse: var | 8 × 3, float64 | 11,355.0 | 640.0 | 17.74× faster |
| nanmax | 3 elements, finite/NaN | 3,012.0 | 169.5 | 17.77× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,400.0 | 800.0 | 18.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,450.0 | 800.0 | 18.06× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,855.0 | 210.0 | 18.36× faster |
| Output reuse: std | 8 × 3, float64 | 11,810.0 | 640.0 | 18.45× faster |
| normalize | 3 elements | 2,438.2 | 131.7 | 18.51× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,900.0 | 800.0 | 18.62× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,900.0 | 800.0 | 18.62× faster |
| Output reuse: any | 512 × 3, float64 | 9,380.0 | 500.0 | 18.76× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 73,075.0 | 3,815.0 | 19.15× faster |
| 3D vector normalization | pre-existing rows | 2,517.2 | 130.3 | 19.32× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 5,800.0 | 300.0 | 19.33× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 50,300.0 | 2,560.0 | 19.65× faster |
| sum function: out | 512 × 4 × 3, float64 | 57,060.0 | 2,880.0 | 19.81× faster |
| sum method: out | 512 × 4 × 3, float64 | 55,340.0 | 2,790.0 | 19.84× faster |
| 2D vector normalization | pre-existing rows | 2,554.3 | 128.5 | 19.88× faster |
| nanmin | 3 elements, finite/NaN | 3,052.5 | 153.0 | 19.95× faster |
| unique: return counts | 8 elements | 10,675.0 | 530.0 | 20.14× faster |
| linspace | 3 elements | 5,458.2 | 268.0 | 20.37× faster |
| roll | 3 elements | 8,492.5 | 416.0 | 20.41× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 13,300.0 | 650.0 | 20.46× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,450.0 | 600.0 | 20.75× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,570.0 | 220.0 | 20.77× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,500.0 | 600.0 | 20.83× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 84,245.0 | 4,020.0 | 20.96× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,545.0 | 550.0 | 20.99× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,800.0 | 700.0 | 21.14× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,800.0 | 700.0 | 21.14× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 81,415.0 | 3,840.0 | 21.20× faster |
| Output reuse: nansum | 8 × 3, float64 | 6,025.0 | 280.0 | 21.52× faster |
| unique with inverse indices | 8 elements, int64, reversed | 13,050.0 | 600.0 | 21.75× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 13,100.0 | 600.0 | 21.83× faster |
| linspace: array endpoints, axis=1 | 8 samples | 17,110.0 | 770.0 | 22.22× faster |
| Arguments: std ddof | 8 × 3, float64 | 12,010.0 | 540.0 | 22.24× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 15,360.0 | 690.0 | 22.26× faster |
| unique: return index, return counts, return inverse | 8 elements | 20,065.0 | 890.0 | 22.54× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 75,570.0 | 3,320.0 | 22.76× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 57,800.0 | 2,510.0 | 23.03× faster |
| Arguments: var correction | 8 × 3, float64 | 11,170.0 | 480.0 | 23.27× faster |
| Arguments: unique options | 8 elements | 20,155.0 | 850.0 | 23.71× faster |
| Array protocol: contains | 3 int64 elements | 1,764.0 | 70.6 | 24.99× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,950.0 | 500.0 | 25.90× faster |
| Arguments: std correction | 8 × 3, float64 | 11,855.0 | 450.0 | 26.34× faster |
| Arguments: std dtype | 8 × 3, float64 | 12,080.0 | 450.0 | 26.84× faster |
| Arguments: unique equal nan | 8 elements | 11,830.0 | 430.0 | 27.51× faster |
| Arguments: var dtype | 8 × 3, float64 | 11,595.0 | 420.0 | 27.61× faster |
| unique | 3 elements | 7,800.0 | 278.1 | 28.05× faster |
| isclose | 3 elements | 15,386.5 | 422.0 | 36.46× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 45,205.0 | 970.0 | 46.60× faster |
| std | 3 elements | 10,941.0 | 214.0 | 51.13× faster |
| unique: axis=0, return index | 8 × 2 | 35,050.0 | 650.0 | 53.92× faster |
| var | 3 elements | 9,793.5 | 166.5 | 58.82× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 53,100.0 | 900.0 | 59.00× faster |
| unique: axis=0, return counts | 8 × 2 | 42,020.0 | 660.0 | 63.67× faster |
| allclose | 3 elements | 17,487.5 | 265.5 | 65.87× faster |
| cross | 3 elements | 17,852.5 | 139.0 | 128.44× faster |
| 3D vector cross product | pre-existing rows | 18,266.0 | 140.3 | 130.19× faster |
| Array protocol: repr | 3 int64 elements | 22,225.0 | 107.0 | 207.71× faster |
| coplanar | 4 points | 24,264.5 | 67.0 | 362.16× faster |
| coplanar | 1,024 points | 1,608,777.0 | 2,209.5 | 728.12× faster |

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
