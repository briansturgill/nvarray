# nvarray full benchmark (arm64, windows)

**2026-12-15 13:42 Mountain Standard Time** · **424 benchmark measurements** · **212 NumPy comparisons**

nvarray faster than NumPy: **211/212**
Median nvarray vs NumPy: **1.93× faster** · Average nvarray vs NumPy: **2.39× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| 2D logical xor with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 2,000.0 | 2,200.0 | 1.10× slower |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 550.0 | 1.09× faster |
| Output reuse: isinf | 512 × 3, float64 | 440.0 | 400.0 | 1.10× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.0 | 450.0 | 1.11× faster |
| exp | 1,024 elements | 2,296.5 | 2,037.0 | 1.13× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,000.0 | 1,700.0 | 1.18× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,500.0 | 7,700.0 | 1.23× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,700.0 | 1.24× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| pow | 3 elements | 267.3 | 207.4 | 1.29× faster |
| power | 3 elements | 268.3 | 207.5 | 1.29× faster |
| Output reuse: power | 512 × 3, float64 | 10,130.0 | 7,680.0 | 1.32× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,400.0 | 7,100.0 | 1.32× faster |
| Output reuse: exp | 512 × 3, float64 | 3,240.0 | 2,410.0 | 1.34× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 2,000.0 | 1.35× faster |
| Output reuse: logical not | 512 × 3, float64 | 840.0 | 620.0 | 1.35× faster |
| log | 1,024 elements | 3,153.5 | 2,324.0 | 1.36× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,600.0 | 1.38× faster |
| Output reuse: exp | 8 × 3, float64 | 290.0 | 210.0 | 1.38× faster |
| log2 | 1,024 elements | 3,115.5 | 2,242.5 | 1.39× faster |
| Output reuse: log | 512 × 3, float64 | 4,530.0 | 3,240.0 | 1.40× faster |
| Output reuse: cos | 512 × 3, float64 | 4,180.0 | 2,970.0 | 1.41× faster |
| Output reuse: log | 8 × 3, float64 | 310.0 | 220.0 | 1.41× faster |
| Output reuse: log2 | 8 × 3, float64 | 310.0 | 220.0 | 1.41× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,495.0 | 3,880.0 | 1.42× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,400.0 | 5,900.0 | 1.42× faster |
| Output reuse: logical not | 8 × 3, float64 | 260.0 | 180.0 | 1.44× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,495.0 | 3,110.0 | 1.45× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,500.0 | 4,450.0 | 1.46× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,200.0 | 5,600.0 | 1.46× faster |
| arctan | 1,024 elements | 3,584.5 | 2,435.5 | 1.47× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,170.0 | 4,180.0 | 1.48× faster |
| Output reuse: sin | 512 × 3, float64 | 4,530.0 | 3,050.0 | 1.49× faster |
| Output reuse: tan | 512 × 3, float64 | 4,580.0 | 3,080.0 | 1.49× faster |
| power | 1,024 elements | 6,840.1 | 4,598.0 | 1.49× faster |
| pow | 1,024 elements | 6,840.1 | 4,589.4 | 1.49× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,370.0 | 2,930.0 | 1.49× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,280.0 | 1,510.0 | 1.51× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,700.0 | 4,400.0 | 1.52× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,700.0 | 1.53× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,300.0 | 6,000.0 | 1.55× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 450.0 | 1.56× faster |
| arcsin | 1,024 elements | 4,220.0 | 2,694.5 | 1.57× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,400.0 | 1.57× faster |
| Output reuse: arctan | 8 × 3, float64 | 330.0 | 210.0 | 1.57× faster |
| expm1 | 1,024 elements | 2,971.0 | 1,875.5 | 1.58× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,200.0 | 3,270.0 | 1.59× faster |
| Output reuse: log10 | 8 × 3, float64 | 350.0 | 220.0 | 1.59× faster |
| Output reuse: arcsin | 8 × 3, float64 | 350.0 | 220.0 | 1.59× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 5,700.0 | 1.60× faster |
| cos | 1,024 elements | 2,843.6 | 1,779.5 | 1.60× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 500.0 | 1.60× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| Output reuse: expm1 | 8 × 3, float64 | 320.0 | 200.0 | 1.60× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 2,200.0 | 1.64× faster |
| Output reuse: log1p | 8 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| Output reuse: cos | 8 × 3, float64 | 300.0 | 180.0 | 1.67× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,600.0 | 1.69× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 850.0 | 500.0 | 1.70× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 850.0 | 500.0 | 1.70× faster |
| logical not | 1,024 elements | 676.0 | 397.2 | 1.70× faster |
| Output reuse: sinh | 8 × 3, float64 | 360.0 | 210.0 | 1.71× faster |
| tan | 1,024 elements | 3,712.9 | 2,148.6 | 1.73× faster |
| expm1 | 3 elements | 259.5 | 150.0 | 1.73× faster |
| exp | 3 elements | 253.5 | 145.5 | 1.74× faster |
| arctan | 3 elements | 258.5 | 148.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| arcsin | 3 elements | 260.0 | 148.0 | 1.76× faster |
| Output reuse: power | 8 × 3, float64 | 545.0 | 310.0 | 1.76× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,300.0 | 4,700.0 | 1.77× faster |
| integer power | 3 elements, int64 | 246.7 | 139.5 | 1.77× faster |
| sinh | 3 elements | 262.0 | 148.0 | 1.77× faster |
| integer pow | 3 elements, int64 | 247.9 | 139.2 | 1.78× faster |
| arcsinh | 3 elements | 261.5 | 146.5 | 1.78× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| log1p | 1,024 elements | 4,864.0 | 2,721.0 | 1.79× faster |
| logical xor | 3 elements | 249.1 | 139.3 | 1.79× faster |
| log2 | 3 elements | 260.5 | 145.5 | 1.79× faster |
| log10 | 3 elements | 259.0 | 144.5 | 1.79× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| logical or | 3 elements | 251.8 | 139.5 | 1.81× faster |
| log1p | 3 elements | 268.5 | 148.5 | 1.81× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,500.0 | 4,700.0 | 1.81× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,070.0 | 3,840.0 | 1.84× faster |
| log | 3 elements | 267.5 | 144.0 | 1.86× faster |
| sin out | 8 elements | 280.0 | 150.0 | 1.87× faster |
| Output reuse: sin | 8 × 3, float64 | 320.0 | 170.0 | 1.88× faster |
| logical and | 3 elements | 252.5 | 132.3 | 1.91× faster |
| log10 | 1,024 elements | 4,714.0 | 2,459.0 | 1.92× faster |
| Output reuse: tan | 8 × 3, float64 | 330.0 | 170.0 | 1.94× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 410.0 | 210.0 | 1.95× faster |
| logical and | 1,024 elements | 1,007.5 | 513.8 | 1.96× faster |
| arctan2 | 1,024 elements | 8,668.1 | 4,380.6 | 1.98× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 5,700.0 | 1.98× faster |
| sinh | 1,024 elements | 4,936.0 | 2,480.0 | 1.99× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,350.0 | 5,700.0 | 1.99× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 799.9 | 400.0 | 2.00× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 350.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,500.0 | 5,750.0 | 2.00× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| Output reuse: arccos | 8 × 3, float64 | 340.0 | 170.0 | 2.00× faster |
| Output reuse: isinf | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| integer power | 1,024 elements, int64 | 1,304.3 | 649.4 | 2.01× faster |
| integer pow | 1,024 elements, int64 | 1,303.8 | 649.1 | 2.01× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,450.0 | 1,700.0 | 2.03× faster |
| sin out | 512 elements | 2,730.0 | 1,330.0 | 2.05× faster |
| integer operator.power | 1,024 elements, int64 | 1,325.2 | 636.1 | 2.08× faster |
| integer operator.power | 3 elements, int64 | 262.0 | 125.4 | 2.09× faster |
| cos | 3 elements | 232.6 | 110.5 | 2.10× faster |
| arctan2 | 3 elements | 269.1 | 127.8 | 2.11× faster |
| arccos | 3 elements | 237.3 | 112.4 | 2.11× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,700.0 | 2.12× faster |
| sin | 3 elements | 236.5 | 111.3 | 2.12× faster |
| tan | 3 elements | 236.0 | 109.3 | 2.16× faster |
| Output reuse: log10 | 512 × 3, float64 | 6,840.0 | 3,140.0 | 2.18× faster |
| logical not | 3 elements | 236.0 | 106.0 | 2.23× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| sin | 1,024 elements | 4,111.0 | 1,819.8 | 2.26× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 3,900.0 | 2.28× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,150.0 | 6,200.0 | 2.28× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 350.0 | 2.29× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 350.0 | 2.29× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 350.0 | 2.29× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,300.0 | 6,200.0 | 2.31× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,000.0 | 3,900.0 | 2.31× faster |
| Output reuse: sinh | 512 × 3, float64 | 7,160.0 | 3,100.0 | 2.31× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,100.0 | 3,900.0 | 2.33× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 560.0 | 240.0 | 2.33× faster |
| arcsinh | 1,024 elements | 6,722.5 | 2,852.0 | 2.36× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 950.0 | 400.0 | 2.38× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,200.0 | 3,850.0 | 2.39× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 9,815.0 | 3,790.0 | 2.59× faster |
| logical or | 1,024 elements | 1,013.0 | 390.6 | 2.59× faster |
| logical xor | 1,024 elements | 918.6 | 352.6 | 2.61× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 4,200.0 | 2.64× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| in-place power | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,500.0 | 4,250.0 | 2.71× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,100.0 | 400.0 | 2.75× faster |
| squared distance | 1,024 elements | 1,362.7 | 478.9 | 2.85× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,200.0 | 4,200.0 | 2.90× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,300.0 | 4,200.0 | 2.93× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,690.0 | 570.0 | 2.96× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| in-place power | 3 elements | 300.0 | 100.0 | 3.00× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,365.0 | 770.0 | 3.07× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,450.0 | 1,100.0 | 3.14× faster |
| arccos | 1,024 elements | 4,212.4 | 1,317.4 | 3.20× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 4,500.0 | 3.27× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15,000.0 | 4,500.0 | 3.33× faster |
| distance | 1,024 elements | 1,796.7 | 515.0 | 3.49× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,100.0 | 2,600.0 | 3.50× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 13,500.0 | 3,850.0 | 3.51× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 13,700.0 | 3,900.0 | 3.51× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,300.0 | 2,600.0 | 3.58× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 2,600.0 | 3.73× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,610.0 | 430.0 | 3.74× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 9,900.0 | 2,600.0 | 3.81× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,310.0 | 340.0 | 3.85× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,225.0 | 550.0 | 4.05× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 20,200.0 | 4,400.0 | 4.59× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,000.0 | 4,100.0 | 4.88× faster |
| Output reuse: logical and | 8 × 3, float64 | 985.0 | 180.0 | 5.47× faster |
| Output reuse: logical xor | 8 × 3, float64 | 920.0 | 160.0 | 5.75× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,040.0 | 180.0 | 5.78× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,010.0 | 160.0 | 6.31× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,060.0 | 130.0 | 8.15× faster |
| 3D vector squared distance | pre-existing rows | 674.2 | 75.2 | 8.97× faster |
| squared distance | 3 elements | 679.0 | 75.2 | 9.03× faster |
| 2D vector squared distance | pre-existing rows | 671.0 | 72.4 | 9.27× faster |
| 3D vector distance | pre-existing rows | 1,082.6 | 113.6 | 9.53× faster |
| distance | 3 elements | 1,082.1 | 112.9 | 9.58× faster |
| 2D vector distance | pre-existing rows | 1,089.4 | 112.2 | 9.71× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,500.0 | 170.0 | 14.71× faster |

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
