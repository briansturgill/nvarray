# nvarray common-path full benchmark (x86_64, linux)

**2026-12-15 13:50 MST** · **424 benchmark measurements** · **212 NumPy comparisons**

nvarray faster than NumPy: **189/212**
Median nvarray vs NumPy: **1.87× faster** · Average nvarray vs NumPy: **2.32× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: log **NumPy wins** | 512 × 3, float64 | 7,030.1 | 9,420.1 | 1.34× slower |
| Output reuse: log2 **NumPy wins** | 512 × 3, float64 | 7,370.1 | 9,090.1 | 1.23× slower |
| log **NumPy wins** | 1,024 elements | 5,691.1 | 6,996.1 | 1.23× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 835.0 | 1,010.0 | 1.21× slower |
| Output reuse: log1p **NumPy wins** | 512 × 3, float64 | 9,580.2 | 11,490.1 | 1.20× slower |
| log2 **NumPy wins** | 1,024 elements | 5,169.1 | 6,128.6 | 1.19× slower |
| log1p **NumPy wins** | 1,024 elements | 6,290.1 | 7,415.1 | 1.18× slower |
| 2D log finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 900.0 | 1,000.0 | 1.11× slower |
| 2D log1p finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 1,100.0 | 1,200.0 | 1.09× slower |
| Output reuse: power **NumPy wins** | 512 × 3, float64 | 23,070.3 | 24,925.3 | 1.08× slower |
| expm1 **NumPy wins** | 1,024 elements | 5,257.1 | 5,624.6 | 1.07× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,650.1 | 1,750.0 | 1.06× slower |
| Output reuse: arcsin **NumPy wins** | 512 × 3, float64 | 9,800.2 | 10,345.1 | 1.06× slower |
| Output reuse: arctan2 **NumPy wins** | 512 × 3, float64 | 22,455.3 | 23,685.3 | 1.05× slower |
| Output reuse: exp **NumPy wins** | 512 × 3, float64 | 7,060.1 | 7,370.1 | 1.04× slower |
| Output reuse: arccos **NumPy wins** | 512 × 3, float64 | 9,205.1 | 9,350.2 | 1.02× slower |
| Output reuse: logical xor **NumPy wins** | 512 × 3, float64 | 2,480.0 | 2,510.0 | 1.01× slower |
| logical xor **NumPy wins** | 1,024 elements | 1,520.7 | 1,536.1 | 1.01× slower |
| arcsin **NumPy wins** | 1,024 elements | 6,220.6 | 6,276.1 | 1.01× slower |
| logical and **NumPy wins** | 1,024 elements | 1,550.7 | 1,563.3 | 1.01× slower |
| Output reuse: log1p **NumPy wins** | 8 × 3, float64 | 580.0 | 580.1 | 1.00× slower |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 900.0 | same speed |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 1,000.0 | same speed |
| Output reuse: expm1 | 512 × 3, float64 | 8,845.1 | 8,780.1 | 1.01× faster |
| power | 1,024 elements | 13,950.2 | 13,843.2 | 1.01× faster |
| Output reuse: log | 8 × 3, float64 | 545.0 | 540.0 | 1.01× faster |
| pow | 1,024 elements | 13,967.2 | 13,794.2 | 1.01× faster |
| Output reuse: log2 | 8 × 3, float64 | 530.0 | 520.0 | 1.02× faster |
| arctan | 1,024 elements | 6,310.1 | 6,179.1 | 1.02× faster |
| exp | 1,024 elements | 5,269.1 | 5,106.6 | 1.03× faster |
| Output reuse: arctan | 512 × 3, float64 | 9,280.1 | 8,980.2 | 1.03× faster |
| Output reuse: cos | 512 × 3, float64 | 8,230.1 | 7,920.1 | 1.04× faster |
| Output reuse: expm1 | 8 × 3, float64 | 520.0 | 500.0 | 1.04× faster |
| Output reuse: arctan | 8 × 3, float64 | 560.0 | 520.0 | 1.08× faster |
| Output reuse: sin | 512 × 3, float64 | 8,620.1 | 8,000.1 | 1.08× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| Output reuse: exp | 8 × 3, float64 | 550.0 | 500.0 | 1.10× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| Output reuse: arcsin | 8 × 3, float64 | 580.0 | 520.0 | 1.12× faster |
| Output reuse: log10 | 8 × 3, float64 | 630.0 | 560.0 | 1.12× faster |
| power | 3 elements | 419.3 | 372.0 | 1.13× faster |
| pow | 3 elements | 414.2 | 367.1 | 1.13× faster |
| logical not | 1,024 elements | 1,151.1 | 980.3 | 1.17× faster |
| arctan2 | 1,024 elements | 14,426.2 | 12,215.2 | 1.18× faster |
| Output reuse: log10 | 512 × 3, float64 | 11,225.1 | 9,290.1 | 1.21× faster |
| Output reuse: power | 8 × 3, float64 | 970.0 | 800.0 | 1.21× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| sin out | 512 elements | 3,870.1 | 3,020.1 | 1.28× faster |
| Output reuse: tan | 512 × 3, float64 | 10,655.1 | 8,230.1 | 1.29× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 1,000.0 | 1.30× faster |
| Output reuse: logical not | 8 × 3, float64 | 450.0 | 340.0 | 1.32× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| log10 | 1,024 elements | 8,977.1 | 6,675.1 | 1.34× faster |
| Output reuse: sinh | 8 × 3, float64 | 700.0 | 510.0 | 1.37× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 16,200.0 | 11,600.0 | 1.40× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,200.0 | 1.42× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 16,500.0 | 11,400.5 | 1.45× faster |
| Output reuse: cos | 8 × 3, float64 | 550.0 | 370.0 | 1.49× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 20,100.0 | 13,500.0 | 1.49× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,700.0 | 13,200.0 | 1.49× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 15,450.5 | 10,200.0 | 1.51× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,400.0 | 2,900.0 | 1.52× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 21,300.0 | 13,900.0 | 1.53× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 800.0 | 520.0 | 1.54× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 15,801.0 | 10,200.0 | 1.55× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 2,900.0 | 1.55× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,050.1 | 2,610.0 | 1.55× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 21,500.0 | 13,800.5 | 1.56× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| Output reuse: sin | 8 × 3, float64 | 570.0 | 360.0 | 1.58× faster |
| Output reuse: arccos | 8 × 3, float64 | 590.0 | 370.0 | 1.59× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 21,550.5 | 13,300.0 | 1.62× faster |
| Output reuse: tan | 8 × 3, float64 | 600.0 | 370.0 | 1.62× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 25,000.0 | 15,401.0 | 1.62× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,550.0 | 950.0 | 1.63× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,500.0 | 900.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,500.0 | 900.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 900.0 | 1.67× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 25,901.0 | 15,050.0 | 1.72× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 22,550.5 | 13,100.5 | 1.72× faster |
| expm1 | 3 elements | 373.5 | 214.0 | 1.75× faster |
| logical or | 1,024 elements | 1,516.0 | 867.3 | 1.75× faster |
| log | 3 elements | 441.5 | 250.5 | 1.76× faster |
| sin out | 8 elements | 530.0 | 300.0 | 1.77× faster |
| log10 | 3 elements | 446.0 | 251.0 | 1.78× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| log2 | 3 elements | 392.5 | 220.5 | 1.78× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,800.0 | 1,000.0 | 1.80× faster |
| in-place power | 1,024 elements | 900.0 | 500.0 | 1.80× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1,230.0 | 680.0 | 1.81× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,000.0 | 1,100.0 | 1.82× faster |
| arctan | 3 elements | 385.0 | 211.0 | 1.82× faster |
| log1p | 3 elements | 403.5 | 221.0 | 1.83× faster |
| logical xor | 3 elements | 379.6 | 207.7 | 1.83× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| sinh | 1,024 elements | 11,301.1 | 6,069.6 | 1.86× faster |
| sinh | 3 elements | 397.0 | 212.5 | 1.87× faster |
| integer power | 1,024 elements, int64 | 1,926.0 | 1,027.5 | 1.87× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| logical or | 3 elements | 382.9 | 203.2 | 1.88× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 15,200.0 | 8,000.0 | 1.90× faster |
| integer pow | 1,024 elements, int64 | 1,934.9 | 1,017.0 | 1.90× faster |
| arcsin | 3 elements | 406.0 | 213.0 | 1.91× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,100.0 | 1,100.0 | 1.91× faster |
| arcsinh | 3 elements | 395.0 | 206.5 | 1.91× faster |
| integer operator.power | 1,024 elements, int64 | 1,960.5 | 1,023.9 | 1.91× faster |
| Output reuse: isinf | 8 × 3, float64 | 480.0 | 250.0 | 1.92× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 15,901.0 | 8,100.0 | 1.96× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 15,600.0 | 7,900.0 | 1.97× faster |
| exp | 3 elements | 413.5 | 207.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 750.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,000.0 | 1,000.0 | 2.00× faster |
| cos | 3 elements | 349.1 | 174.0 | 2.01× faster |
| tan | 3 elements | 358.0 | 175.9 | 2.04× faster |
| sin | 3 elements | 351.8 | 172.7 | 2.04× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 16,400.0 | 8,000.0 | 2.05× faster |
| integer power | 3 elements, int64 | 373.6 | 180.5 | 2.07× faster |
| integer pow | 3 elements, int64 | 376.7 | 180.5 | 2.09× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,100.0 | 2,900.0 | 2.10× faster |
| Output reuse: sinh | 512 × 3, float64 | 18,235.3 | 8,650.1 | 2.11× faster |
| logical and | 3 elements | 382.0 | 178.9 | 2.14× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,200.0 | 2,900.0 | 2.14× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| arctan2 | 3 elements | 433.4 | 201.8 | 2.15× faster |
| arccos | 3 elements | 411.0 | 190.7 | 2.16× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,050.5 | 8,600.0 | 2.22× faster |
| logical not | 3 elements | 384.7 | 172.2 | 2.23× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,400.0 | 8,600.0 | 2.26× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,200.0 | 7,900.0 | 2.30× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,400.0 | 1,900.0 | 2.32× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 18,650.5 | 7,900.0 | 2.36× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 750.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 750.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 750.0 | 2.40× faster |
| integer operator.power | 3 elements, int64 | 429.9 | 177.5 | 2.42× faster |
| squared distance | 1,024 elements | 1,864.3 | 763.9 | 2.44× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 19,600.5 | 8,000.0 | 2.45× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 23,800.0 | 9,700.0 | 2.45× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 23,600.0 | 9,600.0 | 2.46× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 19,300.0 | 7,800.0 | 2.47× faster |
| sin | 1,024 elements | 6,134.8 | 2,469.0 | 2.48× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,750.0 | 700.0 | 2.50× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,700.0 | 2.53× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,300.0 | 1,700.0 | 2.53× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,700.0 | 2.53× faster |
| Output reuse: isposinf | 512 × 3, float64 | 3,020.1 | 1,190.0 | 2.54× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 18,301.0 | 7,150.5 | 2.56× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 18,850.5 | 7,200.0 | 2.62× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,850.5 | 700.0 | 2.64× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,500.0 | 900.0 | 2.78× faster |
| arcsinh | 1,024 elements | 17,725.2 | 6,360.6 | 2.79× faster |
| cos | 1,024 elements | 6,371.8 | 2,280.7 | 2.79× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,600.0 | 2.81× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,900.0 | 1,700.0 | 2.88× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,900.0 | 1,700.0 | 2.88× faster |
| arccos | 1,024 elements | 6,793.4 | 2,270.3 | 2.99× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,400.0 | 3.00× faster |
| in-place power | 3 elements | 600.0 | 200.0 | 3.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,300.0 | 2,000.0 | 3.15× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 25,400.0 | 8,000.0 | 3.17× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,500.0 | 1,700.0 | 3.24× faster |
| distance | 1,024 elements | 3,034.8 | 937.5 | 3.24× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,200.0 | 1,900.0 | 3.26× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,200.0 | 1,900.0 | 3.26× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,600.0 | 1,400.0 | 3.29× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 30,385.4 | 9,185.1 | 3.31× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.0 | 1,650.5 | 3.33× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 26,000.0 | 7,800.0 | 3.33× faster |
| tan | 1,024 elements | 8,021.9 | 2,371.1 | 3.38× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,670.0 | 750.0 | 3.56× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 35,700.0 | 9,850.5 | 3.62× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,890.0 | 1,315.0 | 3.72× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 35,101.0 | 9,200.0 | 3.82× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,600.0 | 1,300.0 | 4.31× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,690.1 | 990.0 | 4.74× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,720.0 | 340.0 | 5.06× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,710.1 | 330.0 | 5.18× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 52,201.0 | 8,650.0 | 6.03× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,760.0 | 280.0 | 6.29× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 54,600.0 | 8,600.0 | 6.35× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,650.0 | 250.0 | 6.60× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 2,110.1 | 300.0 | 7.03× faster |
| 3D vector squared distance | pre-existing rows | 1,086.4 | 115.5 | 9.41× faster |
| squared distance | 3 elements | 1,212.9 | 127.5 | 9.51× faster |
| 2D vector squared distance | pre-existing rows | 1,091.7 | 114.6 | 9.53× faster |
| 3D vector distance | pre-existing rows | 2,019.8 | 176.8 | 11.42× faster |
| distance | 3 elements | 2,029.4 | 176.0 | 11.53× faster |
| 2D vector distance | pre-existing rows | 1,996.5 | 171.7 | 11.63× faster |
| Output reuse: logical or | 512 × 3, float64 | 3,450.1 | 290.0 | 11.90× faster |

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
