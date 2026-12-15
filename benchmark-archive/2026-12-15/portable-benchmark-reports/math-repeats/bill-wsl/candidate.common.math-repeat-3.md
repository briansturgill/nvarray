# nvarray common-path full benchmark (x86_64, linux)

**2026-12-15 13:47 MST** · **424 benchmark measurements** · **212 NumPy comparisons**

nvarray faster than NumPy: **193/212**
Median nvarray vs NumPy: **1.86× faster** · Average nvarray vs NumPy: **2.36× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| log2 **NumPy wins** | 1,024 elements | 5,242.1 | 6,688.1 | 1.28× slower |
| log **NumPy wins** | 1,024 elements | 5,713.6 | 7,165.6 | 1.25× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 850.0 | 1,010.0 | 1.19× slower |
| Output reuse: arctan2 **NumPy wins** | 512 × 3, float64 | 22,410.2 | 25,420.3 | 1.13× slower |
| expm1 **NumPy wins** | 1,024 elements | 5,429.6 | 6,151.6 | 1.13× slower |
| log1p **NumPy wins** | 1,024 elements | 6,869.1 | 7,762.6 | 1.13× slower |
| 2D log finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 900.0 | 1,000.0 | 1.11× slower |
| Output reuse: power **NumPy wins** | 512 × 3, float64 | 23,025.3 | 25,570.3 | 1.11× slower |
| Output reuse: log2 **NumPy wins** | 512 × 3, float64 | 8,260.1 | 9,130.1 | 1.11× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,650.0 | 1,760.0 | 1.07× slower |
| Output reuse: arcsin **NumPy wins** | 512 × 3, float64 | 9,800.2 | 10,370.1 | 1.06× slower |
| Output reuse: log1p **NumPy wins** | 512 × 3, float64 | 10,950.1 | 11,510.2 | 1.05× slower |
| arctan **NumPy wins** | 1,024 elements | 6,662.1 | 6,956.6 | 1.04× slower |
| pow **NumPy wins** | 1,024 elements | 14,814.7 | 15,221.7 | 1.03× slower |
| Output reuse: logical xor **NumPy wins** | 512 × 3, float64 | 2,455.0 | 2,520.0 | 1.03× slower |
| arcsin **NumPy wins** | 1,024 elements | 6,695.1 | 6,808.6 | 1.02× slower |
| logical and **NumPy wins** | 1,024 elements | 1,657.0 | 1,674.0 | 1.01× slower |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,100.0 | same speed |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 1,000.0 | same speed |
| logical xor | 1,024 elements | 1,651.7 | 1,643.6 | 1.00× faster |
| Output reuse: expm1 | 512 × 3, float64 | 8,905.1 | 8,805.1 | 1.01× faster |
| Output reuse: arctan | 512 × 3, float64 | 9,330.1 | 9,020.2 | 1.03× faster |
| exp | 1,024 elements | 5,639.6 | 5,434.1 | 1.04× faster |
| power | 1,024 elements | 16,872.2 | 16,104.2 | 1.05× faster |
| Output reuse: exp | 512 × 3, float64 | 7,980.1 | 7,420.1 | 1.08× faster |
| Output reuse: arccos | 512 × 3, float64 | 10,105.1 | 9,280.1 | 1.09× faster |
| pow | 3 elements | 446.4 | 406.1 | 1.10× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| logical not | 1,024 elements | 1,129.6 | 1,024.1 | 1.10× faster |
| Output reuse: log1p | 8 × 3, float64 | 640.0 | 580.0 | 1.10× faster |
| power | 3 elements | 443.3 | 399.6 | 1.11× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| Output reuse: log | 8 × 3, float64 | 610.0 | 540.0 | 1.13× faster |
| Output reuse: exp | 8 × 3, float64 | 590.0 | 510.0 | 1.16× faster |
| Output reuse: cos | 512 × 3, float64 | 9,390.1 | 7,950.1 | 1.18× faster |
| Output reuse: log2 | 8 × 3, float64 | 620.0 | 520.0 | 1.19× faster |
| Output reuse: expm1 | 8 × 3, float64 | 610.0 | 510.0 | 1.20× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| Output reuse: arcsin | 8 × 3, float64 | 630.0 | 520.0 | 1.21× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| Output reuse: arctan | 8 × 3, float64 | 640.0 | 520.0 | 1.23× faster |
| Output reuse: sin | 512 × 3, float64 | 9,870.2 | 8,015.1 | 1.23× faster |
| Output reuse: log | 512 × 3, float64 | 11,875.2 | 9,365.1 | 1.27× faster |
| sin out | 512 elements | 3,880.0 | 3,010.1 | 1.29× faster |
| Output reuse: log10 | 8 × 3, float64 | 710.0 | 550.0 | 1.29× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 1,000.0 | 1.30× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 750.0 | 1.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,600.0 | 1,200.0 | 1.33× faster |
| Output reuse: log10 | 512 × 3, float64 | 12,625.2 | 9,335.1 | 1.35× faster |
| Output reuse: power | 8 × 3, float64 | 1,090.1 | 800.0 | 1.36× faster |
| log10 | 1,024 elements | 9,052.6 | 6,637.6 | 1.36× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 16,150.0 | 11,500.0 | 1.40× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 21,200.0 | 14,800.0 | 1.43× faster |
| Output reuse: logical not | 8 × 3, float64 | 490.0 | 340.0 | 1.44× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 21,501.0 | 14,900.0 | 1.44× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 900.0 | 1.44× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 16,500.0 | 11,300.0 | 1.46× faster |
| Output reuse: sinh | 8 × 3, float64 | 760.0 | 520.0 | 1.46× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,400.0 | 3,001.0 | 1.47× faster |
| Output reuse: tan | 512 × 3, float64 | 12,100.1 | 8,220.1 | 1.47× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,750.5 | 13,200.0 | 1.50× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 3,000.0 | 1.50× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,990.0 | 2,640.1 | 1.51× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 15,500.0 | 10,100.0 | 1.53× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 20,200.0 | 13,150.5 | 1.54× faster |
| arctan2 | 1,024 elements | 15,705.2 | 10,215.1 | 1.54× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 900.0 | 1.56× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 16,000.0 | 10,200.0 | 1.57× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 22,801.0 | 14,500.0 | 1.57× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1,090.0 | 690.0 | 1.58× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 22,100.0 | 13,901.0 | 1.59× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 1,100.0 | 1.64× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,500.0 | 900.0 | 1.67× faster |
| Output reuse: cos | 8 × 3, float64 | 620.0 | 370.0 | 1.68× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 23,501.0 | 13,850.0 | 1.70× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,000.0 | 1.70× faster |
| Output reuse: arccos | 8 × 3, float64 | 630.0 | 370.0 | 1.70× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,550.0 | 900.0 | 1.72× faster |
| sin out | 8 elements | 520.0 | 300.0 | 1.73× faster |
| log1p | 3 elements | 421.5 | 242.5 | 1.74× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 23,800.0 | 13,601.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,950.0 | 1,100.0 | 1.77× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,600.5 | 900.0 | 1.78× faster |
| log10 | 3 elements | 454.5 | 255.0 | 1.78× faster |
| logical or | 1,024 elements | 1,675.6 | 937.4 | 1.79× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 930.0 | 520.0 | 1.79× faster |
| Output reuse: tan | 8 × 3, float64 | 655.0 | 365.0 | 1.79× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,800.0 | 1,000.0 | 1.80× faster |
| Output reuse: sin | 8 × 3, float64 | 650.0 | 360.0 | 1.81× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 1,050.5 | 1.81× faster |
| sinh | 1,024 elements | 11,873.1 | 6,564.1 | 1.81× faster |
| log | 3 elements | 471.0 | 259.5 | 1.82× faster |
| integer power | 1,024 elements, int64 | 2,425.1 | 1,334.9 | 1.82× faster |
| log2 | 3 elements | 411.0 | 224.5 | 1.83× faster |
| in-place power | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| Output reuse: isinf | 8 × 3, float64 | 480.1 | 260.0 | 1.85× faster |
| logical xor | 3 elements | 414.3 | 224.2 | 1.85× faster |
| arcsin | 3 elements | 447.0 | 240.0 | 1.86× faster |
| integer operator.power | 1,024 elements, int64 | 2,257.1 | 1,208.8 | 1.87× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| logical or | 3 elements | 415.4 | 220.4 | 1.88× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 15,101.0 | 8,000.0 | 1.89× faster |
| integer pow | 1,024 elements, int64 | 2,253.5 | 1,185.7 | 1.90× faster |
| integer power | 3 elements, int64 | 427.6 | 223.6 | 1.91× faster |
| sinh | 3 elements | 444.0 | 231.5 | 1.92× faster |
| arctan | 3 elements | 446.5 | 231.0 | 1.93× faster |
| exp | 3 elements | 453.5 | 233.5 | 1.94× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 15,700.0 | 8,000.0 | 1.96× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 15,900.0 | 8,100.5 | 1.96× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,000.0 | 1,000.0 | 2.00× faster |
| arccos | 3 elements | 384.0 | 191.5 | 2.01× faster |
| arctan2 | 3 elements | 442.8 | 220.4 | 2.01× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 16,500.0 | 8,100.5 | 2.04× faster |
| tan | 3 elements | 385.1 | 188.9 | 2.04× faster |
| cos | 3 elements | 383.5 | 188.1 | 2.04× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,200.0 | 3,000.0 | 2.07× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,201.0 | 3,000.0 | 2.07× faster |
| sin | 3 elements | 386.0 | 186.3 | 2.07× faster |
| arcsinh | 3 elements | 472.5 | 226.0 | 2.09× faster |
| integer pow | 3 elements, int64 | 468.5 | 223.0 | 2.10× faster |
| Output reuse: sinh | 512 × 3, float64 | 18,230.3 | 8,575.1 | 2.13× faster |
| logical and | 3 elements | 419.6 | 196.1 | 2.14× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,401.0 | 8,950.0 | 2.17× faster |
| integer operator.power | 3 elements, int64 | 496.2 | 228.7 | 2.17× faster |
| squared distance | 1,024 elements | 1,757.7 | 807.6 | 2.18× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,100.0 | 8,700.0 | 2.20× faster |
| logical not | 3 elements | 373.9 | 169.3 | 2.21× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,800.0 | 2.22× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,250.0 | 8,000.0 | 2.28× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 650.0 | 2.31× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| in-place power | 3 elements | 700.0 | 300.0 | 2.33× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,100.0 | 1,750.5 | 2.34× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 18,800.0 | 8,000.0 | 2.35× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 23,650.5 | 9,950.0 | 2.38× faster |
| expm1 | 3 elements | 606.5 | 250.5 | 2.42× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,800.0 | 2.44× faster |
| sin | 1,024 elements | 6,657.3 | 2,710.0 | 2.46× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 23,900.5 | 9,700.0 | 2.46× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 19,350.0 | 7,800.0 | 2.48× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 19,700.5 | 7,900.0 | 2.49× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 18,400.0 | 7,200.0 | 2.56× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,100.0 | 1,600.0 | 2.56× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| Output reuse: isposinf | 512 × 3, float64 | 3,090.0 | 1,200.0 | 2.58× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,600.0 | 2.62× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 18,901.0 | 7,200.0 | 2.63× faster |
| arcsinh | 1,024 elements | 18,559.7 | 6,847.6 | 2.71× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,600.0 | 2.75× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 1,400.0 | 2.86× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,000.0 | 1,700.0 | 2.94× faster |
| arccos | 1,024 elements | 6,797.4 | 2,264.0 | 3.00× faster |
| cos | 1,024 elements | 6,879.3 | 2,261.3 | 3.04× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,600.0 | 1,800.0 | 3.11× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,501.0 | 1,750.0 | 3.14× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,000.0 | 1,900.0 | 3.16× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 1,800.0 | 3.17× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,501.0 | 1,700.0 | 3.24× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 25,501.0 | 7,800.0 | 3.27× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 30,830.4 | 9,420.1 | 3.27× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,700.5 | 1,400.0 | 3.36× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 26,001.0 | 7,700.0 | 3.38× faster |
| tan | 1,024 elements | 8,601.4 | 2,538.4 | 3.39× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,620.1 | 750.0 | 3.49× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,850.1 | 1,350.0 | 3.59× faster |
| distance | 1,024 elements | 3,613.4 | 988.5 | 3.66× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 35,200.0 | 9,200.0 | 3.83× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 35,800.0 | 9,200.5 | 3.89× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,800.0 | 1,400.0 | 4.14× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,645.0 | 980.1 | 4.74× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,950.0 | 325.0 | 6.00× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,980.0 | 325.0 | 6.09× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 52,650.5 | 8,600.0 | 6.12× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 53,500.0 | 8,700.0 | 6.15× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,970.0 | 290.0 | 6.79× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 2,090.1 | 300.0 | 6.97× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,900.0 | 250.0 | 7.60× faster |
| 3D vector squared distance | pre-existing rows | 1,197.3 | 118.5 | 10.10× faster |
| 2D vector squared distance | pre-existing rows | 1,184.0 | 116.7 | 10.15× faster |
| squared distance | 3 elements | 1,312.1 | 127.3 | 10.31× faster |
| Output reuse: logical or | 512 × 3, float64 | 3,310.0 | 290.0 | 11.41× faster |
| 3D vector distance | pre-existing rows | 2,236.5 | 174.5 | 12.82× faster |
| 2D vector distance | pre-existing rows | 2,214.2 | 172.6 | 12.83× faster |
| distance | 3 elements | 2,515.3 | 183.6 | 13.70× faster |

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
