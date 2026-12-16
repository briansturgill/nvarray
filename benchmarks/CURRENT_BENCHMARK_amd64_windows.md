# nvarray full benchmark (amd64, windows)

**2026-12-16 09:10 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1991/1997**
Median nvarray vs NumPy: **3.56× faster** · Average nvarray vs NumPy: **5.70× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 3 elements | 93.5 | 96.0 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 95.5 | 98.0 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 93.5 | 95.5 | 1.02× slower |
| Output reuse: log1p **NumPy wins** | 512 × 3, float64 | 10,155.0 | 10,370.0 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 96.0 | 97.5 | 1.02× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 52.2 | 52.3 | 1.00× slower |
| Array protocol: len | 3 int64 elements | 52.5 | 52.1 | 1.01× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 27,895.0 | 27,140.0 | 1.03× faster |
| Output reuse: expm1 | 512 × 3, float64 | 9,250.0 | 8,980.0 | 1.03× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 20,405.0 | 19,800.0 | 1.03× faster |
| Output reuse: power | 512 × 3, float64 | 28,170.0 | 27,280.0 | 1.03× faster |
| Output reuse: sinh | 512 × 3, float64 | 12,500.0 | 12,100.0 | 1.03× faster |
| Array method: tobytes | 3 elements | 98.6 | 94.2 | 1.05× faster |
| Output reuse: arctan | 512 × 3, float64 | 7,940.0 | 7,515.0 | 1.06× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,935.0 | 9,400.0 | 1.06× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Array method: tobytes | 1,024 elements | 256.9 | 239.5 | 1.07× faster |
| Output reuse: log | 512 × 3, float64 | 8,000.0 | 7,440.0 | 1.08× faster |
| arcsin | 1,024 elements | 6,788.5 | 6,280.5 | 1.08× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,460.0 | 8,620.0 | 1.10× faster |
| log1p | 1,024 elements | 7,687.0 | 6,984.0 | 1.10× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 89,654.5 | 80,412.0 | 1.11× faster |
| Output reuse: tan | 512 × 3, float64 | 6,410.0 | 5,740.0 | 1.12× faster |
| log2 | 1,024 elements | 9,200.5 | 8,203.5 | 1.12× faster |
| log10 | 1,024 elements | 6,025.0 | 5,371.5 | 1.12× faster |
| arcsinh | 1,024 elements | 18,930.5 | 16,812.5 | 1.13× faster |
| Array protocol: reversed | 3 int64 elements | 332.6 | 295.3 | 1.13× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 76,942.5 | 68,211.0 | 1.13× faster |
| expm1 | 1,024 elements | 6,435.0 | 5,692.0 | 1.13× faster |
| Array method: tolist | 3 elements | 135.9 | 120.2 | 1.13× faster |
| Array method: tolist | 1,024 elements | 16,771.0 | 14,831.5 | 1.13× faster |
| sinh | 1,024 elements | 8,801.0 | 7,730.5 | 1.14× faster |
| Output reuse: log2 | 512 × 3, float64 | 13,320.0 | 11,675.0 | 1.14× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,591.0 | 2,262.4 | 1.15× faster |
| log | 1,024 elements | 5,781.5 | 5,020.5 | 1.15× faster |
| exp | 1,024 elements | 5,724.5 | 4,962.5 | 1.15× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Array method: tolist.rows | 3 × 3 float64 | 204.5 | 173.0 | 1.18× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 70,343.5 | 58,889.5 | 1.19× faster |
| Output reuse: cos | 512 × 3, float64 | 4,710.0 | 3,940.0 | 1.20× faster |
| sin out | 512 elements | 3,090.0 | 2,580.0 | 1.20× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 56,309.0 | 46,275.0 | 1.22× faster |
| Array method: reshape | 1,024 elements | 219.6 | 179.7 | 1.22× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,200.0 | 1,800.0 | 1.22× faster |
| Array method: transpose | 1,024 elements | 246.0 | 200.0 | 1.23× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Array method: transpose | 3 elements | 268.0 | 217.5 | 1.23× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,660.0 | 1,340.0 | 1.24× faster |
| arctan | 1,024 elements | 6,124.5 | 4,930.0 | 1.24× faster |
| Output reuse: exp | 512 × 3, float64 | 9,085.0 | 7,285.0 | 1.25× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| Output reuse: log10 | 512 × 3, float64 | 8,990.0 | 7,190.0 | 1.25× faster |
| Output reuse: trunc | 512 × 3, float64 | 860.0 | 670.0 | 1.28× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 167.0 | 127.0 | 1.31× faster |
| Array method: reshape | 3 elements | 214.9 | 161.2 | 1.33× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,600.0 | 1,950.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 600.0 | 1.33× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 14,380.0 | 10,740.0 | 1.34× faster |
| vector norm: ord=3, axis=0 | 512 elements | 14,195.0 | 10,520.0 | 1.35× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 950.0 | 700.0 | 1.36× faster |
| Output reuse: sin | 512 × 3, float64 | 5,130.0 | 3,780.0 | 1.36× faster |
| Output reuse: floor | 512 × 3, float64 | 860.0 | 630.0 | 1.37× faster |
| Output reuse: ceil | 512 × 3, float64 | 860.0 | 630.0 | 1.37× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 830.0 | 605.0 | 1.37× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,215.3 | 2,317.8 | 1.39× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| float64 | scalar 1,024 | 131.0 | 93.0 | 1.41× faster |
| ceil | 1,024 elements | 733.9 | 519.7 | 1.41× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| floor | 1,024 elements | 736.4 | 513.4 | 1.43× faster |
| float64 | scalar 3 | 132.0 | 92.0 | 1.43× faster |
| iterable | 1,024 elements | 126.5 | 88.0 | 1.44× faster |
| add | 3 elements | 427.0 | 292.7 | 1.46× faster |
| iterable | 3 elements | 127.0 | 87.0 | 1.46× faster |
| power | 3 elements | 483.3 | 323.2 | 1.50× faster |
| pow | 3 elements | 484.3 | 323.2 | 1.50× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| multiply | 3 elements | 428.2 | 282.1 | 1.52× faster |
| Output reuse: signbit | 512 × 3, float64 | 730.0 | 480.0 | 1.52× faster |
| Output reuse: sinh | 8 × 3, float64 | 595.0 | 390.0 | 1.53× faster |
| Output reuse: log2 | 8 × 3, float64 | 600.0 | 390.0 | 1.54× faster |
| Output reuse: divide | 512 × 3, float64 | 1,530.0 | 990.0 | 1.55× faster |
| sqrt | 1,024 elements | 1,193.9 | 769.4 | 1.55× faster |
| Output reuse: log1p | 8 × 3, float64 | 570.0 | 365.0 | 1.56× faster |
| subtract | 3 elements | 426.5 | 273.0 | 1.56× faster |
| in-place floor divide | 1,024 elements | 2,350.0 | 1,500.0 | 1.57× faster |
| Arguments: bincount weights | 512 elements | 1,350.0 | 850.0 | 1.59× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,450.0 | 2,800.0 | 1.59× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| Output reuse: arcsin | 8 × 3, float64 | 560.0 | 350.0 | 1.60× faster |
| Arguments: empty like shape | 8 × 3, float64 | 420.0 | 260.0 | 1.62× faster |
| trunc | 1,024 elements | 812.0 | 502.5 | 1.62× faster |
| Output reuse: expm1 | 8 × 3, float64 | 550.0 | 340.0 | 1.62× faster |
| Output reuse: log | 8 × 3, float64 | 520.0 | 320.0 | 1.62× faster |
| Output reuse: log10 | 8 × 3, float64 | 520.0 | 320.0 | 1.62× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,400.0 | 2,700.0 | 1.63× faster |
| Array method: ravel | 1,024 elements | 147.6 | 90.3 | 1.63× faster |
| fmax | 1,024 elements | 877.5 | 535.5 | 1.64× faster |
| Array method: ravel | 3 elements | 148.0 | 90.3 | 1.64× faster |
| Output reuse: arctan | 8 × 3, float64 | 530.0 | 320.0 | 1.66× faster |
| mod | 3 elements | 466.6 | 279.0 | 1.67× faster |
| sqrt out | 512 elements | 820.0 | 490.0 | 1.67× faster |
| remainder | 3 elements | 467.2 | 279.1 | 1.67× faster |
| fmin | 1,024 elements | 922.5 | 550.5 | 1.68× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,300.0 | 2,550.0 | 1.69× faster |
| 3D vector addition | pre-existing rows | 462.8 | 273.7 | 1.69× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,900.0 | 2,300.0 | 1.70× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,000.0 | 1.70× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,280.0 | 750.0 | 1.71× faster |
| minimum | 1,024 elements | 833.0 | 487.8 | 1.71× faster |
| nvarray | 3 elements | 191.5 | 112.1 | 1.71× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,600.0 | 2,100.0 | 1.71× faster |
| fmin.different | 1,024 elements | 867.5 | 504.0 | 1.72× faster |
| 2D vector addition | pre-existing rows | 461.6 | 267.5 | 1.73× faster |
| Output reuse: exp | 8 × 3, float64 | 520.0 | 300.0 | 1.73× faster |
| trunc | 3 elements | 408.5 | 233.5 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| integer absolute | 1,024 elements, int64 | 1,054.2 | 601.6 | 1.75× faster |
| zeros | 3 elements | 186.9 | 106.6 | 1.75× faster |
| empty | 3 elements | 188.1 | 107.2 | 1.75× faster |
| integer abs | 1,024 elements, int64 | 1,055.5 | 600.2 | 1.76× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 26,525.0 | 15,010.0 | 1.77× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,300.0 | 1,300.0 | 1.77× faster |
| Output reuse: rint | 512 × 3, float64 | 850.0 | 480.0 | 1.77× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,223.8 | 2,385.1 | 1.77× faster |
| Arguments: empty like shape | 512 × 3, float64 | 480.0 | 270.0 | 1.78× faster |
| fabs | 3 elements | 420.0 | 236.0 | 1.78× faster |
| Output reuse: degrees | 8 × 3, float64 | 430.0 | 240.0 | 1.79× faster |
| 3D vector subtraction | pre-existing rows | 470.6 | 262.4 | 1.79× faster |
| 2D vector component-wise multiplication | pre-existing rows | 477.5 | 265.4 | 1.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,800.0 | 1,000.0 | 1.80× faster |
| interp.periodic | 1,024 elements | 51,355.0 | 28,485.5 | 1.80× faster |
| Output reuse: clip | 512 × 3, float64 | 3,030.0 | 1,680.0 | 1.80× faster |
| integer true divide | 1,024 elements, int64 | 2,615.2 | 1,447.6 | 1.81× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,800.0 | 2,100.0 | 1.81× faster |
| divide | 1,024 elements | 1,034.0 | 570.9 | 1.81× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 26,815.0 | 14,770.0 | 1.82× faster |
| isfinite | 1,024 elements | 776.0 | 427.0 | 1.82× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,000.0 | 2,200.0 | 1.82× faster |
| integer maximum | 1,024 elements, int64 | 832.8 | 457.4 | 1.82× faster |
| Array protocol: pickle | 1,024 int64 elements | 7,016.7 | 3,853.3 | 1.82× faster |
| maximum | 1,024 elements | 879.5 | 481.0 | 1.83× faster |
| 3D vector component-wise multiplication | pre-existing rows | 477.9 | 261.1 | 1.83× faster |
| Output reuse: arccos | 8 × 3, float64 | 550.0 | 300.0 | 1.83× faster |
| zeros | 1,024 elements | 327.3 | 178.4 | 1.83× faster |
| integer divide | 1,024 elements, int64 | 2,627.3 | 1,431.5 | 1.84× faster |
| linalg.norm | 1,024 elements | 1,611.6 | 878.0 | 1.84× faster |
| Output reuse: power | 8 × 3, float64 | 1,130.0 | 615.0 | 1.84× faster |
| floor divide | 3 elements | 468.9 | 255.0 | 1.84× faster |
| size | 3 elements | 245.5 | 133.5 | 1.84× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,800.0 | 2,600.0 | 1.85× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,087.6 | 582.1 | 1.87× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 26,695.0 | 14,270.0 | 1.87× faster |
| 2D vector subtraction | pre-existing rows | 472.2 | 252.1 | 1.87× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| abs | 1,024 elements | 737.5 | 392.4 | 1.88× faster |
| Output reuse: remainder | 512 × 3, float64 | 23,465.0 | 12,475.0 | 1.88× faster |
| ndim | 1,024 elements | 210.0 | 111.5 | 1.88× faster |
| negative | 1,024 elements | 730.6 | 387.0 | 1.89× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,700.0 | 900.0 | 1.89× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,762.2 | 1,461.1 | 1.89× faster |
| logical and | 1,024 elements | 1,624.5 | 858.5 | 1.89× faster |
| Output reuse: isinf | 512 × 3, float64 | 760.0 | 400.0 | 1.90× faster |
| Output reuse: isfinite | 512 × 3, float64 | 760.0 | 400.0 | 1.90× faster |
| ndim | 3 elements | 210.0 | 110.5 | 1.90× faster |
| size | 1,024 elements | 249.0 | 131.0 | 1.90× faster |
| Array protocol: unpickle | 3 int64 elements | 3,821.8 | 2,004.2 | 1.91× faster |
| empty like | 3 elements | 330.5 | 172.5 | 1.92× faster |
| integer remainder | 1,024 elements, int64 | 7,994.8 | 4,171.5 | 1.92× faster |
| integer mod | 1,024 elements, int64 | 8,032.0 | 4,172.9 | 1.92× faster |
| absolute | 1,024 elements | 734.9 | 381.8 | 1.92× faster |
| Output reuse: tan | 8 × 3, float64 | 520.0 | 270.0 | 1.93× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,060.0 | 550.0 | 1.93× faster |
| equal | 1,024 elements | 715.1 | 370.9 | 1.93× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,220.7 | 4,251.7 | 1.93× faster |
| mod | 1,024 elements | 15,223.0 | 7,850.4 | 1.94× faster |
| Arguments: stack dtype | 512 × 3, float64 | 5,350.0 | 2,750.0 | 1.95× faster |
| Array method: min | 1,024 elements | 927.7 | 476.7 | 1.95× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 2,000.0 | 1.95× faster |
| remainder | 1,024 elements | 15,237.5 | 7,793.4 | 1.96× faster |
| frombuffer.writable | 1,024 elements | 265.0 | 135.5 | 1.96× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,900.0 | 2,500.0 | 1.96× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,725.0 | 880.0 | 1.96× faster |
| less | 1,024 elements | 730.7 | 372.7 | 1.96× faster |
| rint | 3 elements | 408.0 | 208.0 | 1.96× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,315.0 | 670.0 | 1.96× faster |
| Array method: max | 1,024 elements | 918.1 | 466.4 | 1.97× faster |
| arcsinh | 3 elements | 472.5 | 240.0 | 1.97× faster |
| greater | 1,024 elements | 734.8 | 373.0 | 1.97× faster |
| signbit | 1,024 elements | 751.0 | 381.0 | 1.97× faster |
| sinh | 3 elements | 434.0 | 219.5 | 1.98× faster |
| frombuffer.writable | 3 elements | 267.0 | 135.0 | 1.98× faster |
| true divide | 1,024 elements | 1,135.7 | 572.4 | 1.98× faster |
| integer add | 3 elements, int64 | 426.0 | 213.8 | 1.99× faster |
| empty | 1,024 elements | 237.8 | 119.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 900.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,400.0 | 1,200.0 | 2.00× faster |
| Output reuse: square | 8 × 3, float64 | 420.0 | 210.0 | 2.00× faster |
| isscalar | 3 elements | 658.0 | 328.5 | 2.00× faster |
| nvarray | 1,024 elements | 339.4 | 169.4 | 2.00× faster |
| isscalar | 1,024 elements | 645.0 | 321.0 | 2.01× faster |
| log1p | 3 elements | 404.5 | 201.0 | 2.01× faster |
| rint | 1,024 elements | 790.5 | 392.5 | 2.01× faster |
| arcsin | 3 elements | 428.0 | 212.5 | 2.01× faster |
| integer multiply | 3 elements, int64 | 435.3 | 215.5 | 2.02× faster |
| subtract | 1,024 elements | 797.6 | 394.8 | 2.02× faster |
| logical xor | 3 elements | 430.5 | 212.2 | 2.03× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,500.0 | 2,700.0 | 2.04× faster |
| arctan | 3 elements | 404.5 | 198.5 | 2.04× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,300.0 | 2,600.0 | 2.04× faster |
| normalize | 1,024 elements | 3,390.2 | 1,657.2 | 2.05× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,900.0 | 2.05× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,650.0 | 1,290.0 | 2.05× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,700.0 | 1,800.0 | 2.06× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,000.0 | 3,400.0 | 2.06× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,700.0 | 2.06× faster |
| Output reuse: cos | 8 × 3, float64 | 485.0 | 235.0 | 2.06× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,200.0 | 3,000.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,000.0 | 2,900.0 | 2.07× faster |
| expm1 | 3 elements | 434.5 | 210.0 | 2.07× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 2,800.0 | 2.07× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,450.0 | 700.0 | 2.07× faster |
| sin out | 8 elements | 415.0 | 200.0 | 2.08× faster |
| Output reuse: negative | 512 × 3, float64 | 830.0 | 400.0 | 2.08× faster |
| power | 1,024 elements | 17,957.5 | 8,652.5 | 2.08× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,500.0 | 2,650.0 | 2.08× faster |
| logical or | 3 elements | 435.0 | 209.3 | 2.08× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,550.0 | 8,900.0 | 2.08× faster |
| pow | 1,024 elements | 17,980.0 | 8,621.5 | 2.09× faster |
| log | 3 elements | 418.5 | 200.5 | 2.09× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,100.0 | 3,400.0 | 2.09× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,550.0 | 1,700.0 | 2.09× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,600.0 | 8,900.0 | 2.09× faster |
| exp | 3 elements | 430.5 | 205.5 | 2.09× faster |
| Output reuse: radians | 8 × 3, float64 | 440.0 | 210.0 | 2.10× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,300.0 | 3,000.0 | 2.10× faster |
| Output reuse: trunc | 8 × 3, float64 | 420.0 | 200.0 | 2.10× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,100.0 | 2,900.0 | 2.10× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,515.0 | 720.0 | 2.10× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 990.0 | 470.0 | 2.11× faster |
| greater equal | 1,024 elements | 788.7 | 373.8 | 2.11× faster |
| square | 3 elements | 429.5 | 203.5 | 2.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,900.0 | 900.0 | 2.11× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,800.0 | 1,800.0 | 2.11× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 570.0 | 270.0 | 2.11× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 3,400.0 | 2.12× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,200.0 | 3,400.0 | 2.12× faster |
| log2 | 3 elements | 437.0 | 206.0 | 2.12× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,530.0 | 720.0 | 2.12× faster |
| Output reuse: abs | 512 × 3, float64 | 850.0 | 400.0 | 2.12× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,340.0 | 1,570.0 | 2.13× faster |
| arctan2 | 1,024 elements | 13,902.0 | 6,533.8 | 2.13× faster |
| Arguments: fromiter count | 8 Python integers | 810.0 | 380.0 | 2.13× faster |
| array | 3 elements | 406.6 | 190.6 | 2.13× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,200.0 | 9,000.0 | 2.13× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,110.0 | 520.0 | 2.13× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,590.0 | 2,610.0 | 2.14× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,500.0 | 700.0 | 2.14× faster |
| Output reuse: greater equal | 512 × 3, float64 | 955.0 | 445.0 | 2.15× faster |
| not equal | 1,024 elements | 740.1 | 344.3 | 2.15× faster |
| less equal | 1,024 elements | 749.7 | 348.5 | 2.15× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,100.0 | 3,300.0 | 2.15× faster |
| integer subtract | 3 elements, int64 | 427.8 | 198.7 | 2.15× faster |
| argmax | 1,024 elements | 1,297.0 | 602.0 | 2.15× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 432.5 | 200.7 | 2.15× faster |
| right shift | 3 elements | 436.1 | 202.3 | 2.16× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,450.0 | 1,600.0 | 2.16× faster |
| left shift | 3 elements | 434.1 | 201.0 | 2.16× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,620.0 | 750.0 | 2.16× faster |
| deg2rad | 3 elements | 380.0 | 175.4 | 2.17× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,000.0 | 8,300.0 | 2.17× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,000.0 | 8,300.0 | 2.17× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,000.0 | 4,600.0 | 2.17× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,000.0 | 4,600.0 | 2.17× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 500.0 | 230.0 | 2.17× faster |
| Array protocol: pickle | 3 int64 elements | 5,970.1 | 2,745.8 | 2.17× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,600.0 | 9,000.0 | 2.18× faster |
| integer floor divide | 3 elements, int64 | 438.1 | 201.1 | 2.18× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 610.0 | 280.0 | 2.18× faster |
| log10 | 3 elements | 439.0 | 201.5 | 2.18× faster |
| Output reuse: square | 512 × 3, float64 | 850.0 | 390.0 | 2.18× faster |
| fromiter | 3 elements | 708.5 | 324.0 | 2.19× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,500.0 | 1,600.0 | 2.19× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,500.0 | 1,600.0 | 2.19× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,500.0 | 1,600.0 | 2.19× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,600.0 | 2.19× faster |
| arctan2 | 3 elements | 464.6 | 212.0 | 2.19× faster |
| Output reuse: ptp | 512 × 3, float64 | 31,925.0 | 14,560.0 | 2.19× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,300.0 | 11,900.0 | 2.21× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,900.0 | 2.21× faster |
| where(condition): 1d | 8 elements | 420.0 | 190.0 | 2.21× faster |
| rad2deg | 3 elements | 381.1 | 172.2 | 2.21× faster |
| radians | 3 elements | 387.0 | 174.7 | 2.22× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,510.0 | 680.0 | 2.22× faster |
| frombuffer | 3 elements | 285.5 | 128.5 | 2.22× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 6,000.0 | 2,700.0 | 2.22× faster |
| sqrt out | 8 elements | 400.0 | 180.0 | 2.22× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,890.0 | 1,300.0 | 2.22× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,780.0 | 800.0 | 2.23× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 490.0 | 220.0 | 2.23× faster |
| Output reuse: sin | 8 × 3, float64 | 490.0 | 220.0 | 2.23× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,750.0 | 2.23× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,750.0 | 2.23× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 26,300.0 | 11,800.0 | 2.23× faster |
| empty like | 1,024 elements | 376.5 | 168.5 | 2.23× faster |
| degrees | 3 elements | 382.6 | 171.2 | 2.23× faster |
| bitwise or | 3 elements | 428.0 | 191.5 | 2.23× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,700.0 | 2.24× faster |
| multiply | 1,024 elements | 801.8 | 358.4 | 2.24× faster |
| integer minimum | 1,024 elements, int64 | 840.7 | 375.7 | 2.24× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,300.0 | 4,600.0 | 2.24× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,120.0 | 500.0 | 2.24× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,450.0 | 11,800.0 | 2.24× faster |
| bitwise and | 3 elements | 424.4 | 188.7 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,900.0 | 8,400.0 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,600.0 | 1,600.0 | 2.25× faster |
| Output reuse: equal | 512 × 3, float64 | 990.0 | 440.0 | 2.25× faster |
| Output reuse: greater | 512 × 3, float64 | 990.0 | 440.0 | 2.25× faster |
| integer less | 1,024 elements, int64 | 797.9 | 353.7 | 2.26× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 26,400.0 | 11,700.0 | 2.26× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 10,400.0 | 4,600.0 | 2.26× faster |
| frombuffer | 1,024 elements | 281.5 | 124.5 | 2.26× faster |
| Output reuse: sign | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| Output reuse: logical not | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| integer greater | 1,024 elements, int64 | 815.8 | 360.4 | 2.26× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,400.0 | 1,500.0 | 2.27× faster |
| cumprod | 1,024 elements | 4,939.3 | 2,175.6 | 2.27× faster |
| Arguments: astype dtype | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,700.0 | 2,500.0 | 2.28× faster |
| Array method: flatten | 3 elements | 278.7 | 122.1 | 2.28× faster |
| isinf | 1,024 elements | 764.0 | 334.5 | 2.28× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,200.0 | 8,400.0 | 2.29× faster |
| Output reuse: isnan | 512 × 3, float64 | 710.0 | 310.0 | 2.29× faster |
| Output reuse: add | 512 × 3, float64 | 1,170.0 | 510.0 | 2.29× faster |
| integer pow | 3 elements, int64 | 417.4 | 181.7 | 2.30× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,600.0 | 2,000.0 | 2.30× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,300.0 | 1,000.0 | 2.30× faster |
| logical or | 1,024 elements | 1,587.1 | 689.7 | 2.30× faster |
| Arguments: transpose axes | 512 × 3, float64 | 530.0 | 230.0 | 2.30× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,150.0 | 1,800.0 | 2.31× faster |
| integer power | 3 elements, int64 | 418.3 | 181.2 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| where(condition): 1d | 512 elements | 1,990.0 | 860.0 | 2.31× faster |
| 3D vector component-wise division | pre-existing rows | 462.2 | 199.5 | 2.32× faster |
| integer power | 1,024 elements, int64 | 2,143.8 | 925.3 | 2.32× faster |
| integer greater equal | 1,024 elements, int64 | 836.8 | 361.0 | 2.32× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 5,100.0 | 2,200.0 | 2.32× faster |
| matmul | 1,024 elements | 1,121.4 | 483.0 | 2.32× faster |
| hypot | 3 elements | 428.6 | 184.0 | 2.33× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 25,750.0 | 11,050.0 | 2.33× faster |
| integer negative | 1,024 elements, int64 | 714.5 | 306.6 | 2.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,900.0 | 2,100.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 2,100.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,750.0 | 750.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 300.0 | 2.33× faster |
| integer pow | 1,024 elements, int64 | 2,154.5 | 923.2 | 2.33× faster |
| 2D vector component-wise division | pre-existing rows | 458.1 | 196.2 | 2.33× faster |
| integer less equal | 1,024 elements, int64 | 839.3 | 358.5 | 2.34× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 25,800.0 | 11,000.0 | 2.35× faster |
| Array method: copy | 3 elements | 282.0 | 120.2 | 2.35× faster |
| floor divide | 1,024 elements | 15,318.0 | 6,528.8 | 2.35× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,570.0 | 1,520.0 | 2.35× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 2,000.0 | 2.35× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,000.0 | 11,050.0 | 2.35× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,700.0 | 2.35× faster |
| Array method: astype | 3 elements | 379.3 | 161.0 | 2.36× faster |
| bitwise xor | 3 elements | 433.7 | 184.0 | 2.36× faster |
| integer equal | 3 elements, int64 | 422.0 | 178.8 | 2.36× faster |
| integer greater equal | 3 elements, int64 | 432.8 | 183.3 | 2.36× faster |
| Arguments: transpose axes | 8 × 3, float64 | 520.0 | 220.0 | 2.36× faster |
| where(condition): 2d | 8 × 2 | 710.0 | 300.0 | 2.37× faster |
| integer remainder | 3 elements, int64 | 444.0 | 187.6 | 2.37× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| integer mod | 3 elements, int64 | 445.7 | 187.6 | 2.38× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,150.0 | 11,000.0 | 2.38× faster |
| column stack | 1,024 elements | 3,552.5 | 1,490.0 | 2.38× faster |
| Output reuse: negative | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| round.decimals | 3 elements | 2,785.5 | 1,166.0 | 2.39× faster |
| signbit | 3 elements | 438.5 | 183.5 | 2.39× faster |
| logical and | 3 elements | 430.4 | 180.1 | 2.39× faster |
| integer not equal | 3 elements, int64 | 426.9 | 178.3 | 2.39× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 500.0 | 2.40× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,200.0 | 500.0 | 2.40× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,780.0 | 740.0 | 2.41× faster |
| greater equal | 3 elements | 442.2 | 183.4 | 2.41× faster |
| Output reuse: rint | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| less | 3 elements | 441.7 | 183.1 | 2.41× faster |
| greater | 3 elements | 446.2 | 184.9 | 2.41× faster |
| integer operator.add | 3 elements, int64 | 484.7 | 200.0 | 2.42× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 3,030.0 | 1,250.0 | 2.42× faster |
| around.decimals | 3 elements | 2,871.0 | 1,183.5 | 2.43× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 700.0 | 2.43× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 700.0 | 2.43× faster |
| integer less equal | 3 elements, int64 | 434.3 | 178.7 | 2.43× faster |
| Output reuse: sign | 512 × 3, float64 | 1,580.0 | 650.0 | 2.43× faster |
| operator.divmod | 3 elements | 1,123.3 | 461.3 | 2.44× faster |
| copysign | 3 elements | 447.0 | 183.5 | 2.44× faster |
| floor | 3 elements | 397.9 | 163.3 | 2.44× faster |
| Output reuse: amin | 512 × 3, float64 | 16,000.0 | 6,565.0 | 2.44× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,600.0 | 2.44× faster |
| dot | 1,024 elements | 882.2 | 361.6 | 2.44× faster |
| not equal | 3 elements | 443.1 | 181.6 | 2.44× faster |
| nanmin | 1,024 elements, finite/NaN | 3,238.0 | 1,325.5 | 2.44× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,100.0 | 450.0 | 2.44× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,650.0 | 1,900.0 | 2.45× faster |
| integer operator.multiply | 3 elements, int64 | 489.0 | 199.6 | 2.45× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,900.0 | 2,000.0 | 2.45× faster |
| squeeze | 1 × 16 × 64 | 387.5 | 158.0 | 2.45× faster |
| Output reuse: abs | 8 × 3, float64 | 430.0 | 175.0 | 2.46× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 650.0 | 2.46× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,100.0 | 10,600.0 | 2.46× faster |
| integer greater | 3 elements, int64 | 441.2 | 179.0 | 2.46× faster |
| less equal | 3 elements | 443.1 | 179.7 | 2.47× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,700.0 | 1,500.0 | 2.47× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,110.0 | 450.0 | 2.47× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,700.0 | 2.47× faster |
| Output reuse: positive | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| Output reuse: floor | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| Output reuse: ceil | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| Output reuse: not equal | 512 × 3, float64 | 990.0 | 400.0 | 2.48× faster |
| operator.matmul | 1,024 elements | 1,051.5 | 424.5 | 2.48× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 11,650.0 | 4,700.0 | 2.48× faster |
| ceil | 3 elements | 404.3 | 163.1 | 2.48× faster |
| reshape | 1,024 elements | 740.0 | 297.0 | 2.49× faster |
| Output reuse: amax | 512 × 3, float64 | 16,300.0 | 6,535.0 | 2.49× faster |
| equal | 3 elements | 447.6 | 179.1 | 2.50× faster |
| integer divmod | 3 elements, int64 | 1,059.2 | 423.7 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 800.0 | 2.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,250.0 | 500.0 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,250.0 | 500.0 | 2.50× faster |
| where(condition): 2d | 512 × 2 | 6,550.0 | 2,620.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 750.0 | 300.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 4,000.0 | 1,600.0 | 2.50× faster |
| in-place power | 3 elements | 500.0 | 200.0 | 2.50× faster |
| integer operator.power | 1,024 elements, int64 | 2,318.6 | 924.7 | 2.51× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 26,100.0 | 10,400.0 | 2.51× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 630.0 | 250.0 | 2.52× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 2,100.0 | 2.52× faster |
| Output reuse: less equal | 512 × 3, float64 | 1,010.0 | 400.0 | 2.52× faster |
| integer operator.negative | 1,024 elements, int64 | 735.6 | 291.3 | 2.53× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,800.0 | 1,900.0 | 2.53× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,700.0 | 2.53× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,700.0 | 2.53× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,700.0 | 2.53× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,800.0 | 1,500.0 | 2.53× faster |
| isinf | 3 elements | 439.5 | 173.0 | 2.54× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,550.0 | 7,300.0 | 2.54× faster |
| isnan | 3 elements | 442.5 | 174.0 | 2.54× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,600.0 | 8,100.0 | 2.54× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 550.0 | 2.55× faster |
| Output reuse: invert | 8 × 3, int64 | 420.0 | 165.0 | 2.55× faster |
| integer operator.subtract | 3 elements, int64 | 491.3 | 192.8 | 2.55× faster |
| integer less | 3 elements, int64 | 426.8 | 167.4 | 2.55× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,100.0 | 2,000.0 | 2.55× faster |
| maximum | 3 elements | 443.8 | 174.0 | 2.55× faster |
| integer equal | 1,024 elements, int64 | 762.4 | 298.8 | 2.55× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,850.0 | 1,900.0 | 2.55× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,700.0 | 8,100.0 | 2.56× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,800.0 | 2.56× faster |
| concatenate | 3 elements | 779.0 | 304.5 | 2.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,400.0 | 2,100.0 | 2.57× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 700.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 700.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 700.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 700.0 | 2.57× faster |
| transpose | 1 × 3 | 406.5 | 158.0 | 2.57× faster |
| Output reuse: less | 512 × 3, float64 | 1,030.0 | 400.0 | 2.58× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,900.0 | 1,900.0 | 2.58× faster |
| logical not | 1,024 elements | 1,237.8 | 479.9 | 2.58× faster |
| isfinite | 3 elements | 442.5 | 171.5 | 2.58× faster |
| transpose | 16 × 64 | 408.0 | 158.0 | 2.58× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,600.0 | 7,200.0 | 2.58× faster |
| Output reuse: concatenate | 8 × 3, float64 | 1,060.0 | 410.0 | 2.59× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,400.0 | 1,700.0 | 2.59× faster |
| Output reuse: isnan | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,000.0 | 2,700.0 | 2.59× faster |
| integer not equal | 1,024 elements, int64 | 785.1 | 302.2 | 2.60× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,200.0 | 2,000.0 | 2.60× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,300.0 | 500.0 | 2.60× faster |
| minimum | 3 elements | 444.6 | 171.0 | 2.60× faster |
| Arguments: searchsorted right | 512 elements | 1,200.0 | 460.0 | 2.61× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 1,800.0 | 2.61× faster |
| Array method: astype | 1,024 elements | 1,087.6 | 415.5 | 2.62× faster |
| sin | 3 elements | 394.3 | 150.4 | 2.62× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,050.0 | 400.0 | 2.62× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,050.0 | 400.0 | 2.62× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,250.0 | 10,000.0 | 2.62× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,250.0 | 10,000.0 | 2.62× faster |
| Arguments: tobytes order | 8 × 3, float64 | 420.0 | 160.0 | 2.62× faster |
| Output reuse: sqrt | 8 × 3, float64 | 420.0 | 160.0 | 2.62× faster |
| Output reuse: signbit | 8 × 3, float64 | 420.0 | 160.0 | 2.62× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 12,350.0 | 4,700.0 | 2.63× faster |
| nanmax | 1,024 elements, finite/NaN | 3,404.5 | 1,294.0 | 2.63× faster |
| integer operator.less | 1,024 elements, int64 | 884.1 | 335.4 | 2.64× faster |
| arccos | 3 elements | 402.8 | 152.8 | 2.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,800.0 | 2,200.0 | 2.64× faster |
| logical xor | 1,024 elements | 2,146.9 | 813.2 | 2.64× faster |
| operator.floordiv | 3 elements | 473.0 | 179.0 | 2.64× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,700.0 | 1,400.0 | 2.64× faster |
| bitwise not | 3 elements | 385.8 | 145.8 | 2.65× faster |
| Output reuse: fabs | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| nonzero | 3 elements | 613.0 | 231.5 | 2.65× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,900.0 | 7,500.0 | 2.65× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,050.0 | 1,900.0 | 2.66× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,050.0 | 1,900.0 | 2.66× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,050.0 | 1,900.0 | 2.66× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,050.0 | 395.0 | 2.66× faster |
| integer operator.less equal | 1,024 elements, int64 | 944.4 | 355.2 | 2.66× faster |
| result type | 3 elements | 216.8 | 81.5 | 2.66× faster |
| operator.left shift | 3 elements | 486.5 | 182.7 | 2.66× faster |
| bitwise invert | 3 elements | 384.9 | 144.5 | 2.66× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 2,100.0 | 2.67× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,500.0 | 2.67× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,500.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,800.0 | 1,800.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 800.0 | 300.0 | 2.67× faster |
| tan | 3 elements | 402.1 | 150.7 | 2.67× faster |
| cos | 3 elements | 385.8 | 144.4 | 2.67× faster |
| shape | 1,024 elements | 234.0 | 87.5 | 2.67× faster |
| invert | 3 elements | 385.7 | 144.1 | 2.68× faster |
| integer operator.greater | 1,024 elements, int64 | 918.7 | 343.2 | 2.68× faster |
| unravel index | 3 elements | 894.0 | 333.5 | 2.68× faster |
| Array method: copy | 1,024 elements | 518.7 | 193.3 | 2.68× faster |
| shape | 3 elements | 233.5 | 87.0 | 2.68× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 25,500.0 | 9,500.0 | 2.68× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,600.0 | 2.69× faster |
| Output reuse: isinf | 8 × 3, float64 | 430.0 | 160.0 | 2.69× faster |
| Output reuse: isfinite | 8 × 3, float64 | 430.0 | 160.0 | 2.69× faster |
| atleast 1d | 1,024 elements | 301.0 | 112.0 | 2.69× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,000.0 | 2,600.0 | 2.69× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,300.0 | 2.69× faster |
| fmin | 3 elements | 475.5 | 176.5 | 2.69× faster |
| atleast 1d | 3 elements | 302.0 | 112.0 | 2.70× faster |
| count nonzero | 3 elements | 318.5 | 118.0 | 2.70× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,350.0 | 500.0 | 2.70× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,700.0 | 1,000.0 | 2.70× faster |
| concatenate | 1,024 elements | 1,330.0 | 492.0 | 2.70× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,380.0 | 880.0 | 2.70× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,600.0 | 1,700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,600.0 | 1,700.0 | 2.71× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,700.0 | 2.71× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,150.0 | 6,700.0 | 2.71× faster |
| integer minimum | 3 elements, int64 | 436.8 | 161.2 | 2.71× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,150.0 | 1,900.0 | 2.71× faster |
| interp.unordered | 1,024 elements | 38,388.0 | 14,146.0 | 2.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 700.0 | 2.71× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 700.0 | 2.71× faster |
| integer negative | 3 elements, int64 | 402.2 | 147.8 | 2.72× faster |
| result type | 1,024 elements | 221.8 | 81.5 | 2.72× faster |
| Array method: flatten | 1,024 elements | 517.0 | 189.9 | 2.72× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,600.0 | 9,400.0 | 2.72× faster |
| integer operator.greater equal | 1,024 elements, int64 | 918.8 | 337.0 | 2.73× faster |
| fmax | 3 elements | 464.0 | 170.0 | 2.73× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,500.0 | 2.73× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,100.0 | 1,500.0 | 2.73× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,100.0 | 7,350.0 | 2.73× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 1,900.0 | 2.74× faster |
| integer maximum | 3 elements, int64 | 438.2 | 160.1 | 2.74× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,950.0 | 6,550.0 | 2.74× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 25,500.0 | 9,300.0 | 2.74× faster |
| diagonal | 32 × 32 | 737.5 | 268.5 | 2.75× faster |
| sign | 3 elements | 401.1 | 146.0 | 2.75× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,550.0 | 9,300.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| inner | 1,024 elements | 1,133.0 | 411.0 | 2.76× faster |
| reshape | 3 elements | 780.5 | 282.5 | 2.76× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 453.0 | 163.5 | 2.77× faster |
| divide | 3 elements | 420.6 | 151.7 | 2.77× faster |
| Arguments: interp period | 512 elements | 22,080.0 | 7,950.0 | 2.78× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,900.0 | 1,400.0 | 2.79× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,170.0 | 420.0 | 2.79× faster |
| squared length | 1,024 elements | 963.7 | 345.7 | 2.79× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,300.0 | 1,900.0 | 2.79× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,400.0 | 500.0 | 2.80× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,500.0 | 2.80× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 1,500.0 | 2.80× faster |
| integer absolute | 3 elements, int64 | 393.8 | 140.3 | 2.81× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,650.0 | 1,300.0 | 2.81× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,200.0 | 1,850.0 | 2.81× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 12,400.0 | 4,400.0 | 2.82× faster |
| integer abs | 3 elements, int64 | 395.2 | 140.2 | 2.82× faster |
| isnan | 1,024 elements | 731.5 | 259.5 | 2.82× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 1,700.0 | 2.82× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,100.0 | 1,450.0 | 2.83× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,500.0 | 530.0 | 2.83× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 600.0 | 2.83× faster |
| integer positive | 3 elements, int64 | 394.6 | 139.1 | 2.84× faster |
| integer operator.remainder | 3 elements, int64 | 501.7 | 176.6 | 2.84× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,850.0 | 650.0 | 2.85× faster |
| positive | 3 elements | 387.9 | 136.2 | 2.85× faster |
| true divide | 3 elements | 417.0 | 146.0 | 2.86× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,030.0 | 360.0 | 2.86× faster |
| operator.right shift | 3 elements | 480.3 | 167.6 | 2.87× faster |
| diagonal | 1 × 3 | 769.5 | 268.5 | 2.87× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,500.0 | 2.87× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,810.0 | 630.0 | 2.87× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,600.0 | 2.88× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,600.0 | 2.88× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,300.0 | 800.0 | 2.88× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,750.0 | 1,650.0 | 2.88× faster |
| integer operator.power | 3 elements, int64 | 486.2 | 168.8 | 2.88× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,900.0 | 1,700.0 | 2.88× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,900.0 | 1,700.0 | 2.88× faster |
| integer operator.bitwise or | 3 elements, int64 | 486.3 | 168.7 | 2.88× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,715.0 | 940.0 | 2.89× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 1,800.0 | 2.89× faster |
| integer operator.bitwise and | 3 elements, int64 | 487.9 | 168.5 | 2.90× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,450.0 | 500.0 | 2.90× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 990.0 | 340.0 | 2.91× faster |
| integer operator.not equal | 3 elements, int64 | 481.0 | 165.1 | 2.91× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,500.0 | 1,200.0 | 2.92× faster |
| operator.xor | 3 elements | 465.0 | 159.4 | 2.92× faster |
| integer subtract | 1,024 elements, int64 | 1,103.0 | 378.0 | 2.92× faster |
| add | 1,024 elements | 807.2 | 276.1 | 2.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 4,100.0 | 1,400.0 | 2.93× faster |
| integer operator.equal | 3 elements, int64 | 484.7 | 165.2 | 2.93× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 1,600.0 | 2.94× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 1,600.0 | 2.94× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,700.0 | 2.94× faster |
| square | 1,024 elements | 809.0 | 275.0 | 2.94× faster |
| random.rand | 1,024 elements | 7,231.5 | 2,456.5 | 2.94× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,300.0 | 1,800.0 | 2.94× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,800.0 | 2.94× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 1,900.0 | 2.95× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 1,900.0 | 2.95× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,680.0 | 1,245.0 | 2.96× faster |
| integer operator.less | 3 elements, int64 | 490.6 | 165.6 | 2.96× faster |
| Array method: prod | 3 elements | 675.5 | 228.0 | 2.96× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,050.0 | 1,700.0 | 2.97× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,350.0 | 1,800.0 | 2.97× faster |
| copy | 3 elements | 604.0 | 203.0 | 2.98× faster |
| variable-count repeat | 512 elements, float64, reversed | 17,000.0 | 5,700.0 | 2.98× faster |
| integer operator.greater equal | 3 elements, int64 | 484.7 | 162.5 | 2.98× faster |
| abs | 3 elements | 395.6 | 132.5 | 2.99× faster |
| 3D vector absolute value | pre-existing rows | 397.1 | 132.8 | 2.99× faster |
| argmin | 1,024 elements | 1,288.0 | 430.5 | 2.99× faster |
| variable-count repeat | 512 elements, int64, reversed | 16,500.0 | 5,500.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,200.0 | 400.0 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,800.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 400.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 400.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 400.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,200.0 | 400.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,800.0 | 600.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 200.0 | 3.00× faster |
| in-place floor divide | 3 elements | 1,200.0 | 400.0 | 3.00× faster |
| in-place power | 1,024 elements | 1,200.0 | 400.0 | 3.00× faster |
| integer operator.greater | 3 elements, int64 | 482.2 | 160.7 | 3.00× faster |
| integer operator.not equal | 1,024 elements, int64 | 868.6 | 289.3 | 3.00× faster |
| absolute | 3 elements | 398.2 | 132.4 | 3.01× faster |
| atleast 2d | 3 elements | 614.0 | 204.0 | 3.01× faster |
| negative | 3 elements | 410.2 | 136.0 | 3.02× faster |
| Output reuse: fmax | 8 × 3, float64 | 725.0 | 240.0 | 3.02× faster |
| Array protocol: contains | 1,024 int64 elements | 2,373.0 | 785.5 | 3.02× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,930.0 | 1,630.0 | 3.02× faster |
| integer operator.less equal | 3 elements, int64 | 492.9 | 162.6 | 3.03× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,950.0 | 1,300.0 | 3.04× faster |
| Output reuse: fmin | 8 × 3, float64 | 730.0 | 240.0 | 3.04× faster |
| 2D vector absolute value | pre-existing rows | 400.0 | 131.5 | 3.04× faster |
| Arguments: bincount weights | 8 elements | 700.0 | 230.0 | 3.04× faster |
| atleast 2d | 1,024 elements | 618.0 | 203.0 | 3.04× faster |
| sqrt | 3 elements | 393.5 | 129.2 | 3.05× faster |
| integer operator.equal | 1,024 elements, int64 | 888.2 | 291.5 | 3.05× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 6,100.0 | 2,000.0 | 3.05× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,800.0 | 1,900.0 | 3.05× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,130.0 | 370.0 | 3.05× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,900.0 | 5,200.0 | 3.06× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,200.0 | 1,700.0 | 3.06× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 1,700.0 | 3.06× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,700.0 | 3.06× faster |
| frombuffer.offset | 3 elements | 596.5 | 195.0 | 3.06× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,400.0 | 3.07× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,015.0 | 330.0 | 3.08× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 4,000.0 | 1,300.0 | 3.08× faster |
| where | 1,024 elements | 2,156.0 | 700.6 | 3.08× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 740.0 | 240.0 | 3.08× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,250.0 | 1,700.0 | 3.09× faster |
| bitwise or | 1,024 elements | 1,068.4 | 345.7 | 3.09× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,550.0 | 500.0 | 3.10× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,550.0 | 500.0 | 3.10× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,460.2 | 470.5 | 3.10× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 1,900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 1,700.0 | 3.12× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 1,700.0 | 3.12× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,700.0 | 3.12× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,300.0 | 1,700.0 | 3.12× faster |
| bitwise and | 1,024 elements | 1,070.5 | 343.1 | 3.12× faster |
| around.decimals | 1,024 elements | 4,314.0 | 1,381.0 | 3.12× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 750.0 | 240.0 | 3.12× faster |
| frombuffer.offset | 1,024 elements | 600.0 | 192.0 | 3.12× faster |
| integer operator.negative | 3 elements, int64 | 431.0 | 137.6 | 3.13× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,570.0 | 820.0 | 3.13× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,570.0 | 500.0 | 3.14× faster |
| fmin.different | 3 elements | 444.5 | 141.5 | 3.14× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,550.0 | 4,950.0 | 3.14× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,400.0 | 3.14× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,080.0 | 660.0 | 3.15× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,050.0 | 1,600.0 | 3.16× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 1,900.0 | 3.16× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,550.0 | 1,440.0 | 3.16× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,700.0 | 1,800.0 | 3.17× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,700.0 | 1,800.0 | 3.17× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| logical not | 3 elements | 395.8 | 124.8 | 3.17× faster |
| integer operator.invert | 3 elements, int64 | 423.1 | 133.3 | 3.17× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,400.0 | 1,700.0 | 3.18× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 1,700.0 | 3.18× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,100.0 | 3.18× faster |
| Output reuse: add | 8 × 3, float64 | 700.0 | 220.0 | 3.18× faster |
| Output reuse: divide | 8 × 3, float64 | 700.0 | 220.0 | 3.18× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,660.0 | 1,150.0 | 3.18× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,135.0 | 985.0 | 3.18× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 1,600.0 | 3.19× faster |
| squared distance | 1,024 elements | 2,300.1 | 720.1 | 3.19× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,800.0 | 1,500.0 | 3.20× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,100.0 | 1,900.0 | 3.21× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,100.0 | 1,900.0 | 3.21× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,400.0 | 3.21× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,350.0 | 420.0 | 3.21× faster |
| flip | 3 elements | 509.5 | 158.5 | 3.21× faster |
| moveaxis | 1 × 3 | 2,477.5 | 770.5 | 3.22× faster |
| operator.divmod | 1,024 elements | 9,129.5 | 2,839.1 | 3.22× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,150.0 | 1,600.0 | 3.22× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,000.0 | 1,550.0 | 3.23× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,905.0 | 2,140.0 | 3.23× faster |
| round.decimals | 1,024 elements | 4,393.5 | 1,361.5 | 3.23× faster |
| bitwise xor | 1,024 elements | 1,105.5 | 341.9 | 3.23× faster |
| squeeze | 1 × 3 | 379.0 | 117.0 | 3.24× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,430.0 | 750.0 | 3.24× faster |
| bool | scalar 1,024 | 284.0 | 87.5 | 3.25× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,200.0 | 1,600.0 | 3.25× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 1,600.0 | 3.25× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| bool | scalar 3 | 289.5 | 89.0 | 3.25× faster |
| integer divmod | 1,024 elements, int64 | 9,101.4 | 2,796.7 | 3.25× faster |
| indices | 32 × 32 | 4,284.5 | 1,314.0 | 3.26× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,900.0 | 1,500.0 | 3.27× faster |
| Array method: all | 1,024 elements | 2,485.8 | 760.1 | 3.27× faster |
| divmod | 1,024 elements | 14,553.0 | 4,449.7 | 3.27× faster |
| bincount | 3 elements | 524.0 | 160.0 | 3.27× faster |
| column stack | 3 elements | 2,271.5 | 693.5 | 3.28× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,600.0 | 1,400.0 | 3.29× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,300.0 | 700.0 | 3.29× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,600.0 | 2,000.0 | 3.30× faster |
| Array method: prod | 1,024 elements | 1,874.0 | 567.5 | 3.30× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,180.0 | 660.0 | 3.30× faster |
| moveaxis | 16 × 64 | 2,492.5 | 750.5 | 3.32× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,256.7 | 378.0 | 3.32× faster |
| sort | 3 elements, non-monotonic | 1,003.0 | 301.5 | 3.33× faster |
| copy | 1,024 elements | 910.0 | 273.5 | 3.33× faster |
| Arguments: index range | 512 × 3, float64 | 30,330.0 | 9,110.0 | 3.33× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,565.0 | 770.0 | 3.33× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,500.0 | 3.33× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 450.0 | 3.33× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 300.0 | 3.33× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 300.0 | 3.33× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,500.0 | 1,050.0 | 3.33× faster |
| Output reuse: multiply | 8 × 3, float64 | 700.0 | 210.0 | 3.33× faster |
| 2D vector unary plus | pre-existing rows | 424.3 | 127.1 | 3.34× faster |
| integer operator.positive | 3 elements, int64 | 425.1 | 126.9 | 3.35× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,700.0 | 1,700.0 | 3.35× faster |
| integer operator.absolute | 3 elements, int64 | 422.8 | 126.0 | 3.36× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 1,400.0 | 3.36× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,700.0 | 1,400.0 | 3.36× faster |
| linspace: dtype=float64 | 512 samples | 7,120.0 | 2,120.0 | 3.36× faster |
| Array method: min | 3 elements | 688.2 | 204.9 | 3.36× faster |
| Arguments: fromiter count | 512 Python integers | 9,220.0 | 2,745.0 | 3.36× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,580.0 | 470.0 | 3.36× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,580.0 | 470.0 | 3.36× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,700.0 | 1,100.0 | 3.36× faster |
| 3D vector unary plus | pre-existing rows | 423.3 | 125.8 | 3.36× faster |
| fliplr | 3 elements | 427.5 | 127.0 | 3.37× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,425.0 | 720.0 | 3.37× faster |
| eye | 32 × 32 | 1,632.5 | 484.0 | 3.37× faster |
| Arguments: diff order axis | 512 × 3, float64 | 10,090.0 | 2,990.0 | 3.37× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,350.0 | 400.0 | 3.38× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,400.0 | 1,600.0 | 3.38× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,250.0 | 370.0 | 3.38× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,900.0 | 4,100.0 | 3.39× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 3,120.0 | 920.0 | 3.39× faster |
| array equiv | 1,024 elements | 2,677.0 | 789.0 | 3.39× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| array equal | 1,024 elements | 2,262.0 | 664.0 | 3.41× faster |
| vstack | 1,024 elements | 3,212.0 | 942.0 | 3.41× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,100.0 | 1,200.0 | 3.42× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,700.0 | 4,000.0 | 3.43× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 1,400.0 | 3.43× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,400.0 | 700.0 | 3.43× faster |
| Output reuse: maximum | 8 × 3, float64 | 720.0 | 210.0 | 3.43× faster |
| vecdot | 1,024 elements | 1,032.0 | 301.0 | 3.43× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,100.0 | 4,100.0 | 3.44× faster |
| count nonzero | 1,024 elements | 1,077.5 | 313.0 | 3.44× faster |
| Array method: max | 3 elements | 702.6 | 204.0 | 3.44× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,200.0 | 1,800.0 | 3.44× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,400.0 | 3,600.0 | 3.44× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,550.0 | 450.0 | 3.44× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,000.0 | 3.45× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,800.0 | 4,000.0 | 3.45× faster |
| arange | 3 elements | 489.3 | 141.8 | 3.45× faster |
| Output reuse: subtract | 8 × 3, float64 | 760.0 | 220.0 | 3.45× faster |
| array equal | 3 elements | 1,616.0 | 467.5 | 3.46× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 1,500.0 | 3.47× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 5,900.0 | 1,700.0 | 3.47× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,900.0 | 1,700.0 | 3.47× faster |
| fromiter | 1,024 elements | 17,999.0 | 5,186.0 | 3.47× faster |
| Output reuse: minimum | 8 × 3, float64 | 730.0 | 210.0 | 3.48× faster |
| Output reuse: copysign | 8 × 3, float64 | 730.0 | 210.0 | 3.48× faster |
| random.uniform | 1,024 elements | 9,335.0 | 2,684.5 | 3.48× faster |
| Output reuse: invert | 512 × 3, int64 | 1,290.0 | 370.0 | 3.49× faster |
| flip | 1,024 elements | 527.0 | 151.0 | 3.49× faster |
| fliplr | 1,024 elements | 440.0 | 126.0 | 3.49× faster |
| unique: return counts | 512 elements | 14,400.0 | 4,115.0 | 3.50× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,300.0 | 1,800.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,650.0 | 1,900.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,250.0 | 1,500.0 | 3.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,050.0 | 300.0 | 3.50× faster |
| integer floor divide | 1,024 elements, int64 | 7,990.5 | 2,281.6 | 3.50× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,070.0 | 590.0 | 3.51× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,580.0 | 450.0 | 3.51× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,500.0 | 1,850.0 | 3.51× faster |
| Output reuse: positive | 512 × 3, float64 | 1,020.0 | 290.0 | 3.52× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,600.0 | 1,300.0 | 3.54× faster |
| vstack | 3 elements | 2,454.0 | 693.0 | 3.54× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| operator.floordiv | 1,024 elements | 7,744.6 | 2,182.2 | 3.55× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,150.0 | 1,450.0 | 3.55× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,400.0 | 1,800.0 | 3.56× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 450.0 | 3.56× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,400.0 | 1,800.0 | 3.56× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,400.0 | 1,800.0 | 3.56× faster |
| 3D vector negation | pre-existing rows | 435.3 | 122.4 | 3.56× faster |
| array equiv | 3 elements | 2,046.0 | 574.5 | 3.56× faster |
| random.rand | 3 elements | 688.0 | 192.5 | 3.57× faster |
| divmod | 3 elements | 1,163.9 | 325.4 | 3.58× faster |
| Output reuse: round | 512 × 3, float64 | 1,610.0 | 450.0 | 3.58× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,550.0 | 3,500.0 | 3.59× faster |
| allclose | 1,024 elements | 21,973.5 | 6,124.0 | 3.59× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,100.0 | 1,700.0 | 3.59× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,850.0 | 515.0 | 3.59× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,950.0 | 3,600.0 | 3.60× faster |
| isclose | 1,024 elements | 21,530.5 | 5,982.5 | 3.60× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,400.0 | 1,500.0 | 3.60× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,600.0 | 3,500.0 | 3.60× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D vector addition | indexed row, tuple as right operand | 1,015.7 | 281.9 | 3.60× faster |
| Array protocol: reversed | 1,024 int64 elements | 32,145.0 | 8,903.9 | 3.61× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,500.0 | 1,800.0 | 3.61× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,500.0 | 1,800.0 | 3.61× faster |
| Array method: sum | 1,024 elements | 966.0 | 267.4 | 3.61× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,176.4 | 325.5 | 3.61× faster |
| integer multiply | 1,024 elements, int64 | 1,151.8 | 318.4 | 3.62× faster |
| 2D vector negation | pre-existing rows | 439.4 | 121.4 | 3.62× faster |
| linspace: dtype=bool | 512 samples | 8,255.0 | 2,280.0 | 3.62× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,450.0 | 400.0 | 3.62× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 1,400.0 | 3.64× faster |
| cumsum | 1,024 elements | 4,311.0 | 1,177.5 | 3.66× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,500.0 | 1,500.0 | 3.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 600.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,100.0 | 300.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,100.0 | 300.0 | 3.67× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 1,014.0 | 276.2 | 3.67× faster |
| bincount | 1,024 elements | 1,589.0 | 432.5 | 3.67× faster |
| Arguments: index range | 8 × 3, float64 | 2,480.0 | 675.0 | 3.67× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,150.0 | 1,400.0 | 3.68× faster |
| ptp | 1,024 elements | 3,006.0 | 817.0 | 3.68× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 1,014.1 | 275.6 | 3.68× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,840.0 | 500.0 | 3.68× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,053.5 | 286.1 | 3.68× faster |
| amin | 1,024 elements | 1,583.2 | 429.9 | 3.68× faster |
| sign | 1,024 elements | 1,576.7 | 427.0 | 3.69× faster |
| isneginf | 1,024 elements | 2,469.0 | 668.5 | 3.69× faster |
| Array protocol: iter | 1,024 int64 elements | 32,070.0 | 8,675.6 | 3.70× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 392.0 | 106.0 | 3.70× faster |
| Output reuse: isposinf | 512 × 3, float64 | 3,220.0 | 870.0 | 3.70× faster |
| linspace: dtype=int64 | 512 samples | 8,940.0 | 2,415.0 | 3.70× faster |
| 2D vector addition | indexed row, tuple as left operand | 1,015.4 | 273.5 | 3.71× faster |
| flatnonzero | 3 elements | 1,155.0 | 311.0 | 3.71× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,500.0 | 1,750.0 | 3.71× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,750.0 | 740.0 | 3.72× faster |
| Output reuse: clip | 8 × 3, float64 | 2,230.0 | 600.0 | 3.72× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,350.0 | 900.0 | 3.72× faster |
| Output reuse: sum | 512 × 3, float64 | 7,375.0 | 1,980.0 | 3.72× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,790.0 | 480.0 | 3.73× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,600.0 | 1,500.0 | 3.73× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,051.6 | 281.5 | 3.74× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 1,026.5 | 274.7 | 3.74× faster |
| operator.xor | 1,024 elements | 1,188.1 | 317.9 | 3.74× faster |
| ix  | 1,024 elements | 2,244.4 | 599.9 | 3.74× faster |
| diag | 32 elements | 1,711.5 | 457.0 | 3.75× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,560.0 | 950.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 400.0 | 3.75× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 400.0 | 3.75× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 400.0 | 3.75× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| Arguments: stack axis | 8 × 3, float64 | 3,000.0 | 800.0 | 3.75× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 1,017.9 | 270.5 | 3.76× faster |
| integer add | 1,024 elements, int64 | 1,130.2 | 300.1 | 3.77× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,175.4 | 312.1 | 3.77× faster |
| Array method: any | 3 elements | 1,279.5 | 339.5 | 3.77× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,056.5 | 280.3 | 3.77× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,700.0 | 3,900.0 | 3.77× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,195.0 | 1,110.0 | 3.78× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,650.0 | 700.0 | 3.79× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,055.4 | 278.6 | 3.79× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 1,004.8 | 264.9 | 3.79× faster |
| bitwise not | 1,024 elements | 1,051.8 | 277.2 | 3.79× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,800.0 | 3,900.0 | 3.79× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 1,043.3 | 274.9 | 3.80× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,900.0 | 500.0 | 3.80× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,900.0 | 500.0 | 3.80× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,900.0 | 500.0 | 3.80× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,900.0 | 500.0 | 3.80× faster |
| invert | 1,024 elements | 1,049.9 | 276.0 | 3.80× faster |
| bitwise invert | 1,024 elements | 1,047.4 | 275.0 | 3.81× faster |
| intp | scalar 1,024 | 334.0 | 87.5 | 3.82× faster |
| in-place right shift | 1,024 elements | 2,100.0 | 550.0 | 3.82× faster |
| Arguments: take clip | 8 × 3, float64 | 1,260.0 | 330.0 | 3.82× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,500.0 | 1,700.0 | 3.82× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,500.0 | 1,700.0 | 3.82× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,500.0 | 1,700.0 | 3.82× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,910.0 | 760.0 | 3.83× faster |
| Arguments: searchsorted right | 8 elements | 1,150.0 | 300.0 | 3.83× faster |
| ix  | 3 elements | 2,230.6 | 580.8 | 3.84× faster |
| Output reuse: less | 8 × 3, float64 | 730.0 | 190.0 | 3.84× faster |
| Output reuse: greater equal | 8 × 3, float64 | 730.0 | 190.0 | 3.84× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,055.2 | 274.6 | 3.84× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,068.8 | 277.9 | 3.85× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,000.0 | 3,900.0 | 3.85× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,270.0 | 330.0 | 3.85× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,075.8 | 279.4 | 3.85× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,550.0 | 1,700.0 | 3.85× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 7,945.0 | 2,060.0 | 3.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,750.0 | 1,490.0 | 3.86× faster |
| integer operator.add | 1,024 elements, int64 | 1,158.1 | 299.8 | 3.86× faster |
| linspace: retstep=True | 512 samples | 6,690.0 | 1,730.0 | 3.87× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,800.0 | 3,050.0 | 3.87× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,900.0 | 3,850.0 | 3.87× faster |
| int64 | scalar 3 | 331.0 | 85.5 | 3.87× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,200.0 | 1,600.0 | 3.88× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,550.0 | 400.0 | 3.88× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,550.0 | 400.0 | 3.88× faster |
| eye | 2 × 2 | 1,445.5 | 372.5 | 3.88× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,200.0 | 3,400.0 | 3.88× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,056.9 | 272.2 | 3.88× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,279.0 | 329.4 | 3.88× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,710.0 | 440.0 | 3.89× faster |
| int64 | scalar 1,024 | 330.5 | 85.0 | 3.89× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,000.0 | 1,800.0 | 3.89× faster |
| amax | 1,024 elements | 1,610.5 | 414.1 | 3.89× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,400.0 | 1,900.0 | 3.89× faster |
| Output reuse: not equal | 8 × 3, float64 | 740.0 | 190.0 | 3.89× faster |
| Output reuse: less equal | 8 × 3, float64 | 740.0 | 190.0 | 3.89× faster |
| determinant | 32 × 32 | 10,670.0 | 2,739.4 | 3.90× faster |
| trace | 32 × 32 | 1,355.5 | 348.0 | 3.90× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,100.0 | 3,100.0 | 3.90× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,700.0 | 1,200.0 | 3.92× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,955.0 | 3,560.0 | 3.92× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,100.0 | 1,300.0 | 3.92× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,100.0 | 1,300.0 | 3.92× faster |
| unique: return index | 512 elements | 16,560.0 | 4,220.0 | 3.92× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,350.0 | 3,400.0 | 3.93× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,700.0 | 1,700.0 | 3.94× faster |
| intp | scalar 3 | 335.0 | 85.0 | 3.94× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,300.0 | 1,850.0 | 3.95× faster |
| distance | 1,024 elements | 2,999.3 | 758.6 | 3.95× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,300.0 | 2,600.0 | 3.96× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,300.0 | 2,600.0 | 3.96× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,900.0 | 3,000.0 | 3.97× faster |
| arange | 1,024 elements | 841.3 | 211.1 | 3.99× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,200.0 | 1,800.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 750.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 1,400.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,800.0 | 700.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,800.0 | 700.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,200.0 | 300.0 | 4.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| in-place left shift | 1,024 elements | 1,600.0 | 400.0 | 4.00× faster |
| diag | 3 elements | 1,408.0 | 352.0 | 4.00× faster |
| clip | 1,024 elements | 2,874.7 | 718.0 | 4.00× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,565.0 | 890.0 | 4.01× faster |
| linalg.det | 32 × 32 | 11,000.0 | 2,744.4 | 4.01× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,650.0 | 3,400.0 | 4.01× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,850.0 | 3,200.0 | 4.02× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,340.0 | 1,080.0 | 4.02× faster |
| Array protocol: iter | 3 int64 elements | 609.9 | 151.6 | 4.02× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,530.0 | 380.0 | 4.03× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,450.0 | 360.0 | 4.03× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,370.0 | 340.0 | 4.03× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,500.0 | 2,600.0 | 4.04× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,350.0 | 3,300.0 | 4.05× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,350.0 | 3,300.0 | 4.05× faster |
| diff | 3 elements | 2,264.0 | 559.5 | 4.05× faster |
| Output reuse: hypot | 8 × 3, float64 | 810.0 | 200.0 | 4.05× faster |
| Output reuse: greater | 8 × 3, float64 | 770.0 | 190.0 | 4.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,300.0 | 1,800.0 | 4.06× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,900.0 | 1,700.0 | 4.06× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,200.0 | 3,000.0 | 4.07× faster |
| stack | 1,024 elements | 3,407.8 | 837.4 | 4.07× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,850.0 | 700.0 | 4.07× faster |
| linspace: endpoint=False | 512 samples | 5,700.0 | 1,400.0 | 4.07× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,155.0 | 1,020.0 | 4.07× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 10,400.0 | 2,550.0 | 4.08× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,900.0 | 1,200.0 | 4.08× faster |
| identity | 2 × 2 | 1,675.5 | 410.0 | 4.09× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,560.0 | 1,115.0 | 4.09× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 868.4 | 212.0 | 4.10× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,100.0 | 1,000.0 | 4.10× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 820.0 | 200.0 | 4.10× faster |
| Output reuse: equal | 8 × 3, float64 | 780.0 | 190.0 | 4.11× faster |
| integer operator.invert | 1,024 elements, int64 | 1,091.9 | 265.8 | 4.11× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,000.0 | 1,700.0 | 4.12× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,000.0 | 1,700.0 | 4.12× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,360.0 | 330.0 | 4.12× faster |
| take | 3 elements | 1,076.0 | 260.5 | 4.13× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,570.0 | 380.0 | 4.13× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,900.0 | 700.0 | 4.14× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,740.0 | 660.0 | 4.15× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,200.0 | 1,250.0 | 4.16× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,000.0 | 1,200.0 | 4.17× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,000.0 | 1,200.0 | 4.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,500.0 | 600.0 | 4.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,500.0 | 600.0 | 4.17× faster |
| 2D vector addition | existing row, tuple as right operand | 796.5 | 190.3 | 4.19× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,250.0 | 3,400.0 | 4.19× faster |
| trace | 1 × 3 | 1,307.5 | 311.5 | 4.20× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,100.0 | 500.0 | 4.20× faster |
| positive | 1,024 elements | 851.4 | 202.6 | 4.20× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,480.0 | 590.0 | 4.20× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 4,000.0 | 950.0 | 4.21× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,900.0 | 1,400.0 | 4.21× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,390.0 | 1,040.0 | 4.22× faster |
| rollaxis | 1 × 3 | 811.0 | 192.0 | 4.22× faster |
| 3D vector addition | existing row, tuple as right operand | 834.8 | 196.6 | 4.25× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| in-place bitwise and | 1,024 elements | 1,700.0 | 400.0 | 4.25× faster |
| broadcast arrays | 1,024 elements | 1,434.5 | 337.0 | 4.26× faster |
| ravel multi index | 3 elements | 1,148.5 | 269.5 | 4.26× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 810.0 | 190.0 | 4.26× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 810.0 | 190.0 | 4.26× faster |
| Output reuse: left shift | 8 × 3, int64 | 810.0 | 190.0 | 4.26× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 794.9 | 185.9 | 4.28× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,625.0 | 380.0 | 4.28× faster |
| identity | 32 × 32 | 2,272.0 | 531.0 | 4.28× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,850.0 | 1,600.0 | 4.28× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,150.0 | 3,300.0 | 4.29× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,150.0 | 1,200.0 | 4.29× faster |
| 2D vector subtraction | existing row, tuple as left operand | 803.2 | 187.1 | 4.29× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 790.3 | 183.8 | 4.30× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,300.0 | 1,000.0 | 4.30× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,300.0 | 1,000.0 | 4.30× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,600.0 | 2,000.0 | 4.30× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,200.0 | 3,300.0 | 4.30× faster |
| Output reuse: right shift | 8 × 3, int64 | 820.0 | 190.0 | 4.32× faster |
| copysign | 1,024 elements | 2,860.0 | 661.0 | 4.33× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 798.1 | 184.4 | 4.33× faster |
| cross | 1,024 × 3 | 27,398.5 | 6,325.3 | 4.33× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,500.0 | 1,500.0 | 4.33× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,700.0 | 2,700.0 | 4.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 300.0 | 4.33× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 300.0 | 4.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,150.0 | 2,800.0 | 4.34× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 833.9 | 191.6 | 4.35× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,050.0 | 700.0 | 4.36× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,400.0 | 3,300.0 | 4.36× faster |
| 2D vector subtraction | existing row, tuple as right operand | 799.8 | 183.2 | 4.37× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,550.0 | 1,500.0 | 4.37× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 830.0 | 190.0 | 4.37× faster |
| broadcast arrays | 3 elements | 1,471.0 | 336.5 | 4.37× faster |
| searchsorted | 1,024 elements | 15,955.0 | 3,648.0 | 4.37× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,250.0 | 1,200.0 | 4.38× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,400.0 | 320.0 | 4.38× faster |
| integer true divide | 3 elements, int64 | 978.6 | 223.5 | 4.38× faster |
| integer divide | 3 elements, int64 | 978.9 | 223.4 | 4.38× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,400.0 | 1,000.0 | 4.40× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,100.0 | 250.0 | 4.40× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 838.4 | 190.4 | 4.40× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 9,700.0 | 2,200.0 | 4.41× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,940.0 | 440.0 | 4.41× faster |
| Output reuse: cumprod | 512 × 3, float64 | 7,100.0 | 1,610.0 | 4.41× faster |
| 2D vector addition | existing row, tuple as left operand | 815.6 | 184.8 | 4.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,200.0 | 1,400.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 789.4 | 177.8 | 4.44× faster |
| rollaxis | 16 × 64 | 824.0 | 185.5 | 4.44× faster |
| Output reuse: cumsum | 512 × 3, float64 | 7,160.0 | 1,610.0 | 4.45× faster |
| 3D vector subtraction | existing row, tuple as left operand | 842.6 | 189.4 | 4.45× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,450.0 | 1,000.0 | 4.45× faster |
| around | 1,024 elements | 1,751.5 | 393.0 | 4.46× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,400.0 | 2,100.0 | 4.48× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,700.0 | 1,720.0 | 4.48× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,600.0 | 4,600.0 | 4.48× faster |
| 3D vector subtraction | existing row, tuple as right operand | 838.4 | 187.0 | 4.48× faster |
| meshgrid | two 32-element vectors | 14,119.5 | 3,146.5 | 4.49× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,470.0 | 550.0 | 4.49× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 6,300.0 | 1,400.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,050.0 | 4,900.0 | 4.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,800.0 | 400.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,350.0 | 300.0 | 4.50× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 800.0 | 4.50× faster |
| 3D vector addition | existing row, tuple as left operand | 837.0 | 185.6 | 4.51× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,600.0 | 5,000.0 | 4.52× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,600.0 | 5,000.0 | 4.52× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,650.0 | 5,000.0 | 4.53× faster |
| prod | 1,024 elements | 2,575.5 | 568.5 | 4.53× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,300.0 | 4,700.0 | 4.53× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,800.0 | 1,500.0 | 4.53× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,800.0 | 1,500.0 | 4.53× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,900.0 | 4,600.0 | 4.54× faster |
| Output reuse: stack | 8 × 3, float64 | 3,000.0 | 660.0 | 4.55× faster |
| vecdot | 3 elements | 866.0 | 190.5 | 4.55× faster |
| Output reuse: radians | 512 × 3, float64 | 2,640.0 | 580.0 | 4.55× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,100.0 | 900.0 | 4.56× faster |
| isposinf | 1,024 elements | 3,072.5 | 673.5 | 4.56× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,900.0 | 4,800.0 | 4.56× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,100.0 | 4,400.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,400.0 | 4,900.0 | 4.57× faster |
| integer positive | 1,024 elements, int64 | 937.0 | 204.9 | 4.57× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,680.0 | 1,460.0 | 4.58× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 839.4 | 183.4 | 4.58× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 20,600.0 | 4,500.0 | 4.58× faster |
| full | 3 elements | 906.5 | 198.0 | 4.58× faster |
| round | 1,024 elements | 1,570.8 | 342.9 | 4.58× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,250.0 | 1,800.0 | 4.58× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,000.0 | 4,800.0 | 4.58× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,500.0 | 1,200.0 | 4.58× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,880.0 | 410.0 | 4.59× faster |
| degrees | 1,024 elements | 2,033.6 | 443.3 | 4.59× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 1,500.0 | 4.60× faster |
| full like | 3 elements | 1,196.0 | 260.0 | 4.60× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,100.0 | 4,800.0 | 4.60× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 830.7 | 179.8 | 4.62× faster |
| rad2deg | 1,024 elements | 2,043.3 | 440.8 | 4.64× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,100.0 | 4,550.0 | 4.64× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,500.0 | 1,400.0 | 4.64× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 21,400.0 | 4,600.0 | 4.65× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,800.0 | 4,900.0 | 4.65× faster |
| diff | 1,024 elements | 3,181.0 | 683.5 | 4.65× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,560.0 | 335.0 | 4.66× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,310.0 | 710.0 | 4.66× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,200.0 | 900.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,000.0 | 1,500.0 | 4.67× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,830.0 | 2,105.0 | 4.67× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,900.0 | 4,900.0 | 4.67× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 20,600.0 | 4,400.0 | 4.68× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,950.0 | 4,900.0 | 4.68× faster |
| expand dims | 1,024 elements | 1,550.5 | 331.0 | 4.68× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,500.0 | 4,800.0 | 4.69× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,050.0 | 650.0 | 4.69× faster |
| expand dims | 3 elements | 1,549.0 | 330.0 | 4.69× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,200.0 | 680.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| all | 1,024 elements | 3,558.7 | 754.1 | 4.72× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 20,350.0 | 4,300.0 | 4.73× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,885.0 | 2,085.0 | 4.74× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,900.0 | 400.0 | 4.75× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,425.0 | 720.0 | 4.76× faster |
| broadcast shapes | 3 elements | 1,383.0 | 289.5 | 4.78× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,700.0 | 1,400.0 | 4.79× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 20,600.0 | 4,300.0 | 4.79× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,550.0 | 4,700.0 | 4.80× faster |
| matmul | 3 elements | 924.2 | 192.5 | 4.80× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,750.0 | 1,400.0 | 4.82× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,750.0 | 1,400.0 | 4.82× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,100.0 | 850.0 | 4.82× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,800.0 | 1,200.0 | 4.83× faster |
| Arguments: prod dtype | 512 × 3, float64 | 8,080.0 | 1,670.0 | 4.84× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,700.0 | 2,200.0 | 4.86× faster |
| broadcast shapes | 1,024 elements | 1,416.0 | 290.5 | 4.87× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,900.0 | 800.0 | 4.88× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,900.0 | 800.0 | 4.88× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,400.0 | 900.0 | 4.89× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,590.0 | 325.0 | 4.89× faster |
| stack | 3 elements | 2,581.0 | 526.6 | 4.90× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 21,100.0 | 4,300.0 | 4.91× faster |
| interp.unordered | 3 elements | 997.0 | 203.0 | 4.91× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,950.0 | 600.0 | 4.92× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,950.0 | 600.0 | 4.92× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,950.0 | 600.0 | 4.92× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,400.0 | 1,300.0 | 4.92× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,200.0 | 4,500.0 | 4.93× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,200.0 | 4,500.0 | 4.93× faster |
| integer operator.positive | 1,024 elements, int64 | 968.6 | 195.9 | 4.94× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,000.0 | 4,650.0 | 4.95× faster |
| full like | 1,024 elements | 1,522.0 | 307.5 | 4.95× faster |
| nonzero | 1,024 elements | 4,756.0 | 954.5 | 4.98× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 1,300.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,500.0 | 1,300.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,500.0 | 1,300.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,500.0 | 1,300.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,750.0 | 1,350.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| flatnonzero | 1,024 elements | 5,188.5 | 1,035.0 | 5.01× faster |
| Output reuse: std | 512 × 3, float64 | 30,685.0 | 6,120.0 | 5.01× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,460.0 | 690.0 | 5.01× faster |
| right shift | 1,024 elements | 1,933.4 | 385.3 | 5.02× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,210.0 | 440.0 | 5.02× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,100.0 | 4,200.0 | 5.02× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,420.0 | 680.0 | 5.03× faster |
| interp | 3 elements | 1,114.5 | 221.5 | 5.03× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 14,600.0 | 2,900.0 | 5.03× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 20,650.0 | 4,100.0 | 5.04× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,700.0 | 4,300.0 | 5.05× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,600.0 | 1,900.0 | 5.05× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,800.0 | 950.0 | 5.05× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 11,060.0 | 2,180.0 | 5.07× faster |
| full | 1,024 elements | 1,230.5 | 242.5 | 5.07× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,600.0 | 1,300.0 | 5.08× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,600.0 | 1,300.0 | 5.08× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,600.0 | 1,300.0 | 5.08× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 5,600.0 | 1,100.0 | 5.09× faster |
| broadcast to | 3 elements | 2,444.5 | 480.0 | 5.09× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 8,150.0 | 1,600.0 | 5.09× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,700.0 | 1,900.0 | 5.11× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,700.0 | 1,900.0 | 5.11× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,100.0 | 4,100.0 | 5.15× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,700.0 | 1,300.0 | 5.15× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,450.0 | 1,250.0 | 5.16× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| zeros like: dtype=bool | 8 elements | 1,250.0 | 240.0 | 5.21× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,900.0 | 1,900.0 | 5.21× faster |
| where | 3 elements | 957.9 | 183.8 | 5.21× faster |
| Arguments: std dtype | 512 × 3, float64 | 30,895.0 | 5,920.0 | 5.22× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 21,950.0 | 4,200.0 | 5.23× faster |
| outer | 1,024 elements | 16,861.5 | 3,223.0 | 5.23× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,090.0 | 780.0 | 5.24× faster |
| in-place bitwise xor | 3 elements | 1,050.0 | 200.0 | 5.25× faster |
| Output reuse: prod | 512 × 3, float64 | 6,520.0 | 1,240.0 | 5.26× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 14,200.0 | 2,700.0 | 5.26× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 550.0 | 5.27× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,800.0 | 1,100.0 | 5.27× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,150.0 | 2,300.0 | 5.28× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,700.0 | 700.0 | 5.29× faster |
| Output reuse: divmod | 512 × 3, float64 | 21,820.0 | 4,120.0 | 5.30× faster |
| broadcast to | 1,024 elements | 2,540.5 | 479.0 | 5.30× faster |
| Arguments: std correction | 512 × 3, float64 | 30,775.0 | 5,780.0 | 5.32× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,955.0 | 5,800.0 | 5.34× faster |
| Output reuse: mean | 512 × 3, float64 | 10,725.0 | 2,005.0 | 5.35× faster |
| integer operator.true divide | 3 elements, int64 | 1,063.0 | 198.7 | 5.35× faster |
| Array protocol: repr | 1,024 int64 elements | 33,181.5 | 6,196.6 | 5.35× faster |
| searchsorted | 3 elements | 1,087.0 | 202.5 | 5.37× faster |
| fabs | 1,024 elements | 2,685.5 | 499.0 | 5.38× faster |
| Arguments: take clip | 512 × 3, float64 | 6,410.0 | 1,190.0 | 5.39× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,915.0 | 540.0 | 5.40× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,320.0 | 800.0 | 5.40× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,220.0 | 410.0 | 5.41× faster |
| Array method: mean | 1,024 elements | 2,772.5 | 512.0 | 5.42× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,520.0 | 650.0 | 5.42× faster |
| hstack | 1,024 elements | 2,509.3 | 463.2 | 5.42× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,050.0 | 1,300.0 | 5.42× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,935.0 | 725.0 | 5.43× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,700.0 | 1,050.0 | 5.43× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,900.0 | 350.0 | 5.43× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,500.0 | 2,300.0 | 5.43× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 6,000.0 | 1,100.0 | 5.45× faster |
| zeros like: dtype=bool | 512 elements | 1,310.0 | 240.0 | 5.46× faster |
| Output reuse: var | 512 × 3, float64 | 29,620.0 | 5,415.0 | 5.47× faster |
| integer operator.matmul | 3 elements, int64 | 932.9 | 170.5 | 5.47× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,840.0 | 2,340.0 | 5.49× faster |
| hypot | 1,024 elements | 5,450.3 | 992.1 | 5.49× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,750.0 | 500.0 | 5.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,500.0 | 1,000.0 | 5.50× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,600.0 | 1,200.0 | 5.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,750.0 | 500.0 | 5.50× faster |
| in-place mod | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise and | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise or | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place left shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place right shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| operator.right shift | 1,024 elements | 1,996.4 | 361.9 | 5.52× faster |
| Output reuse: hypot | 512 × 3, float64 | 7,580.0 | 1,370.0 | 5.53× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,650.0 | 1,200.0 | 5.54× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,110.0 | 200.0 | 5.55× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 15,000.0 | 2,700.0 | 5.56× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,955.0 | 5,390.0 | 5.56× faster |
| argmax | 3 elements | 1,020.5 | 183.5 | 5.56× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,630.0 | 470.0 | 5.60× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| Arguments: unique equal nan | 512 elements | 14,980.0 | 2,670.0 | 5.61× faster |
| Arguments: var correction | 512 × 3, float64 | 29,375.0 | 5,230.0 | 5.62× faster |
| Output reuse: stack | 512 × 3, float64 | 7,980.0 | 1,420.0 | 5.62× faster |
| argmin | 3 elements | 1,086.0 | 192.5 | 5.64× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 9,830.0 | 1,740.0 | 5.65× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,650.0 | 1,000.0 | 5.65× faster |
| repeat | 3 elements | 1,129.0 | 199.5 | 5.66× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,700.0 | 300.0 | 5.67× faster |
| in-place bitwise or | 1,024 elements | 1,700.0 | 300.0 | 5.67× faster |
| in-place bitwise xor | 1,024 elements | 1,700.0 | 300.0 | 5.67× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,620.0 | 1,165.0 | 5.68× faster |
| Output reuse: copysign | 512 × 3, float64 | 3,830.0 | 670.0 | 5.72× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 15,500.0 | 2,700.0 | 5.74× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,930.0 | 5,210.0 | 5.74× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,600.0 | 800.0 | 5.75× faster |
| 2D vector cross product | pre-existing rows | 479.6 | 83.4 | 5.75× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,115.0 | 710.0 | 5.80× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,800.0 | 1,000.0 | 5.80× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| left shift | 1,024 elements | 1,641.0 | 282.5 | 5.81× faster |
| argsort | 3 elements, non-monotonic | 1,270.5 | 218.0 | 5.83× faster |
| interp | 1,024 elements | 8,014.0 | 1,374.5 | 5.83× faster |
| take | 1,024 elements | 4,540.5 | 778.0 | 5.84× faster |
| sum | 1,024 elements | 1,771.5 | 303.0 | 5.85× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 15,800.0 | 2,700.0 | 5.85× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 16,450.0 | 2,800.0 | 5.88× faster |
| around | 3 elements | 1,192.0 | 202.5 | 5.89× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 10,600.0 | 1,800.0 | 5.89× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 1,000.0 | 5.90× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,600.0 | 1,600.0 | 6.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 900.0 | 6.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,700.0 | 950.0 | 6.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,200.0 | 2,700.0 | 6.00× faster |
| meshgrid | two 3-element vectors | 12,624.5 | 2,100.5 | 6.01× faster |
| random.randint | 1,024 elements | 12,793.5 | 2,126.0 | 6.02× faster |
| array split | 1,024 elements | 7,278.0 | 1,202.0 | 6.05× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,450.0 | 900.0 | 6.06× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,700.0 | 1,600.0 | 6.06× faster |
| array | 1,024 elements | 36,763.5 | 6,040.5 | 6.09× faster |
| zeros like: dtype=float | 8 elements | 1,220.0 | 200.0 | 6.10× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,500.0 | 900.0 | 6.11× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,500.0 | 900.0 | 6.11× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,500.0 | 900.0 | 6.11× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 15,900.0 | 2,600.0 | 6.12× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,500.0 | 1,550.0 | 6.13× faster |
| radians | 1,024 elements | 1,998.2 | 325.0 | 6.15× faster |
| Output reuse: round | 8 × 3, float64 | 1,110.0 | 180.0 | 6.17× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,920.0 | 3,230.0 | 6.17× faster |
| Output reuse: amin | 8 × 3, float64 | 2,230.0 | 360.0 | 6.19× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| ravel multi index | 1,024 elements | 6,258.5 | 1,009.0 | 6.20× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 25,621.5 | 4,128.0 | 6.21× faster |
| sort | 1,024 elements, non-monotonic, repeated | 21,225.0 | 3,417.0 | 6.21× faster |
| Array method: all | 3 elements | 1,351.0 | 217.3 | 6.22× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 900.0 | 6.22× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,500.0 | 400.0 | 6.25× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,500.0 | 400.0 | 6.25× faster |
| Arguments: argsort descending | 512 × 3, float64 | 13,340.0 | 2,130.0 | 6.26× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,400.0 | 1,500.0 | 6.27× faster |
| deg2rad | 1,024 elements | 2,000.7 | 319.0 | 6.27× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 18,200.0 | 2,900.0 | 6.28× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,350.0 | 1,170.0 | 6.28× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 73,350.0 | 11,595.0 | 6.33× faster |
| split | 3 elements | 6,815.0 | 1,076.5 | 6.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,700.0 | 900.0 | 6.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,900.0 | 300.0 | 6.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,900.0 | 300.0 | 6.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,900.0 | 300.0 | 6.33× faster |
| Output reuse: amax | 8 × 3, float64 | 2,220.0 | 350.0 | 6.34× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,935.0 | 3,135.0 | 6.36× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,550.0 | 400.0 | 6.38× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 17,900.0 | 2,800.0 | 6.39× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| Arguments: array split axis | 512 × 3, float64 | 6,535.0 | 1,020.0 | 6.41× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,610.0 | 250.0 | 6.44× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 72,245.0 | 11,190.0 | 6.46× faster |
| zeros like: dtype=int | 8 elements | 1,295.0 | 200.0 | 6.48× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 17,500.0 | 2,700.0 | 6.48× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 400.0 | 6.50× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,700.0 | 1,030.0 | 6.50× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 20,200.0 | 3,100.0 | 6.52× faster |
| zeros like: dtype=int | 512 elements | 1,440.0 | 220.0 | 6.55× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 20,050.0 | 3,050.0 | 6.57× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,900.0 | 1,200.0 | 6.58× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| operator.left shift | 1,024 elements | 1,770.9 | 268.2 | 6.60× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,770.0 | 720.0 | 6.62× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,300.0 | 1,100.0 | 6.64× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 29,410.0 | 4,430.0 | 6.64× faster |
| operator.matmul | 3 elements | 913.0 | 137.5 | 6.64× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 17,300.0 | 2,600.0 | 6.65× faster |
| Arguments: array split axis | 8 × 3, float64 | 6,590.0 | 990.0 | 6.66× faster |
| Arguments: sort descending | 512 × 3, float64 | 14,055.0 | 2,110.0 | 6.66× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,675.0 | 550.0 | 6.68× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 64,925.0 | 9,710.0 | 6.69× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,350.0 | 500.0 | 6.70× faster |
| array split | 3 elements | 6,500.0 | 967.0 | 6.72× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,700.0 | 2,780.0 | 6.73× faster |
| zeros like: dtype=float | 512 elements | 1,480.0 | 220.0 | 6.73× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,900.0 | 2,800.0 | 6.75× faster |
| Array method: sum | 3 elements | 726.5 | 107.6 | 6.75× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,180.0 | 470.0 | 6.77× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,190.0 | 470.0 | 6.79× faster |
| split | 1,024 elements | 8,548.0 | 1,259.0 | 6.79× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 18,400.0 | 2,700.0 | 6.81× faster |
| nansum | 1,024 elements, finite/NaN | 10,261.0 | 1,504.5 | 6.82× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 68,100.0 | 9,980.0 | 6.82× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,200.0 | 1,050.0 | 6.86× faster |
| Array method: any | 1,024 elements | 2,410.0 | 350.5 | 6.88× faster |
| argwhere | 1,024 elements | 7,718.3 | 1,119.8 | 6.89× faster |
| prod | 3 elements | 1,369.0 | 196.0 | 6.98× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| repeat | 1,024 elements | 7,059.0 | 1,008.0 | 7.00× faster |
| round | 3 elements | 1,000.7 | 142.5 | 7.02× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 26,050.0 | 3,700.0 | 7.04× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,850.0 | 400.0 | 7.12× faster |
| ones | 1,024 elements | 1,316.4 | 184.6 | 7.13× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 350.0 | 7.14× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,150.0 | 1,000.0 | 7.15× faster |
| Output reuse: argmin | 512 × 3, float64 | 6,150.0 | 860.0 | 7.15× faster |
| unique: return index, return counts, return inverse | 512 elements | 32,145.0 | 4,490.0 | 7.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,300.0 | 600.0 | 7.17× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,400.0 | 2,000.0 | 7.20× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,200.0 | 1,000.0 | 7.20× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,480.0 | 900.0 | 7.20× faster |
| Array method: mean | 3 elements | 2,508.0 | 347.0 | 7.23× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,430.0 | 470.0 | 7.30× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,630.0 | 360.0 | 7.31× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,540.0 | 890.0 | 7.35× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 500.0 | 7.40× faster |
| ones like | 1,024 elements | 1,768.0 | 238.5 | 7.41× faster |
| Output reuse: prod | 8 × 3, float64 | 1,970.0 | 265.0 | 7.43× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,840.0 | 650.0 | 7.45× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 24,600.0 | 3,300.0 | 7.45× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,795.0 | 640.0 | 7.49× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| Output reuse: sum | 8 × 3, float64 | 2,100.0 | 280.0 | 7.50× faster |
| zeros like | 1,024 elements | 1,367.8 | 182.3 | 7.50× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,030.0 | 270.0 | 7.52× faster |
| Arguments: unique options | 512 elements | 36,055.0 | 4,795.0 | 7.52× faster |
| sin | 1,024 elements | 4,379.8 | 576.3 | 7.60× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,600.0 | 600.0 | 7.67× faster |
| cos | 1,024 elements | 4,286.4 | 558.6 | 7.67× faster |
| unique with inverse indices | 512 elements, int64, reversed | 28,400.0 | 3,700.0 | 7.68× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,700.0 | 350.0 | 7.71× faster |
| ones like | 3 elements | 1,429.5 | 185.0 | 7.73× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 24,000.0 | 3,100.0 | 7.74× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,100.0 | 400.0 | 7.75× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,170.0 | 280.0 | 7.75× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 320,585.0 | 41,205.0 | 7.78× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,500.0 | 830.0 | 7.83× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 25,100.0 | 3,200.0 | 7.84× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,390.0 | 430.0 | 7.88× faster |
| Output reuse: floor divide | 512 × 3, float64 | 24,755.0 | 3,130.0 | 7.91× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,820.0 | 230.0 | 7.91× faster |
| inner | 3 elements | 1,010.0 | 127.0 | 7.95× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,400.0 | 300.0 | 8.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,885.0 | 610.0 | 8.01× faster |
| ones | 3 elements | 966.1 | 120.2 | 8.04× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,095.0 | 260.0 | 8.06× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 25,800.0 | 3,200.0 | 8.06× faster |
| Arguments: diff order axis | 8 × 3, float64 | 5,020.0 | 620.0 | 8.10× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,370.0 | 910.0 | 8.10× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,945.0 | 240.0 | 8.10× faster |
| cumsum | 3 elements | 1,580.5 | 195.0 | 8.11× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,950.0 | 240.0 | 8.12× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,850.0 | 350.0 | 8.14× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 14,700.0 | 1,800.0 | 8.17× faster |
| Arguments: interp period | 8 elements | 11,525.0 | 1,410.0 | 8.17× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,300.0 | 400.0 | 8.25× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,300.0 | 400.0 | 8.25× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| any | 3 elements | 2,128.5 | 251.5 | 8.46× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 400.0 | 8.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 400.0 | 8.50× faster |
| Output reuse: all | 8 × 3, float64 | 2,210.0 | 260.0 | 8.50× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,415.0 | 630.0 | 8.60× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,720.0 | 200.0 | 8.60× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,450.0 | 400.0 | 8.62× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,600.0 | 300.0 | 8.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,900.0 | 450.0 | 8.67× faster |
| mean | 1,024 elements | 3,421.0 | 393.0 | 8.70× faster |
| zeros like | 3 elements | 1,089.8 | 123.8 | 8.80× faster |
| hstack | 3 elements | 1,787.8 | 202.8 | 8.82× faster |
| Output reuse: take | 8 × 3, float64 | 1,940.0 | 220.0 | 8.82× faster |
| clip | 3 elements | 2,171.4 | 245.4 | 8.85× faster |
| random.uniform | 3 elements | 2,137.0 | 241.0 | 8.87× faster |
| indices | 2 × 2 | 3,022.5 | 340.5 | 8.88× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,500.0 | 500.0 | 9.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| Output reuse: any | 8 × 3, float64 | 2,250.0 | 250.0 | 9.00× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 30,920.0 | 3,430.0 | 9.01× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,730.0 | 190.0 | 9.11× faster |
| isneginf | 3 elements | 1,551.0 | 169.5 | 9.15× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,750.0 | 300.0 | 9.17× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 54,745.0 | 5,960.0 | 9.19× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 400.0 | 9.25× faster |
| outer | 3 elements | 2,395.5 | 258.5 | 9.27× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 55,575.0 | 5,960.0 | 9.32× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,960.0 | 210.0 | 9.33× faster |
| linspace | 1,024 elements | 6,867.0 | 735.7 | 9.33× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,800.0 | 510.0 | 9.41× faster |
| amin | 3 elements | 1,366.8 | 144.8 | 9.44× faster |
| 2D vector dot product | pre-existing rows | 767.3 | 80.9 | 9.48× faster |
| ptp | 3 elements | 2,459.5 | 258.0 | 9.53× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,530.0 | 580.0 | 9.53× faster |
| dot | 3 elements | 782.8 | 82.1 | 9.53× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,595.0 | 6,460.0 | 9.53× faster |
| diagflat | 32 elements | 5,450.0 | 569.5 | 9.57× faster |
| unique: return index | 8 elements | 5,850.0 | 610.0 | 9.59× faster |
| interp.periodic | 3 elements | 11,198.5 | 1,167.5 | 9.59× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,535.0 | 160.0 | 9.59× faster |
| amax | 3 elements | 1,379.4 | 143.7 | 9.60× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 58,265.0 | 6,060.0 | 9.61× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 300.0 | 9.67× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,815.0 | 6,155.0 | 9.72× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 58,330.0 | 5,975.0 | 9.76× faster |
| Output reuse: take | 512 × 3, float64 | 6,435.0 | 650.0 | 9.90× faster |
| tile | 1,024 elements | 3,708.0 | 371.5 | 9.98× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 300.0 | 10.00× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 58,775.0 | 5,830.0 | 10.08× faster |
| sum | 3 elements | 1,404.7 | 139.1 | 10.10× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 24,300.0 | 2,400.0 | 10.12× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 24,300.0 | 2,400.0 | 10.12× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 4,100.0 | 400.0 | 10.25× faster |
| tan | 1,024 elements | 6,449.4 | 627.7 | 10.27× faster |
| unique: axis=0, return counts | 512 × 2 | 229,025.0 | 22,200.0 | 10.32× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 300.0 | 10.33× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,130.0 | 5,720.0 | 10.34× faster |
| linspace: dtype=int64 | 8 samples | 7,160.0 | 690.0 | 10.38× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 20,550.0 | 1,980.0 | 10.38× faster |
| cumprod | 3 elements | 1,493.8 | 142.9 | 10.45× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,090.0 | 1,920.0 | 10.46× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 19,990.0 | 1,900.0 | 10.52× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,590.0 | 530.0 | 10.55× faster |
| diagflat | 3 elements | 4,841.5 | 457.0 | 10.59× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 3,200.0 | 300.0 | 10.67× faster |
| var | 1,024 elements | 11,864.5 | 1,108.5 | 10.70× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,530.0 | 610.0 | 10.70× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,000.0 | 1,300.0 | 10.77× faster |
| arccos | 1,024 elements | 6,543.8 | 605.7 | 10.80× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,530.0 | 510.0 | 10.84× faster |
| std | 1,024 elements | 12,725.5 | 1,169.5 | 10.88× faster |
| unique: axis=0, return index | 512 × 2 | 244,155.0 | 22,175.0 | 11.01× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 54,050.0 | 4,900.0 | 11.03× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,330.0 | 210.0 | 11.10× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,355.0 | 210.0 | 11.21× faster |
| linspace: dtype=float64 | 8 samples | 6,335.0 | 560.0 | 11.31× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,810.0 | 160.0 | 11.31× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,530.0 | 310.0 | 11.39× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,600.0 | 400.0 | 11.50× faster |
| unique with inverse indices | 512 elements, float64, reversed | 28,800.0 | 2,500.0 | 11.52× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 26,650.0 | 2,300.0 | 11.59× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 53,300.0 | 4,600.0 | 11.59× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,680.0 | 400.0 | 11.70× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,050.0 | 1,200.0 | 11.71× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 400.0 | 11.75× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,650.0 | 310.0 | 11.77× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,520.0 | 380.0 | 11.89× faster |
| isposinf | 3 elements | 2,020.5 | 169.0 | 11.96× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,900.0 | 1,150.0 | 12.09× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,390.0 | 280.0 | 12.11× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 278,065.0 | 22,790.0 | 12.20× faster |
| squared length | 3 elements | 880.4 | 72.1 | 12.21× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,810.0 | 230.0 | 12.22× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,450.0 | 1,100.0 | 12.23× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,900.0 | 400.0 | 12.25× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,600.0 | 1,350.0 | 12.30× faster |
| nansum | 3 elements, finite/NaN | 4,459.0 | 362.5 | 12.30× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,600.0 | 1,100.0 | 12.36× faster |
| unravel index | 1,024 elements | 15,427.5 | 1,245.5 | 12.39× faster |
| linspace: dtype=bool | 8 samples | 6,815.0 | 550.0 | 12.39× faster |
| Output reuse: all | 512 × 3, float64 | 10,070.0 | 810.0 | 12.43× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 13,700.0 | 1,100.0 | 12.45× faster |
| mean | 3 elements | 2,764.5 | 221.5 | 12.48× faster |
| 3D vector squared length | pre-existing rows | 902.4 | 72.1 | 12.52× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,900.0 | 1,350.0 | 12.52× faster |
| 3D vector dot product | pre-existing rows | 1,021.1 | 81.2 | 12.58× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,050.0 | 1,900.0 | 12.66× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,800.0 | 300.0 | 12.67× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,000.0 | 1,100.0 | 12.73× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,750.0 | 530.0 | 12.74× faster |
| 2D vector squared length | pre-existing rows | 895.8 | 70.3 | 12.74× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 25,500.0 | 2,000.0 | 12.75× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,200.0 | 400.0 | 13.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,650.0 | 1,100.0 | 13.32× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 17,940.0 | 1,345.0 | 13.34× faster |
| linspace: endpoint=False | 8 samples | 5,305.0 | 395.0 | 13.43× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,800.0 | 1,100.0 | 13.45× faster |
| all | 3 elements | 2,106.3 | 156.1 | 13.49× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,500.0 | 400.0 | 13.75× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,250.0 | 1,100.0 | 13.86× faster |
| any | 1,024 elements | 3,530.5 | 254.0 | 13.90× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,600.0 | 400.0 | 14.00× faster |
| linspace: retstep=True | 8 samples | 5,960.0 | 420.0 | 14.19× faster |
| random.seed | seed value | 1,427.0 | 100.5 | 14.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 13,000.0 | 900.0 | 14.44× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 300.0 | 14.67× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,815.0 | 260.0 | 14.67× faster |
| mean method: out | 512 × 4 × 3, float64 | 58,440.0 | 3,975.0 | 14.70× faster |
| mean function: out | 512 × 4 × 3, float64 | 58,145.0 | 3,900.0 | 14.91× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 58,220.0 | 3,845.0 | 15.14× faster |
| linspace: array endpoints, axis=1 | 512 samples | 27,680.0 | 1,820.0 | 15.21× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,100.0 | 400.0 | 15.25× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 300.0 | 15.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,150.0 | 400.0 | 15.37× faster |
| 3D vector distance | pre-existing rows | 2,165.1 | 139.9 | 15.48× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,650.0 | 300.0 | 15.50× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 59,705.0 | 3,850.0 | 15.51× faster |
| tile | 3 elements | 3,106.5 | 199.5 | 15.57× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 17,150.0 | 1,100.0 | 15.59× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,300.0 | 400.0 | 15.75× faster |
| 2D vector distance | pre-existing rows | 2,166.3 | 137.5 | 15.75× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 17,400.0 | 1,100.0 | 15.82× faster |
| distance | 3 elements | 2,219.8 | 140.0 | 15.86× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,500.0 | 400.0 | 16.25× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,050.0 | 800.0 | 16.31× faster |
| Output reuse: mean | 8 × 3, float64 | 4,740.0 | 290.0 | 16.34× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,100.0 | 800.0 | 16.38× faster |
| determinant | 3 × 3 | 2,942.9 | 179.6 | 16.39× faster |
| linalg.norm | 3 elements | 1,529.6 | 93.0 | 16.45× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,125.0 | 190.0 | 16.45× faster |
| 3D vector length (norm) | pre-existing rows | 1,570.8 | 95.4 | 16.47× faster |
| linalg.det | 3 × 3 | 2,957.0 | 179.5 | 16.47× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,250.0 | 800.0 | 16.56× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,300.0 | 800.0 | 16.62× faster |
| random.randint | 3 elements | 4,997.5 | 300.0 | 16.66× faster |
| argwhere | 3 elements | 2,608.9 | 155.8 | 16.75× faster |
| squared distance | 3 elements | 1,469.6 | 87.2 | 16.85× faster |
| 2D vector length (norm) | pre-existing rows | 1,557.4 | 91.3 | 17.06× faster |
| roll | 1,024 elements | 9,490.0 | 549.5 | 17.27× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,000.0 | 800.0 | 17.50× faster |
| 3D vector squared distance | pre-existing rows | 1,547.9 | 86.6 | 17.87× faster |
| Output reuse: var | 8 × 3, float64 | 11,135.0 | 620.0 | 17.96× faster |
| in-place mod | 1,024 elements | 9,000.0 | 500.0 | 18.00× faster |
| unique | 1,024 elements | 14,137.5 | 785.2 | 18.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,600.0 | 800.0 | 18.25× faster |
| 2D vector squared distance | pre-existing rows | 1,550.1 | 84.8 | 18.28× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,840.0 | 210.0 | 18.29× faster |
| nanmax | 3 elements, finite/NaN | 2,887.0 | 155.0 | 18.63× faster |
| nanmin | 3 elements, finite/NaN | 3,014.5 | 161.5 | 18.67× faster |
| Output reuse: std | 8 × 3, float64 | 11,850.0 | 630.0 | 18.81× faster |
| normalize | 3 elements | 2,490.1 | 130.4 | 19.10× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,600.0 | 240.0 | 19.17× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,600.0 | 600.0 | 19.33× faster |
| unique: return counts | 8 elements | 10,175.0 | 520.0 | 19.57× faster |
| sum function: out | 512 × 4 × 3, float64 | 56,355.0 | 2,870.0 | 19.64× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,000.0 | 600.0 | 20.00× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 72,910.0 | 3,625.0 | 20.11× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,200.0 | 700.0 | 20.29× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 13,200.0 | 650.0 | 20.31× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,200.0 | 600.0 | 20.33× faster |
| roll | 3 elements | 8,472.0 | 414.0 | 20.46× faster |
| 3D vector normalization | pre-existing rows | 2,671.7 | 130.5 | 20.47× faster |
| Output reuse: any | 512 × 3, float64 | 9,510.0 | 460.0 | 20.67× faster |
| 2D vector normalization | pre-existing rows | 2,684.9 | 127.7 | 21.03× faster |
| Output reuse: nansum | 8 × 3, float64 | 6,025.0 | 280.0 | 21.52× faster |
| sum method: out | 512 × 4 × 3, float64 | 54,390.0 | 2,520.0 | 21.58× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 15,460.0 | 710.0 | 21.77× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,370.0 | 520.0 | 21.87× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 79,965.0 | 3,650.0 | 21.91× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 54,880.0 | 2,495.0 | 22.00× faster |
| unique with inverse indices | 8 elements, int64, reversed | 13,300.0 | 600.0 | 22.17× faster |
| linspace | 3 elements | 5,538.5 | 249.3 | 22.22× faster |
| linspace: array endpoints, axis=1 | 8 samples | 17,170.0 | 770.0 | 22.30× faster |
| unique: return index, return counts, return inverse | 8 elements | 19,235.0 | 860.0 | 22.37× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 75,145.0 | 3,340.0 | 22.50× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 56,725.0 | 2,500.0 | 22.69× faster |
| Arguments: unique equal nan | 8 elements | 10,680.0 | 460.0 | 23.22× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 78,140.0 | 3,355.0 | 23.29× faster |
| Arguments: var correction | 8 × 3, float64 | 11,200.0 | 480.0 | 23.33× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,700.0 | 600.0 | 24.50× faster |
| Arguments: std ddof | 8 × 3, float64 | 12,010.0 | 490.0 | 24.51× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,900.0 | 600.0 | 24.83× faster |
| Arguments: unique options | 8 elements | 19,995.0 | 805.0 | 24.84× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,600.0 | 500.0 | 25.20× faster |
| Arguments: std correction | 8 × 3, float64 | 11,710.0 | 460.0 | 25.46× faster |
| Array protocol: contains | 3 int64 elements | 1,777.5 | 69.0 | 25.76× faster |
| Arguments: var dtype | 8 × 3, float64 | 11,275.0 | 430.0 | 26.22× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,825.0 | 450.0 | 26.28× faster |
| unique | 3 elements | 7,700.0 | 269.9 | 28.53× faster |
| isclose | 3 elements | 16,469.5 | 449.0 | 36.68× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 45,450.0 | 980.0 | 46.38× faster |
| std | 3 elements | 10,964.0 | 212.0 | 51.72× faster |
| unique: axis=0, return index | 8 × 2 | 33,875.0 | 620.0 | 54.64× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 53,150.0 | 930.0 | 57.15× faster |
| var | 3 elements | 10,064.0 | 160.0 | 62.90× faster |
| unique: axis=0, return counts | 8 × 2 | 41,690.0 | 640.0 | 65.14× faster |
| allclose | 3 elements | 18,533.5 | 275.0 | 67.39× faster |
| cross | 3 elements | 17,943.0 | 139.7 | 128.44× faster |
| 3D vector cross product | pre-existing rows | 18,114.0 | 139.7 | 129.66× faster |
| Array protocol: repr | 3 int64 elements | 22,159.5 | 110.6 | 200.36× faster |
| coplanar | 4 points | 24,278.0 | 69.0 | 351.86× faster |
| coplanar | 1,024 points | 1,593,239.5 | 2,104.0 | 757.24× faster |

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
