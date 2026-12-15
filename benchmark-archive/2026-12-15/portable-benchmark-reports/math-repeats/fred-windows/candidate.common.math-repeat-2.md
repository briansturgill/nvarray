# nvarray common-path full benchmark (arm64, windows)

**2026-12-15 13:42 Mountain Standard Time** · **424 benchmark measurements** · **212 NumPy comparisons**

nvarray faster than NumPy: **202/212**
Median nvarray vs NumPy: **1.88× faster** · Average nvarray vs NumPy: **2.33× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 440.0 | 980.0 | 2.23× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 840.0 | 1,250.0 | 1.49× slower |
| logical xor **NumPy wins** | 1,024 elements | 918.6 | 1,323.6 | 1.44× slower |
| logical and **NumPy wins** | 1,024 elements | 1,014.2 | 1,355.5 | 1.34× slower |
| logical not **NumPy wins** | 1,024 elements | 676.1 | 815.9 | 1.21× slower |
| 2D logical xor with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 2,000.0 | 2,200.0 | 1.10× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 9,300.0 | 9,700.0 | 1.04× slower |
| logical or **NumPy wins** | 1,024 elements | 1,009.6 | 1,037.1 | 1.03× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 9,150.0 | 9,250.0 | 1.01× slower |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 600.0 | same speed |
| Output reuse: tan | 512 × 3, float64 | 4,580.0 | 4,470.0 | 1.02× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 10,000.0 | 9,600.0 | 1.04× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,630.0 | 1,560.0 | 1.04× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,650.0 | 9,200.0 | 1.05× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,000.0 | 1,700.0 | 1.18× faster |
| power | 1,024 elements | 6,837.8 | 5,788.2 | 1.18× faster |
| pow | 1,024 elements | 6,850.3 | 5,786.4 | 1.18× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| Output reuse: cos | 512 × 3, float64 | 4,180.0 | 3,450.0 | 1.21× faster |
| exp | 1,024 elements | 2,302.0 | 1,879.5 | 1.22× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,700.0 | 1.24× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| Output reuse: sin | 512 × 3, float64 | 4,530.0 | 3,620.0 | 1.25× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 2,100.0 | 1.29× faster |
| pow | 3 elements | 271.4 | 204.7 | 1.33× faster |
| power | 3 elements | 271.9 | 202.9 | 1.34× faster |
| log | 1,024 elements | 3,138.0 | 2,333.5 | 1.34× faster |
| Output reuse: log | 8 × 3, float64 | 310.0 | 230.0 | 1.35× faster |
| Output reuse: logical not | 8 × 3, float64 | 260.0 | 190.0 | 1.37× faster |
| log2 | 1,024 elements | 3,119.0 | 2,250.5 | 1.39× faster |
| Output reuse: log | 512 × 3, float64 | 4,535.0 | 3,250.0 | 1.40× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,350.0 | 8,100.0 | 1.40× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,550.0 | 1.42× faster |
| Output reuse: exp | 512 × 3, float64 | 3,240.0 | 2,280.0 | 1.42× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 350.0 | 1.43× faster |
| Output reuse: log2 | 8 × 3, float64 | 310.0 | 215.0 | 1.44× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,490.0 | 3,100.0 | 1.45× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,400.0 | 4,400.0 | 1.45× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,380.0 | 2,980.0 | 1.47× faster |
| Output reuse: power | 512 × 3, float64 | 10,140.0 | 6,865.0 | 1.48× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,700.0 | 4,500.0 | 1.49× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| in-place power | 3 elements | 300.0 | 200.0 | 1.50× faster |
| Output reuse: exp | 8 × 3, float64 | 300.0 | 200.0 | 1.50× faster |
| arctan | 1,024 elements | 3,587.0 | 2,387.5 | 1.50× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,300.0 | 1,510.0 | 1.52× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,700.0 | 1.53× faster |
| Output reuse: log1p | 8 × 3, float64 | 360.0 | 235.0 | 1.53× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,750.0 | 1.54× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 450.0 | 1.56× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 550.0 | 350.0 | 1.57× faster |
| Output reuse: arctan | 8 × 3, float64 | 330.0 | 210.0 | 1.57× faster |
| Output reuse: expm1 | 8 × 3, float64 | 315.0 | 200.0 | 1.58× faster |
| Output reuse: log10 | 8 × 3, float64 | 350.0 | 220.0 | 1.59× faster |
| expm1 | 1,024 elements | 3,007.5 | 1,880.5 | 1.60× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 500.0 | 1.60× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,650.0 | 1,030.0 | 1.60× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,190.0 | 3,230.0 | 1.61× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,500.0 | 3,390.0 | 1.62× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 400.0 | 1.62× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,170.0 | 3,790.0 | 1.63× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 2,100.0 | 1.67× faster |
| Output reuse: cos | 8 × 3, float64 | 300.0 | 180.0 | 1.67× faster |
| Output reuse: arcsin | 8 × 3, float64 | 350.0 | 210.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 850.0 | 500.0 | 1.70× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 2,100.0 | 1.71× faster |
| Output reuse: sinh | 8 × 3, float64 | 360.0 | 210.0 | 1.71× faster |
| arcsin | 1,024 elements | 4,219.5 | 2,432.0 | 1.73× faster |
| Output reuse: tan | 8 × 3, float64 | 340.0 | 195.0 | 1.74× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| log2 | 3 elements | 253.0 | 144.5 | 1.75× faster |
| arctan | 3 elements | 255.5 | 144.5 | 1.77× faster |
| logical xor | 3 elements | 248.8 | 139.9 | 1.78× faster |
| log1p | 1,024 elements | 4,858.0 | 2,720.5 | 1.79× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,400.0 | 4,700.0 | 1.79× faster |
| exp | 3 elements | 256.0 | 142.5 | 1.80× faster |
| arcsin | 3 elements | 256.0 | 142.5 | 1.80× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 899.9 | 500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 900.0 | 500.0 | 1.80× faster |
| expm1 | 3 elements | 262.0 | 145.5 | 1.80× faster |
| integer pow | 3 elements, int64 | 248.4 | 137.7 | 1.80× faster |
| log1p | 3 elements | 268.5 | 148.5 | 1.81× faster |
| arcsinh | 3 elements | 264.5 | 145.5 | 1.82× faster |
| log10 | 3 elements | 263.5 | 144.5 | 1.82× faster |
| integer power | 3 elements, int64 | 251.3 | 137.8 | 1.82× faster |
| logical or | 3 elements | 255.0 | 139.3 | 1.83× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,075.0 | 3,860.0 | 1.83× faster |
| Output reuse: sin | 8 × 3, float64 | 330.0 | 180.0 | 1.83× faster |
| log | 3 elements | 259.0 | 141.0 | 1.84× faster |
| sinh | 3 elements | 269.0 | 145.5 | 1.85× faster |
| log10 | 1,024 elements | 4,715.5 | 2,528.5 | 1.86× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 400.0 | 210.0 | 1.90× faster |
| Output reuse: isinf | 8 × 3, float64 | 260.0 | 135.0 | 1.93× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| sin out | 512 elements | 2,740.0 | 1,420.0 | 1.93× faster |
| Output reuse: power | 8 × 3, float64 | 550.0 | 280.0 | 1.96× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 570.0 | 290.0 | 1.97× faster |
| arctan2 | 1,024 elements | 8,663.8 | 4,384.6 | 1.98× faster |
| logical and | 3 elements | 255.7 | 129.4 | 1.98× faster |
| integer pow | 1,024 elements, int64 | 1,299.9 | 650.4 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 699.9 | 350.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 350.0 | 2.00× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| Output reuse: arccos | 8 × 3, float64 | 340.0 | 170.0 | 2.00× faster |
| sinh | 1,024 elements | 4,931.5 | 2,455.0 | 2.01× faster |
| integer power | 1,024 elements, int64 | 1,308.7 | 650.1 | 2.01× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,200.0 | 4,500.0 | 2.04× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 5,500.0 | 2.05× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,700.0 | 2.06× faster |
| sin out | 8 elements | 290.0 | 140.0 | 2.07× faster |
| integer operator.power | 1,024 elements, int64 | 1,319.6 | 633.1 | 2.08× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,500.0 | 4,550.0 | 2.09× faster |
| Output reuse: log10 | 512 × 3, float64 | 6,830.0 | 3,270.0 | 2.09× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,500.0 | 5,500.0 | 2.09× faster |
| cos | 3 elements | 233.5 | 110.2 | 2.12× faster |
| tan | 3 elements | 233.8 | 110.0 | 2.13× faster |
| arccos | 3 elements | 237.4 | 111.6 | 2.13× faster |
| arctan2 | 3 elements | 270.4 | 127.1 | 2.13× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 300.0 | 2.17× faster |
| integer operator.power | 3 elements, int64 | 264.0 | 120.5 | 2.19× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,100.0 | 4,150.0 | 2.19× faster |
| cos | 1,024 elements | 2,855.4 | 1,298.4 | 2.20× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 4,100.0 | 2.22× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,000.0 | 6,300.0 | 2.22× faster |
| logical not | 3 elements | 231.9 | 103.2 | 2.25× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,800.0 | 3,900.0 | 2.26× faster |
| sin | 3 elements | 250.1 | 110.5 | 2.26× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,200.0 | 3,600.0 | 2.28× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 3,900.0 | 2.28× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 350.0 | 2.29× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,200.0 | 6,200.0 | 2.29× faster |
| Output reuse: sinh | 512 × 3, float64 | 7,170.0 | 3,110.0 | 2.31× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,300.0 | 560.0 | 2.32× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,200.0 | 3,900.0 | 2.36× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,499.9 | 3,600.0 | 2.36× faster |
| arcsinh | 1,024 elements | 6,759.0 | 2,855.5 | 2.37× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,350.0 | 3,900.0 | 2.40× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,900.0 | 4,700.0 | 2.53× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,150.0 | 4,400.0 | 2.53× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 900.0 | 350.0 | 2.57× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 9,810.0 | 3,810.0 | 2.57× faster |
| tan | 1,024 elements | 3,721.6 | 1,434.3 | 2.59× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,450.0 | 4,400.0 | 2.60× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| in-place power | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 4,300.0 | 2.81× faster |
| squared distance | 1,024 elements | 1,379.2 | 476.2 | 2.90× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,400.0 | 4,200.0 | 2.95× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,200.0 | 400.0 | 3.00× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,350.0 | 780.0 | 3.01× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,350.0 | 1,100.0 | 3.05× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15,000.0 | 4,600.0 | 3.26× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 4,500.0 | 3.27× faster |
| arccos | 1,024 elements | 4,347.2 | 1,286.0 | 3.38× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 13,500.0 | 3,900.0 | 3.46× faster |
| distance | 1,024 elements | 1,783.9 | 512.4 | 3.48× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 13,700.0 | 3,900.0 | 3.51× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,195.0 | 540.0 | 4.06× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 20,200.0 | 4,600.0 | 4.39× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,000.0 | 4,100.0 | 4.88× faster |
| Output reuse: logical xor | 8 × 3, float64 | 960.0 | 190.0 | 5.05× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,000.0 | 170.0 | 5.88× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,030.0 | 170.0 | 6.06× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,010.0 | 160.0 | 6.31× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,060.0 | 135.0 | 7.85× faster |
| squared distance | 3 elements | 680.1 | 75.5 | 9.01× faster |
| sin | 1,024 elements | 12,987.5 | 1,426.1 | 9.11× faster |
| 3D vector squared distance | pre-existing rows | 698.1 | 75.4 | 9.26× faster |
| distance | 3 elements | 1,095.5 | 115.4 | 9.49× faster |
| 2D vector squared distance | pre-existing rows | 694.3 | 73.0 | 9.51× faster |
| 3D vector distance | pre-existing rows | 1,090.5 | 114.1 | 9.56× faster |
| 2D vector distance | pre-existing rows | 1,094.2 | 112.8 | 9.70× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,505.0 | 170.0 | 14.74× faster |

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
