# nvarray common-path full benchmark (arm64, windows)

**2026-12-15 13:42 Mountain Standard Time** · **424 benchmark measurements** · **212 NumPy comparisons**

nvarray faster than NumPy: **202/212**
Median nvarray vs NumPy: **1.84× faster** · Average nvarray vs NumPy: **2.28× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 450.0 | 970.0 | 2.16× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 840.0 | 1,250.0 | 1.49× slower |
| logical xor **NumPy wins** | 1,024 elements | 927.0 | 1,324.0 | 1.43× slower |
| logical and **NumPy wins** | 1,024 elements | 1,014.9 | 1,355.8 | 1.34× slower |
| logical not **NumPy wins** | 1,024 elements | 680.1 | 816.1 | 1.20× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 9,250.0 | 9,700.0 | 1.05× slower |
| logical or **NumPy wins** | 1,024 elements | 1,016.5 | 1,036.5 | 1.02× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 9,100.0 | 9,200.0 | 1.01× slower |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 2,100.0 | same speed |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.0 | 500.0 | same speed |
| Output reuse: tan | 512 × 3, float64 | 4,580.0 | 4,480.0 | 1.02× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,635.0 | 1,580.0 | 1.03× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 10,000.0 | 9,550.0 | 1.05× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,600.0 | 9,100.0 | 1.05× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,000.0 | 1,700.0 | 1.18× faster |
| pow | 1,024 elements | 6,837.1 | 5,809.0 | 1.18× faster |
| power | 1,024 elements | 6,838.8 | 5,783.0 | 1.18× faster |
| Output reuse: cos | 512 × 3, float64 | 4,180.0 | 3,530.0 | 1.18× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| exp | 1,024 elements | 2,290.5 | 1,890.5 | 1.21× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,700.0 | 1.24× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| Output reuse: sin | 512 × 3, float64 | 4,540.0 | 3,610.0 | 1.26× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 2,100.0 | 1.29× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 500.0 | 1.30× faster |
| power | 3 elements | 268.8 | 202.3 | 1.33× faster |
| pow | 3 elements | 269.4 | 202.7 | 1.33× faster |
| Output reuse: log | 8 × 3, float64 | 310.0 | 230.0 | 1.35× faster |
| log | 1,024 elements | 3,203.0 | 2,345.0 | 1.37× faster |
| Output reuse: logical not | 8 × 3, float64 | 260.0 | 190.0 | 1.37× faster |
| log2 | 1,024 elements | 3,137.0 | 2,289.0 | 1.37× faster |
| Output reuse: log | 512 × 3, float64 | 4,520.0 | 3,250.0 | 1.39× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| Output reuse: exp | 512 × 3, float64 | 3,240.0 | 2,280.0 | 1.42× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,345.0 | 7,890.0 | 1.44× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,490.0 | 3,110.0 | 1.44× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,500.0 | 4,500.0 | 1.44× faster |
| Output reuse: exp | 8 × 3, float64 | 290.0 | 200.0 | 1.45× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,370.0 | 2,990.0 | 1.46× faster |
| Output reuse: log2 | 8 × 3, float64 | 310.0 | 210.0 | 1.48× faster |
| Output reuse: power | 512 × 3, float64 | 10,140.0 | 6,850.0 | 1.48× faster |
| arctan | 1,024 elements | 3,592.5 | 2,415.0 | 1.49× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,750.0 | 4,500.0 | 1.50× faster |
| in-place power | 3 elements | 300.0 | 200.0 | 1.50× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,290.0 | 1,515.0 | 1.51× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,700.0 | 1.53× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,300.0 | 1,500.0 | 1.53× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,650.0 | 1,700.0 | 1.56× faster |
| Output reuse: log1p | 8 × 3, float64 | 360.0 | 230.0 | 1.57× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,400.0 | 1.57× faster |
| Output reuse: arctan | 8 × 3, float64 | 330.0 | 210.0 | 1.57× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,190.0 | 3,250.0 | 1.60× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 500.0 | 1.60× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| Output reuse: expm1 | 8 × 3, float64 | 320.0 | 200.0 | 1.60× faster |
| expm1 | 1,024 elements | 3,004.0 | 1,869.0 | 1.61× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,500.0 | 3,415.0 | 1.61× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,170.0 | 3,820.0 | 1.62× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,670.0 | 1,030.0 | 1.62× faster |
| Output reuse: arcsin | 8 × 3, float64 | 350.0 | 215.0 | 1.63× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 2,200.0 | 1.64× faster |
| Output reuse: log10 | 8 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| Output reuse: tan | 8 × 3, float64 | 330.0 | 200.0 | 1.65× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 350.0 | 1.71× faster |
| Output reuse: cos | 8 × 3, float64 | 300.0 | 175.0 | 1.71× faster |
| Output reuse: sinh | 8 × 3, float64 | 360.0 | 210.0 | 1.71× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 1,600.0 | 1.72× faster |
| arcsin | 1,024 elements | 4,216.0 | 2,452.5 | 1.72× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| expm1 | 3 elements | 257.0 | 146.5 | 1.75× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 5,300.0 | 1.75× faster |
| log2 | 3 elements | 254.0 | 144.5 | 1.76× faster |
| exp | 3 elements | 251.0 | 142.5 | 1.76× faster |
| sinh | 3 elements | 257.5 | 146.0 | 1.76× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,300.0 | 4,700.0 | 1.77× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,300.0 | 4,700.0 | 1.77× faster |
| log | 3 elements | 249.0 | 140.5 | 1.77× faster |
| log1p | 1,024 elements | 4,860.0 | 2,742.0 | 1.77× faster |
| arcsin | 3 elements | 255.0 | 143.5 | 1.78× faster |
| Output reuse: sin | 8 × 3, float64 | 320.0 | 180.0 | 1.78× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| integer pow | 3 elements, int64 | 246.5 | 137.7 | 1.79× faster |
| logical xor | 3 elements | 248.8 | 138.9 | 1.79× faster |
| integer power | 3 elements, int64 | 249.6 | 138.9 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 900.0 | 500.0 | 1.80× faster |
| log10 | 3 elements | 261.5 | 144.0 | 1.82× faster |
| logical or | 3 elements | 254.2 | 139.5 | 1.82× faster |
| log1p | 3 elements | 270.5 | 148.0 | 1.83× faster |
| arctan | 3 elements | 265.5 | 145.0 | 1.83× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,080.0 | 3,840.0 | 1.84× faster |
| log10 | 1,024 elements | 4,717.0 | 2,538.5 | 1.86× faster |
| arcsinh | 3 elements | 272.5 | 145.5 | 1.87× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 750.0 | 400.0 | 1.88× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 750.0 | 400.0 | 1.88× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 400.0 | 210.0 | 1.90× faster |
| sin out | 512 elements | 2,730.0 | 1,415.0 | 1.93× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 560.0 | 290.0 | 1.93× faster |
| Output reuse: power | 8 × 3, float64 | 550.0 | 280.0 | 1.96× faster |
| logical and | 3 elements | 254.7 | 129.6 | 1.97× faster |
| arctan2 | 1,024 elements | 8,673.7 | 4,401.9 | 1.97× faster |
| sinh | 1,024 elements | 4,932.5 | 2,475.5 | 1.99× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,600.0 | 4,800.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| sin out | 8 elements | 280.0 | 140.0 | 2.00× faster |
| Output reuse: arccos | 8 × 3, float64 | 340.0 | 170.0 | 2.00× faster |
| Output reuse: isinf | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| integer power | 1,024 elements, int64 | 1,305.0 | 651.5 | 2.00× faster |
| integer pow | 1,024 elements, int64 | 1,307.5 | 652.6 | 2.00× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 5,500.0 | 2.05× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,700.0 | 2.06× faster |
| Output reuse: log10 | 512 × 3, float64 | 6,830.0 | 3,280.0 | 2.08× faster |
| integer operator.power | 1,024 elements, int64 | 1,324.4 | 634.4 | 2.09× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,600.0 | 5,500.0 | 2.11× faster |
| arccos | 3 elements | 234.8 | 111.1 | 2.11× faster |
| cos | 3 elements | 234.2 | 109.7 | 2.13× faster |
| arctan2 | 3 elements | 270.4 | 126.4 | 2.14× faster |
| sin | 3 elements | 236.5 | 110.3 | 2.14× faster |
| integer operator.power | 3 elements, int64 | 260.5 | 120.3 | 2.17× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 300.0 | 2.17× faster |
| tan | 3 elements | 238.5 | 109.6 | 2.18× faster |
| cos | 1,024 elements | 2,845.9 | 1,295.5 | 2.20× faster |
| Output reuse: sinh | 512 × 3, float64 | 7,150.0 | 3,240.0 | 2.21× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,000.0 | 6,300.0 | 2.22× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| logical not | 3 elements | 231.9 | 102.9 | 2.25× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,200.0 | 6,300.0 | 2.25× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,800.0 | 3,900.0 | 2.26× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,200.0 | 3,600.0 | 2.28× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 3,900.0 | 2.28× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 350.0 | 2.29× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 350.0 | 2.29× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 350.0 | 2.29× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 3,900.0 | 2.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,100.0 | 3,900.0 | 2.33× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,100.0 | 3,900.0 | 2.33× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,350.0 | 4,000.0 | 2.34× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,310.0 | 560.0 | 2.34× faster |
| arcsinh | 1,024 elements | 6,723.5 | 2,866.0 | 2.35× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,500.0 | 3,600.0 | 2.36× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,200.0 | 4,400.0 | 2.55× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 9,815.0 | 3,780.0 | 2.60× faster |
| tan | 1,024 elements | 3,721.9 | 1,431.2 | 2.60× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,500.0 | 4,400.0 | 2.61× faster |
| in-place power | 1,024 elements | 799.9 | 300.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 4,500.0 | 2.69× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,100.0 | 400.0 | 2.75× faster |
| squared distance | 1,024 elements | 1,375.2 | 477.3 | 2.88× faster |
| sin | 1,024 elements | 4,112.3 | 1,421.0 | 2.89× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,300.0 | 4,200.0 | 2.93× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,390.0 | 780.0 | 3.06× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 4,500.0 | 3.27× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15,000.0 | 4,500.0 | 3.33× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 13,700.0 | 3,900.0 | 3.51× faster |
| distance | 1,024 elements | 1,818.7 | 513.3 | 3.54× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 13,500.0 | 3,800.0 | 3.55× faster |
| arccos | 1,024 elements | 4,577.8 | 1,282.1 | 3.57× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,240.0 | 530.0 | 4.23× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 20,250.0 | 4,200.0 | 4.82× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,000.0 | 4,100.0 | 4.88× faster |
| Output reuse: logical xor | 8 × 3, float64 | 935.0 | 185.0 | 5.05× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,030.0 | 180.0 | 5.72× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,030.0 | 170.0 | 6.06× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,000.0 | 160.0 | 6.25× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,070.0 | 140.0 | 7.64× faster |
| 3D vector squared distance | pre-existing rows | 671.5 | 75.9 | 8.85× faster |
| squared distance | 3 elements | 682.3 | 75.4 | 9.05× faster |
| 2D vector squared distance | pre-existing rows | 676.7 | 72.1 | 9.39× faster |
| 3D vector distance | pre-existing rows | 1,081.4 | 115.0 | 9.40× faster |
| distance | 3 elements | 1,085.8 | 114.2 | 9.51× faster |
| 2D vector distance | pre-existing rows | 1,086.2 | 112.7 | 9.64× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,500.0 | 190.0 | 13.16× faster |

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
