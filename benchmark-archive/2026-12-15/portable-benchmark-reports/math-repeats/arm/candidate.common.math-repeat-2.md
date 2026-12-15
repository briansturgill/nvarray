# nvarray common-path full benchmark (aarch64, linux)

**2026-12-15 13:44 MST** · **424 benchmark measurements** · **212 NumPy comparisons**

nvarray faster than NumPy: **212/212**
Median nvarray vs NumPy: **1.83× faster** · Average nvarray vs NumPy: **2.30× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| Output reuse: isinf | 512 × 3, float64 | 470.0 | 400.0 | 1.18× faster |
| logical and | 1,024 elements | 751.2 | 637.3 | 1.18× faster |
| exp | 1,024 elements | 3,253.5 | 2,696.0 | 1.21× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,600.0 | 9,580.0 | 1.21× faster |
| power | 1,024 elements | 6,803.1 | 5,529.3 | 1.23× faster |
| pow | 1,024 elements | 6,804.8 | 5,506.0 | 1.24× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,800.0 | 10,300.0 | 1.24× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| in-place power | 3 elements | 500.0 | 400.0 | 1.25× faster |
| Output reuse: tan | 512 × 3, float64 | 5,945.0 | 4,750.0 | 1.25× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,600.0 | 9,800.0 | 1.29× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| arctan | 1,024 elements | 3,474.0 | 2,642.5 | 1.31× faster |
| Output reuse: logical not | 512 × 3, float64 | 990.0 | 750.0 | 1.32× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| Output reuse: cos | 512 × 3, float64 | 5,520.0 | 4,080.0 | 1.35× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 950.0 | 700.0 | 1.36× faster |
| Output reuse: exp | 512 × 3, float64 | 4,850.0 | 3,570.0 | 1.36× faster |
| Output reuse: logical not | 8 × 3, float64 | 310.0 | 225.0 | 1.38× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 12,300.0 | 8,900.0 | 1.38× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,950.0 | 8,600.0 | 1.39× faster |
| Output reuse: log | 512 × 3, float64 | 5,565.0 | 3,950.0 | 1.41× faster |
| log | 1,024 elements | 3,706.0 | 2,607.0 | 1.42× faster |
| log2 | 1,024 elements | 3,672.5 | 2,581.0 | 1.42× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| in-place power | 1,024 elements | 1,000.0 | 700.0 | 1.43× faster |
| Output reuse: sin | 512 × 3, float64 | 6,145.0 | 4,270.0 | 1.44× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,230.0 | 3,630.0 | 1.44× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,560.0 | 3,770.0 | 1.47× faster |
| logical xor | 1,024 elements | 900.5 | 609.2 | 1.48× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,530.0 | 4,390.0 | 1.49× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| arcsin | 1,024 elements | 4,127.0 | 2,734.5 | 1.51× faster |
| sin out | 512 elements | 2,370.0 | 1,560.0 | 1.52× faster |
| Output reuse: power | 512 × 3, float64 | 10,650.0 | 6,935.0 | 1.54× faster |
| arctan2 | 1,024 elements | 8,550.0 | 5,564.3 | 1.54× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 650.0 | 1.54× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 650.0 | 1.54× faster |
| Output reuse: exp | 8 × 3, float64 | 370.0 | 240.0 | 1.54× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,800.0 | 1.56× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,800.0 | 1.56× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,270.0 | 790.0 | 1.61× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 800.0 | 1.62× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| Output reuse: log1p | 8 × 3, float64 | 410.0 | 250.0 | 1.64× faster |
| logical not | 1,024 elements | 708.0 | 431.4 | 1.64× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,700.0 | 1.65× faster |
| log1p | 1,024 elements | 4,973.5 | 3,016.5 | 1.65× faster |
| Output reuse: arctan | 8 × 3, float64 | 380.0 | 230.0 | 1.65× faster |
| Output reuse: log | 8 × 3, float64 | 405.0 | 245.0 | 1.65× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,250.0 | 750.0 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| Output reuse: log2 | 8 × 3, float64 | 400.0 | 240.0 | 1.67× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,550.0 | 1.68× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,600.0 | 1.69× faster |
| Output reuse: expm1 | 8 × 3, float64 | 390.0 | 230.0 | 1.70× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,770.0 | 3,980.0 | 1.70× faster |
| Output reuse: tan | 8 × 3, float64 | 400.0 | 235.0 | 1.70× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 630.0 | 370.0 | 1.70× faster |
| pow | 3 elements | 257.0 | 150.6 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| sin out | 8 elements | 330.0 | 190.0 | 1.74× faster |
| Output reuse: cos | 8 × 3, float64 | 400.0 | 230.0 | 1.74× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,550.0 | 1.74× faster |
| Output reuse: arcsin | 8 × 3, float64 | 410.0 | 235.0 | 1.74× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,720.0 | 4,420.0 | 1.75× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,600.0 | 1.75× faster |
| logical or | 1,024 elements | 746.2 | 417.0 | 1.79× faster |
| Output reuse: log10 | 8 × 3, float64 | 450.0 | 250.0 | 1.80× faster |
| exp | 3 elements | 239.5 | 133.0 | 1.80× faster |
| power | 3 elements | 271.0 | 150.4 | 1.80× faster |
| Output reuse: expm1 | 512 × 3, float64 | 6,140.0 | 3,390.0 | 1.81× faster |
| expm1 | 3 elements | 243.0 | 133.5 | 1.82× faster |
| Output reuse: isinf | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| log | 3 elements | 244.0 | 133.5 | 1.83× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| log2 | 3 elements | 241.0 | 131.0 | 1.84× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 650.0 | 1.85× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 650.0 | 1.85× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,500.0 | 1.87× faster |
| Output reuse: sin | 8 × 3, float64 | 420.0 | 225.0 | 1.87× faster |
| Output reuse: sinh | 8 × 3, float64 | 430.0 | 230.0 | 1.87× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,600.0 | 1.88× faster |
| expm1 | 1,024 elements | 3,835.5 | 2,042.0 | 1.88× faster |
| log10 | 3 elements | 247.5 | 131.0 | 1.89× faster |
| arctan | 3 elements | 242.0 | 128.0 | 1.89× faster |
| arcsin | 3 elements | 244.0 | 129.0 | 1.89× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,250.0 | 1,700.0 | 1.91× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,800.0 | 5,100.0 | 1.92× faster |
| log10 | 1,024 elements | 5,297.0 | 2,754.5 | 1.92× faster |
| log1p | 3 elements | 251.0 | 130.5 | 1.92× faster |
| logical xor | 3 elements | 243.2 | 125.0 | 1.95× faster |
| Output reuse: arccos | 8 × 3, float64 | 410.0 | 210.0 | 1.95× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 470.0 | 240.0 | 1.96× faster |
| integer power | 1,024 elements, int64 | 1,491.3 | 760.9 | 1.96× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,905.0 | 970.0 | 1.96× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 10,050.0 | 5,100.0 | 1.97× faster |
| integer pow | 1,024 elements, int64 | 1,588.6 | 799.6 | 1.99× faster |
| logical and | 3 elements | 244.9 | 123.1 | 1.99× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| sinh | 3 elements | 258.0 | 128.0 | 2.02× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,970.0 | 3,920.0 | 2.03× faster |
| arcsinh | 3 elements | 264.0 | 129.5 | 2.04× faster |
| Output reuse: power | 8 × 3, float64 | 620.0 | 300.0 | 2.07× faster |
| arctan2 | 3 elements | 256.0 | 122.7 | 2.09× faster |
| integer operator.power | 1,024 elements, int64 | 1,588.5 | 760.3 | 2.09× faster |
| logical or | 3 elements | 259.6 | 124.1 | 2.09× faster |
| integer pow | 3 elements, int64 | 245.8 | 117.0 | 2.10× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 1,800.0 | 2.11× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 10,050.0 | 4,700.0 | 2.14× faster |
| tan | 3 elements | 219.4 | 102.4 | 2.14× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 10,200.0 | 4,700.0 | 2.17× faster |
| integer power | 3 elements, int64 | 239.7 | 110.3 | 2.17× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,850.0 | 1,700.0 | 2.26× faster |
| sin | 3 elements | 231.1 | 101.9 | 2.27× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 5,300.0 | 2.28× faster |
| cos | 3 elements | 232.8 | 101.5 | 2.29× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,700.0 | 2.29× faster |
| arccos | 3 elements | 231.2 | 100.6 | 2.30× faster |
| logical not | 3 elements | 217.2 | 94.2 | 2.31× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 12,300.0 | 5,300.0 | 2.32× faster |
| integer operator.power | 3 elements, int64 | 273.9 | 118.0 | 2.32× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| arcsinh | 1,024 elements | 6,888.0 | 2,829.5 | 2.43× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 1,550.0 | 2.45× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,300.0 | 5,000.0 | 2.46× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 14,100.0 | 5,700.0 | 2.47× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,800.0 | 5,150.0 | 2.49× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 14,300.0 | 5,700.0 | 2.51× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,280.0 | 500.0 | 2.56× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 4,300.0 | 2.58× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 11,350.0 | 4,300.0 | 2.64× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 4,200.0 | 2.64× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 11,095.0 | 4,180.0 | 2.65× faster |
| sinh | 1,024 elements | 6,457.5 | 2,420.0 | 2.67× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 11,300.0 | 4,200.0 | 2.69× faster |
| sin | 1,024 elements | 3,941.0 | 1,456.3 | 2.71× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,300.0 | 4,500.0 | 2.73× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 15,500.0 | 5,600.0 | 2.77× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 12,200.0 | 4,400.0 | 2.77× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,645.0 | 580.0 | 2.84× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 16,000.0 | 5,600.0 | 2.86× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,420.0 | 840.0 | 2.88× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 4,000.0 | 2.92× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 12,000.0 | 4,100.0 | 2.93× faster |
| squared distance | 1,024 elements | 1,333.2 | 452.6 | 2.95× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,000.0 | 4,400.0 | 2.95× faster |
| Output reuse: sinh | 512 × 3, float64 | 10,265.0 | 3,470.0 | 2.96× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,800.0 | 4,300.0 | 2.98× faster |
| tan | 1,024 elements | 4,408.0 | 1,463.9 | 3.01× faster |
| arccos | 1,024 elements | 4,345.5 | 1,323.8 | 3.28× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,300.0 | 3.31× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,220.0 | 650.0 | 3.42× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 1,300.0 | 3.46× faster |
| cos | 1,024 elements | 4,274.2 | 1,224.2 | 3.49× faster |
| distance | 1,024 elements | 1,760.4 | 496.2 | 3.55× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 17,200.0 | 4,500.0 | 3.82× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 17,200.0 | 4,200.0 | 4.10× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 20,100.0 | 4,800.0 | 4.19× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 20,400.0 | 4,800.0 | 4.25× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,070.0 | 220.0 | 4.86× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 21,800.0 | 4,400.0 | 4.95× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,200.0 | 4,400.0 | 5.05× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,070.0 | 210.0 | 5.10× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,085.0 | 210.0 | 5.17× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,080.0 | 200.0 | 5.40× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,140.0 | 180.0 | 6.33× faster |
| 2D vector squared distance | pre-existing rows | 607.5 | 76.8 | 7.91× faster |
| squared distance | 3 elements | 611.8 | 75.9 | 8.06× faster |
| 3D vector squared distance | pre-existing rows | 635.1 | 76.6 | 8.29× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,910.0 | 220.0 | 8.68× faster |
| 2D vector distance | pre-existing rows | 1,035.4 | 102.1 | 10.14× faster |
| 3D vector distance | pre-existing rows | 1,036.5 | 102.2 | 10.14× faster |
| distance | 3 elements | 1,045.3 | 102.0 | 10.25× faster |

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
