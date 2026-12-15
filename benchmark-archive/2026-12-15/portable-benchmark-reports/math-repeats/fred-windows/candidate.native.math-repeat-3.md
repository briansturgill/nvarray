# nvarray full benchmark (arm64, windows)

**2026-12-15 13:42 Mountain Standard Time** · **424 benchmark measurements** · **212 NumPy comparisons**

nvarray faster than NumPy: **211/212**
Median nvarray vs NumPy: **1.94× faster** · Average nvarray vs NumPy: **2.48× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| 2D logical xor with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 2,100.0 | 2,150.0 | 1.02× slower |
| Output reuse: isinf | 512 × 3, float64 | 440.0 | 400.0 | 1.10× faster |
| exp | 1,024 elements | 2,303.5 | 2,052.0 | 1.12× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,800.0 | 1.17× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,050.0 | 1,700.0 | 1.21× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,500.0 | 7,400.0 | 1.28× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 2,100.0 | 1.29× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 7,200.0 | 1.29× faster |
| power | 3 elements | 272.5 | 208.5 | 1.31× faster |
| pow | 3 elements | 271.8 | 207.8 | 1.31× faster |
| Output reuse: power | 512 × 3, float64 | 10,130.0 | 7,690.0 | 1.32× faster |
| Output reuse: exp | 512 × 3, float64 | 3,240.0 | 2,410.0 | 1.34× faster |
| log | 1,024 elements | 3,163.5 | 2,325.5 | 1.36× faster |
| Output reuse: logical not | 512 × 3, float64 | 830.0 | 610.0 | 1.36× faster |
| log2 | 1,024 elements | 3,120.5 | 2,281.0 | 1.37× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,600.0 | 1.38× faster |
| Output reuse: logical not | 8 × 3, float64 | 250.0 | 180.0 | 1.39× faster |
| Output reuse: log | 512 × 3, float64 | 4,535.0 | 3,250.0 | 1.40× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| Output reuse: cos | 512 × 3, float64 | 4,190.0 | 2,980.0 | 1.41× faster |
| Output reuse: log | 8 × 3, float64 | 310.0 | 220.0 | 1.41× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,500.0 | 3,890.0 | 1.41× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.0 | 350.0 | 1.43× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,500.0 | 5,900.0 | 1.44× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,490.0 | 3,115.0 | 1.44× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,500.0 | 4,500.0 | 1.44× faster |
| Output reuse: exp | 8 × 3, float64 | 290.0 | 200.0 | 1.45× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,170.0 | 4,190.0 | 1.47× faster |
| arctan | 1,024 elements | 3,583.0 | 2,430.5 | 1.47× faster |
| Output reuse: log2 | 8 × 3, float64 | 310.0 | 210.0 | 1.48× faster |
| Output reuse: tan | 512 × 3, float64 | 4,580.0 | 3,090.0 | 1.48× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,370.0 | 2,940.0 | 1.49× faster |
| Output reuse: sin | 512 × 3, float64 | 4,535.0 | 3,050.0 | 1.49× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,700.0 | 4,500.0 | 1.49× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,200.0 | 5,500.0 | 1.49× faster |
| power | 1,024 elements | 6,844.6 | 4,568.2 | 1.50× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 450.0 | 300.0 | 1.50× faster |
| in-place power | 3 elements | 300.0 | 200.0 | 1.50× faster |
| pow | 1,024 elements | 6,851.7 | 4,545.5 | 1.51× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,700.0 | 1.53× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,310.0 | 1,510.0 | 1.53× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 700.0 | 450.0 | 1.56× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,350.0 | 6,000.0 | 1.56× faster |
| arcsin | 1,024 elements | 4,222.5 | 2,699.0 | 1.56× faster |
| Output reuse: log1p | 8 × 3, float64 | 360.0 | 230.0 | 1.57× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,400.0 | 1.57× faster |
| Output reuse: arctan | 8 × 3, float64 | 330.0 | 210.0 | 1.57× faster |
| expm1 | 1,024 elements | 2,957.0 | 1,875.0 | 1.58× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,200.0 | 3,290.0 | 1.58× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 5,700.0 | 1.60× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| Output reuse: expm1 | 8 × 3, float64 | 320.0 | 200.0 | 1.60× faster |
| Output reuse: log10 | 8 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| Output reuse: arcsin | 8 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| Output reuse: cos | 8 × 3, float64 | 300.0 | 180.0 | 1.67× faster |
| exp | 3 elements | 249.0 | 147.0 | 1.69× faster |
| logical not | 1,024 elements | 678.0 | 397.1 | 1.71× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 2,100.0 | 1.71× faster |
| Output reuse: sinh | 8 × 3, float64 | 360.0 | 210.0 | 1.71× faster |
| arctan | 3 elements | 258.0 | 148.5 | 1.74× faster |
| arcsin | 3 elements | 257.5 | 147.5 | 1.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 699.9 | 400.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,400.0 | 4,800.0 | 1.75× faster |
| log1p | 1,024 elements | 4,856.0 | 2,769.0 | 1.75× faster |
| expm1 | 3 elements | 263.5 | 150.0 | 1.76× faster |
| integer pow | 3 elements, int64 | 248.1 | 140.6 | 1.76× faster |
| log1p | 3 elements | 264.0 | 149.5 | 1.77× faster |
| sinh | 3 elements | 265.0 | 150.0 | 1.77× faster |
| log2 | 3 elements | 259.5 | 146.0 | 1.78× faster |
| integer power | 3 elements, int64 | 249.5 | 139.8 | 1.78× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 900.0 | 500.0 | 1.80× faster |
| logical xor | 3 elements | 252.8 | 139.5 | 1.81× faster |
| log | 3 elements | 261.0 | 144.0 | 1.81× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 550.0 | 300.0 | 1.83× faster |
| Output reuse: power | 8 × 3, float64 | 550.0 | 300.0 | 1.83× faster |
| log10 | 3 elements | 268.0 | 146.0 | 1.84× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,070.0 | 3,845.0 | 1.84× faster |
| logical or | 3 elements | 256.5 | 139.0 | 1.85× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 750.0 | 400.0 | 1.88× faster |
| arcsinh | 3 elements | 275.5 | 146.0 | 1.89× faster |
| Output reuse: arccos | 8 × 3, float64 | 340.0 | 180.0 | 1.89× faster |
| log10 | 1,024 elements | 4,709.0 | 2,462.5 | 1.91× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 405.0 | 210.0 | 1.93× faster |
| sin out | 8 elements | 290.0 | 150.0 | 1.93× faster |
| Output reuse: sin | 8 × 3, float64 | 330.0 | 170.0 | 1.94× faster |
| Output reuse: tan | 8 × 3, float64 | 330.0 | 170.0 | 1.94× faster |
| logical and | 3 elements | 256.8 | 130.9 | 1.96× faster |
| sinh | 1,024 elements | 4,927.5 | 2,494.5 | 1.98× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 5,700.0 | 1.98× faster |
| logical and | 1,024 elements | 1,020.2 | 514.0 | 1.98× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,350.0 | 5,690.0 | 1.99× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| Output reuse: isinf | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| integer power | 1,024 elements, int64 | 1,308.7 | 649.4 | 2.02× faster |
| integer pow | 1,024 elements, int64 | 1,309.8 | 649.5 | 2.02× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,500.0 | 5,700.0 | 2.02× faster |
| sin out | 512 elements | 2,740.0 | 1,350.0 | 2.03× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,700.0 | 2.06× faster |
| integer operator.power | 3 elements, int64 | 261.8 | 125.7 | 2.08× faster |
| integer operator.power | 1,024 elements, int64 | 1,326.1 | 635.4 | 2.09× faster |
| Output reuse: log10 | 512 × 3, float64 | 6,835.0 | 3,260.0 | 2.10× faster |
| arccos | 3 elements | 238.3 | 111.8 | 2.13× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,200.0 | 4,300.0 | 2.14× faster |
| sin | 3 elements | 238.7 | 111.2 | 2.15× faster |
| logical not | 3 elements | 232.6 | 106.5 | 2.18× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,850.0 | 4,000.0 | 2.21× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 3,950.0 | 2.25× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,100.0 | 6,200.0 | 2.27× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,100.0 | 4,000.0 | 2.27× faster |
| arctan2 | 3 elements | 293.1 | 128.6 | 2.28× faster |
| sin | 1,024 elements | 4,117.2 | 1,805.6 | 2.28× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 350.0 | 2.29× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 350.0 | 2.29× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 350.0 | 2.29× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,200.0 | 6,200.0 | 2.29× faster |
| Output reuse: sinh | 512 × 3, float64 | 7,170.0 | 3,100.0 | 2.31× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,250.0 | 1,400.0 | 2.32× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 560.0 | 240.0 | 2.33× faster |
| arcsinh | 1,024 elements | 6,716.5 | 2,866.0 | 2.34× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| tan | 3 elements | 258.4 | 109.2 | 2.37× faster |
| cos | 3 elements | 263.9 | 110.6 | 2.39× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,800.0 | 4,700.0 | 2.51× faster |
| logical or | 1,024 elements | 1,020.3 | 397.7 | 2.57× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 9,820.0 | 3,795.0 | 2.59× faster |
| logical xor | 1,024 elements | 924.6 | 353.5 | 2.62× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 4,200.0 | 2.64× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| in-place power | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,500.0 | 4,200.0 | 2.74× faster |
| squared distance | 1,024 elements | 1,371.2 | 477.6 | 2.87× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,150.0 | 4,200.0 | 2.89× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,300.0 | 4,200.0 | 2.93× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,670.0 | 560.0 | 2.98× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,200.0 | 400.0 | 3.00× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,400.0 | 780.0 | 3.08× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,800.0 | 4,500.0 | 3.29× faster |
| arccos | 1,024 elements | 4,374.2 | 1,321.2 | 3.31× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15,000.0 | 4,500.0 | 3.33× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 13,500.0 | 3,950.0 | 3.42× faster |
| distance | 1,024 elements | 1,805.9 | 514.4 | 3.51× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 2,600.0 | 3.54× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 13,800.0 | 3,900.0 | 3.54× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,300.0 | 2,600.0 | 3.58× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 2,600.0 | 3.73× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,630.0 | 430.0 | 3.79× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 10,000.0 | 2,600.0 | 3.85× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,280.0 | 330.0 | 3.88× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,225.0 | 550.0 | 4.05× faster |
| arctan2 | 1,024 elements | 19,411.0 | 4,381.1 | 4.43× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 20,250.0 | 4,400.0 | 4.60× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,000.0 | 4,100.0 | 4.88× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,030.0 | 180.0 | 5.72× faster |
| Output reuse: logical xor | 8 × 3, float64 | 930.0 | 160.0 | 5.81× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,050.0 | 170.0 | 6.18× faster |
| Output reuse: logical or | 8 × 3, float64 | 995.0 | 160.0 | 6.22× faster |
| tan | 1,024 elements | 15,370.0 | 2,151.2 | 7.14× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,055.0 | 130.0 | 8.12× faster |
| cos | 1,024 elements | 15,329.0 | 1,781.3 | 8.61× faster |
| squared distance | 3 elements | 665.5 | 75.3 | 8.84× faster |
| 3D vector squared distance | pre-existing rows | 682.0 | 75.3 | 9.06× faster |
| 2D vector squared distance | pre-existing rows | 676.6 | 72.0 | 9.40× faster |
| 3D vector distance | pre-existing rows | 1,091.4 | 113.0 | 9.66× faster |
| distance | 3 elements | 1,109.6 | 112.9 | 9.83× faster |
| 2D vector distance | pre-existing rows | 1,100.3 | 111.8 | 9.84× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,510.0 | 170.0 | 14.76× faster |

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
