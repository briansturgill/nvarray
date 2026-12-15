# nvarray common-path full benchmark (amd64, windows)

**2026-12-15 13:49 Mountain Standard Time** · **424 benchmark measurements** · **212 NumPy comparisons**

nvarray faster than NumPy: **196/212**
Median nvarray vs NumPy: **1.75× faster** · Average nvarray vs NumPy: **2.47× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 710.0 | 1,000.0 | 1.41× slower |
| Output reuse: cos **NumPy wins** | 512 × 3, float64 | 4,665.0 | 6,525.0 | 1.40× slower |
| Output reuse: sin **NumPy wins** | 512 × 3, float64 | 4,880.0 | 6,490.0 | 1.33× slower |
| logical xor **NumPy wins** | 1,024 elements | 2,085.4 | 2,754.2 | 1.32× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,330.0 | 1,650.0 | 1.24× slower |
| log **NumPy wins** | 1,024 elements | 5,906.0 | 7,008.0 | 1.19× slower |
| log10 **NumPy wins** | 1,024 elements | 6,406.0 | 7,100.5 | 1.11× slower |
| logical or **NumPy wins** | 1,024 elements | 1,515.2 | 1,644.9 | 1.09× slower |
| Output reuse: tan **NumPy wins** | 512 × 3, float64 | 6,475.0 | 6,965.0 | 1.08× slower |
| arctan **NumPy wins** | 1,024 elements | 5,969.0 | 6,381.0 | 1.07× slower |
| Output reuse: log10 **NumPy wins** | 512 × 3, float64 | 8,055.0 | 8,600.0 | 1.07× slower |
| Output reuse: arctan2 **NumPy wins** | 512 × 3, float64 | 19,375.0 | 20,000.0 | 1.03× slower |
| logical not **NumPy wins** | 1,024 elements | 1,165.7 | 1,194.3 | 1.02× slower |
| logical and **NumPy wins** | 1,024 elements | 1,515.8 | 1,552.4 | 1.02× slower |
| log1p **NumPy wins** | 1,024 elements | 7,620.0 | 7,636.0 | 1.00× slower |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 900.0 | same speed |
| Output reuse: logical xor | 512 × 3, float64 | 3,060.0 | 3,055.0 | 1.00× faster |
| Output reuse: arctan | 512 × 3, float64 | 7,990.0 | 7,850.0 | 1.02× faster |
| arcsin | 1,024 elements | 6,963.5 | 6,831.0 | 1.02× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,440.0 | 9,245.0 | 1.02× faster |
| Output reuse: arccos | 512 × 3, float64 | 8,860.0 | 8,530.0 | 1.04× faster |
| Output reuse: log | 512 × 3, float64 | 8,665.0 | 8,340.0 | 1.04× faster |
| Output reuse: log1p | 512 × 3, float64 | 11,070.0 | 10,080.0 | 1.10× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| exp | 1,024 elements | 5,898.0 | 5,227.5 | 1.13× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 4,100.0 | 1.15× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 3,600.0 | 1.17× faster |
| Output reuse: exp | 512 × 3, float64 | 7,600.0 | 6,460.0 | 1.18× faster |
| Output reuse: power | 512 × 3, float64 | 26,175.0 | 21,975.0 | 1.19× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,900.0 | 4,100.0 | 1.20× faster |
| sin out | 512 elements | 2,930.0 | 2,445.0 | 1.20× faster |
| expm1 | 1,024 elements | 6,539.0 | 5,376.0 | 1.22× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 650.0 | 1.23× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,450.0 | 3,600.0 | 1.24× faster |
| Output reuse: expm1 | 512 × 3, float64 | 9,120.0 | 7,375.0 | 1.24× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 3,300.0 | 1.24× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 8,200.0 | 1.28× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 3,300.0 | 1.30× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,400.0 | 3,300.0 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| Output reuse: log10 | 8 × 3, float64 | 510.0 | 370.0 | 1.38× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 21,100.0 | 15,300.0 | 1.38× faster |
| pow | 1,024 elements | 18,649.0 | 13,502.0 | 1.38× faster |
| power | 1,024 elements | 18,749.0 | 13,507.0 | 1.39× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 13,350.0 | 9,600.0 | 1.39× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,900.0 | 7,100.0 | 1.39× faster |
| power | 3 elements | 475.1 | 336.8 | 1.41× faster |
| Output reuse: log | 8 × 3, float64 | 510.0 | 360.0 | 1.42× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,700.0 | 3,300.0 | 1.42× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 13,800.0 | 9,600.0 | 1.44× faster |
| pow | 3 elements | 473.0 | 327.5 | 1.44× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 20,900.0 | 14,400.0 | 1.45× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 20,800.0 | 14,300.0 | 1.45× faster |
| Output reuse: arctan | 8 × 3, float64 | 510.0 | 350.0 | 1.46× faster |
| Output reuse: log1p | 8 × 3, float64 | 570.0 | 390.0 | 1.46× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,000.0 | 4,100.0 | 1.46× faster |
| Output reuse: logical not | 8 × 3, float64 | 410.0 | 280.0 | 1.46× faster |
| Output reuse: exp | 8 × 3, float64 | 490.0 | 330.0 | 1.48× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,100.0 | 4,100.0 | 1.49× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,680.0 | 3,120.0 | 1.50× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 10,750.0 | 7,100.0 | 1.51× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,000.0 | 3,300.0 | 1.52× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,900.0 | 7,850.0 | 1.52× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,000.0 | 12,500.0 | 1.52× faster |
| Output reuse: arcsin | 8 × 3, float64 | 520.0 | 340.0 | 1.53× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 15,400.0 | 10,000.0 | 1.54× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 5,100.0 | 3,300.0 | 1.55× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 22,200.0 | 14,300.0 | 1.55× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 3,600.0 | 1.56× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 13,300.0 | 8,500.0 | 1.56× faster |
| Output reuse: sinh | 512 × 3, float64 | 12,190.0 | 7,780.0 | 1.57× faster |
| Output reuse: expm1 | 8 × 3, float64 | 520.0 | 330.0 | 1.58× faster |
| log2 | 1,024 elements | 9,157.0 | 5,790.5 | 1.58× faster |
| arctan2 | 1,024 elements | 14,906.5 | 9,413.0 | 1.58× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 2,900.0 | 1.59× faster |
| Output reuse: sin | 8 × 3, float64 | 460.0 | 290.0 | 1.59× faster |
| Output reuse: cos | 8 × 3, float64 | 460.0 | 290.0 | 1.59× faster |
| Output reuse: log2 | 512 × 3, float64 | 13,000.0 | 8,185.0 | 1.59× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,800.0 | 12,450.0 | 1.59× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 15,800.0 | 9,900.0 | 1.60× faster |
| sinh | 1,024 elements | 8,306.0 | 5,164.0 | 1.61× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,450.0 | 900.0 | 1.61× faster |
| Output reuse: sinh | 8 × 3, float64 | 570.0 | 350.0 | 1.63× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,450.0 | 3,300.0 | 1.65× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,900.0 | 2,950.0 | 1.66× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 14,000.0 | 8,400.0 | 1.67× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,500.0 | 900.0 | 1.67× faster |
| Output reuse: tan | 8 × 3, float64 | 485.0 | 290.0 | 1.67× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 920.0 | 550.0 | 1.67× faster |
| Output reuse: log2 | 8 × 3, float64 | 590.0 | 350.0 | 1.69× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 19,900.0 | 11,800.0 | 1.69× faster |
| cos | 1,024 elements | 4,110.8 | 2,412.6 | 1.70× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 3,300.0 | 1.73× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 750.0 | 1.73× faster |
| sin | 1,024 elements | 4,593.2 | 2,631.9 | 1.75× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,300.0 | 3,600.0 | 1.75× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| Output reuse: arccos | 8 × 3, float64 | 510.0 | 290.0 | 1.76× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 21,400.0 | 12,100.0 | 1.77× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| sin out | 8 elements | 430.0 | 240.0 | 1.79× faster |
| Output reuse: power | 8 × 3, float64 | 1,040.0 | 580.0 | 1.79× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 900.0 | 1.89× faster |
| integer power | 1,024 elements, int64 | 2,121.1 | 1,092.2 | 1.94× faster |
| integer pow | 1,024 elements, int64 | 2,137.0 | 1,096.5 | 1.95× faster |
| expm1 | 3 elements | 442.0 | 225.5 | 1.96× faster |
| sinh | 3 elements | 462.0 | 232.5 | 1.99× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 900.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 900.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| in-place power | 1,024 elements | 1,200.0 | 600.0 | 2.00× faster |
| log1p | 3 elements | 405.0 | 202.5 | 2.00× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 15,200.0 | 7,500.0 | 2.03× faster |
| log | 3 elements | 463.5 | 228.0 | 2.03× faster |
| log2 | 3 elements | 459.5 | 225.0 | 2.04× faster |
| integer operator.power | 1,024 elements, int64 | 2,194.3 | 1,074.4 | 2.04× faster |
| arctan | 3 elements | 439.5 | 214.5 | 2.05× faster |
| exp | 3 elements | 435.5 | 211.5 | 2.06× faster |
| arcsin | 3 elements | 443.0 | 214.5 | 2.07× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 14,900.0 | 7,100.0 | 2.10× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 15,850.0 | 7,500.0 | 2.11× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,700.0 | 800.0 | 2.12× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,700.0 | 800.0 | 2.12× faster |
| logical xor | 3 elements | 419.4 | 196.6 | 2.13× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 650.0 | 2.15× faster |
| Output reuse: isinf | 8 × 3, float64 | 410.0 | 190.0 | 2.16× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| logical or | 3 elements | 429.9 | 193.6 | 2.22× faster |
| arcsinh | 3 elements | 476.0 | 212.5 | 2.24× faster |
| tan | 3 elements | 443.8 | 197.5 | 2.25× faster |
| arctan2 | 3 elements | 489.8 | 214.9 | 2.28× faster |
| integer pow | 3 elements, int64 | 410.7 | 179.1 | 2.29× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 15,700.0 | 6,800.0 | 2.31× faster |
| integer power | 3 elements, int64 | 414.8 | 179.3 | 2.31× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 790.0 | 340.0 | 2.32× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| cos | 3 elements | 378.4 | 159.3 | 2.38× faster |
| sin | 3 elements | 426.7 | 176.7 | 2.41× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| tan | 1,024 elements | 6,781.1 | 2,728.9 | 2.48× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| arccos | 3 elements | 394.0 | 156.7 | 2.51× faster |
| squared distance | 1,024 elements | 1,897.3 | 748.1 | 2.54× faster |
| logical and | 3 elements | 427.9 | 165.5 | 2.59× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 19,150.0 | 7,300.0 | 2.62× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,875.0 | 1,090.0 | 2.64× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,000.0 | 750.0 | 2.67× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 19,600.0 | 7,200.0 | 2.72× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 20,000.0 | 7,300.0 | 2.74× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 20,400.0 | 7,400.0 | 2.76× faster |
| integer operator.power | 3 elements, int64 | 457.1 | 164.0 | 2.79× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 23,600.0 | 8,300.0 | 2.84× faster |
| log10 | 3 elements | 649.5 | 226.5 | 2.87× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 24,000.0 | 8,300.0 | 2.89× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,700.0 | 1,900.0 | 3.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| in-place power | 3 elements | 600.0 | 200.0 | 3.00× faster |
| logical not | 3 elements | 404.7 | 133.1 | 3.04× faster |
| arcsinh | 1,024 elements | 19,852.5 | 6,263.5 | 3.17× faster |
| distance | 1,024 elements | 2,627.3 | 823.0 | 3.19× faster |
| arccos | 1,024 elements | 6,380.9 | 1,947.8 | 3.28× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,185.0 | 660.0 | 3.31× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 24,600.0 | 7,300.0 | 3.37× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 27,185.0 | 7,955.0 | 3.42× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 25,300.0 | 7,200.0 | 3.51× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,500.0 | 700.0 | 3.57× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,900.0 | 1,600.0 | 3.69× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,415.0 | 1,130.0 | 3.91× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,000.0 | 760.0 | 5.26× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 51,100.0 | 7,500.0 | 6.81× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,790.0 | 260.0 | 6.88× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,800.0 | 260.0 | 6.92× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,610.0 | 230.0 | 7.00× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 51,850.0 | 7,400.0 | 7.01× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,790.0 | 220.0 | 8.14× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,740.0 | 185.0 | 9.41× faster |
| distance | 3 elements | 1,950.0 | 148.0 | 13.18× faster |
| 2D vector distance | pre-existing rows | 1,942.6 | 146.1 | 13.30× faster |
| 3D vector distance | pre-existing rows | 1,956.8 | 147.1 | 13.30× faster |
| squared distance | 3 elements | 1,274.2 | 85.0 | 14.99× faster |
| 3D vector squared distance | pre-existing rows | 1,276.3 | 83.4 | 15.30× faster |
| 2D vector squared distance | pre-existing rows | 1,273.4 | 80.8 | 15.76× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,415.0 | 230.0 | 19.20× faster |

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
