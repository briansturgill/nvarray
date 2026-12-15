# nvarray common-path full benchmark (amd64, windows)

**2026-12-15 13:49 Mountain Standard Time** · **424 benchmark measurements** · **212 NumPy comparisons**

nvarray faster than NumPy: **197/212**
Median nvarray vs NumPy: **1.75× faster** · Average nvarray vs NumPy: **2.51× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: cos **NumPy wins** | 512 × 3, float64 | 4,740.0 | 7,020.0 | 1.48× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 750.0 | 1,060.0 | 1.41× slower |
| Output reuse: sin **NumPy wins** | 512 × 3, float64 | 5,060.0 | 6,800.0 | 1.34× slower |
| logical xor **NumPy wins** | 1,024 elements | 2,147.2 | 2,856.9 | 1.33× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,390.0 | 1,690.0 | 1.22× slower |
| log **NumPy wins** | 1,024 elements | 5,694.5 | 6,428.0 | 1.13× slower |
| 2D tan finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 800.0 | 900.0 | 1.12× slower |
| logical or **NumPy wins** | 1,024 elements | 1,564.1 | 1,720.3 | 1.10× slower |
| Output reuse: log **NumPy wins** | 512 × 3, float64 | 7,940.0 | 8,700.0 | 1.10× slower |
| log10 **NumPy wins** | 1,024 elements | 6,214.5 | 6,637.0 | 1.07× slower |
| Output reuse: arctan2 **NumPy wins** | 512 × 3, float64 | 20,180.0 | 20,860.0 | 1.03× slower |
| Output reuse: tan **NumPy wins** | 512 × 3, float64 | 6,940.0 | 7,160.0 | 1.03× slower |
| logical and **NumPy wins** | 1,024 elements | 1,571.4 | 1,618.8 | 1.03× slower |
| Output reuse: log10 **NumPy wins** | 512 × 3, float64 | 8,560.0 | 8,745.0 | 1.02× slower |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 900.0 | 900.0 | same speed |
| Output reuse: log1p | 512 × 3, float64 | 10,350.0 | 10,300.0 | 1.00× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,485.0 | 8,330.0 | 1.02× faster |
| arctan | 1,024 elements | 5,949.0 | 5,752.0 | 1.03× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,050.0 | 1,000.0 | 1.05× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,940.0 | 9,340.0 | 1.06× faster |
| arcsin | 1,024 elements | 6,423.0 | 6,016.5 | 1.07× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,260.0 | 8,615.0 | 1.07× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,440.0 | 3,150.0 | 1.09× faster |
| log1p | 1,024 elements | 7,688.5 | 6,947.5 | 1.11× faster |
| logical not | 1,024 elements | 1,226.1 | 1,096.7 | 1.12× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| exp | 1,024 elements | 5,705.5 | 4,926.0 | 1.16× faster |
| sin out | 512 elements | 3,070.0 | 2,620.0 | 1.17× faster |
| Output reuse: expm1 | 512 × 3, float64 | 9,315.0 | 7,720.0 | 1.21× faster |
| Output reuse: exp | 512 × 3, float64 | 8,180.0 | 6,760.0 | 1.21× faster |
| Output reuse: power | 512 × 3, float64 | 27,450.0 | 22,525.0 | 1.22× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 8,550.0 | 1.23× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 5,100.0 | 4,100.0 | 1.24× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| power | 1,024 elements | 18,039.0 | 14,234.5 | 1.27× faster |
| pow | 1,024 elements | 18,050.0 | 14,228.0 | 1.27× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 5,100.0 | 4,000.0 | 1.27× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 20,850.0 | 16,100.0 | 1.30× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 5,200.0 | 4,000.0 | 1.30× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 5,200.0 | 4,000.0 | 1.30× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,200.0 | 8,500.0 | 1.32× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 3,400.0 | 1.32× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,900.0 | 3,700.0 | 1.32× faster |
| Output reuse: log10 | 8 × 3, float64 | 520.0 | 390.0 | 1.33× faster |
| arctan2 | 1,024 elements | 13,856.0 | 10,328.0 | 1.34× faster |
| expm1 | 1,024 elements | 6,355.5 | 4,710.0 | 1.35× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,600.0 | 3,400.0 | 1.35× faster |
| Output reuse: log | 8 × 3, float64 | 520.0 | 380.0 | 1.37× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 13,550.0 | 9,900.0 | 1.37× faster |
| pow | 3 elements | 487.7 | 347.4 | 1.40× faster |
| power | 3 elements | 487.3 | 344.1 | 1.42× faster |
| Output reuse: log1p | 8 × 3, float64 | 570.0 | 400.0 | 1.43× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,600.0 | 15,700.0 | 1.44× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 10,650.0 | 7,300.0 | 1.46× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 22,500.0 | 15,350.0 | 1.47× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 10,000.0 | 6,800.0 | 1.47× faster |
| Output reuse: arctan | 8 × 3, float64 | 530.0 | 360.0 | 1.47× faster |
| Output reuse: logical not | 8 × 3, float64 | 430.0 | 290.0 | 1.48× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 17,700.0 | 11,900.0 | 1.49× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 14,800.0 | 9,950.0 | 1.49× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 15,800.0 | 10,450.0 | 1.51× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 16,500.0 | 10,900.0 | 1.51× faster |
| Output reuse: exp | 8 × 3, float64 | 515.0 | 340.0 | 1.51× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 22,350.0 | 14,700.0 | 1.52× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 18,000.0 | 11,800.0 | 1.53× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,300.0 | 4,100.0 | 1.54× faster |
| log2 | 1,024 elements | 9,698.5 | 6,268.5 | 1.55× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,800.0 | 3,100.0 | 1.55× faster |
| Output reuse: sin | 8 × 3, float64 | 480.0 | 310.0 | 1.55× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 13,950.0 | 9,000.0 | 1.55× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,400.0 | 900.0 | 1.56× faster |
| Output reuse: arcsin | 8 × 3, float64 | 560.0 | 360.0 | 1.56× faster |
| Output reuse: log2 | 512 × 3, float64 | 13,320.0 | 8,560.0 | 1.56× faster |
| Output reuse: expm1 | 8 × 3, float64 | 545.0 | 350.0 | 1.56× faster |
| Output reuse: logical and | 512 × 3, float64 | 5,065.0 | 3,240.0 | 1.56× faster |
| Output reuse: sinh | 512 × 3, float64 | 12,490.0 | 7,900.0 | 1.58× faster |
| sinh | 1,024 elements | 8,534.0 | 5,396.5 | 1.58× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,500.0 | 4,100.0 | 1.59× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 14,600.0 | 9,200.0 | 1.59× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 20,700.0 | 12,900.0 | 1.60× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,300.0 | 3,300.0 | 1.61× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 800.0 | 1.62× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 940.0 | 575.0 | 1.63× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 5,400.0 | 3,300.0 | 1.64× faster |
| Output reuse: log2 | 8 × 3, float64 | 590.0 | 360.0 | 1.64× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,100.0 | 3,700.0 | 1.65× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 900.0 | 1.67× faster |
| Output reuse: cos | 8 × 3, float64 | 500.0 | 300.0 | 1.67× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 21,250.0 | 12,700.0 | 1.67× faster |
| Output reuse: sinh | 8 × 3, float64 | 590.0 | 350.0 | 1.69× faster |
| Output reuse: arccos | 8 × 3, float64 | 540.0 | 320.0 | 1.69× faster |
| in-place power | 1,024 elements | 1,200.0 | 700.0 | 1.71× faster |
| sin | 1,024 elements | 4,306.5 | 2,512.1 | 1.71× faster |
| Output reuse: power | 8 × 3, float64 | 1,070.0 | 620.0 | 1.73× faster |
| expm1 | 3 elements | 389.0 | 225.0 | 1.73× faster |
| Output reuse: tan | 8 × 3, float64 | 520.0 | 300.0 | 1.73× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,750.0 | 3,300.0 | 1.74× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,650.0 | 900.0 | 1.83× faster |
| sin out | 8 elements | 460.0 | 250.0 | 1.84× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 7,600.0 | 4,100.0 | 1.85× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 7,500.0 | 4,000.0 | 1.88× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,300.0 | 8,500.0 | 1.92× faster |
| integer pow | 1,024 elements, int64 | 2,178.7 | 1,128.0 | 1.93× faster |
| integer power | 1,024 elements, int64 | 2,183.9 | 1,128.9 | 1.93× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 7,200.0 | 3,700.0 | 1.95× faster |
| cos | 1,024 elements | 4,358.9 | 2,225.4 | 1.96× faster |
| log1p | 3 elements | 449.0 | 227.5 | 1.97× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,300.0 | 8,200.0 | 1.99× faster |
| sinh | 3 elements | 410.5 | 206.0 | 1.99× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 900.0 | 2.00× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| log10 | 3 elements | 439.0 | 219.5 | 2.00× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 15,050.0 | 7,500.0 | 2.01× faster |
| log2 | 3 elements | 451.0 | 219.0 | 2.06× faster |
| log | 3 elements | 443.0 | 215.0 | 2.06× faster |
| exp | 3 elements | 381.0 | 184.5 | 2.07× faster |
| integer operator.power | 1,024 elements, int64 | 2,303.5 | 1,112.8 | 2.07× faster |
| arcsin | 3 elements | 397.5 | 191.0 | 2.08× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 15,800.0 | 7,500.0 | 2.11× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 7,200.0 | 3,400.0 | 2.12× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,800.0 | 850.0 | 2.12× faster |
| arctan | 3 elements | 404.5 | 190.0 | 2.13× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 750.0 | 2.13× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| logical xor | 3 elements | 442.1 | 203.3 | 2.17× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,750.0 | 800.0 | 2.19× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 2,200.0 | 1,000.0 | 2.20× faster |
| logical or | 3 elements | 437.3 | 198.7 | 2.20× faster |
| Output reuse: isinf | 8 × 3, float64 | 430.0 | 195.0 | 2.21× faster |
| arcsinh | 3 elements | 416.0 | 185.0 | 2.25× faster |
| arctan2 | 3 elements | 472.0 | 209.7 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| integer power | 3 elements, int64 | 424.7 | 185.2 | 2.29× faster |
| integer pow | 3 elements, int64 | 426.4 | 185.5 | 2.30× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 830.0 | 360.0 | 2.31× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 17,500.0 | 7,400.0 | 2.36× faster |
| sin | 3 elements | 398.2 | 165.6 | 2.40× faster |
| tan | 3 elements | 404.8 | 168.2 | 2.41× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| squared distance | 1,024 elements | 1,908.6 | 780.5 | 2.45× faster |
| cos | 3 elements | 406.2 | 163.9 | 2.48× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| in-place power | 3 elements | 500.0 | 200.0 | 2.50× faster |
| arccos | 3 elements | 411.7 | 164.5 | 2.50× faster |
| logical and | 3 elements | 439.3 | 174.3 | 2.52× faster |
| tan | 1,024 elements | 6,455.8 | 2,524.4 | 2.56× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 18,600.0 | 7,200.0 | 2.58× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,980.0 | 1,150.0 | 2.59× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 17,150.0 | 6,600.0 | 2.60× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,100.0 | 800.0 | 2.62× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,500.0 | 6,900.0 | 2.68× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 700.0 | 2.71× faster |
| integer operator.power | 3 elements, int64 | 471.3 | 170.5 | 2.76× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 650.0 | 2.77× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 24,600.0 | 8,800.0 | 2.80× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 25,200.0 | 8,900.0 | 2.83× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 700.0 | 2.86× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,000.0 | 700.0 | 2.86× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 700.0 | 2.86× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 2,000.0 | 700.0 | 2.86× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 700.0 | 2.86× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 700.0 | 2.86× faster |
| logical not | 3 elements | 401.7 | 138.8 | 2.89× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 600.0 | 3.00× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,170.0 | 705.0 | 3.08× faster |
| arcsinh | 1,024 elements | 17,781.5 | 5,508.0 | 3.23× faster |
| arccos | 1,024 elements | 6,769.0 | 2,082.8 | 3.25× faster |
| distance | 1,024 elements | 2,803.7 | 856.0 | 3.28× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 27,850.0 | 8,270.0 | 3.37× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 25,800.0 | 7,650.0 | 3.37× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,700.0 | 800.0 | 3.38× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,550.0 | 1,900.0 | 3.45× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 27,150.0 | 7,600.0 | 3.57× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,510.0 | 1,210.0 | 3.73× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,270.0 | 800.0 | 5.34× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 53,950.0 | 8,400.0 | 6.42× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 55,800.0 | 8,300.0 | 6.72× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,710.0 | 240.0 | 7.12× faster |
| Output reuse: logical xor | 8 × 3, float64 | 2,170.0 | 270.0 | 8.04× faster |
| Output reuse: logical and | 8 × 3, float64 | 2,185.0 | 270.0 | 8.09× faster |
| Output reuse: logical or | 8 × 3, float64 | 2,160.0 | 230.0 | 9.39× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,820.0 | 190.0 | 9.58× faster |
| 2D vector distance | pre-existing rows | 2,027.0 | 153.5 | 13.21× faster |
| 3D vector distance | pre-existing rows | 2,078.3 | 155.8 | 13.34× faster |
| distance | 3 elements | 2,088.0 | 153.8 | 13.58× faster |
| squared distance | 3 elements | 1,346.5 | 87.2 | 15.44× faster |
| 3D vector squared distance | pre-existing rows | 1,384.2 | 87.1 | 15.89× faster |
| 2D vector squared distance | pre-existing rows | 1,395.4 | 84.4 | 16.53× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,820.0 | 240.0 | 20.08× faster |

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
