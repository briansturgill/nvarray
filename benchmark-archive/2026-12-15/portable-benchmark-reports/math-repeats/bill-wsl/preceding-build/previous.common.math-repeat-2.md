# nvarray common-path full benchmark (x86_64, linux)

**2026-12-15 13:49 MST** · **424 benchmark measurements** · **212 NumPy comparisons**

nvarray faster than NumPy: **186/212**
Median nvarray vs NumPy: **1.86× faster** · Average nvarray vs NumPy: **2.31× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| log2 **NumPy wins** | 1,024 elements | 5,200.6 | 7,032.6 | 1.35× slower |
| Output reuse: log **NumPy wins** | 512 × 3, float64 | 7,295.1 | 9,350.1 | 1.28× slower |
| log **NumPy wins** | 1,024 elements | 4,933.1 | 6,119.6 | 1.24× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 835.0 | 1,010.1 | 1.21× slower |
| Output reuse: arcsin **NumPy wins** | 512 × 3, float64 | 8,705.1 | 10,370.1 | 1.19× slower |
| Output reuse: log1p **NumPy wins** | 512 × 3, float64 | 9,790.1 | 11,575.1 | 1.18× slower |
| Output reuse: log2 **NumPy wins** | 512 × 3, float64 | 7,680.1 | 8,960.1 | 1.17× slower |
| log1p **NumPy wins** | 1,024 elements | 7,194.6 | 8,291.6 | 1.15× slower |
| arcsin **NumPy wins** | 1,024 elements | 6,711.1 | 7,576.6 | 1.13× slower |
| 2D log1p finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 1,100.0 | 1,200.0 | 1.09× slower |
| Output reuse: power **NumPy wins** | 512 × 3, float64 | 23,040.3 | 25,000.4 | 1.09× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,640.1 | 1,750.0 | 1.07× slower |
| Output reuse: expm1 **NumPy wins** | 512 × 3, float64 | 8,290.1 | 8,795.1 | 1.06× slower |
| Output reuse: arctan2 **NumPy wins** | 512 × 3, float64 | 22,440.3 | 23,775.3 | 1.06× slower |
| expm1 **NumPy wins** | 1,024 elements | 5,748.6 | 6,059.1 | 1.05× slower |
| Output reuse: log **NumPy wins** | 8 × 3, float64 | 510.0 | 535.0 | 1.05× slower |
| Output reuse: logical xor **NumPy wins** | 512 × 3, float64 | 2,490.0 | 2,560.0 | 1.03× slower |
| Output reuse: exp **NumPy wins** | 512 × 3, float64 | 7,250.1 | 7,380.1 | 1.02× slower |
| power **NumPy wins** | 1,024 elements | 14,156.2 | 14,395.2 | 1.02× slower |
| pow **NumPy wins** | 1,024 elements | 14,178.2 | 14,412.2 | 1.02× slower |
| Output reuse: arccos **NumPy wins** | 512 × 3, float64 | 9,410.1 | 9,415.1 | 1.00× slower |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 1,000.0 | same speed |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 900.0 | same speed |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 1,000.0 | same speed |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 1,000.0 | same speed |
| Output reuse: log2 | 8 × 3, float64 | 520.0 | 520.0 | same speed |
| logical and | 1,024 elements | 1,608.4 | 1,606.7 | 1.00× faster |
| exp | 1,024 elements | 5,630.1 | 5,587.1 | 1.01× faster |
| logical xor | 1,024 elements | 1,595.8 | 1,581.8 | 1.01× faster |
| Output reuse: expm1 | 8 × 3, float64 | 540.0 | 530.0 | 1.02× faster |
| Output reuse: arctan | 8 × 3, float64 | 530.0 | 520.0 | 1.02× faster |
| Output reuse: log10 | 8 × 3, float64 | 580.0 | 560.0 | 1.04× faster |
| Output reuse: arctan | 512 × 3, float64 | 9,290.1 | 8,920.1 | 1.04× faster |
| arctan | 1,024 elements | 6,362.1 | 5,878.1 | 1.08× faster |
| Output reuse: sin | 512 × 3, float64 | 8,795.1 | 8,070.1 | 1.09× faster |
| Output reuse: log1p | 8 × 3, float64 | 625.0 | 570.0 | 1.10× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| Output reuse: cos | 512 × 3, float64 | 8,780.1 | 7,960.1 | 1.10× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| logical not | 1,024 elements | 1,096.5 | 982.6 | 1.12× faster |
| Output reuse: power | 8 × 3, float64 | 950.0 | 840.0 | 1.13× faster |
| Output reuse: arcsin | 8 × 3, float64 | 590.1 | 520.0 | 1.13× faster |
| Output reuse: exp | 8 × 3, float64 | 580.0 | 500.1 | 1.16× faster |
| arctan2 | 1,024 elements | 15,044.2 | 12,740.2 | 1.18× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 1,100.0 | 1.18× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| pow | 3 elements | 460.7 | 379.1 | 1.22× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.5 | 1.22× faster |
| Output reuse: sinh | 8 × 3, float64 | 640.0 | 520.0 | 1.23× faster |
| log10 | 1,024 elements | 7,714.6 | 6,263.6 | 1.23× faster |
| power | 3 elements | 465.9 | 378.2 | 1.23× faster |
| sin out | 512 elements | 3,860.1 | 3,070.1 | 1.26× faster |
| Output reuse: logical not | 8 × 3, float64 | 430.0 | 340.0 | 1.26× faster |
| Output reuse: log10 | 512 × 3, float64 | 11,810.2 | 9,215.1 | 1.28× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,050.0 | 800.0 | 1.31× faster |
| Output reuse: tan | 512 × 3, float64 | 11,015.2 | 8,230.1 | 1.34× faster |
| Output reuse: sin | 8 × 3, float64 | 540.0 | 400.0 | 1.35× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 935.1 | 680.0 | 1.38× faster |
| Output reuse: cos | 8 × 3, float64 | 515.0 | 370.0 | 1.39× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 16,150.0 | 11,600.0 | 1.39× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 16,500.0 | 11,600.0 | 1.42× faster |
| Output reuse: arccos | 8 × 3, float64 | 560.0 | 380.0 | 1.47× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,920.0 | 2,620.1 | 1.50× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,750.5 | 13,200.0 | 1.50× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 3,000.0 | 1.50× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,400.0 | 2,900.0 | 1.52× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 15,500.0 | 10,200.0 | 1.52× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 21,500.0 | 14,100.0 | 1.52× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 20,001.0 | 13,100.5 | 1.53× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 21,300.0 | 13,850.5 | 1.54× faster |
| Output reuse: tan | 8 × 3, float64 | 570.0 | 370.0 | 1.54× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 900.0 | 1.56× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 15,950.5 | 10,201.0 | 1.56× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 800.0 | 510.1 | 1.57× faster |
| sinh | 3 elements | 391.0 | 245.0 | 1.60× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,800.0 | 13,500.0 | 1.61× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 800.0 | 1.62× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 1,100.0 | 1.64× faster |
| sin out | 8 elements | 540.0 | 330.0 | 1.64× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,500.0 | 900.0 | 1.67× faster |
| Output reuse: isinf | 8 × 3, float64 | 420.0 | 250.0 | 1.68× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 22,500.0 | 13,200.0 | 1.70× faster |
| arcsinh | 3 elements | 463.0 | 270.0 | 1.71× faster |
| log1p | 3 elements | 435.5 | 252.5 | 1.72× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,601.0 | 13,100.0 | 1.73× faster |
| exp | 3 elements | 465.5 | 267.5 | 1.74× faster |
| log | 3 elements | 389.0 | 221.0 | 1.76× faster |
| logical or | 1,024 elements | 1,585.0 | 899.0 | 1.76× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| log2 | 3 elements | 383.5 | 215.5 | 1.78× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 23,550.5 | 13,200.0 | 1.78× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,800.0 | 1,000.0 | 1.80× faster |
| in-place power | 1,024 elements | 900.0 | 500.0 | 1.80× faster |
| log10 | 3 elements | 381.0 | 211.5 | 1.80× faster |
| arcsin | 3 elements | 441.0 | 243.0 | 1.81× faster |
| expm1 | 3 elements | 457.5 | 246.5 | 1.86× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| integer pow | 1,024 elements, int64 | 1,974.8 | 1,050.9 | 1.88× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 15,150.5 | 8,000.0 | 1.89× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 950.0 | 1.89× faster |
| arctan | 3 elements | 461.5 | 241.5 | 1.91× faster |
| integer operator.power | 1,024 elements, int64 | 2,004.6 | 1,048.2 | 1.91× faster |
| logical xor | 3 elements | 419.8 | 217.6 | 1.93× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 15,900.0 | 8,100.0 | 1.96× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 15,700.0 | 7,900.0 | 1.99× faster |
| arccos | 3 elements | 380.1 | 191.1 | 1.99× faster |
| sinh | 1,024 elements | 10,929.1 | 5,490.1 | 1.99× faster |
| squared distance | 1,024 elements | 1,867.5 | 934.7 | 2.00× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,000.0 | 1,000.0 | 2.00× faster |
| cos | 3 elements | 384.2 | 191.7 | 2.00× faster |
| logical or | 3 elements | 424.5 | 211.2 | 2.01× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 16,500.0 | 8,200.0 | 2.01× faster |
| tan | 3 elements | 367.8 | 182.3 | 2.02× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 3,900.0 | 1,900.0 | 2.05× faster |
| sin | 3 elements | 366.5 | 178.2 | 2.06× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,200.0 | 3,000.0 | 2.07× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,250.0 | 3,000.0 | 2.08× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 2,100.0 | 1,000.0 | 2.10× faster |
| arctan2 | 3 elements | 449.7 | 212.5 | 2.12× faster |
| Output reuse: sinh | 512 × 3, float64 | 18,235.3 | 8,605.1 | 2.12× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| integer pow | 3 elements, int64 | 409.5 | 187.3 | 2.19× faster |
| integer power | 1,024 elements, int64 | 2,232.8 | 1,021.2 | 2.19× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,100.5 | 8,700.0 | 2.20× faster |
| logical not | 3 elements | 358.8 | 161.4 | 2.22× faster |
| integer power | 3 elements, int64 | 460.5 | 207.0 | 2.22× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,500.0 | 8,650.0 | 2.25× faster |
| logical and | 3 elements | 425.8 | 188.3 | 2.26× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,200.0 | 8,000.0 | 2.27× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,850.0 | 800.0 | 2.31× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,850.5 | 800.0 | 2.31× faster |
| integer operator.power | 3 elements, int64 | 438.9 | 185.8 | 2.36× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 18,700.0 | 7,850.0 | 2.38× faster |
| sin | 1,024 elements | 6,392.0 | 2,636.2 | 2.42× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 23,600.0 | 9,700.0 | 2.43× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,800.0 | 2.44× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 23,850.5 | 9,700.0 | 2.46× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 19,400.0 | 7,800.5 | 2.49× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 19,650.5 | 7,800.0 | 2.52× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,350.0 | 1,700.0 | 2.56× faster |
| Output reuse: isposinf | 512 × 3, float64 | 3,080.1 | 1,200.0 | 2.57× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,700.0 | 2.59× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,700.0 | 2.59× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 18,400.5 | 7,100.5 | 2.59× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 18,900.5 | 7,100.0 | 2.66× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 700.0 | 2.71× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,000.0 | 1,800.0 | 2.78× faster |
| arcsinh | 1,024 elements | 19,507.2 | 6,642.1 | 2.94× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,000.0 | 1,700.0 | 2.94× faster |
| cos | 1,024 elements | 6,869.7 | 2,310.5 | 2.97× faster |
| in-place power | 3 elements | 600.0 | 200.0 | 3.00× faster |
| arccos | 1,024 elements | 6,828.8 | 2,274.9 | 3.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,400.0 | 3.07× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,500.0 | 1,700.0 | 3.24× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,200.0 | 1,900.0 | 3.26× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,200.0 | 1,900.0 | 3.26× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 25,500.0 | 7,800.0 | 3.27× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,600.0 | 1,400.0 | 3.29× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,600.0 | 1,700.0 | 3.29× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 1,700.0 | 3.29× faster |
| distance | 1,024 elements | 2,862.3 | 868.7 | 3.29× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 30,790.4 | 9,170.2 | 3.36× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 25,901.0 | 7,700.0 | 3.36× faster |
| tan | 1,024 elements | 8,267.4 | 2,456.3 | 3.37× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,660.0 | 750.0 | 3.55× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,885.0 | 1,350.0 | 3.62× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 35,200.0 | 9,200.0 | 3.83× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 35,701.0 | 9,150.5 | 3.90× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,500.0 | 1,300.0 | 4.23× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,640.1 | 980.0 | 4.73× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,710.0 | 360.0 | 4.75× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,720.0 | 330.0 | 5.21× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,685.0 | 290.0 | 5.81× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 52,701.0 | 8,601.0 | 6.13× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 53,201.0 | 8,600.0 | 6.19× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,650.0 | 250.0 | 6.60× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 2,065.0 | 305.0 | 6.77× faster |
| 3D vector squared distance | pre-existing rows | 1,092.3 | 113.0 | 9.67× faster |
| squared distance | 3 elements | 1,116.9 | 114.0 | 9.80× faster |
| 2D vector squared distance | pre-existing rows | 1,105.8 | 110.5 | 10.01× faster |
| Output reuse: logical or | 512 × 3, float64 | 3,360.1 | 290.0 | 11.59× faster |
| 3D vector distance | pre-existing rows | 2,005.3 | 164.5 | 12.19× faster |
| distance | 3 elements | 2,039.5 | 165.8 | 12.30× faster |
| 2D vector distance | pre-existing rows | 2,006.1 | 162.6 | 12.34× faster |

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
