# nvarray full benchmark (x86_64, linux)

**2026-12-15 13:49 MST** · **424 benchmark measurements** · **212 NumPy comparisons**

nvarray faster than NumPy: **203/212**
Median nvarray vs NumPy: **1.99× faster** · Average nvarray vs NumPy: **2.57× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,489.1 | 1,788.3 | 1.20× slower |
| arcsin **NumPy wins** | 1,024 elements | 6,255.5 | 7,487.3 | 1.20× slower |
| Output reuse: logical xor **NumPy wins** | 512 × 3, float64 | 2,060.7 | 2,391.7 | 1.16× slower |
| Output reuse: arcsin **NumPy wins** | 512 × 3, float64 | 9,244.9 | 10,546.1 | 1.14× slower |
| Output reuse: arctan2 **NumPy wins** | 512 × 3, float64 | 22,661.9 | 25,832.9 | 1.14× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 657.8 | 741.4 | 1.13× slower |
| logical not **NumPy wins** | 1,024 elements | 1,065.3 | 1,129.5 | 1.06× slower |
| arctan **NumPy wins** | 1,024 elements | 6,298.6 | 6,475.8 | 1.03× slower |
| Output reuse: arccos **NumPy wins** | 512 × 3, float64 | 9,532.4 | 9,690.0 | 1.02× slower |
| Output reuse: power | 512 × 3, float64 | 25,089.5 | 24,855.4 | 1.01× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 916.5 | 893.5 | 1.03× faster |
| Output reuse: log | 512 × 3, float64 | 8,812.2 | 8,394.1 | 1.05× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,095.0 | 1,023.5 | 1.07× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 893.0 | 834.0 | 1.07× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 880.5 | 819.5 | 1.07× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 953.5 | 886.0 | 1.08× faster |
| pow | 1,024 elements | 16,692.0 | 15,429.8 | 1.08× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,826.0 | 3,535.5 | 1.08× faster |
| power | 1,024 elements | 16,738.2 | 15,425.7 | 1.09× faster |
| log | 1,024 elements | 6,891.8 | 6,308.4 | 1.09× faster |
| pow | 3 elements | 413.1 | 377.4 | 1.09× faster |
| power | 3 elements | 413.6 | 377.5 | 1.10× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 997.0 | 894.5 | 1.11× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,009.0 | 903.0 | 1.12× faster |
| Output reuse: log | 8 × 3, float64 | 503.0 | 448.3 | 1.12× faster |
| log1p | 1,024 elements | 8,401.8 | 7,469.7 | 1.12× faster |
| Output reuse: arctan | 512 × 3, float64 | 10,269.5 | 8,909.2 | 1.15× faster |
| logical and | 1,024 elements | 1,607.8 | 1,390.9 | 1.16× faster |
| Output reuse: arcsin | 8 × 3, float64 | 523.5 | 443.7 | 1.18× faster |
| Output reuse: log1p | 8 × 3, float64 | 564.4 | 478.0 | 1.18× faster |
| exp | 1,024 elements | 6,078.9 | 5,142.6 | 1.18× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 963.0 | 814.5 | 1.18× faster |
| Output reuse: exp | 8 × 3, float64 | 499.2 | 420.5 | 1.19× faster |
| Output reuse: arctan | 8 × 3, float64 | 534.1 | 446.9 | 1.20× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,838.4 | 10,681.5 | 1.20× faster |
| Output reuse: log2 | 8 × 3, float64 | 533.9 | 438.2 | 1.22× faster |
| log2 | 1,024 elements | 7,464.9 | 6,019.5 | 1.24× faster |
| logical xor | 1,024 elements | 1,630.7 | 1,304.7 | 1.25× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,232.5 | 973.5 | 1.27× faster |
| Output reuse: exp | 512 × 3, float64 | 8,637.6 | 6,810.1 | 1.27× faster |
| Output reuse: log10 | 8 × 3, float64 | 594.8 | 468.8 | 1.27× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,638.5 | 3,546.0 | 1.31× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,802.4 | 8,255.0 | 1.31× faster |
| Output reuse: expm1 | 8 × 3, float64 | 548.6 | 417.9 | 1.31× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,025.5 | 2,963.0 | 1.36× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,830.5 | 2,769.0 | 1.38× faster |
| expm1 | 1,024 elements | 7,503.7 | 5,337.4 | 1.41× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,238.5 | 2,944.0 | 1.44× faster |
| Output reuse: power | 8 × 3, float64 | 1,034.0 | 711.4 | 1.45× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,316.5 | 900.5 | 1.46× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,505.5 | 1,029.0 | 1.46× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,577.2 | 7,856.4 | 1.47× faster |
| log10 | 1,024 elements | 9,403.1 | 6,368.6 | 1.48× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,286.0 | 857.0 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,349.0 | 896.0 | 1.51× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,528.7 | 2,335.7 | 1.51× faster |
| arctan2 | 1,024 elements | 16,723.0 | 10,915.6 | 1.53× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,014.5 | 12,366.0 | 1.54× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 974.5 | 631.8 | 1.54× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,278.5 | 828.0 | 1.54× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,647.3 | 8,831.0 | 1.55× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,037.5 | 12,259.5 | 1.55× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 26,008.5 | 16,747.0 | 1.55× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,388.0 | 886.5 | 1.57× faster |
| Output reuse: logical not | 8 × 3, float64 | 398.2 | 254.3 | 1.57× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,405.0 | 889.0 | 1.58× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 27,158.5 | 17,087.0 | 1.59× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,341.5 | 819.0 | 1.64× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,599.5 | 971.5 | 1.65× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,592.5 | 963.0 | 1.65× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 26,127.0 | 15,733.0 | 1.66× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 27,449.0 | 16,414.0 | 1.67× faster |
| logical or | 1,024 elements | 1,608.8 | 951.9 | 1.69× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,606.0 | 934.0 | 1.72× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,808.0 | 2,786.0 | 1.73× faster |
| Output reuse: sinh | 8 × 3, float64 | 760.4 | 438.8 | 1.73× faster |
| Output reuse: arccos | 8 × 3, float64 | 527.9 | 299.9 | 1.76× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,154.5 | 655.5 | 1.76× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,658.5 | 934.5 | 1.77× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,920.5 | 9,411.5 | 1.80× faster |
| expm1 | 3 elements | 374.8 | 208.2 | 1.80× faster |
| in-place power | 1,024 elements | 855.5 | 473.0 | 1.81× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 21,867.0 | 12,018.0 | 1.82× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,183.0 | 646.0 | 1.83× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,962.5 | 2,154.5 | 1.84× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,352.0 | 9,424.0 | 1.84× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,686.0 | 915.5 | 1.84× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,848.5 | 2,089.0 | 1.84× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 804.8 | 435.8 | 1.85× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,987.0 | 2,145.0 | 1.86× faster |
| log | 3 elements | 447.6 | 237.7 | 1.88× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,805.5 | 958.5 | 1.88× faster |
| arcsin | 3 elements | 373.5 | 196.9 | 1.90× faster |
| arctan | 3 elements | 374.5 | 197.4 | 1.90× faster |
| log1p | 3 elements | 378.7 | 198.7 | 1.91× faster |
| log2 | 3 elements | 374.9 | 196.6 | 1.91× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,678.5 | 2,969.5 | 1.91× faster |
| logical xor | 3 elements | 370.3 | 192.0 | 1.93× faster |
| log10 | 3 elements | 381.6 | 197.1 | 1.94× faster |
| exp | 3 elements | 377.0 | 193.2 | 1.95× faster |
| sinh | 3 elements | 395.6 | 202.4 | 1.95× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.5 | 2,963.0 | 1.96× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,223.0 | 2,149.0 | 1.97× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,417.5 | 10,833.5 | 1.98× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,133.5 | 571.0 | 1.99× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,587.0 | 10,852.5 | 1.99× faster |
| logical or | 3 elements | 375.8 | 188.9 | 1.99× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,272.0 | 2,145.0 | 1.99× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,109.5 | 542.5 | 2.05× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,884.0 | 914.0 | 2.06× faster |
| arcsinh | 3 elements | 402.1 | 194.8 | 2.06× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,116.5 | 539.5 | 2.07× faster |
| arctan2 | 3 elements | 403.4 | 193.1 | 2.09× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 2,009.0 | 952.0 | 2.11× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,144.0 | 539.5 | 2.12× faster |
| tan | 3 elements | 342.5 | 156.6 | 2.19× faster |
| integer pow | 3 elements, int64 | 362.8 | 165.3 | 2.19× faster |
| sin out | 8 elements | 431.2 | 196.2 | 2.20× faster |
| integer power | 3 elements, int64 | 363.7 | 165.3 | 2.20× faster |
| arccos | 3 elements | 337.7 | 152.7 | 2.21× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,171.5 | 528.0 | 2.22× faster |
| cos | 3 elements | 342.7 | 154.3 | 2.22× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 25,474.5 | 11,458.0 | 2.22× faster |
| Output reuse: isinf | 8 × 3, float64 | 394.0 | 176.8 | 2.23× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,156.0 | 518.0 | 2.23× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,171.5 | 521.0 | 2.25× faster |
| sin | 3 elements | 342.5 | 151.6 | 2.26× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,748.0 | 7,835.0 | 2.27× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,053.5 | 464.5 | 2.27× faster |
| sinh | 1,024 elements | 13,945.2 | 6,146.4 | 2.27× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,966.0 | 10,993.0 | 2.27× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,416.0 | 619.5 | 2.29× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,983.0 | 2,164.0 | 2.30× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,307.5 | 10,989.5 | 2.30× faster |
| Output reuse: tan | 8 × 3, float64 | 581.0 | 250.9 | 2.32× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,822.0 | 2,069.0 | 2.33× faster |
| logical and | 3 elements | 374.0 | 159.5 | 2.34× faster |
| squared distance | 1,024 elements | 1,671.2 | 706.8 | 2.36× faster |
| integer pow | 1,024 elements, int64 | 2,380.0 | 999.2 | 2.38× faster |
| Output reuse: cos | 8 × 3, float64 | 547.6 | 229.8 | 2.38× faster |
| integer power | 1,024 elements, int64 | 2,407.9 | 999.2 | 2.41× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,216.0 | 918.0 | 2.41× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,595.4 | 1,065.7 | 2.44× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,169.0 | 7,040.0 | 2.44× faster |
| Output reuse: sin | 8 × 3, float64 | 562.7 | 228.3 | 2.46× faster |
| integer operator.power | 3 elements, int64 | 386.2 | 156.6 | 2.47× faster |
| integer operator.power | 1,024 elements, int64 | 2,445.9 | 990.0 | 2.47× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,112.5 | 450.0 | 2.47× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,832.0 | 739.5 | 2.48× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.5 | 2,170.5 | 2.49× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,660.0 | 7,065.5 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,472.5 | 586.0 | 2.51× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,417.5 | 561.5 | 2.52× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,408.0 | 556.5 | 2.53× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,440.0 | 566.5 | 2.54× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,572.5 | 7,304.5 | 2.54× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,682.0 | 7,304.5 | 2.56× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,442.0 | 559.0 | 2.58× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,923.0 | 7,719.0 | 2.58× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,412.0 | 546.0 | 2.59× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,695.0 | 2,181.0 | 2.61× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 20,318.0 | 7,780.5 | 2.61× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,449.5 | 552.5 | 2.62× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,515.5 | 570.0 | 2.66× faster |
| arcsinh | 1,024 elements | 17,023.3 | 6,369.7 | 2.67× faster |
| logical not | 3 elements | 360.8 | 134.0 | 2.69× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,443.5 | 533.5 | 2.71× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,602.5 | 582.0 | 2.75× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,540.0 | 552.0 | 2.79× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,047.5 | 2,160.0 | 2.80× faster |
| Output reuse: sinh | 512 × 3, float64 | 24,461.6 | 8,679.5 | 2.82× faster |
| tan | 1,024 elements | 8,257.9 | 2,914.9 | 2.83× faster |
| Output reuse: tan | 512 × 3, float64 | 13,149.2 | 4,622.3 | 2.84× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,489.0 | 7,521.5 | 2.86× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,585.5 | 550.0 | 2.88× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,075.0 | 7,282.5 | 2.89× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,343.0 | 462.5 | 2.90× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,657.0 | 7,266.0 | 2.98× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,406.0 | 464.0 | 3.03× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 27,927.4 | 9,204.2 | 3.03× faster |
| arccos | 1,024 elements | 6,620.8 | 2,165.4 | 3.06× faster |
| sin | 1,024 elements | 6,822.2 | 2,193.4 | 3.11× faster |
| distance | 1,024 elements | 2,382.5 | 757.3 | 3.15× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 23,120.0 | 7,088.0 | 3.26× faster |
| sin out | 512 elements | 4,653.8 | 1,414.7 | 3.29× faster |
| Output reuse: cos | 512 × 3, float64 | 12,474.3 | 3,686.4 | 3.38× faster |
| Output reuse: sin | 512 × 3, float64 | 12,385.7 | 3,651.7 | 3.39× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 24,536.0 | 7,194.0 | 3.41× faster |
| cos | 1,024 elements | 7,574.5 | 2,189.4 | 3.46× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,785.5 | 1,071.1 | 3.53× faster |
| in-place power | 3 elements | 513.0 | 142.0 | 3.61× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,720.0 | 1,788.5 | 3.76× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,749.0 | 7,103.0 | 3.91× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,272.0 | 7,112.0 | 3.98× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,530.5 | 1,586.0 | 4.12× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,189.0 | 9,324.5 | 4.42× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,497.7 | 767.1 | 4.56× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 47,557.5 | 9,382.0 | 5.07× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,114.5 | 8,553.5 | 5.86× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 52,103.0 | 8,567.5 | 6.08× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,674.3 | 248.7 | 6.73× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,673.0 | 248.2 | 6.74× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,435.5 | 201.6 | 7.12× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,658.6 | 211.7 | 7.83× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,594.1 | 177.7 | 8.97× faster |
| 3D vector distance | pre-existing rows | 1,549.7 | 121.1 | 12.80× faster |
| distance | 3 elements | 1,563.3 | 121.6 | 12.86× faster |
| 2D vector distance | pre-existing rows | 1,550.0 | 120.2 | 12.90× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,880.1 | 217.5 | 13.24× faster |
| squared distance | 3 elements | 1,025.6 | 75.9 | 13.51× faster |
| 2D vector squared distance | pre-existing rows | 1,007.4 | 74.3 | 13.56× faster |
| 3D vector squared distance | pre-existing rows | 1,040.4 | 75.5 | 13.78× faster |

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
