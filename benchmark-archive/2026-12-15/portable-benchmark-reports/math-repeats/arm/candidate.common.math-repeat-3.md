# nvarray common-path full benchmark (aarch64, linux)

**2026-12-15 13:45 MST** · **424 benchmark measurements** · **212 NumPy comparisons**

nvarray faster than NumPy: **212/212**
Median nvarray vs NumPy: **1.83× faster** · Average nvarray vs NumPy: **2.29× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| logical and | 1,024 elements | 751.5 | 648.6 | 1.16× faster |
| Output reuse: isinf | 512 × 3, float64 | 475.0 | 400.0 | 1.19× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,630.0 | 9,530.0 | 1.22× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,700.0 | 10,400.0 | 1.22× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,750.0 | 10,300.0 | 1.24× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| in-place power | 1,024 elements | 1,000.0 | 800.0 | 1.25× faster |
| exp | 1,024 elements | 3,187.5 | 2,540.0 | 1.25× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| Output reuse: tan | 512 × 3, float64 | 6,110.0 | 4,730.0 | 1.29× faster |
| power | 1,024 elements | 7,162.8 | 5,530.6 | 1.30× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,700.0 | 9,000.0 | 1.30× faster |
| pow | 1,024 elements | 7,175.5 | 5,497.1 | 1.31× faster |
| arctan | 1,024 elements | 3,665.0 | 2,793.0 | 1.31× faster |
| log | 1,024 elements | 3,624.5 | 2,745.0 | 1.32× faster |
| Output reuse: logical not | 512 × 3, float64 | 995.0 | 750.0 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| Output reuse: exp | 512 × 3, float64 | 4,860.0 | 3,570.0 | 1.36× faster |
| logical xor | 1,024 elements | 847.8 | 620.2 | 1.37× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 12,400.0 | 9,000.0 | 1.38× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 650.0 | 1.38× faster |
| log2 | 1,024 elements | 3,623.5 | 2,601.5 | 1.39× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,580.0 | 3,930.0 | 1.42× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| Output reuse: cos | 512 × 3, float64 | 5,810.0 | 4,055.0 | 1.43× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,150.0 | 800.0 | 1.44× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,225.0 | 3,620.0 | 1.44× faster |
| Output reuse: logical not | 8 × 3, float64 | 320.0 | 220.0 | 1.45× faster |
| Output reuse: log | 512 × 3, float64 | 5,560.0 | 3,795.0 | 1.47× faster |
| logical not | 1,024 elements | 684.2 | 463.8 | 1.48× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,540.0 | 4,410.0 | 1.48× faster |
| Output reuse: sin | 512 × 3, float64 | 6,170.0 | 4,160.0 | 1.48× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| arcsin | 1,024 elements | 4,133.0 | 2,747.5 | 1.50× faster |
| arctan2 | 1,024 elements | 8,826.3 | 5,865.3 | 1.50× faster |
| Output reuse: exp | 8 × 3, float64 | 380.0 | 250.0 | 1.52× faster |
| sin out | 512 elements | 2,360.0 | 1,540.0 | 1.53× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 650.0 | 1.54× faster |
| pow | 3 elements | 257.3 | 167.0 | 1.54× faster |
| power | 3 elements | 256.4 | 166.2 | 1.54× faster |
| Output reuse: power | 512 × 3, float64 | 10,660.0 | 6,870.0 | 1.55× faster |
| Output reuse: log | 8 × 3, float64 | 390.0 | 250.0 | 1.56× faster |
| Output reuse: log2 | 8 × 3, float64 | 390.0 | 250.0 | 1.56× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| Output reuse: arctan | 8 × 3, float64 | 380.0 | 240.0 | 1.58× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,275.0 | 790.0 | 1.61× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 800.0 | 1.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,600.0 | 1.62× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,650.0 | 1.64× faster |
| Output reuse: log1p | 8 × 3, float64 | 410.0 | 250.0 | 1.64× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,700.0 | 1.65× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,700.0 | 1.65× faster |
| Output reuse: tan | 8 × 3, float64 | 400.0 | 240.0 | 1.67× faster |
| Output reuse: arcsin | 8 × 3, float64 | 400.0 | 240.0 | 1.67× faster |
| log1p | 1,024 elements | 5,003.0 | 2,976.5 | 1.68× faster |
| Output reuse: expm1 | 8 × 3, float64 | 405.0 | 240.0 | 1.69× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,780.0 | 3,980.0 | 1.70× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| sin out | 8 elements | 330.0 | 190.0 | 1.74× faster |
| Output reuse: sin | 8 × 3, float64 | 400.0 | 230.0 | 1.74× faster |
| Output reuse: cos | 8 × 3, float64 | 400.0 | 230.0 | 1.74× faster |
| expm1 | 3 elements | 243.5 | 139.5 | 1.75× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,730.0 | 4,419.9 | 1.75× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,600.0 | 1.75× faster |
| Output reuse: log10 | 8 × 3, float64 | 440.0 | 250.0 | 1.76× faster |
| logical or | 1,024 elements | 743.6 | 421.2 | 1.77× faster |
| Output reuse: isinf | 8 × 3, float64 | 320.0 | 180.0 | 1.78× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 640.0 | 360.0 | 1.78× faster |
| log | 3 elements | 234.5 | 131.5 | 1.78× faster |
| log2 | 3 elements | 235.0 | 131.5 | 1.79× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| exp | 3 elements | 240.5 | 133.0 | 1.81× faster |
| logical or | 3 elements | 244.0 | 134.0 | 1.82× faster |
| Output reuse: expm1 | 512 × 3, float64 | 6,150.0 | 3,370.0 | 1.82× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| logical xor | 3 elements | 248.3 | 134.8 | 1.84× faster |
| log1p | 3 elements | 256.5 | 139.0 | 1.85× faster |
| arcsin | 3 elements | 238.0 | 128.5 | 1.85× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| arctan2 | 3 elements | 255.5 | 137.2 | 1.86× faster |
| arctan | 3 elements | 251.5 | 135.0 | 1.86× faster |
| integer power | 1,024 elements, int64 | 1,513.2 | 811.9 | 1.86× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,500.0 | 1.87× faster |
| integer operator.power | 1,024 elements, int64 | 1,511.1 | 808.6 | 1.87× faster |
| log10 | 3 elements | 247.0 | 132.0 | 1.87× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,700.0 | 1.88× faster |
| Output reuse: arccos | 8 × 3, float64 | 420.0 | 220.0 | 1.91× faster |
| expm1 | 1,024 elements | 3,881.0 | 2,026.5 | 1.92× faster |
| Output reuse: sinh | 8 × 3, float64 | 460.0 | 240.0 | 1.92× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,800.0 | 5,100.0 | 1.92× faster |
| logical and | 3 elements | 258.0 | 134.0 | 1.93× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,350.0 | 700.0 | 1.93× faster |
| tan | 3 elements | 219.2 | 113.5 | 1.93× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 1,600.0 | 1.94× faster |
| integer pow | 1,024 elements, int64 | 1,495.1 | 771.6 | 1.94× faster |
| log10 | 1,024 elements | 5,284.5 | 2,716.5 | 1.95× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 10,000.0 | 5,100.0 | 1.96× faster |
| integer pow | 3 elements, int64 | 239.2 | 120.5 | 1.99× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 480.0 | 240.0 | 2.00× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,920.0 | 960.0 | 2.00× faster |
| integer operator.power | 3 elements, int64 | 260.9 | 129.4 | 2.02× faster |
| sinh | 3 elements | 261.0 | 129.0 | 2.02× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,980.0 | 3,930.0 | 2.03× faster |
| cos | 3 elements | 219.2 | 107.5 | 2.04× faster |
| arcsinh | 3 elements | 276.0 | 134.5 | 2.05× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 1,500.0 | 2.07× faster |
| Output reuse: power | 8 × 3, float64 | 620.0 | 300.0 | 2.07× faster |
| integer power | 3 elements, int64 | 252.4 | 121.9 | 2.07× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 1,800.0 | 2.11× faster |
| sin | 3 elements | 231.0 | 108.1 | 2.14× faster |
| arccos | 3 elements | 231.9 | 107.7 | 2.15× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 10,000.0 | 4,600.0 | 2.17× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,750.0 | 2.23× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 10,200.0 | 4,500.0 | 2.27× faster |
| logical not | 3 elements | 233.1 | 100.9 | 2.31× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 12,300.0 | 5,300.0 | 2.32× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 12,150.0 | 5,200.0 | 2.34× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 1,550.0 | 2.45× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,300.0 | 5,000.0 | 2.46× faster |
| arcsinh | 1,024 elements | 7,292.0 | 2,954.0 | 2.47× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 14,250.0 | 5,700.0 | 2.50× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 14,100.0 | 5,600.0 | 2.52× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,700.0 | 5,000.0 | 2.54× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,280.0 | 500.0 | 2.56× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 11,050.0 | 4,200.0 | 2.63× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 4,200.0 | 2.64× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 11,090.0 | 4,170.0 | 2.66× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,375.0 | 890.0 | 2.67× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 11,300.0 | 4,200.0 | 2.69× faster |
| sin | 1,024 elements | 3,924.4 | 1,458.4 | 2.69× faster |
| squared distance | 1,024 elements | 1,348.9 | 501.1 | 2.69× faster |
| sinh | 1,024 elements | 6,474.5 | 2,384.5 | 2.72× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 11,300.0 | 4,150.0 | 2.72× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 16,100.0 | 5,900.0 | 2.73× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 15,500.0 | 5,600.0 | 2.77× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 12,300.0 | 4,400.0 | 2.80× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,600.0 | 4,500.0 | 2.80× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,650.0 | 580.0 | 2.84× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 4,000.0 | 2.92× faster |
| Output reuse: sinh | 512 × 3, float64 | 10,260.0 | 3,470.0 | 2.96× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,800.0 | 4,300.0 | 2.98× faster |
| tan | 1,024 elements | 4,370.5 | 1,458.5 | 3.00× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 12,000.0 | 4,000.0 | 3.00× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,100.0 | 4,350.0 | 3.01× faster |
| arccos | 1,024 elements | 4,283.5 | 1,360.7 | 3.15× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,230.0 | 690.0 | 3.23× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,300.0 | 3.38× faster |
| distance | 1,024 elements | 1,741.2 | 506.1 | 3.44× faster |
| cos | 1,024 elements | 4,309.9 | 1,238.1 | 3.48× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 1,300.0 | 3.54× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,900.0 | 4,200.0 | 4.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 20,000.0 | 4,900.0 | 4.08× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 20,300.0 | 4,800.0 | 4.23× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 17,400.0 | 4,100.0 | 4.24× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,070.0 | 220.0 | 4.86× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,070.0 | 220.0 | 4.86× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 21,850.0 | 4,400.0 | 4.97× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,200.0 | 4,400.0 | 5.05× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,070.0 | 210.0 | 5.10× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,070.0 | 200.0 | 5.35× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,110.0 | 180.0 | 6.17× faster |
| 3D vector squared distance | pre-existing rows | 614.9 | 72.9 | 8.43× faster |
| 2D vector squared distance | pre-existing rows | 611.5 | 72.4 | 8.45× faster |
| squared distance | 3 elements | 617.0 | 72.2 | 8.55× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,955.0 | 220.0 | 8.89× faster |
| 2D vector distance | pre-existing rows | 1,030.3 | 103.3 | 9.97× faster |
| 3D vector distance | pre-existing rows | 1,032.1 | 103.4 | 9.98× faster |
| distance | 3 elements | 1,039.2 | 103.1 | 10.08× faster |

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
