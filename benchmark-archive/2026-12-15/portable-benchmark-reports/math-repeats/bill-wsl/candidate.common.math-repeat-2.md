# nvarray common-path full benchmark (x86_64, linux)

**2026-12-15 13:47 MST** · **424 benchmark measurements** · **212 NumPy comparisons**

nvarray faster than NumPy: **188/212**
Median nvarray vs NumPy: **1.89× faster** · Average nvarray vs NumPy: **2.35× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| log **NumPy wins** | 1,024 elements | 5,076.6 | 6,172.1 | 1.22× slower |
| log2 **NumPy wins** | 1,024 elements | 5,900.1 | 7,050.6 | 1.19× slower |
| Output reuse: log **NumPy wins** | 512 × 3, float64 | 7,885.1 | 9,340.1 | 1.18× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 860.0 | 1,010.0 | 1.17× slower |
| log1p **NumPy wins** | 1,024 elements | 7,255.1 | 8,187.1 | 1.13× slower |
| Output reuse: log2 **NumPy wins** | 512 × 3, float64 | 8,245.1 | 9,130.1 | 1.11× slower |
| 2D log1p finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 1,100.0 | 1,200.0 | 1.09× slower |
| expm1 **NumPy wins** | 1,024 elements | 5,852.6 | 6,309.1 | 1.08× slower |
| Output reuse: arcsin **NumPy wins** | 512 × 3, float64 | 9,800.1 | 10,525.1 | 1.07× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,640.0 | 1,750.0 | 1.07× slower |
| Output reuse: power **NumPy wins** | 512 × 3, float64 | 23,275.3 | 24,780.3 | 1.06× slower |
| arcsin **NumPy wins** | 1,024 elements | 6,873.6 | 7,266.6 | 1.06× slower |
| Output reuse: arctan2 **NumPy wins** | 512 × 3, float64 | 22,520.3 | 23,770.3 | 1.06× slower |
| Output reuse: log1p **NumPy wins** | 512 × 3, float64 | 10,960.1 | 11,550.1 | 1.05× slower |
| arctan **NumPy wins** | 1,024 elements | 6,496.6 | 6,742.1 | 1.04× slower |
| pow **NumPy wins** | 1,024 elements | 14,191.2 | 14,674.7 | 1.03× slower |
| exp **NumPy wins** | 1,024 elements | 5,720.6 | 5,838.6 | 1.02× slower |
| logical and **NumPy wins** | 1,024 elements | 1,604.1 | 1,636.1 | 1.02× slower |
| power **NumPy wins** | 1,024 elements | 14,338.2 | 14,575.2 | 1.02× slower |
| logical xor **NumPy wins** | 1,024 elements | 1,594.7 | 1,610.3 | 1.01× slower |
| Output reuse: logical xor **NumPy wins** | 512 × 3, float64 | 2,490.1 | 2,510.1 | 1.01× slower |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 1,000.0 | same speed |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 1,000.0 | same speed |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 1,000.0 | same speed |
| Output reuse: expm1 | 512 × 3, float64 | 8,855.1 | 8,820.2 | 1.00× faster |
| Output reuse: arctan | 512 × 3, float64 | 9,325.1 | 9,060.1 | 1.03× faster |
| Output reuse: arccos | 512 × 3, float64 | 10,130.1 | 9,490.2 | 1.07× faster |
| Output reuse: log | 8 × 3, float64 | 580.0 | 540.0 | 1.07× faster |
| Output reuse: exp | 512 × 3, float64 | 8,035.1 | 7,435.1 | 1.08× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| Output reuse: log1p | 8 × 3, float64 | 630.0 | 570.0 | 1.11× faster |
| logical not | 1,024 elements | 1,107.7 | 993.1 | 1.12× faster |
| pow | 3 elements | 435.9 | 390.0 | 1.12× faster |
| Output reuse: arctan | 8 × 3, float64 | 610.0 | 535.0 | 1.14× faster |
| Output reuse: log2 | 8 × 3, float64 | 600.0 | 520.0 | 1.15× faster |
| power | 3 elements | 442.7 | 383.6 | 1.15× faster |
| Output reuse: exp | 8 × 3, float64 | 610.0 | 520.0 | 1.17× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 1,100.0 | 1.18× faster |
| Output reuse: cos | 512 × 3, float64 | 9,415.1 | 7,950.1 | 1.18× faster |
| Output reuse: expm1 | 8 × 3, float64 | 615.0 | 510.0 | 1.21× faster |
| log10 | 1,024 elements | 8,865.6 | 7,282.6 | 1.22× faster |
| Output reuse: log10 | 8 × 3, float64 | 670.0 | 550.1 | 1.22× faster |
| Output reuse: sin | 512 × 3, float64 | 9,910.1 | 8,015.1 | 1.24× faster |
| Output reuse: arcsin | 8 × 3, float64 | 650.0 | 520.0 | 1.25× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,150.0 | 900.0 | 1.28× faster |
| sin out | 512 elements | 3,890.1 | 3,030.0 | 1.28× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,600.0 | 1,200.0 | 1.33× faster |
| Output reuse: log10 | 512 × 3, float64 | 12,635.2 | 9,370.1 | 1.35× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| Output reuse: power | 8 × 3, float64 | 1,100.0 | 790.1 | 1.39× faster |
| Output reuse: sinh | 8 × 3, float64 | 740.0 | 530.0 | 1.40× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 16,100.5 | 11,500.0 | 1.40× faster |
| Output reuse: logical not | 8 × 3, float64 | 490.0 | 340.0 | 1.44× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 16,500.0 | 11,400.0 | 1.45× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,450.5 | 1,000.0 | 1.45× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,300.0 | 2,950.0 | 1.46× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 20,001.0 | 13,300.0 | 1.50× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 21,100.0 | 14,000.0 | 1.51× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 15,401.0 | 10,200.0 | 1.51× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,800.0 | 13,100.5 | 1.51× faster |
| arctan2 | 1,024 elements | 15,017.2 | 9,902.1 | 1.52× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 2,900.0 | 1.52× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,020.1 | 2,610.0 | 1.54× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1,100.0 | 710.0 | 1.55× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 21,600.0 | 13,900.0 | 1.55× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 900.0 | 1.56× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 15,900.0 | 10,200.0 | 1.56× faster |
| Output reuse: tan | 512 × 3, float64 | 12,820.2 | 8,210.1 | 1.56× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 24,950.5 | 15,800.0 | 1.58× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 24,700.0 | 15,400.0 | 1.60× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,050.0 | 1.62× faster |
| Output reuse: cos | 8 × 3, float64 | 590.1 | 360.0 | 1.64× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,000.0 | 1,200.0 | 1.67× faster |
| expm1 | 3 elements | 449.0 | 268.0 | 1.68× faster |
| Output reuse: sin | 8 × 3, float64 | 620.0 | 370.0 | 1.68× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 26,100.0 | 15,400.0 | 1.69× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,000.0 | 1.70× faster |
| sin out | 8 elements | 510.0 | 300.0 | 1.70× faster |
| log10 | 3 elements | 388.5 | 228.5 | 1.70× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 25,800.0 | 15,150.5 | 1.70× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 1,100.0 | 1.73× faster |
| log2 | 3 elements | 434.5 | 250.5 | 1.73× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| logical or | 1,024 elements | 1,589.8 | 903.2 | 1.76× faster |
| Output reuse: tan | 8 × 3, float64 | 660.0 | 370.0 | 1.78× faster |
| Output reuse: arccos | 8 × 3, float64 | 660.0 | 370.0 | 1.78× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 910.0 | 510.0 | 1.78× faster |
| log | 3 elements | 396.5 | 221.5 | 1.79× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,800.0 | 1,000.0 | 1.80× faster |
| in-place power | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| log1p | 3 elements | 473.5 | 258.0 | 1.84× faster |
| sinh | 1,024 elements | 11,897.7 | 6,471.6 | 1.84× faster |
| arcsin | 3 elements | 464.0 | 247.5 | 1.87× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| integer pow | 1,024 elements, int64 | 2,019.5 | 1,074.9 | 1.88× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 15,100.5 | 8,000.0 | 1.89× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,700.0 | 900.0 | 1.89× faster |
| logical xor | 3 elements | 412.7 | 217.3 | 1.90× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,100.0 | 1,100.0 | 1.91× faster |
| integer power | 1,024 elements, int64 | 2,028.3 | 1,059.7 | 1.91× faster |
| arctan | 3 elements | 430.5 | 224.5 | 1.92× faster |
| integer operator.power | 1,024 elements, int64 | 2,166.0 | 1,125.1 | 1.93× faster |
| logical or | 3 elements | 409.3 | 212.4 | 1.93× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 15,900.0 | 8,200.0 | 1.94× faster |
| exp | 3 elements | 469.5 | 241.5 | 1.94× faster |
| arctan2 | 3 elements | 433.9 | 220.1 | 1.97× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 15,700.0 | 7,900.0 | 1.99× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,000.0 | 1,000.0 | 2.00× faster |
| in-place power | 3 elements | 600.0 | 300.0 | 2.00× faster |
| arcsinh | 3 elements | 484.0 | 241.0 | 2.01× faster |
| sinh | 3 elements | 452.0 | 225.0 | 2.01× faster |
| tan | 3 elements | 379.8 | 186.9 | 2.03× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 16,500.0 | 8,100.0 | 2.04× faster |
| Output reuse: isinf | 8 × 3, float64 | 510.0 | 250.0 | 2.04× faster |
| arccos | 3 elements | 391.4 | 191.6 | 2.04× faster |
| sin | 3 elements | 373.8 | 181.4 | 2.06× faster |
| cos | 3 elements | 375.2 | 181.8 | 2.06× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,100.0 | 2,900.0 | 2.10× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,100.0 | 2,900.0 | 2.10× faster |
| Output reuse: sinh | 512 × 3, float64 | 18,225.2 | 8,590.1 | 2.12× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,100.0 | 9,000.0 | 2.12× faster |
| integer power | 3 elements, int64 | 404.4 | 189.4 | 2.14× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| logical and | 3 elements | 410.6 | 188.6 | 2.18× faster |
| integer pow | 3 elements, int64 | 414.8 | 189.7 | 2.19× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,100.0 | 8,100.0 | 2.23× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,500.0 | 8,700.0 | 2.24× faster |
| logical not | 3 elements | 375.2 | 165.7 | 2.26× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| squared distance | 1,024 elements | 1,917.4 | 834.1 | 2.30× faster |
| integer operator.power | 3 elements, int64 | 447.2 | 194.5 | 2.30× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 18,700.0 | 8,000.0 | 2.34× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,300.0 | 1,800.0 | 2.39× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 19,300.5 | 7,900.0 | 2.44× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,800.0 | 2.44× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 19,600.5 | 8,000.0 | 2.45× faster |
| sin | 1,024 elements | 6,483.8 | 2,635.7 | 2.46× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,700.0 | 2.47× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,200.0 | 1,700.0 | 2.47× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 23,901.0 | 9,650.5 | 2.48× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,750.0 | 700.0 | 2.50× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,250.5 | 1,700.0 | 2.50× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 18,400.0 | 7,200.0 | 2.56× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| Output reuse: isposinf | 512 × 3, float64 | 3,100.0 | 1,190.0 | 2.61× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 18,900.0 | 7,200.0 | 2.62× faster |
| arcsinh | 1,024 elements | 18,174.7 | 6,676.1 | 2.72× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,600.0 | 2.75× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,900.0 | 1,700.0 | 2.88× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,900.0 | 1,700.0 | 2.88× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,400.0 | 3.00× faster |
| cos | 1,024 elements | 6,712.0 | 2,185.6 | 3.07× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,200.0 | 2,000.0 | 3.10× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 29,995.4 | 9,460.1 | 3.17× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,400.0 | 1,700.0 | 3.18× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 25,350.5 | 7,900.0 | 3.21× faster |
| arccos | 1,024 elements | 6,829.3 | 2,127.7 | 3.21× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,100.0 | 1,900.0 | 3.21× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,600.0 | 1,400.0 | 3.29× faster |
| distance | 1,024 elements | 3,013.9 | 912.3 | 3.30× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 25,800.5 | 7,800.0 | 3.31× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,100.0 | 1,800.0 | 3.39× faster |
| tan | 1,024 elements | 8,369.5 | 2,456.3 | 3.41× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.0 | 1,600.0 | 3.44× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,670.0 | 750.0 | 3.56× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 5,010.1 | 1,350.0 | 3.71× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 35,100.5 | 9,250.0 | 3.79× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 35,701.0 | 9,200.0 | 3.88× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,300.0 | 1,500.0 | 4.20× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 43,700.0 | 9,700.0 | 4.51× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,775.1 | 1,030.0 | 4.64× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,925.1 | 330.0 | 5.83× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 52,200.5 | 8,800.0 | 5.93× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 52,600.5 | 8,700.0 | 6.05× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,960.0 | 320.1 | 6.12× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,980.0 | 280.0 | 7.07× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 2,125.0 | 300.0 | 7.08× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,860.0 | 250.0 | 7.44× faster |
| 3D vector squared distance | pre-existing rows | 1,195.1 | 119.1 | 10.03× faster |
| squared distance | 3 elements | 1,193.9 | 113.4 | 10.53× faster |
| 3D vector distance | pre-existing rows | 2,155.8 | 204.1 | 10.56× faster |
| 2D vector distance | pre-existing rows | 2,096.0 | 192.1 | 10.91× faster |
| 2D vector squared distance | pre-existing rows | 1,287.9 | 117.1 | 11.00× faster |
| distance | 3 elements | 2,140.8 | 193.7 | 11.05× faster |
| Output reuse: logical or | 512 × 3, float64 | 3,410.1 | 280.1 | 12.17× faster |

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
