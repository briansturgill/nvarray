# nvarray common-path full benchmark (x86_64, linux)

**2026-12-15 13:49 MST** · **424 benchmark measurements** · **212 NumPy comparisons**

nvarray faster than NumPy: **199/212**
Median nvarray vs NumPy: **1.97× faster** · Average nvarray vs NumPy: **2.51× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| logical xor **NumPy wins** | 1,024 elements | 1,592.7 | 3,190.1 | 2.00× slower |
| Output reuse: logical xor **NumPy wins** | 512 × 3, float64 | 2,068.4 | 3,262.7 | 1.58× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 672.4 | 928.0 | 1.38× slower |
| logical or **NumPy wins** | 1,024 elements | 1,593.8 | 1,937.6 | 1.22× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,493.7 | 1,791.1 | 1.20× slower |
| arctan **NumPy wins** | 1,024 elements | 6,276.9 | 7,194.4 | 1.15× slower |
| Output reuse: arcsin **NumPy wins** | 512 × 3, float64 | 9,226.8 | 10,544.3 | 1.14× slower |
| Output reuse: arctan2 **NumPy wins** | 512 × 3, float64 | 22,623.3 | 25,678.4 | 1.14× slower |
| arcsin **NumPy wins** | 1,024 elements | 6,251.6 | 7,067.6 | 1.13× slower |
| logical and **NumPy wins** | 1,024 elements | 1,591.4 | 1,730.0 | 1.09× slower |
| log **NumPy wins** | 1,024 elements | 6,127.2 | 6,544.2 | 1.07× slower |
| logical not **NumPy wins** | 1,024 elements | 1,061.7 | 1,130.7 | 1.06× slower |
| Output reuse: arccos **NumPy wins** | 512 × 3, float64 | 9,534.2 | 9,597.9 | 1.01× slower |
| Output reuse: arctan | 512 × 3, float64 | 9,004.9 | 8,948.2 | 1.01× faster |
| Output reuse: power | 512 × 3, float64 | 25,015.8 | 24,772.9 | 1.01× faster |
| Output reuse: log | 512 × 3, float64 | 8,816.5 | 8,498.4 | 1.04× faster |
| pow | 1,024 elements | 16,756.4 | 15,609.9 | 1.07× faster |
| power | 1,024 elements | 16,749.6 | 15,565.1 | 1.08× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,540.1 | 3,285.2 | 1.08× faster |
| log1p | 1,024 elements | 8,379.5 | 7,762.9 | 1.08× faster |
| exp | 1,024 elements | 6,033.0 | 5,503.1 | 1.10× faster |
| power | 3 elements | 416.4 | 379.0 | 1.10× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 961.0 | 873.5 | 1.10× faster |
| pow | 3 elements | 416.5 | 375.9 | 1.11× faster |
| Output reuse: log | 8 × 3, float64 | 504.1 | 451.9 | 1.12× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 956.5 | 856.5 | 1.12× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,146.5 | 1,012.0 | 1.13× faster |
| Output reuse: arctan | 8 × 3, float64 | 514.0 | 448.8 | 1.15× faster |
| log2 | 1,024 elements | 7,469.7 | 6,469.9 | 1.15× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,017.0 | 877.5 | 1.16× faster |
| Output reuse: log1p | 8 × 3, float64 | 563.3 | 485.4 | 1.16× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 956.0 | 820.5 | 1.17× faster |
| Output reuse: arcsin | 8 × 3, float64 | 524.9 | 449.0 | 1.17× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,829.2 | 10,792.6 | 1.19× faster |
| Output reuse: exp | 8 × 3, float64 | 500.1 | 416.9 | 1.20× faster |
| Output reuse: log2 | 8 × 3, float64 | 537.2 | 439.3 | 1.22× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,026.5 | 834.5 | 1.23× faster |
| Output reuse: exp | 512 × 3, float64 | 8,646.2 | 6,823.4 | 1.27× faster |
| Output reuse: log10 | 8 × 3, float64 | 593.1 | 468.0 | 1.27× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,077.0 | 847.0 | 1.27× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,813.5 | 8,467.8 | 1.28× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,039.0 | 806.0 | 1.29× faster |
| expm1 | 1,024 elements | 7,495.7 | 5,757.1 | 1.30× faster |
| Output reuse: expm1 | 8 × 3, float64 | 549.8 | 419.1 | 1.31× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,091.0 | 829.0 | 1.32× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,284.0 | 973.5 | 1.32× faster |
| log10 | 1,024 elements | 9,386.1 | 7,008.2 | 1.34× faster |
| Output reuse: power | 8 × 3, float64 | 997.7 | 737.9 | 1.35× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,962.5 | 2,929.5 | 1.35× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,156.0 | 2,921.5 | 1.42× faster |
| sin out | 512 elements | 4,084.6 | 2,834.0 | 1.44× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,578.7 | 7,905.3 | 1.46× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 945.2 | 638.6 | 1.48× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,515.0 | 1,019.0 | 1.49× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,327.5 | 885.5 | 1.50× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,275.0 | 843.5 | 1.51× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,636.2 | 8,921.6 | 1.53× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,331.5 | 869.0 | 1.53× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,072.5 | 12,423.5 | 1.54× faster |
| arctan2 | 1,024 elements | 16,653.1 | 10,812.0 | 1.54× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,156.5 | 12,402.5 | 1.54× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,275.0 | 818.0 | 1.56× faster |
| Output reuse: logical not | 8 × 3, float64 | 400.5 | 256.2 | 1.56× faster |
| Output reuse: sinh | 8 × 3, float64 | 701.1 | 444.4 | 1.58× faster |
| Output reuse: sin | 512 × 3, float64 | 10,393.2 | 6,582.0 | 1.58× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,372.5 | 835.5 | 1.64× faster |
| Output reuse: cos | 512 × 3, float64 | 10,682.2 | 6,491.7 | 1.65× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,397.5 | 846.0 | 1.65× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 25,855.5 | 15,628.0 | 1.65× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,580.5 | 954.0 | 1.66× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,117.0 | 672.0 | 1.66× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,590.0 | 948.5 | 1.68× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,144.0 | 681.5 | 1.68× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,370.5 | 812.5 | 1.69× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,460.0 | 842.0 | 1.73× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,619.0 | 930.5 | 1.74× faster |
| in-place power | 1,024 elements | 812.5 | 466.5 | 1.74× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,608.5 | 921.5 | 1.75× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 27,035.0 | 15,327.5 | 1.76× faster |
| Output reuse: arccos | 8 × 3, float64 | 528.5 | 299.5 | 1.76× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,817.0 | 2,162.0 | 1.77× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 780.3 | 440.8 | 1.77× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,680.0 | 949.0 | 1.77× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,974.0 | 9,503.0 | 1.79× faster |
| Output reuse: tan | 512 × 3, float64 | 11,087.1 | 6,169.8 | 1.80× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 26,213.0 | 14,566.5 | 1.80× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,071.0 | 594.5 | 1.80× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,927.0 | 2,171.5 | 1.81× faster |
| expm1 | 3 elements | 375.8 | 205.3 | 1.83× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 27,556.5 | 15,047.0 | 1.83× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,450.5 | 9,521.5 | 1.83× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,726.5 | 2,032.0 | 1.83× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,084.5 | 589.5 | 1.84× faster |
| log | 3 elements | 378.8 | 204.0 | 1.86× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,031.0 | 2,157.0 | 1.87× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,713.0 | 912.5 | 1.88× faster |
| Output reuse: cos | 8 × 3, float64 | 524.4 | 276.8 | 1.89× faster |
| arcsin | 3 elements | 374.7 | 196.1 | 1.91× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,685.0 | 2,947.0 | 1.93× faster |
| arctan | 3 elements | 375.4 | 194.6 | 1.93× faster |
| logical xor | 3 elements | 373.5 | 193.4 | 1.93× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,177.5 | 2,161.5 | 1.93× faster |
| log1p | 3 elements | 383.8 | 197.9 | 1.94× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,212.5 | 2,152.0 | 1.96× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,545.5 | 10,961.5 | 1.97× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,661.0 | 10,999.5 | 1.97× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,744.5 | 2,909.0 | 1.97× faster |
| sinh | 3 elements | 396.2 | 199.9 | 1.98× faster |
| log10 | 3 elements | 382.5 | 192.9 | 1.98× faster |
| log2 | 3 elements | 405.1 | 203.4 | 1.99× faster |
| logical or | 3 elements | 377.4 | 189.1 | 2.00× faster |
| Output reuse: sin | 8 × 3, float64 | 543.9 | 272.4 | 2.00× faster |
| sin out | 8 elements | 429.0 | 213.6 | 2.01× faster |
| sinh | 1,024 elements | 13,917.5 | 6,919.1 | 2.01× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,133.0 | 552.0 | 2.05× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,103.5 | 537.5 | 2.05× faster |
| Output reuse: tan | 8 × 3, float64 | 547.0 | 265.6 | 2.06× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,857.0 | 1,840.5 | 2.10× faster |
| arcsinh | 3 elements | 404.0 | 192.6 | 2.10× faster |
| exp | 3 elements | 404.9 | 192.7 | 2.10× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,877.5 | 888.0 | 2.11× faster |
| arctan2 | 3 elements | 401.3 | 189.1 | 2.12× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,122.5 | 528.5 | 2.12× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 2,035.5 | 933.5 | 2.18× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,130.5 | 516.0 | 2.19× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,771.0 | 2,159.5 | 2.21× faster |
| integer pow | 3 elements, int64 | 363.4 | 163.6 | 2.22× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,118.0 | 501.5 | 2.23× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,361.0 | 610.0 | 2.23× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,566.0 | 2,045.0 | 2.23× faster |
| integer power | 3 elements, int64 | 363.0 | 162.1 | 2.24× faster |
| tan | 3 elements | 356.3 | 159.0 | 2.24× faster |
| cos | 3 elements | 352.6 | 156.0 | 2.26× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 25,189.0 | 11,135.0 | 2.26× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,408.5 | 619.0 | 2.28× faster |
| squared distance | 1,024 elements | 1,610.8 | 705.4 | 2.28× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,133.0 | 495.5 | 2.29× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,367.5 | 11,093.0 | 2.29× faster |
| Output reuse: isinf | 8 × 3, float64 | 410.4 | 178.1 | 2.30× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,959.0 | 2,151.5 | 2.30× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,702.0 | 8,083.0 | 2.31× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,995.0 | 2,157.0 | 2.32× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,835.0 | 8,065.0 | 2.34× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,252.5 | 7,374.0 | 2.34× faster |
| sin | 3 elements | 364.3 | 155.6 | 2.34× faster |
| arcsinh | 1,024 elements | 17,063.3 | 7,250.6 | 2.35× faster |
| logical and | 3 elements | 377.1 | 160.2 | 2.35× faster |
| arccos | 3 elements | 352.1 | 148.7 | 2.37× faster |
| integer power | 1,024 elements, int64 | 2,357.4 | 987.0 | 2.39× faster |
| integer pow | 1,024 elements, int64 | 2,356.7 | 986.7 | 2.39× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 18,039.0 | 7,531.0 | 2.40× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,739.5 | 7,401.0 | 2.40× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,788.7 | 740.8 | 2.41× faster |
| integer operator.power | 1,024 elements, int64 | 2,384.0 | 985.3 | 2.42× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,052.4 | 8,676.9 | 2.43× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,383.5 | 7,451.0 | 2.47× faster |
| integer operator.power | 3 elements, int64 | 385.7 | 154.5 | 2.50× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,908.0 | 8,715.0 | 2.51× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,438.0 | 572.0 | 2.51× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,265.0 | 897.5 | 2.52× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 21,997.0 | 8,715.5 | 2.52× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,475.5 | 581.5 | 2.54× faster |
| logical not | 3 elements | 335.9 | 132.3 | 2.54× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,413.0 | 556.5 | 2.54× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,443.0 | 567.0 | 2.54× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,789.5 | 1,879.5 | 2.55× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,649.5 | 2,161.0 | 2.61× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,466.5 | 550.0 | 2.67× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,508.7 | 936.1 | 2.68× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,440.0 | 536.0 | 2.69× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,455.5 | 532.5 | 2.73× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,577.5 | 574.5 | 2.75× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,939.5 | 7,218.0 | 2.76× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,018.0 | 2,176.5 | 2.76× faster |
| sin | 1,024 elements | 6,799.5 | 2,446.6 | 2.78× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,931.0 | 7,110.5 | 2.80× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,454.0 | 510.0 | 2.85× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,549.0 | 543.0 | 2.85× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,462.8 | 9,188.2 | 2.88× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,560.5 | 538.5 | 2.90× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,587.0 | 541.5 | 2.93× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,138.5 | 7,198.5 | 2.94× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,807.0 | 7,168.5 | 3.04× faster |
| arccos | 1,024 elements | 6,601.3 | 2,078.6 | 3.18× faster |
| in-place power | 3 elements | 508.5 | 159.0 | 3.20× faster |
| distance | 1,024 elements | 2,456.2 | 764.2 | 3.21× faster |
| tan | 1,024 elements | 8,122.0 | 2,480.8 | 3.27× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,798.9 | 1,047.3 | 3.63× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,112.0 | 5,817.0 | 3.63× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,737.5 | 1,839.5 | 3.66× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,535.0 | 5,836.5 | 3.69× faster |
| cos | 1,024 elements | 7,567.8 | 1,959.0 | 3.86× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,644.0 | 7,023.5 | 3.94× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,301.0 | 7,062.0 | 4.01× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,324.5 | 1,500.0 | 4.22× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,343.0 | 9,453.5 | 4.37× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,818.0 | 9,097.5 | 4.49× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,536.2 | 776.0 | 4.56× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,558.0 | 8,642.5 | 5.85× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,184.5 | 8,575.0 | 5.85× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,667.8 | 259.2 | 6.43× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,659.3 | 254.7 | 6.51× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,429.5 | 199.5 | 7.17× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,648.1 | 212.0 | 7.77× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,602.7 | 180.8 | 8.86× faster |
| 3D vector distance | pre-existing rows | 1,539.9 | 119.4 | 12.90× faster |
| distance | 3 elements | 1,547.8 | 119.6 | 12.94× faster |
| 2D vector distance | pre-existing rows | 1,540.5 | 118.7 | 12.98× faster |
| squared distance | 3 elements | 985.1 | 75.3 | 13.08× faster |
| 3D vector squared distance | pre-existing rows | 988.2 | 75.4 | 13.11× faster |
| 2D vector squared distance | pre-existing rows | 981.0 | 74.3 | 13.20× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,890.2 | 218.9 | 13.20× faster |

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
