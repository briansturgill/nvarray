# nvarray common-path full benchmark (x86_64, linux)

**2026-12-15 13:49 MST** · **424 benchmark measurements** · **212 NumPy comparisons**

nvarray faster than NumPy: **199/212**
Median nvarray vs NumPy: **1.95× faster** · Average nvarray vs NumPy: **2.50× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| logical xor **NumPy wins** | 1,024 elements | 1,590.8 | 3,188.8 | 2.00× slower |
| Output reuse: logical xor **NumPy wins** | 512 × 3, float64 | 2,102.8 | 3,262.8 | 1.55× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 664.6 | 927.6 | 1.40× slower |
| logical or **NumPy wins** | 1,024 elements | 1,590.2 | 1,934.4 | 1.22× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,489.3 | 1,790.7 | 1.20× slower |
| arcsin **NumPy wins** | 1,024 elements | 6,256.5 | 7,408.8 | 1.18× slower |
| Output reuse: arcsin **NumPy wins** | 512 × 3, float64 | 9,266.8 | 10,488.4 | 1.13× slower |
| Output reuse: arctan2 **NumPy wins** | 512 × 3, float64 | 22,692.3 | 25,682.1 | 1.13× slower |
| logical and **NumPy wins** | 1,024 elements | 1,585.8 | 1,725.6 | 1.09× slower |
| arctan **NumPy wins** | 1,024 elements | 6,235.9 | 6,672.5 | 1.07× slower |
| logical not **NumPy wins** | 1,024 elements | 1,059.8 | 1,131.5 | 1.07× slower |
| 2D arcsin finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 888.0 | 913.5 | 1.03× slower |
| Output reuse: arctan **NumPy wins** | 512 × 3, float64 | 8,915.3 | 8,971.2 | 1.01× slower |
| 2D log finite-domain | 8 × 12, float64, contiguous | 894.5 | 894.0 | 1.00× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,607.2 | 9,506.6 | 1.01× faster |
| Output reuse: power | 512 × 3, float64 | 25,081.2 | 24,663.3 | 1.02× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 911.5 | 887.0 | 1.03× faster |
| Output reuse: log | 8 × 3, float64 | 502.5 | 488.0 | 1.03× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,108.0 | 1,073.5 | 1.03× faster |
| Output reuse: log | 512 × 3, float64 | 8,804.8 | 8,442.0 | 1.04× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 910.5 | 859.5 | 1.06× faster |
| log | 1,024 elements | 6,894.2 | 6,489.4 | 1.06× faster |
| Output reuse: log1p | 8 × 3, float64 | 566.2 | 529.1 | 1.07× faster |
| power | 1,024 elements | 16,681.0 | 15,512.5 | 1.08× faster |
| pow | 1,024 elements | 16,690.2 | 15,514.1 | 1.08× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 945.0 | 870.5 | 1.09× faster |
| Output reuse: exp | 8 × 3, float64 | 502.6 | 459.2 | 1.09× faster |
| power | 3 elements | 412.4 | 374.8 | 1.10× faster |
| pow | 3 elements | 413.3 | 375.6 | 1.10× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,636.4 | 3,282.1 | 1.11× faster |
| log1p | 1,024 elements | 8,393.7 | 7,551.8 | 1.11× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 989.0 | 885.5 | 1.12× faster |
| Output reuse: arctan | 8 × 3, float64 | 511.9 | 452.1 | 1.13× faster |
| exp | 1,024 elements | 6,023.7 | 5,286.2 | 1.14× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 970.0 | 829.0 | 1.17× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,857.4 | 10,791.6 | 1.19× faster |
| Output reuse: log10 | 8 × 3, float64 | 594.4 | 498.7 | 1.19× faster |
| Output reuse: log2 | 8 × 3, float64 | 535.7 | 447.2 | 1.20× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,230.5 | 1,026.5 | 1.20× faster |
| Output reuse: arcsin | 8 × 3, float64 | 545.6 | 449.8 | 1.21× faster |
| log2 | 1,024 elements | 7,478.0 | 6,050.2 | 1.24× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,055.0 | 838.5 | 1.26× faster |
| Output reuse: exp | 512 × 3, float64 | 8,661.3 | 6,876.7 | 1.26× faster |
| Output reuse: expm1 | 8 × 3, float64 | 546.3 | 428.9 | 1.27× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,808.2 | 8,439.8 | 1.28× faster |
| log10 | 1,024 elements | 9,384.2 | 6,949.3 | 1.35× faster |
| expm1 | 1,024 elements | 7,488.2 | 5,525.6 | 1.36× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,948.0 | 2,908.0 | 1.36× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,462.5 | 1,067.5 | 1.37× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,236.0 | 888.5 | 1.39× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,321.0 | 930.0 | 1.42× faster |
| sin out | 512 elements | 4,024.9 | 2,820.1 | 1.43× faster |
| Output reuse: power | 8 × 3, float64 | 1,034.8 | 720.6 | 1.44× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,286.0 | 892.0 | 1.44× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,236.5 | 855.0 | 1.45× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,208.5 | 2,900.5 | 1.45× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,572.4 | 7,884.8 | 1.47× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 972.9 | 644.7 | 1.51× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 18,981.0 | 12,461.5 | 1.52× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,629.8 | 8,922.6 | 1.53× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 18,935.0 | 12,390.5 | 1.53× faster |
| Output reuse: logical not | 8 × 3, float64 | 399.4 | 259.9 | 1.54× faster |
| arctan2 | 1,024 elements | 16,739.7 | 10,861.5 | 1.54× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,361.5 | 875.0 | 1.56× faster |
| Output reuse: sinh | 8 × 3, float64 | 703.4 | 449.9 | 1.56× faster |
| Output reuse: sin | 512 × 3, float64 | 10,290.1 | 6,570.0 | 1.57× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,587.0 | 1,009.5 | 1.57× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,357.5 | 860.5 | 1.58× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,391.0 | 881.0 | 1.58× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,392.5 | 863.5 | 1.61× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 958.0 | 593.0 | 1.62× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,581.5 | 977.5 | 1.62× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 993.0 | 609.5 | 1.63× faster |
| Output reuse: cos | 512 × 3, float64 | 10,656.4 | 6,482.1 | 1.64× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,095.5 | 656.0 | 1.67× faster |
| in-place power | 1,024 elements | 785.0 | 469.0 | 1.67× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 25,803.0 | 15,372.5 | 1.68× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,075.0 | 628.5 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,554.0 | 894.0 | 1.74× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,560.5 | 897.5 | 1.74× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 26,858.5 | 15,303.5 | 1.76× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 781.7 | 443.6 | 1.76× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,903.0 | 9,502.5 | 1.78× faster |
| Output reuse: arccos | 8 × 3, float64 | 545.6 | 306.2 | 1.78× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,796.0 | 2,120.5 | 1.79× faster |
| expm1 | 3 elements | 374.1 | 207.5 | 1.80× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,349.0 | 9,588.5 | 1.81× faster |
| Output reuse: tan | 512 × 3, float64 | 11,165.3 | 6,158.2 | 1.81× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 27,442.0 | 15,121.0 | 1.81× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 26,049.5 | 14,332.0 | 1.82× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,566.5 | 856.0 | 1.83× faster |
| log2 | 3 elements | 374.2 | 204.4 | 1.83× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,884.5 | 2,118.0 | 1.83× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,588.5 | 859.5 | 1.85× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,960.5 | 2,119.5 | 1.87× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,823.5 | 2,007.5 | 1.90× faster |
| arctan | 3 elements | 372.9 | 195.7 | 1.91× faster |
| log1p | 3 elements | 380.7 | 199.6 | 1.91× faster |
| Output reuse: cos | 8 × 3, float64 | 522.8 | 273.5 | 1.91× faster |
| arcsin | 3 elements | 373.0 | 194.9 | 1.91× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,602.0 | 2,920.5 | 1.92× faster |
| logical xor | 3 elements | 369.7 | 192.7 | 1.92× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,841.0 | 953.0 | 1.93× faster |
| squared distance | 1,024 elements | 1,500.9 | 776.9 | 1.93× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,172.0 | 2,150.5 | 1.94× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,801.0 | 1,952.5 | 1.95× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,393.0 | 10,954.5 | 1.95× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,171.5 | 2,135.0 | 1.95× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,531.0 | 10,985.0 | 1.96× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,701.0 | 2,900.0 | 1.97× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,063.0 | 540.5 | 1.97× faster |
| log | 3 elements | 461.0 | 234.3 | 1.97× faster |
| logical or | 3 elements | 373.6 | 188.0 | 1.99× faster |
| sin out | 8 elements | 427.7 | 214.9 | 1.99× faster |
| Output reuse: sin | 8 × 3, float64 | 543.5 | 271.7 | 2.00× faster |
| log10 | 3 elements | 393.6 | 194.7 | 2.02× faster |
| Output reuse: tan | 8 × 3, float64 | 551.7 | 272.5 | 2.02× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 2,035.5 | 987.5 | 2.06× faster |
| sinh | 3 elements | 414.9 | 200.2 | 2.07× faster |
| exp | 3 elements | 404.7 | 194.5 | 2.08× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,051.0 | 505.0 | 2.08× faster |
| arcsinh | 3 elements | 400.3 | 191.5 | 2.09× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,301.5 | 617.5 | 2.11× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,072.5 | 507.0 | 2.12× faster |
| arctan2 | 3 elements | 402.6 | 189.9 | 2.12× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,062.5 | 500.5 | 2.12× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,369.5 | 644.0 | 2.13× faster |
| tan | 3 elements | 342.9 | 160.1 | 2.14× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,063.5 | 487.5 | 2.18× faster |
| Output reuse: isinf | 8 × 3, float64 | 394.1 | 180.5 | 2.18× faster |
| cos | 3 elements | 342.0 | 156.6 | 2.18× faster |
| integer power | 3 elements, int64 | 363.5 | 164.0 | 2.22× faster |
| sin | 3 elements | 345.2 | 155.6 | 2.22× faster |
| integer pow | 3 elements, int64 | 363.4 | 163.6 | 2.22× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,701.5 | 7,923.0 | 2.23× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 25,164.5 | 11,241.0 | 2.24× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,763.0 | 2,121.5 | 2.25× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,252.5 | 11,211.5 | 2.25× faster |
| arccos | 3 elements | 336.8 | 149.1 | 2.26× faster |
| sinh | 1,024 elements | 13,915.6 | 6,137.0 | 2.27× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,075.5 | 474.0 | 2.27× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,623.5 | 2,021.0 | 2.29× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,190.0 | 954.5 | 2.29× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,137.0 | 7,449.5 | 2.30× faster |
| integer power | 1,024 elements, int64 | 2,365.9 | 1,014.0 | 2.33× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,992.0 | 2,134.0 | 2.34× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,007.0 | 7,660.0 | 2.35× faster |
| logical and | 3 elements | 373.3 | 158.6 | 2.35× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,649.0 | 7,467.0 | 2.36× faster |
| integer pow | 1,024 elements, int64 | 2,362.0 | 986.8 | 2.39× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,047.6 | 8,759.5 | 2.40× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,775.5 | 1,971.5 | 2.42× faster |
| integer operator.power | 1,024 elements, int64 | 2,388.9 | 985.2 | 2.42× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,272.5 | 520.5 | 2.44× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,445.0 | 587.5 | 2.46× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,839.6 | 740.6 | 2.48× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,535.0 | 7,436.0 | 2.49× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,727.5 | 7,495.5 | 2.50× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,914.0 | 8,741.0 | 2.51× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,397.5 | 2,128.5 | 2.54× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 22,258.5 | 8,719.5 | 2.55× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,420.5 | 554.0 | 2.56× faster |
| integer operator.power | 3 elements, int64 | 401.6 | 155.4 | 2.58× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,397.0 | 540.0 | 2.59× faster |
| logical not | 3 elements | 341.4 | 131.1 | 2.60× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,712.0 | 2,165.0 | 2.64× faster |
| distance | 1,024 elements | 2,185.1 | 827.0 | 2.64× faster |
| arcsinh | 1,024 elements | 17,024.8 | 6,440.3 | 2.64× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,650.5 | 2,131.0 | 2.65× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,411.0 | 528.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,332.0 | 493.0 | 2.70× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,548.0 | 7,185.0 | 2.72× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,834.5 | 7,264.0 | 2.73× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,480.0 | 540.5 | 2.74× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,491.0 | 542.5 | 2.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,398.0 | 508.0 | 2.75× faster |
| sin | 1,024 elements | 6,791.9 | 2,462.0 | 2.76× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,580.7 | 934.5 | 2.76× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,375.5 | 498.0 | 2.76× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,423.0 | 512.5 | 2.78× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,499.0 | 535.0 | 2.80× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,514.6 | 9,190.4 | 2.89× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,118.0 | 7,194.0 | 2.94× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,549.0 | 7,180.5 | 3.00× faster |
| arccos | 1,024 elements | 6,608.6 | 2,039.5 | 3.24× faster |
| tan | 1,024 elements | 8,077.2 | 2,487.4 | 3.25× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,630.8 | 1,072.0 | 3.39× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 20,994.0 | 5,881.0 | 3.57× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,418.5 | 5,894.5 | 3.63× faster |
| in-place power | 3 elements | 520.0 | 140.0 | 3.71× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,745.0 | 1,764.0 | 3.82× faster |
| cos | 1,024 elements | 7,550.2 | 1,973.3 | 3.83× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,691.0 | 7,104.5 | 3.90× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,223.5 | 7,108.5 | 3.97× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,777.5 | 9,666.0 | 4.22× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,426.0 | 796.6 | 4.30× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 43,635.5 | 9,718.0 | 4.49× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,386.5 | 1,410.0 | 4.53× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 49,934.0 | 8,604.5 | 5.80× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,429.5 | 8,640.0 | 5.84× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,677.1 | 261.2 | 6.42× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,669.5 | 256.1 | 6.52× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,443.0 | 200.5 | 7.20× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,674.3 | 213.0 | 7.86× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,601.6 | 180.2 | 8.89× faster |
| 2D vector distance | pre-existing rows | 1,527.9 | 118.7 | 12.87× faster |
| distance | 3 elements | 1,549.6 | 119.6 | 12.96× faster |
| 3D vector distance | pre-existing rows | 1,547.5 | 119.4 | 12.96× faster |
| squared distance | 3 elements | 1,012.9 | 75.2 | 13.47× faster |
| 3D vector squared distance | pre-existing rows | 1,015.5 | 75.1 | 13.52× faster |
| 2D vector squared distance | pre-existing rows | 1,004.8 | 73.7 | 13.63× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,991.0 | 217.0 | 13.78× faster |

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
