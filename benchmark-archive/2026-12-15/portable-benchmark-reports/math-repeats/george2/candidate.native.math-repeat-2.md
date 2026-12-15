# nvarray full benchmark (x86_64, linux)

**2026-12-15 13:49 MST** · **424 benchmark measurements** · **212 NumPy comparisons**

nvarray faster than NumPy: **204/212**
Median nvarray vs NumPy: **2.00× faster** · Average nvarray vs NumPy: **2.58× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| arcsin **NumPy wins** | 1,024 elements | 6,215.4 | 7,499.1 | 1.21× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,496.2 | 1,787.2 | 1.19× slower |
| Output reuse: logical xor **NumPy wins** | 512 × 3, float64 | 2,091.8 | 2,388.1 | 1.14× slower |
| Output reuse: arctan2 **NumPy wins** | 512 × 3, float64 | 22,656.8 | 25,747.2 | 1.14× slower |
| Output reuse: arcsin **NumPy wins** | 512 × 3, float64 | 9,222.5 | 10,325.2 | 1.12× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 667.6 | 742.1 | 1.11× slower |
| logical not **NumPy wins** | 1,024 elements | 1,062.5 | 1,131.2 | 1.06× slower |
| arctan **NumPy wins** | 1,024 elements | 6,256.5 | 6,487.2 | 1.04× slower |
| Output reuse: arctan | 512 × 3, float64 | 8,930.7 | 8,897.5 | 1.00× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,544.0 | 9,463.3 | 1.01× faster |
| Output reuse: power | 512 × 3, float64 | 25,081.1 | 24,824.3 | 1.01× faster |
| Output reuse: log | 512 × 3, float64 | 8,834.9 | 8,405.7 | 1.05× faster |
| log | 1,024 elements | 6,083.3 | 5,778.5 | 1.05× faster |
| power | 3 elements | 410.7 | 381.0 | 1.08× faster |
| power | 1,024 elements | 16,706.6 | 15,466.2 | 1.08× faster |
| pow | 1,024 elements | 16,689.2 | 15,425.9 | 1.08× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 943.0 | 871.0 | 1.08× faster |
| pow | 3 elements | 414.3 | 379.6 | 1.09× faster |
| log1p | 1,024 elements | 8,363.0 | 7,489.8 | 1.12× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 901.5 | 807.0 | 1.12× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 953.5 | 851.0 | 1.12× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,110.5 | 989.0 | 1.12× faster |
| logical and | 1,024 elements | 1,593.3 | 1,392.7 | 1.14× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 903.0 | 781.0 | 1.16× faster |
| Output reuse: arctan | 8 × 3, float64 | 514.3 | 444.2 | 1.16× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,056.0 | 3,486.5 | 1.16× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 965.5 | 823.5 | 1.17× faster |
| Output reuse: log | 8 × 3, float64 | 530.6 | 449.3 | 1.18× faster |
| Output reuse: log1p | 8 × 3, float64 | 568.6 | 480.9 | 1.18× faster |
| Output reuse: arcsin | 8 × 3, float64 | 528.1 | 443.6 | 1.19× faster |
| exp | 1,024 elements | 6,134.5 | 5,148.5 | 1.19× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,037.0 | 867.0 | 1.20× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,834.6 | 10,709.9 | 1.20× faster |
| logical xor | 1,024 elements | 1,598.0 | 1,313.6 | 1.22× faster |
| log2 | 1,024 elements | 7,464.0 | 6,009.6 | 1.24× faster |
| Output reuse: exp | 8 × 3, float64 | 521.8 | 419.0 | 1.25× faster |
| Output reuse: log2 | 8 × 3, float64 | 560.1 | 443.2 | 1.26× faster |
| Output reuse: exp | 512 × 3, float64 | 8,671.3 | 6,821.2 | 1.27× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,810.9 | 8,470.2 | 1.28× faster |
| Output reuse: log10 | 8 × 3, float64 | 614.1 | 471.2 | 1.30× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,026.0 | 778.5 | 1.32× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,262.5 | 956.5 | 1.32× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,626.5 | 3,504.5 | 1.32× faster |
| Output reuse: expm1 | 8 × 3, float64 | 556.7 | 419.5 | 1.33× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,980.5 | 2,896.0 | 1.37× faster |
| expm1 | 1,024 elements | 7,476.4 | 5,353.1 | 1.40× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,930.0 | 2,730.5 | 1.44× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,218.0 | 2,891.5 | 1.46× faster |
| log10 | 1,024 elements | 9,357.0 | 6,354.6 | 1.47× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,261.0 | 845.0 | 1.49× faster |
| Output reuse: power | 8 × 3, float64 | 1,067.0 | 712.4 | 1.50× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,845.6 | 7,870.1 | 1.51× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,489.5 | 987.0 | 1.51× faster |
| arctan2 | 1,024 elements | 16,694.8 | 10,889.3 | 1.53× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,582.4 | 2,334.7 | 1.53× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,326.5 | 863.5 | 1.54× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,085.0 | 12,350.5 | 1.55× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,655.4 | 8,825.4 | 1.55× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,192.0 | 12,304.5 | 1.56× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 25,950.0 | 16,601.0 | 1.56× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,363.0 | 860.0 | 1.58× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1,008.1 | 635.3 | 1.59× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 26,969.0 | 16,972.5 | 1.59× faster |
| Output reuse: logical not | 8 × 3, float64 | 404.9 | 254.1 | 1.59× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,370.5 | 851.0 | 1.61× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,270.5 | 787.5 | 1.61× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,421.0 | 852.5 | 1.67× faster |
| logical or | 1,024 elements | 1,595.6 | 953.4 | 1.67× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 26,157.5 | 15,616.0 | 1.68× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 27,497.0 | 16,302.0 | 1.69× faster |
| Output reuse: sinh | 8 × 3, float64 | 765.2 | 447.8 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,618.0 | 931.0 | 1.74× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,372.5 | 787.5 | 1.74× faster |
| in-place power | 1,024 elements | 820.0 | 470.0 | 1.74× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,800.5 | 2,748.5 | 1.75× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,604.0 | 914.5 | 1.75× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 784.4 | 446.6 | 1.76× faster |
| Output reuse: arccos | 8 × 3, float64 | 534.7 | 301.0 | 1.78× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,141.0 | 641.5 | 1.78× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,959.0 | 9,335.5 | 1.82× faster |
| expm1 | 3 elements | 376.2 | 206.2 | 1.82× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,617.5 | 882.5 | 1.83× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 22,039.0 | 11,943.5 | 1.85× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,449.0 | 9,417.5 | 1.85× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,682.5 | 907.0 | 1.86× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,628.5 | 866.0 | 1.88× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,687.0 | 897.0 | 1.88× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,996.0 | 2,124.5 | 1.88× faster |
| log | 3 elements | 373.0 | 197.8 | 1.89× faster |
| log2 | 3 elements | 377.1 | 198.9 | 1.90× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,201.0 | 631.5 | 1.90× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,056.0 | 553.0 | 1.91× faster |
| arctan | 3 elements | 376.0 | 196.8 | 1.91× faster |
| arcsin | 3 elements | 374.4 | 195.7 | 1.91× faster |
| log1p | 3 elements | 381.7 | 198.9 | 1.92× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,028.5 | 2,097.0 | 1.92× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,859.5 | 11,229.5 | 1.95× faster |
| logical xor | 3 elements | 374.5 | 191.5 | 1.96× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,703.0 | 2,914.0 | 1.96× faster |
| sinh | 3 elements | 397.1 | 201.7 | 1.97× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,691.0 | 2,889.0 | 1.97× faster |
| exp | 3 elements | 378.4 | 191.6 | 1.97× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,213.5 | 2,128.0 | 1.98× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,014.5 | 2,024.0 | 1.98× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.5 | 2,105.0 | 2.00× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,638.0 | 10,836.0 | 2.00× faster |
| logical or | 3 elements | 379.2 | 189.4 | 2.00× faster |
| squared distance | 1,024 elements | 1,583.8 | 790.3 | 2.00× faster |
| log10 | 3 elements | 397.3 | 196.0 | 2.03× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 22,275.5 | 10,830.0 | 2.06× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,820.0 | 874.0 | 2.08× faster |
| arcsinh | 3 elements | 404.3 | 193.6 | 2.09× faster |
| arctan2 | 3 elements | 411.0 | 195.0 | 2.11× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,996.5 | 912.0 | 2.19× faster |
| tan | 3 elements | 344.1 | 157.0 | 2.19× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,132.5 | 516.0 | 2.19× faster |
| Output reuse: tan | 8 × 3, float64 | 552.2 | 251.2 | 2.20× faster |
| integer pow | 3 elements, int64 | 363.9 | 165.5 | 2.20× faster |
| integer power | 3 elements, int64 | 364.0 | 165.5 | 2.20× faster |
| cos | 3 elements | 343.6 | 154.6 | 2.22× faster |
| arccos | 3 elements | 337.7 | 151.3 | 2.23× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,144.5 | 512.5 | 2.23× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,133.0 | 507.0 | 2.23× faster |
| sin | 3 elements | 342.1 | 152.3 | 2.25× faster |
| sinh | 1,024 elements | 13,914.5 | 6,150.6 | 2.26× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,982.0 | 11,027.5 | 2.27× faster |
| Output reuse: isinf | 8 × 3, float64 | 407.9 | 179.3 | 2.27× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,150.0 | 505.5 | 2.27× faster |
| sin out | 8 elements | 437.7 | 192.0 | 2.28× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,298.0 | 10,998.0 | 2.30× faster |
| integer power | 1,024 elements, int64 | 2,377.0 | 1,026.9 | 2.31× faster |
| Output reuse: cos | 8 × 3, float64 | 539.5 | 231.1 | 2.33× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,034.5 | 2,136.5 | 2.36× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,522.7 | 1,068.5 | 2.36× faster |
| integer pow | 1,024 elements, int64 | 2,372.9 | 999.3 | 2.37× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,431.5 | 602.5 | 2.38× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,094.5 | 2,141.0 | 2.38× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,828.5 | 2,019.5 | 2.39× faster |
| logical and | 3 elements | 381.7 | 159.4 | 2.39× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,157.0 | 481.0 | 2.41× faster |
| Output reuse: sin | 8 × 3, float64 | 555.1 | 230.4 | 2.41× faster |
| Output reuse: tan | 512 × 3, float64 | 11,159.8 | 4,630.4 | 2.41× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,216.0 | 917.5 | 2.42× faster |
| integer operator.power | 1,024 elements, int64 | 2,413.4 | 989.8 | 2.44× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,236.5 | 506.5 | 2.44× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,024.5 | 419.5 | 2.44× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,169.5 | 7,017.5 | 2.45× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,920.5 | 7,300.5 | 2.45× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,022.5 | 414.5 | 2.47× faster |
| integer operator.power | 3 elements, int64 | 386.9 | 156.7 | 2.47× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,844.8 | 739.2 | 2.50× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 17,837.0 | 7,097.5 | 2.51× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,692.0 | 7,007.5 | 2.52× faster |
| logical not | 3 elements | 336.4 | 132.2 | 2.54× faster |
| Output reuse: sinh | 512 × 3, float64 | 22,120.9 | 8,675.1 | 2.55× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,515.0 | 7,137.5 | 2.59× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,322.0 | 509.5 | 2.59× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 19,043.5 | 7,174.5 | 2.65× faster |
| arcsinh | 1,024 elements | 17,032.3 | 6,386.9 | 2.67× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,697.5 | 2,125.5 | 2.68× faster |
| tan | 1,024 elements | 8,135.7 | 3,031.0 | 2.68× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 20,003.5 | 7,432.0 | 2.69× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,468.5 | 541.5 | 2.71× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,455.5 | 535.0 | 2.72× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,771.0 | 2,111.0 | 2.73× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,423.0 | 518.0 | 2.75× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,479.5 | 537.5 | 2.75× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,458.0 | 529.5 | 2.75× faster |
| distance | 1,024 elements | 2,325.3 | 841.6 | 2.76× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,472.5 | 532.5 | 2.77× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,647.5 | 7,062.0 | 2.78× faster |
| sin out | 512 elements | 4,064.8 | 1,454.6 | 2.79× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,413.0 | 497.5 | 2.84× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,477.0 | 519.0 | 2.85× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,609.0 | 564.5 | 2.85× faster |
| Output reuse: sin | 512 × 3, float64 | 10,347.6 | 3,624.0 | 2.86× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,528.5 | 529.5 | 2.89× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,632.4 | 9,197.5 | 2.90× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,364.0 | 470.0 | 2.90× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,181.0 | 7,291.0 | 2.91× faster |
| Output reuse: cos | 512 × 3, float64 | 10,711.0 | 3,638.8 | 2.94× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,545.5 | 7,256.0 | 2.97× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,532.0 | 513.5 | 2.98× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,716.5 | 7,245.5 | 3.00× faster |
| arccos | 1,024 elements | 6,592.7 | 2,164.3 | 3.05× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,088.0 | 6,884.0 | 3.06× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,381.0 | 441.0 | 3.13× faster |
| sin | 1,024 elements | 6,825.5 | 2,102.7 | 3.25× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,699.5 | 1,079.3 | 3.43× faster |
| cos | 1,024 elements | 7,598.2 | 2,194.2 | 3.46× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,703.5 | 1,867.5 | 3.59× faster |
| in-place power | 3 elements | 531.0 | 143.0 | 3.71× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,767.0 | 7,106.5 | 3.91× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,333.0 | 7,106.0 | 3.99× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,414.5 | 1,606.5 | 3.99× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,479.1 | 783.8 | 4.44× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,233.0 | 9,242.5 | 4.46× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 42,506.0 | 9,211.5 | 4.61× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,086.5 | 8,575.5 | 5.84× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,528.0 | 8,616.5 | 5.86× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,665.3 | 251.2 | 6.63× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,688.0 | 251.4 | 6.71× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,503.3 | 202.3 | 7.43× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,666.8 | 213.3 | 7.81× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,599.3 | 179.2 | 8.92× faster |
| 3D vector distance | pre-existing rows | 1,565.4 | 121.3 | 12.91× faster |
| distance | 3 elements | 1,601.0 | 121.3 | 13.20× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,923.6 | 220.8 | 13.24× faster |
| 2D vector distance | pre-existing rows | 1,617.1 | 120.1 | 13.46× faster |
| 3D vector squared distance | pre-existing rows | 1,021.0 | 75.6 | 13.51× faster |
| 2D vector squared distance | pre-existing rows | 1,033.9 | 74.4 | 13.90× faster |
| squared distance | 3 elements | 1,056.9 | 75.8 | 13.94× faster |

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
