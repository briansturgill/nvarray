# nvarray common-path full benchmark (arm64, windows)

**2026-12-15 17:35 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1825/1997**
Median nvarray vs NumPy: **2.19× faster** · Average nvarray vs NumPy: **3.74× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| 2D log10 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 13,500.0 | 75,100.0 | 5.56× slower |
| Output reuse: log10 **NumPy wins** | 512 × 3, float64 | 6,835.0 | 37,550.0 | 5.49× slower |
| 2D log10 finite-domain **NumPy wins** | 48 × 64, float64, reversed | 13,800.0 | 75,050.0 | 5.44× slower |
| 2D sin finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 9,100.0 | 38,100.0 | 4.19× slower |
| 2D log10 finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 700.0 | 2,500.0 | 3.57× slower |
| argmin **NumPy wins** | 1,024 elements | 1,199.5 | 4,029.5 | 3.36× slower |
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 460.0 | 1,510.0 | 3.28× slower |
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 460.0 | 1,490.0 | 3.24× slower |
| maximum **NumPy wins** | 1,024 elements | 492.4 | 1,500.8 | 3.05× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 820.0 | 2,470.0 | 3.01× slower |
| minimum **NumPy wins** | 1,024 elements | 499.8 | 1,495.2 | 2.99× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 820.0 | 2,430.0 | 2.96× slower |
| argmax **NumPy wins** | 1,024 elements | 1,196.0 | 3,437.5 | 2.87× slower |
| Array method: max **NumPy wins** | 1,024 elements | 513.9 | 1,404.4 | 2.73× slower |
| Array method: min **NumPy wins** | 1,024 elements | 503.8 | 1,370.8 | 2.72× slower |
| 2D log10 finite-domain **NumPy wins** | 8 × 12, float64, reversed | 950.0 | 2,500.0 | 2.63× slower |
| fmax **NumPy wins** | 1,024 elements | 532.0 | 1,370.0 | 2.58× slower |
| fmin.different **NumPy wins** | 1,024 elements | 505.5 | 1,215.0 | 2.40× slower |
| trunc **NumPy wins** | 1,024 elements | 450.5 | 1,067.5 | 2.37× slower |
| 2D sin finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 550.0 | 1,300.0 | 2.36× slower |
| rint **NumPy wins** | 1,024 elements | 446.5 | 1,048.5 | 2.35× slower |
| 2D operator addition with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 1,000.0 | 2,300.0 | 2.30× slower |
| Output reuse: isfinite **NumPy wins** | 512 × 3, float64 | 425.0 | 970.0 | 2.28× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 440.0 | 980.0 | 2.23× slower |
| Output reuse: isnan **NumPy wins** | 512 × 3, float64 | 440.0 | 970.0 | 2.20× slower |
| 2D function addition with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 1,100.0 | 2,400.0 | 2.18× slower |
| Output reuse: log10 **NumPy wins** | 8 × 3, float64 | 360.0 | 740.0 | 2.06× slower |
| fmin **NumPy wins** | 1,024 elements | 532.5 | 1,077.5 | 2.02× slower |
| Output reuse: round **NumPy wins** | 512 × 3, float64 | 880.0 | 1,765.0 | 2.01× slower |
| right shift **NumPy wins** | 1,024 elements | 530.8 | 1,057.0 | 1.99× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 545.0 | 1,046.9 | 1.92× slower |
| 2D operator less-than with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 1,100.0 | 2,100.0 | 1.91× slower |
| 2D function less-than with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 1,100.0 | 2,100.0 | 1.91× slower |
| Output reuse: right shift **NumPy wins** | 512 × 3, int64 | 690.0 | 1,270.0 | 1.84× slower |
| Output reuse: argmin **NumPy wins** | 512 × 3, float64 | 2,580.0 | 4,520.0 | 1.75× slower |
| searchsorted **NumPy wins** | 1,024 elements | 9,468.5 | 16,427.0 | 1.73× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 4,300.0 | 1.72× slower |
| random.rand **NumPy wins** | 1,024 elements | 3,765.0 | 6,441.5 | 1.71× slower |
| ptp **NumPy wins** | 1,024 elements | 1,610.0 | 2,734.0 | 1.70× slower |
| Output reuse: left shift **NumPy wins** | 512 × 3, int64 | 680.0 | 1,150.0 | 1.69× slower |
| Output reuse: signbit **NumPy wins** | 512 × 3, float64 | 410.0 | 690.0 | 1.68× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 4,300.0 | 1.65× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 4,250.0 | 1.63× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 4,200.0 | 1.62× slower |
| isnan **NumPy wins** | 1,024 elements | 427.0 | 689.0 | 1.61× slower |
| isinf **NumPy wins** | 1,024 elements | 429.5 | 689.5 | 1.61× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,250.0 | 2,000.0 | 1.60× slower |
| isfinite **NumPy wins** | 1,024 elements | 432.5 | 689.5 | 1.59× slower |
| Output reuse: argmax **NumPy wins** | 512 × 3, float64 | 2,590.0 | 4,070.0 | 1.57× slower |
| Output reuse: copysign **NumPy wins** | 512 × 3, float64 | 970.0 | 1,500.0 | 1.55× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 4,300.0 | 1.54× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 4,300.0 | 1.54× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,850.0 | 4,300.0 | 1.51× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 4,300.0 | 1.48× slower |
| copysign **NumPy wins** | 1,024 elements | 725.0 | 1,073.5 | 1.48× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 850.0 | 1,250.0 | 1.47× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 1,455.0 | 2,132.7 | 1.47× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,100.0 | 1,600.0 | 1.45× slower |
| logical xor **NumPy wins** | 1,024 elements | 917.2 | 1,324.2 | 1.44× slower |
| left shift **NumPy wins** | 1,024 elements | 507.6 | 731.2 | 1.44× slower |
| random.uniform **NumPy wins** | 1,024 elements | 4,593.5 | 6,490.0 | 1.41× slower |
| Output reuse: fmin **NumPy wins** | 512 × 3, float64 | 820.0 | 1,140.0 | 1.39× slower |
| Output reuse: invert **NumPy wins** | 512 × 3, int64 | 470.0 | 650.0 | 1.38× slower |
| amax **NumPy wins** | 1,024 elements | 978.1 | 1,351.4 | 1.38× slower |
| sort **NumPy wins** | 1,024 elements, non-monotonic, repeated | 11,446.0 | 15,744.5 | 1.38× slower |
| Output reuse: fmax **NumPy wins** | 512 × 3, float64 | 830.0 | 1,140.0 | 1.37× slower |
| operator.left shift **NumPy wins** | 1,024 elements | 526.3 | 720.9 | 1.37× slower |
| divmod **NumPy wins** | 1,024 elements | 7,881.5 | 10,662.0 | 1.35× slower |
| Output reuse: sqrt **NumPy wins** | 512 × 3, float64 | 790.0 | 1,065.0 | 1.35× slower |
| amin **NumPy wins** | 1,024 elements | 986.8 | 1,328.9 | 1.35× slower |
| logical and **NumPy wins** | 1,024 elements | 1,009.6 | 1,354.3 | 1.34× slower |
| floor divide **NumPy wins** | 1,024 elements | 7,532.8 | 10,104.5 | 1.34× slower |
| random.randint **NumPy wins** | 1,024 elements | 8,031.0 | 10,695.5 | 1.33× slower |
| divide **NumPy wins** | 1,024 elements | 488.8 | 649.2 | 1.33× slower |
| true divide **NumPy wins** | 1,024 elements | 493.4 | 648.8 | 1.31× slower |
| integer mod **NumPy wins** | 1,024 elements, int64 | 1,401.3 | 1,837.1 | 1.31× slower |
| integer remainder **NumPy wins** | 1,024 elements, int64 | 1,402.6 | 1,837.7 | 1.31× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 3,400.0 | 1.31× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 9,200.0 | 12,000.0 | 1.30× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 3,500.0 | 1.30× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 1,650.3 | 2,134.7 | 1.29× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 14,150.0 | 18,200.0 | 1.29× slower |
| integer operator.remainder **NumPy wins** | 1,024 elements, int64 | 1,419.5 | 1,824.8 | 1.29× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 11,800.0 | 1.28× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 13,900.0 | 17,800.0 | 1.28× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 3,450.0 | 1.28× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 3,450.0 | 1.28× slower |
| Output reuse: maximum **NumPy wins** | 512 × 3, float64 | 905.0 | 1,150.0 | 1.27× slower |
| Output reuse: minimum **NumPy wins** | 512 × 3, float64 | 910.0 | 1,150.0 | 1.26× slower |
| integer floor divide **NumPy wins** | 1,024 elements, int64 | 1,400.4 | 1,736.1 | 1.24× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 14,400.0 | 17,700.0 | 1.23× slower |
| Output reuse: sign **NumPy wins** | 512 × 3, float64 | 1,010.0 | 1,240.0 | 1.23× slower |
| Arguments: round decimals **NumPy wins** | 512 × 3, float64 | 2,180.0 | 2,660.0 | 1.22× slower |
| operator.divmod **NumPy wins** | 1,024 elements | 1,914.8 | 2,332.5 | 1.22× slower |
| 2D reflected XOR **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,150.0 | 1,400.0 | 1.22× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 9,800.0 | 11,900.0 | 1.21× slower |
| integer divmod **NumPy wins** | 1,024 elements, int64 | 1,915.2 | 2,321.5 | 1.21× slower |
| logical not **NumPy wins** | 1,024 elements | 673.6 | 816.1 | 1.21× slower |
| operator.floordiv **NumPy wins** | 1,024 elements | 1,420.6 | 1,719.5 | 1.21× slower |
| Output reuse: bitwise and **NumPy wins** | 512 × 3, int64 | 670.0 | 810.0 | 1.21× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 11,700.0 | 1.21× slower |
| Output reuse: bitwise or **NumPy wins** | 512 × 3, int64 | 680.0 | 820.0 | 1.21× slower |
| signbit **NumPy wins** | 1,024 elements | 413.5 | 497.5 | 1.20× slower |
| Arguments: divmod partial out **NumPy wins** | 512 × 3, float64 | 13,425.0 | 16,075.0 | 1.20× slower |
| Output reuse: bitwise xor **NumPy wins** | 512 × 3, int64 | 680.0 | 810.0 | 1.19× slower |
| round **NumPy wins** | 1,024 elements | 842.5 | 1,001.3 | 1.19× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 15,000.0 | 17,700.0 | 1.18× slower |
| in-place mod **NumPy wins** | 1,024 elements | 1,700.0 | 2,000.0 | 1.18× slower |
| around **NumPy wins** | 1,024 elements | 889.5 | 1,036.0 | 1.16× slower |
| in-place right shift **NumPy wins** | 1,024 elements | 700.0 | 800.0 | 1.14× slower |
| in-place left shift **NumPy wins** | 1,024 elements | 700.0 | 799.9 | 1.14× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 12,795.0 | 14,520.0 | 1.13× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 3,400.0 | 1.13× slower |
| Output reuse: clip **NumPy wins** | 512 × 3, float64 | 2,280.0 | 2,580.0 | 1.13× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 3,500.0 | 1.13× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 3,500.0 | 1.13× slower |
| integer negative **NumPy wins** | 1,024 elements, int64 | 416.9 | 467.8 | 1.12× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 12,525.0 | 13,990.0 | 1.12× slower |
| sqrt **NumPy wins** | 1,024 elements | 632.3 | 705.8 | 1.12× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 3,450.0 | 1.11× slower |
| bitwise and **NumPy wins** | 1,024 elements | 478.8 | 526.1 | 1.10× slower |
| bitwise or **NumPy wins** | 1,024 elements | 479.5 | 526.1 | 1.10× slower |
| bitwise xor **NumPy wins** | 1,024 elements | 485.5 | 526.5 | 1.08× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 13,900.0 | 15,000.0 | 1.08× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 13,900.0 | 14,900.0 | 1.07× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 14,000.0 | 15,000.0 | 1.07× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 13,900.0 | 14,800.0 | 1.06× slower |
| Output reuse: arctan **NumPy wins** | 512 × 3, float64 | 5,200.0 | 5,510.0 | 1.06× slower |
| asarray **NumPy wins** | 3 elements | 77.0 | 81.5 | 1.06× slower |
| integer operator.bitwise or **NumPy wins** | 1,024 elements, int64 | 488.7 | 515.4 | 1.05× slower |
| asarray **NumPy wins** | 1,024 elements | 77.0 | 81.0 | 1.05× slower |
| bitwise not **NumPy wins** | 1,024 elements | 427.1 | 448.6 | 1.05× slower |
| 2D logical xor with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 2,100.0 | 2,200.0 | 1.05× slower |
| operator.xor **NumPy wins** | 1,024 elements | 493.4 | 516.5 | 1.05× slower |
| invert **NumPy wins** | 1,024 elements | 427.8 | 447.8 | 1.05× slower |
| bitwise invert **NumPy wins** | 1,024 elements | 427.7 | 447.4 | 1.05× slower |
| integer operator.bitwise and **NumPy wins** | 1,024 elements, int64 | 495.3 | 516.4 | 1.04× slower |
| integer equal **NumPy wins** | 1,024 elements, int64 | 437.8 | 455.8 | 1.04× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 20,000.0 | 20,800.0 | 1.04× slower |
| argsort **NumPy wins** | 1,024 elements, non-monotonic, repeated | 14,508.5 | 15,087.5 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 76.5 | 79.5 | 1.04× slower |
| integer less equal **NumPy wins** | 1,024 elements, int64 | 438.6 | 454.6 | 1.04× slower |
| 2D arctan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 11,200.0 | 11,600.0 | 1.04× slower |
| logical or **NumPy wins** | 1,024 elements | 1,016.2 | 1,051.0 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 77.0 | 79.5 | 1.03× slower |
| arctan **NumPy wins** | 1,024 elements | 3,595.0 | 3,702.0 | 1.03× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 14,400.0 | 14,800.0 | 1.03× slower |
| integer greater equal **NumPy wins** | 1,024 elements, int64 | 444.1 | 455.4 | 1.03× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, reversed | 20,300.0 | 20,800.0 | 1.02× slower |
| integer operator.negative **NumPy wins** | 1,024 elements, int64 | 430.6 | 440.1 | 1.02× slower |
| integer greater **NumPy wins** | 1,024 elements, int64 | 442.5 | 452.1 | 1.02× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 14,500.0 | 14,800.0 | 1.02× slower |
| Output reuse: arcsinh **NumPy wins** | 512 × 3, float64 | 9,820.0 | 9,995.0 | 1.02× slower |
| around.decimals **NumPy wins** | 1,024 elements | 2,082.0 | 2,116.0 | 1.02× slower |
| arcsinh **NumPy wins** | 1,024 elements | 6,719.5 | 6,828.0 | 1.02× slower |
| integer less **NumPy wins** | 1,024 elements, int64 | 483.9 | 491.5 | 1.02× slower |
| log10 **NumPy wins** | 1,024 elements | 4,718.5 | 4,789.0 | 1.01× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 14,500.0 | 14,700.0 | 1.01× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 14,500.0 | 14,700.0 | 1.01× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 51.0 | 51.6 | 1.01× slower |
| power **NumPy wins** | 1,024 elements | 6,843.5 | 6,917.2 | 1.01× slower |
| pow **NumPy wins** | 1,024 elements | 6,849.0 | 6,912.1 | 1.01× slower |
| arccos **NumPy wins** | 1,024 elements | 4,269.7 | 4,307.5 | 1.01× slower |
| 2D arctan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 11,500.0 | 11,600.0 | 1.01× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 51.1 | 51.4 | 1.01× slower |
| round.decimals **NumPy wins** | 1,024 elements | 2,123.0 | 2,125.0 | 1.00× slower |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 5,300.0 | same speed |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 700.0 | 700.0 | same speed |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 14,700.0 | same speed |
| Arguments: array copy | 8 × 3, float64 | 100.0 | 100.0 | same speed |
| Arguments: array copy | 512 × 3, float64 | 100.0 | 100.0 | same speed |
| Arguments: asarray copy | 512 × 3, float64 | 100.0 | 100.0 | same speed |
| integer operator.invert | 1,024 elements, int64 | 443.9 | 441.1 | 1.01× faster |
| integer not equal | 1,024 elements, int64 | 466.3 | 462.9 | 1.01× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 12,000.0 | 1.01× faster |
| Output reuse: power | 512 × 3, float64 | 10,180.0 | 10,080.0 | 1.01× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,300.0 | 8,200.0 | 1.01× faster |
| Output reuse: sinh | 512 × 3, float64 | 7,170.0 | 7,080.0 | 1.01× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,000.0 | 13,800.0 | 1.01× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,400.0 | 6,300.0 | 1.02× faster |
| sinh | 1,024 elements | 4,931.5 | 4,850.5 | 1.02× faster |
| Array method: tolist | 3 elements | 100.1 | 98.4 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15,000.0 | 14,700.0 | 1.02× faster |
| arctan2 | 1,024 elements | 8,669.4 | 8,488.1 | 1.02× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,070.0 | 6,920.0 | 1.02× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,200.0 | 9,000.0 | 1.02× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 11,050.0 | 1.02× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 8,700.0 | 1.02× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,170.0 | 6,030.0 | 1.02× faster |
| Array method: tobytes | 1,024 elements | 197.0 | 192.3 | 1.02× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,200.0 | 8,000.0 | 1.03× faster |
| Output reuse: sin | 512 × 3, float64 | 4,540.0 | 4,420.0 | 1.03× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,000.0 | 8,750.0 | 1.03× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,300.0 | 13,900.0 | 1.03× faster |
| integer operator.less | 1,024 elements, int64 | 459.2 | 446.0 | 1.03× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,360.0 | 11,030.0 | 1.03× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 4,950.0 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,500.0 | 11,150.0 | 1.03× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,500.0 | 5,330.0 | 1.03× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,500.0 | 4,360.0 | 1.03× faster |
| integer operator.equal | 1,024 elements, int64 | 459.1 | 444.4 | 1.03× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,300.0 | 11,900.0 | 1.03× faster |
| Output reuse: log | 512 × 3, float64 | 4,530.0 | 4,380.0 | 1.03× faster |
| integer operator.less equal | 1,024 elements, int64 | 454.7 | 439.3 | 1.04× faster |
| Output reuse: tan | 512 × 3, float64 | 4,585.0 | 4,420.0 | 1.04× faster |
| Array method: tobytes | 3 elements | 81.3 | 78.3 | 1.04× faster |
| log1p | 1,024 elements | 4,859.0 | 4,677.0 | 1.04× faster |
| Output reuse: cos | 512 × 3, float64 | 4,180.0 | 4,020.0 | 1.04× faster |
| integer abs | 1,024 elements, int64 | 424.4 | 407.2 | 1.04× faster |
| integer absolute | 1,024 elements, int64 | 426.1 | 408.8 | 1.04× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,600.0 | 9,200.0 | 1.04× faster |
| integer operator.greater | 1,024 elements, int64 | 460.4 | 440.8 | 1.04× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,630.0 | 1,560.0 | 1.04× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,300.0 | 8,900.0 | 1.04× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,200.0 | 8,800.0 | 1.05× faster |
| sqrt out | 512 elements | 460.0 | 440.0 | 1.05× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 2,200.0 | 1.05× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,100.0 | 8,700.0 | 1.05× faster |
| arcsin | 1,024 elements | 4,226.5 | 4,038.0 | 1.05× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,500.0 | 5,250.0 | 1.05× faster |
| Output reuse: exp | 512 × 3, float64 | 3,240.0 | 3,090.0 | 1.05× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,400.0 | 8,000.0 | 1.05× faster |
| integer operator.greater equal | 1,024 elements, int64 | 461.4 | 438.6 | 1.05× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,445.0 | 4,220.0 | 1.05× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 4,900.0 | 1.06× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,500.0 | 8,000.0 | 1.06× faster |
| log | 1,024 elements | 3,138.0 | 2,952.0 | 1.06× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,700.0 | 6,300.0 | 1.06× faster |
| log2 | 1,024 elements | 3,129.5 | 2,940.5 | 1.06× faster |
| sin out | 512 elements | 2,730.0 | 2,560.0 | 1.07× faster |
| Array protocol: reversed | 3 int64 elements | 205.8 | 191.8 | 1.07× faster |
| cos | 1,024 elements | 2,843.5 | 2,633.9 | 1.08× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,340.0 | 2,160.0 | 1.08× faster |
| sin | 1,024 elements | 4,208.9 | 3,881.7 | 1.08× faster |
| expm1 | 1,024 elements | 3,015.0 | 2,770.0 | 1.09× faster |
| exp | 1,024 elements | 2,292.5 | 2,098.0 | 1.09× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,050.0 | 3,700.0 | 1.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 2,100.0 | 1.10× faster |
| integer operator.absolute | 1,024 elements, int64 | 441.5 | 401.7 | 1.10× faster |
| Arguments: astype copy | 512 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| integer operator.not equal | 1,024 elements, int64 | 488.0 | 439.4 | 1.11× faster |
| Arguments: asarray copy | 8 × 3, float64 | 100.0 | 90.0 | 1.11× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 50,379.5 | 45,305.5 | 1.11× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 3,900.0 | 3,500.0 | 1.11× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,900.0 | 3,500.0 | 1.11× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,250.0 | 4,700.0 | 1.12× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 112.0 | 100.0 | 1.12× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,750.0 | 2,450.0 | 1.12× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 3,100.0 | 1.13× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 4,600.0 | 1.13× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 56,051.5 | 49,537.0 | 1.13× faster |
| sign | 1,024 elements | 951.7 | 839.3 | 1.13× faster |
| Array method: tolist | 1,024 elements | 11,618.0 | 10,152.5 | 1.14× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 3,900.0 | 3,400.0 | 1.15× faster |
| Array method: transpose | 3 elements | 169.5 | 147.5 | 1.15× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,325.0 | 1,150.0 | 1.15× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,300.0 | 3,700.0 | 1.16× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 600.0 | 1.17× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,620.0 | 2,230.0 | 1.17× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,000.0 | 1,700.0 | 1.18× faster |
| Array method: transpose | 1,024 elements | 173.0 | 147.0 | 1.18× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,150.0 | 1,800.0 | 1.19× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,130.0 | 2,600.0 | 1.20× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,520.0 | 3,750.0 | 1.21× faster |
| hypot | 1,024 elements | 3,038.8 | 2,519.3 | 1.21× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,310.0 | 2,740.0 | 1.21× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,900.0 | 1.21× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 4,200.0 | 1.21× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,100.0 | 4,200.0 | 1.21× faster |
| Array method: tolist.rows | 3 × 3 float64 | 165.5 | 136.0 | 1.22× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,900.0 | 3,200.0 | 1.22× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,900.0 | 3,200.0 | 1.22× faster |
| Arguments: astype copy | 8 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 4,250.0 | 1.22× faster |
| tan | 1,024 elements | 4,966.6 | 4,056.2 | 1.22× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,100.0 | 4,150.0 | 1.23× faster |
| Array method: ravel | 3 elements | 97.5 | 79.3 | 1.23× faster |
| Array method: reshape | 1,024 elements | 136.9 | 111.3 | 1.23× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,550.0 | 1,250.0 | 1.24× faster |
| Array method: ravel | 1,024 elements | 97.4 | 78.5 | 1.24× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 410.0 | 330.0 | 1.24× faster |
| Output reuse: floor | 512 × 3, float64 | 460.0 | 370.0 | 1.24× faster |
| Output reuse: ceil | 512 × 3, float64 | 460.0 | 370.0 | 1.24× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,165.0 | 20,140.0 | 1.25× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,230.0 | 20,130.0 | 1.25× faster |
| Output reuse: divmod | 8 × 3, float64 | 890.0 | 710.0 | 1.25× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,050.0 | 9,600.0 | 1.26× faster |
| Array method: prod | 1,024 elements | 1,696.0 | 1,338.5 | 1.27× faster |
| Output reuse: arctan | 8 × 3, float64 | 330.0 | 260.0 | 1.27× faster |
| count nonzero | 1,024 elements | 577.0 | 453.5 | 1.27× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,800.0 | 1.28× faster |
| Output reuse: sinh | 8 × 3, float64 | 360.0 | 280.0 | 1.29× faster |
| Output reuse: degrees | 8 × 3, float64 | 270.0 | 210.0 | 1.29× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,900.0 | 9,250.0 | 1.29× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,450.0 | 1,900.0 | 1.29× faster |
| clip | 1,024 elements | 1,917.7 | 1,481.7 | 1.29× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,845.0 | 4,510.0 | 1.30× faster |
| Output reuse: arcsin | 8 × 3, float64 | 350.0 | 270.0 | 1.30× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,900.0 | 4,510.0 | 1.31× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 51,446.0 | 39,315.0 | 1.31× faster |
| fromiter | 1,024 elements | 13,608.0 | 10,390.5 | 1.31× faster |
| float64 | scalar 1,024 | 103.0 | 78.5 | 1.31× faster |
| Arguments: fromiter count | 512 Python integers | 7,030.0 | 5,340.0 | 1.32× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 2,050.0 | 1.32× faster |
| float64 | scalar 3 | 103.5 | 78.5 | 1.32× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,360.0 | 1,030.0 | 1.32× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,555.0 | 20,100.0 | 1.32× faster |
| pow | 3 elements | 280.9 | 212.4 | 1.32× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 47,100.0 | 35,608.0 | 1.32× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,685.0 | 20,160.0 | 1.32× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,342.3 | 1,012.7 | 1.33× faster |
| bincount | 1,024 elements | 1,547.0 | 1,167.0 | 1.33× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,745.0 | 20,160.0 | 1.33× faster |
| multiply | 3 elements | 248.0 | 186.8 | 1.33× faster |
| subtract | 3 elements | 246.9 | 185.9 | 1.33× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,740.0 | 20,110.0 | 1.33× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 1,500.0 | 1.33× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 600.0 | 1.33× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 2,100.0 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 800.0 | 600.0 | 1.33× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,000.0 | 1,500.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 400.0 | 300.0 | 1.33× faster |
| Output reuse: log1p | 8 × 3, float64 | 360.0 | 270.0 | 1.33× faster |
| add | 3 elements | 249.3 | 186.2 | 1.34× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,985.0 | 20,125.0 | 1.34× faster |
| power | 3 elements | 281.0 | 209.3 | 1.34× faster |
| zeros | 1,024 elements | 229.4 | 170.6 | 1.34× faster |
| Output reuse: log2 | 8 × 3, float64 | 310.0 | 230.0 | 1.35× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,135.0 | 20,110.0 | 1.35× faster |
| mod | 3 elements | 269.5 | 199.0 | 1.35× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,900.0 | 1,400.0 | 1.36× faster |
| remainder | 3 elements | 271.3 | 199.3 | 1.36× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,500.0 | 1,100.0 | 1.36× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,000.0 | 9,500.0 | 1.37× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,015.0 | 740.0 | 1.37× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,600.0 | 1.38× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| Output reuse: expm1 | 8 × 3, float64 | 330.0 | 240.0 | 1.38× faster |
| frombuffer.writable | 3 elements | 162.0 | 117.5 | 1.38× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,400.0 | 9,700.0 | 1.38× faster |
| nvarray | 3 elements | 119.5 | 86.5 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 650.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 650.0 | 1.38× faster |
| iterable | 1,024 elements | 108.0 | 78.0 | 1.38× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,050.0 | 9,400.0 | 1.39× faster |
| integer minimum | 1,024 elements, int64 | 513.5 | 369.8 | 1.39× faster |
| integer maximum | 1,024 elements, int64 | 514.1 | 369.7 | 1.39× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 320.0 | 230.0 | 1.39× faster |
| iterable | 3 elements | 108.0 | 77.5 | 1.39× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 1,650.0 | 1.39× faster |
| nvarray | 1,024 elements | 229.1 | 163.8 | 1.40× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 1,500.0 | 1.40× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 500.0 | 1.40× faster |
| in-place bitwise and | 1,024 elements | 700.0 | 500.0 | 1.40× faster |
| in-place bitwise or | 1,024 elements | 700.0 | 500.0 | 1.40× faster |
| in-place bitwise xor | 1,024 elements | 700.0 | 500.0 | 1.40× faster |
| Arguments: fromiter count | 8 Python integers | 490.0 | 350.0 | 1.40× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,750.0 | 11,235.0 | 1.40× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,600.0 | 9,700.0 | 1.40× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,900.0 | 9,200.0 | 1.40× faster |
| frombuffer.writable | 1,024 elements | 165.5 | 117.5 | 1.41× faster |
| zeros | 3 elements | 119.6 | 84.8 | 1.41× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 1,700.0 | 1.41× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,700.0 | 1.41× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,600.0 | 9,600.0 | 1.42× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 1,200.0 | 1.42× faster |
| isneginf | 1,024 elements | 1,305.0 | 921.0 | 1.42× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,900.0 | 9,100.0 | 1.42× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,200.0 | 1,550.0 | 1.42× faster |
| Output reuse: logical not | 8 × 3, float64 | 270.0 | 190.0 | 1.42× faster |
| Output reuse: log | 8 × 3, float64 | 320.0 | 225.0 | 1.42× faster |
| Arguments: bincount weights | 512 elements | 1,070.0 | 750.0 | 1.43× faster |
| Array method: reshape | 3 elements | 137.4 | 96.3 | 1.43× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,000.0 | 1,400.0 | 1.43× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 1,400.0 | 1.43× faster |
| Output reuse: exp | 8 × 3, float64 | 300.0 | 210.0 | 1.43× faster |
| Output reuse: stack | 512 × 3, float64 | 4,460.0 | 3,120.0 | 1.43× faster |
| frombuffer | 1,024 elements | 164.5 | 115.0 | 1.43× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 2,300.0 | 1.43× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,500.0 | 9,400.0 | 1.44× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,500.0 | 1.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,500.0 | 1.44× faster |
| empty | 3 elements | 119.9 | 83.1 | 1.44× faster |
| Output reuse: trunc | 8 × 3, float64 | 260.0 | 180.0 | 1.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,450.0 | 1,000.0 | 1.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,600.0 | 1,100.0 | 1.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,650.0 | 1.45× faster |
| frombuffer | 3 elements | 167.5 | 115.0 | 1.46× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,995.0 | 10,930.0 | 1.46× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,830.0 | 10,795.0 | 1.47× faster |
| floor divide | 3 elements | 272.5 | 185.8 | 1.47× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 2,250.0 | 1.47× faster |
| mod | 1,024 elements | 7,529.0 | 5,123.7 | 1.47× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 1,700.0 | 1.47× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 1,700.0 | 1.47× faster |
| Output reuse: square | 8 × 3, float64 | 250.0 | 170.0 | 1.47× faster |
| remainder | 1,024 elements | 7,531.7 | 5,121.2 | 1.47× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 870.0 | 590.0 | 1.47× faster |
| Output reuse: floor divide | 8 × 3, float64 | 620.0 | 420.0 | 1.48× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 985.0 | 665.0 | 1.48× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 860.0 | 580.0 | 1.48× faster |
| divide | 3 elements | 243.0 | 163.8 | 1.48× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 1,550.0 | 1.48× faster |
| fromiter | 3 elements | 372.5 | 250.5 | 1.49× faster |
| true divide | 3 elements | 242.6 | 163.0 | 1.49× faster |
| random.seed | seed value | 1,423.5 | 952.5 | 1.49× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 500.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 400.0 | 1.50× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 900.0 | 600.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 450.0 | 300.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 300.0 | 200.0 | 1.50× faster |
| Arguments: empty like shape | 8 × 3, float64 | 270.0 | 180.0 | 1.50× faster |
| Output reuse: rint | 8 × 3, float64 | 240.0 | 160.0 | 1.50× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 450.0 | 300.0 | 1.50× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,270.9 | 1,512.4 | 1.50× faster |
| Output reuse: arccos | 8 × 3, float64 | 340.0 | 225.0 | 1.51× faster |
| 3D vector subtraction | pre-existing rows | 260.9 | 172.3 | 1.51× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,300.0 | 1,510.0 | 1.52× faster |
| interp | 1,024 elements | 4,804.5 | 3,153.0 | 1.52× faster |
| Output reuse: sin | 8 × 3, float64 | 320.0 | 210.0 | 1.52× faster |
| trunc | 3 elements | 253.0 | 166.0 | 1.52× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,600.0 | 2,350.0 | 1.53× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,740.0 | 2,440.0 | 1.53× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,300.0 | 1,500.0 | 1.53× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,300.0 | 1,500.0 | 1.53× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 460.0 | 300.0 | 1.53× faster |
| ceil | 1,024 elements | 423.3 | 275.9 | 1.53× faster |
| greater equal | 1,024 elements | 594.2 | 385.6 | 1.54× faster |
| floor | 1,024 elements | 424.2 | 275.1 | 1.54× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,700.0 | 1,750.0 | 1.54× faster |
| 3D vector addition | pre-existing rows | 261.7 | 169.6 | 1.54× faster |
| not equal | 1,024 elements | 589.4 | 380.6 | 1.55× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,700.0 | 8,200.0 | 1.55× faster |
| 3D vector component-wise multiplication | pre-existing rows | 262.3 | 169.0 | 1.55× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,010.0 | 650.0 | 1.55× faster |
| 2D vector subtraction | pre-existing rows | 261.4 | 168.1 | 1.56× faster |
| 2D vector addition | pre-existing rows | 260.5 | 167.5 | 1.56× faster |
| 2D vector component-wise multiplication | pre-existing rows | 260.9 | 167.6 | 1.56× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,650.0 | 1,700.0 | 1.56× faster |
| equal | 1,024 elements | 590.5 | 377.4 | 1.56× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 470.0 | 300.0 | 1.57× faster |
| concatenate | 3 elements | 423.0 | 270.0 | 1.57× faster |
| Output reuse: tan | 8 × 3, float64 | 330.0 | 210.0 | 1.57× faster |
| square | 3 elements | 260.5 | 165.5 | 1.57× faster |
| less | 1,024 elements | 590.9 | 375.4 | 1.57× faster |
| ndim | 3 elements | 152.0 | 96.5 | 1.58× faster |
| ndim | 1,024 elements | 152.0 | 96.5 | 1.58× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,900.0 | 3,100.0 | 1.58× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,900.0 | 3,100.0 | 1.58× faster |
| empty | 1,024 elements | 141.5 | 89.5 | 1.58× faster |
| greater | 1,024 elements | 593.8 | 375.5 | 1.58× faster |
| interp.periodic | 1,024 elements | 25,529.5 | 16,130.5 | 1.58× faster |
| less equal | 1,024 elements | 593.2 | 374.6 | 1.58× faster |
| Output reuse: square | 512 × 3, float64 | 460.0 | 290.0 | 1.59× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,700.0 | 1,700.0 | 1.59× faster |
| Output reuse: radians | 8 × 3, float64 | 270.0 | 170.0 | 1.59× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,804.7 | 2,391.1 | 1.59× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,050.0 | 6,300.0 | 1.60× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,400.0 | 8,400.0 | 1.60× faster |
| array | 3 elements | 219.1 | 137.2 | 1.60× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 13,100.0 | 8,200.0 | 1.60× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 500.0 | 1.60× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 500.0 | 1.60× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 500.0 | 1.60× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 500.0 | 1.60× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 400.0 | 250.0 | 1.60× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| Arguments: transpose axes | 512 × 3, float64 | 360.0 | 225.0 | 1.60× faster |
| negative | 1,024 elements | 419.9 | 262.4 | 1.60× faster |
| copysign | 3 elements | 278.5 | 173.5 | 1.61× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 2,300.0 | 1.61× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,550.0 | 7,800.0 | 1.61× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,360.0 | 845.0 | 1.61× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 330.0 | 205.0 | 1.61× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,750.0 | 7,900.0 | 1.61× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,500.0 | 3,400.0 | 1.62× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,500.0 | 3,400.0 | 1.62× faster |
| Output reuse: power | 8 × 3, float64 | 550.0 | 340.0 | 1.62× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,200.0 | 6,300.0 | 1.62× faster |
| fabs | 3 elements | 260.0 | 160.5 | 1.62× faster |
| squeeze | 1 × 3 | 245.5 | 151.5 | 1.62× faster |
| Arguments: empty like shape | 512 × 3, float64 | 300.0 | 185.0 | 1.62× faster |
| Output reuse: cos | 8 × 3, float64 | 300.0 | 185.0 | 1.62× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 400.0 | 1.62× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 400.0 | 1.62× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,000.0 | 6,150.0 | 1.63× faster |
| Arguments: take clip | 8 × 3, float64 | 700.0 | 430.0 | 1.63× faster |
| where(condition): 2d | 8 × 2 | 440.0 | 270.0 | 1.63× faster |
| abs | 1,024 elements | 427.3 | 262.1 | 1.63× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 13,700.0 | 8,400.0 | 1.63× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 1,650.0 | 1.64× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 2,200.0 | 1.64× faster |
| Arguments: transpose axes | 8 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,690.0 | 1,030.0 | 1.64× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,500.0 | 3,350.0 | 1.64× faster |
| subtract | 1,024 elements | 484.8 | 295.1 | 1.64× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,400.0 | 1.64× faster |
| prod | 1,024 elements | 2,152.0 | 1,307.5 | 1.65× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,700.0 | 1.65× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,700.0 | 1.65× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,600.0 | 3,400.0 | 1.65× faster |
| sin out | 8 elements | 280.0 | 170.0 | 1.65× faster |
| where(condition): 1d | 8 elements | 280.0 | 170.0 | 1.65× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,865.0 | 1,130.0 | 1.65× faster |
| vecdot | 1,024 elements | 895.0 | 542.0 | 1.65× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,150.0 | 1,300.0 | 1.65× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,350.0 | 6,250.0 | 1.66× faster |
| absolute | 1,024 elements | 433.2 | 261.5 | 1.66× faster |
| empty like | 3 elements | 204.0 | 123.0 | 1.66× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,700.0 | 7,050.0 | 1.66× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 13,450.0 | 8,100.0 | 1.66× faster |
| fmin | 3 elements | 282.0 | 169.5 | 1.66× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 244.2 | 146.7 | 1.66× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 1,800.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| add | 1,024 elements | 490.5 | 294.3 | 1.67× faster |
| in-place floor divide | 3 elements | 500.0 | 300.0 | 1.67× faster |
| multiply | 1,024 elements | 491.4 | 294.6 | 1.67× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,450.0 | 8,050.0 | 1.67× faster |
| var | 3 elements | 4,699.0 | 2,810.5 | 1.67× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,550.0 | 6,900.0 | 1.67× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,350.0 | 1,400.0 | 1.68× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,600.0 | 6,900.1 | 1.68× faster |
| Output reuse: divide | 512 × 3, float64 | 690.0 | 410.0 | 1.68× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,400.0 | 3,200.0 | 1.69× faster |
| Array method: copy | 3 elements | 163.1 | 96.5 | 1.69× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,000.0 | 5,900.0 | 1.69× faster |
| Output reuse: take | 8 × 3, float64 | 1,000.0 | 590.0 | 1.69× faster |
| var | 1,024 elements | 5,688.0 | 3,355.0 | 1.70× faster |
| diagonal | 1 × 3 | 455.5 | 268.5 | 1.70× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,500.0 | 7,360.0 | 1.70× faster |
| arange | 1,024 elements | 451.5 | 265.2 | 1.70× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,260.0 | 740.0 | 1.70× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,450.0 | 3,200.0 | 1.70× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,350.0 | 1.70× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,600.0 | 6,800.0 | 1.71× faster |
| integer floor divide | 3 elements, int64 | 247.0 | 144.6 | 1.71× faster |
| atleast 1d | 3 elements | 225.0 | 131.5 | 1.71× faster |
| arcsinh | 3 elements | 264.5 | 154.5 | 1.71× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 350.0 | 1.71× faster |
| arctan | 3 elements | 253.0 | 147.5 | 1.72× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 1,600.0 | 1.72× faster |
| Array method: flatten | 3 elements | 166.3 | 96.7 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| fmax | 3 elements | 294.0 | 170.5 | 1.72× faster |
| flip | 3 elements | 340.0 | 197.0 | 1.73× faster |
| ones | 1,024 elements | 720.8 | 416.4 | 1.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,500.0 | 1.73× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,750.0 | 6,200.0 | 1.73× faster |
| rint | 3 elements | 249.0 | 143.5 | 1.74× faster |
| Arguments: searchsorted right | 512 elements | 660.0 | 380.0 | 1.74× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,250.0 | 5,900.0 | 1.74× faster |
| atleast 1d | 1,024 elements | 228.0 | 131.0 | 1.74× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,700.0 | 17,060.0 | 1.74× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 1,550.0 | 1.74× faster |
| flip | 1,024 elements | 343.5 | 197.0 | 1.74× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 699.9 | 400.0 | 1.75× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 700.0 | 400.0 | 1.75× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 560.0 | 320.0 | 1.75× faster |
| Arguments: take wrap | 8 × 3, float64 | 710.0 | 405.0 | 1.75× faster |
| degrees | 3 elements | 228.5 | 130.3 | 1.75× faster |
| log1p | 3 elements | 260.0 | 148.0 | 1.76× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,590.0 | 8,855.0 | 1.76× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 2,100.0 | 1.76× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,700.0 | 1.76× faster |
| size | 1,024 elements | 181.0 | 102.5 | 1.77× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,650.0 | 1,500.0 | 1.77× faster |
| integer greater equal | 3 elements, int64 | 251.2 | 142.0 | 1.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,300.0 | 1.77× faster |
| Output reuse: left shift | 8 × 3, int64 | 460.0 | 260.0 | 1.77× faster |
| Output reuse: right shift | 8 × 3, int64 | 460.0 | 260.0 | 1.77× faster |
| size | 3 elements | 180.5 | 102.0 | 1.77× faster |
| integer less equal | 3 elements, int64 | 245.1 | 138.4 | 1.77× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,750.0 | 1.77× faster |
| rad2deg | 3 elements | 229.7 | 129.6 | 1.77× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 450.0 | 1.78× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 450.0 | 1.78× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,850.0 | 6,100.0 | 1.78× faster |
| arcsin | 3 elements | 261.5 | 147.0 | 1.78× faster |
| isposinf | 1,024 elements | 1,640.5 | 922.0 | 1.78× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 910.0 | 510.0 | 1.78× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| Output reuse: signbit | 8 × 3, float64 | 250.0 | 140.0 | 1.79× faster |
| sinh | 3 elements | 270.0 | 151.0 | 1.79× faster |
| square | 1,024 elements | 441.0 | 246.5 | 1.79× faster |
| expm1 | 3 elements | 258.0 | 143.5 | 1.80× faster |
| Array protocol: unpickle | 3 int64 elements | 2,019.3 | 1,122.4 | 1.80× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| integer power | 3 elements, int64 | 248.0 | 137.7 | 1.80× faster |
| deg2rad | 3 elements | 228.1 | 126.6 | 1.80× faster |
| diagonal | 32 × 32 | 486.5 | 270.0 | 1.80× faster |
| radians | 3 elements | 228.2 | 126.5 | 1.80× faster |
| integer equal | 3 elements, int64 | 251.3 | 139.3 | 1.80× faster |
| Output reuse: abs | 512 × 3, float64 | 470.0 | 260.0 | 1.81× faster |
| integer pow | 3 elements, int64 | 247.3 | 136.6 | 1.81× faster |
| 3D vector component-wise division | pre-existing rows | 258.2 | 142.4 | 1.81× faster |
| Output reuse: less equal | 512 × 3, float64 | 780.0 | 430.0 | 1.81× faster |
| Output reuse: greater | 512 × 3, float64 | 780.0 | 430.0 | 1.81× faster |
| Output reuse: greater equal | 512 × 3, float64 | 780.0 | 430.0 | 1.81× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 31,025.0 | 17,080.0 | 1.82× faster |
| integer less | 3 elements, int64 | 262.4 | 144.4 | 1.82× faster |
| logical xor | 3 elements | 249.7 | 137.3 | 1.82× faster |
| integer greater | 3 elements, int64 | 251.9 | 138.4 | 1.82× faster |
| bitwise xor | 3 elements | 251.9 | 138.3 | 1.82× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,700.0 | 1.82× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,700.0 | 1.82× faster |
| Output reuse: negative | 512 × 3, float64 | 465.0 | 255.0 | 1.82× faster |
| greater equal | 3 elements | 258.6 | 141.8 | 1.82× faster |
| not equal | 3 elements | 255.2 | 139.5 | 1.83× faster |
| 2D vector component-wise division | pre-existing rows | 256.3 | 140.1 | 1.83× faster |
| fmin.different | 3 elements | 262.0 | 143.0 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 550.0 | 300.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 550.0 | 300.0 | 1.83× faster |
| Output reuse: equal | 512 × 3, float64 | 790.0 | 430.0 | 1.84× faster |
| Array method: copy | 1,024 elements | 333.0 | 181.2 | 1.84× faster |
| operator.divmod | 3 elements | 567.1 | 308.5 | 1.84× faster |
| less | 3 elements | 255.7 | 139.0 | 1.84× faster |
| bitwise and | 3 elements | 247.8 | 134.6 | 1.84× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,500.0 | 1,900.0 | 1.84× faster |
| greater | 3 elements | 255.7 | 138.7 | 1.84× faster |
| log10 | 3 elements | 265.5 | 144.0 | 1.84× faster |
| exp | 3 elements | 255.5 | 138.5 | 1.84× faster |
| equal | 3 elements | 255.2 | 138.3 | 1.85× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,400.0 | 1,300.0 | 1.85× faster |
| Output reuse: not equal | 512 × 3, float64 | 795.0 | 430.0 | 1.85× faster |
| Array method: flatten | 1,024 elements | 336.3 | 181.8 | 1.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 2,000.0 | 1.85× faster |
| left shift | 3 elements | 249.3 | 134.7 | 1.85× faster |
| bincount | 3 elements | 273.0 | 147.5 | 1.85× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,350.0 | 1.85× faster |
| less equal | 3 elements | 257.8 | 139.1 | 1.85× faster |
| integer not equal | 3 elements, int64 | 262.0 | 141.2 | 1.86× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| Output reuse: positive | 8 × 3, float64 | 260.0 | 140.0 | 1.86× faster |
| Output reuse: isinf | 8 × 3, float64 | 260.0 | 140.0 | 1.86× faster |
| Output reuse: invert | 8 × 3, int64 | 260.0 | 140.0 | 1.86× faster |
| full | 1,024 elements | 671.0 | 361.0 | 1.86× faster |
| Output reuse: less | 512 × 3, float64 | 790.0 | 425.0 | 1.86× faster |
| bitwise or | 3 elements | 248.9 | 133.9 | 1.86× faster |
| unique: return counts | 512 elements | 7,250.0 | 3,900.0 | 1.86× faster |
| log | 3 elements | 253.0 | 136.0 | 1.86× faster |
| integer remainder | 3 elements, int64 | 246.8 | 132.5 | 1.86× faster |
| integer add | 3 elements, int64 | 246.1 | 132.1 | 1.86× faster |
| integer mod | 3 elements, int64 | 247.8 | 132.8 | 1.87× faster |
| right shift | 3 elements | 250.8 | 134.4 | 1.87× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,550.0 | 1,900.0 | 1.87× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 400.0 | 1.88× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 400.0 | 1.88× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 400.0 | 1.88× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 400.0 | 1.88× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 750.0 | 400.0 | 1.88× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 400.0 | 1.88× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 400.0 | 1.88× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 400.0 | 1.88× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 750.0 | 400.0 | 1.88× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,000.0 | 3,200.0 | 1.88× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 399.9 | 1.88× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,520.0 | 810.0 | 1.88× faster |
| integer subtract | 1,024 elements, int64 | 474.8 | 252.7 | 1.88× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 320.0 | 170.0 | 1.88× faster |
| logical or | 3 elements | 260.5 | 138.3 | 1.88× faster |
| integer add | 1,024 elements, int64 | 475.6 | 252.2 | 1.89× faster |
| log2 | 3 elements | 258.5 | 137.0 | 1.89× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 900.0 | 1.89× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,800.0 | 1.89× faster |
| integer multiply | 3 elements, int64 | 248.1 | 131.3 | 1.89× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,320.0 | 4,400.0 | 1.89× faster |
| Output reuse: isfinite | 8 × 3, float64 | 265.0 | 140.0 | 1.89× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,900.0 | 1.89× faster |
| Arguments: bincount weights | 8 elements | 360.0 | 190.0 | 1.89× faster |
| Array method: astype | 3 elements | 207.3 | 109.4 | 1.89× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 570.0 | 300.0 | 1.90× faster |
| integer subtract | 3 elements, int64 | 249.1 | 130.9 | 1.90× faster |
| arctan2 | 3 elements | 269.6 | 141.5 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| signbit | 3 elements | 254.0 | 133.0 | 1.91× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,150.0 | 600.0 | 1.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| unique | 1,024 elements | 12,365.0 | 6,437.8 | 1.92× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| sqrt out | 8 elements | 250.0 | 130.0 | 1.92× faster |
| nanmin | 1,024 elements, finite/NaN | 1,785.0 | 928.0 | 1.92× faster |
| Output reuse: abs | 8 × 3, float64 | 260.0 | 135.0 | 1.93× faster |
| Output reuse: sqrt | 8 × 3, float64 | 260.0 | 135.0 | 1.93× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,400.0 | 2,800.0 | 1.93× faster |
| Output reuse: sign | 8 × 3, float64 | 270.0 | 140.0 | 1.93× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,500.0 | 1.93× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,475.0 | 1,790.0 | 1.94× faster |
| nanmax | 1,024 elements, finite/NaN | 1,796.0 | 924.5 | 1.94× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,400.0 | 1,750.0 | 1.94× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 1,850.0 | 1.95× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,450.0 | 2,800.0 | 1.95× faster |
| linspace: dtype=float64 | 512 samples | 3,300.0 | 1,690.0 | 1.95× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,400.0 | 4,800.0 | 1.96× faster |
| Output reuse: isnan | 8 × 3, float64 | 255.0 | 130.0 | 1.96× faster |
| isinf | 3 elements | 256.0 | 130.5 | 1.96× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,475.0 | 17,060.0 | 1.96× faster |
| where | 1,024 elements | 1,100.1 | 560.6 | 1.96× faster |
| logical and | 3 elements | 252.7 | 128.3 | 1.97× faster |
| isscalar | 3 elements | 438.0 | 222.0 | 1.97× faster |
| integer divmod | 3 elements, int64 | 578.7 | 293.0 | 1.98× faster |
| isnan | 3 elements | 258.0 | 130.5 | 1.98× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,670.0 | 17,020.0 | 1.98× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,160.0 | 9,170.0 | 1.98× faster |
| integer pow | 1,024 elements, int64 | 1,300.1 | 653.1 | 1.99× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,890.0 | 1,450.0 | 1.99× faster |
| integer power | 1,024 elements, int64 | 1,299.5 | 650.4 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,550.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,400.0 | 2,700.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,600.0 | 2,800.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,200.0 | 5,100.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 350.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 350.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 350.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 450.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 800.0 | 400.0 | 2.00× faster |
| in-place mod | 3 elements | 600.0 | 300.0 | 2.00× faster |
| Arguments: astype dtype | 8 × 3, float64 | 240.0 | 120.0 | 2.00× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 850.0 | 425.0 | 2.00× faster |
| Output reuse: negative | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: floor | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: ceil | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| isfinite | 3 elements | 263.0 | 131.5 | 2.00× faster |
| isscalar | 1,024 elements | 439.0 | 219.5 | 2.00× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,250.0 | 5,100.0 | 2.01× faster |
| full like | 1,024 elements | 805.0 | 400.0 | 2.01× faster |
| Output reuse: concatenate | 8 × 3, float64 | 565.0 | 280.0 | 2.02× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,700.0 | 4,800.0 | 2.02× faster |
| hypot | 3 elements | 250.8 | 123.4 | 2.03× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,100.0 | 3,000.0 | 2.03× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,050.0 | 1,500.0 | 2.03× faster |
| round.decimals | 3 elements | 1,446.0 | 711.0 | 2.03× faster |
| concatenate | 1,024 elements | 952.0 | 468.0 | 2.03× faster |
| ceil | 3 elements | 230.9 | 113.5 | 2.03× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,900.0 | 7,800.0 | 2.04× faster |
| squeeze | 1 × 16 × 64 | 241.5 | 118.0 | 2.05× faster |
| around.decimals | 3 elements | 1,438.5 | 702.5 | 2.05× faster |
| Output reuse: remainder | 8 × 3, float64 | 615.0 | 300.0 | 2.05× faster |
| floor | 3 elements | 234.7 | 114.4 | 2.05× faster |
| result type | 3 elements | 143.2 | 69.7 | 2.05× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,850.0 | 900.0 | 2.06× faster |
| operator.floordiv | 3 elements | 262.2 | 127.4 | 2.06× faster |
| copy | 1,024 elements | 492.0 | 239.0 | 2.06× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,700.0 | 2.06× faster |
| result type | 1,024 elements | 143.5 | 69.7 | 2.06× faster |
| Array protocol: pickle | 3 int64 elements | 3,163.7 | 1,536.1 | 2.06× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,410.0 | 1,170.0 | 2.06× faster |
| integer operator.subtract | 1,024 elements, int64 | 486.0 | 235.9 | 2.06× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,050.0 | 7,300.0 | 2.06× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,600.0 | 2.06× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,600.0 | 2.06× faster |
| Output reuse: amin | 512 × 3, float64 | 9,335.0 | 4,520.0 | 2.07× faster |
| atleast 2d | 3 elements | 394.0 | 190.5 | 2.07× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,000.0 | 7,250.0 | 2.07× faster |
| integer operator.power | 1,024 elements, int64 | 1,315.7 | 635.4 | 2.07× faster |
| array split | 1,024 elements | 3,897.0 | 1,882.0 | 2.07× faster |
| arange | 3 elements | 274.6 | 132.5 | 2.07× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,340.0 | 1,610.0 | 2.07× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,900.0 | 7,650.0 | 2.08× faster |
| integer multiply | 1,024 elements, int64 | 769.0 | 369.8 | 2.08× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,600.0 | 7,500.0 | 2.08× faster |
| copy | 3 elements | 315.5 | 151.5 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,250.0 | 600.0 | 2.08× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,200.0 | 7,750.0 | 2.09× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,945.0 | 930.0 | 2.09× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,250.0 | 3,940.0 | 2.09× faster |
| atleast 2d | 1,024 elements | 398.0 | 190.0 | 2.09× faster |
| Output reuse: round | 8 × 3, float64 | 630.0 | 300.0 | 2.10× faster |
| integer operator.add | 1,024 elements, int64 | 496.9 | 236.3 | 2.10× faster |
| integer operator.bitwise or | 3 elements, int64 | 261.0 | 124.0 | 2.10× faster |
| normalize | 1,024 elements | 1,910.9 | 906.8 | 2.11× faster |
| tan | 3 elements | 245.2 | 116.2 | 2.11× faster |
| where(condition): 1d | 512 elements | 1,140.0 | 540.0 | 2.11× faster |
| repeat | 1,024 elements | 1,737.5 | 821.5 | 2.12× faster |
| shape | 1,024 elements | 165.0 | 78.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,700.0 | 2.12× faster |
| shape | 3 elements | 165.5 | 78.0 | 2.12× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,500.0 | 7,300.0 | 2.12× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 800.0 | 2.12× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 850.0 | 400.0 | 2.12× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 850.0 | 400.0 | 2.12× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 850.0 | 400.0 | 2.12× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 850.0 | 400.0 | 2.12× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 340.0 | 160.0 | 2.12× faster |
| operator.right shift | 3 elements | 261.9 | 123.2 | 2.13× faster |
| Output reuse: add | 512 × 3, float64 | 640.0 | 300.0 | 2.13× faster |
| Output reuse: subtract | 512 × 3, float64 | 640.0 | 300.0 | 2.13× faster |
| operator.xor | 3 elements | 263.9 | 123.6 | 2.14× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,800.0 | 7,400.0 | 2.14× faster |
| maximum | 3 elements | 255.4 | 119.4 | 2.14× faster |
| integer operator.power | 3 elements, int64 | 259.9 | 121.4 | 2.14× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,270.0 | 1,060.0 | 2.14× faster |
| operator.left shift | 3 elements | 263.9 | 123.1 | 2.14× faster |
| integer operator.less equal | 3 elements, int64 | 265.2 | 123.5 | 2.15× faster |
| integer operator.greater equal | 3 elements, int64 | 264.7 | 123.1 | 2.15× faster |
| integer operator.equal | 3 elements, int64 | 265.3 | 123.3 | 2.15× faster |
| Output reuse: fabs | 8 × 3, float64 | 280.0 | 130.0 | 2.15× faster |
| ones like | 1,024 elements | 955.5 | 443.0 | 2.16× faster |
| integer operator.not equal | 3 elements, int64 | 269.4 | 124.5 | 2.16× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 300.0 | 2.17× faster |
| integer operator.less | 3 elements, int64 | 265.9 | 122.6 | 2.17× faster |
| integer operator.bitwise and | 3 elements, int64 | 266.6 | 122.8 | 2.17× faster |
| minimum | 3 elements | 254.2 | 117.0 | 2.17× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,100.0 | 2.18× faster |
| integer operator.greater | 3 elements, int64 | 270.3 | 123.4 | 2.19× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,050.0 | 2.19× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,050.0 | 2.19× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,050.0 | 2.19× faster |
| Output reuse: hypot | 8 × 3, float64 | 460.0 | 210.0 | 2.19× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 1,550.0 | 2.19× faster |
| integer operator.remainder | 3 elements, int64 | 262.0 | 119.4 | 2.19× faster |
| linalg.norm | 1,024 elements | 1,212.7 | 551.6 | 2.20× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 990.0 | 450.0 | 2.20× faster |
| split | 1,024 elements | 4,297.0 | 1,949.5 | 2.20× faster |
| integer negative | 3 elements, int64 | 226.7 | 102.8 | 2.21× faster |
| arccos | 3 elements | 236.2 | 107.1 | 2.21× faster |
| Output reuse: multiply | 512 × 3, float64 | 640.0 | 290.0 | 2.21× faster |
| integer operator.multiply | 1,024 elements, int64 | 783.1 | 354.4 | 2.21× faster |
| array split | 3 elements | 3,307.5 | 1,496.0 | 2.21× faster |
| Output reuse: amax | 512 × 3, float64 | 9,340.0 | 4,220.0 | 2.21× faster |
| Output reuse: maximum | 8 × 3, float64 | 400.0 | 180.0 | 2.22× faster |
| Output reuse: minimum | 8 × 3, float64 | 400.0 | 180.0 | 2.22× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 1,700.0 | 2.24× faster |
| Output reuse: divide | 8 × 3, float64 | 380.0 | 170.0 | 2.24× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 560.0 | 250.0 | 2.24× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,010.0 | 450.0 | 2.24× faster |
| integer positive | 3 elements, int64 | 228.5 | 101.7 | 2.25× faster |
| positive | 3 elements | 230.0 | 102.3 | 2.25× faster |
| variable-count repeat | 8 elements, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 800.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 800.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| bitwise not | 3 elements | 229.0 | 101.7 | 2.25× faster |
| logical not | 3 elements | 231.2 | 102.6 | 2.25× faster |
| bitwise invert | 3 elements | 229.5 | 101.8 | 2.25× faster |
| cos | 3 elements | 232.9 | 103.3 | 2.25× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 291.5 | 129.0 | 2.26× faster |
| array equiv | 1,024 elements | 1,478.0 | 654.0 | 2.26× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,300.0 | 1,900.0 | 2.26× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,300.0 | 1,900.0 | 2.26× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,020.0 | 450.0 | 2.27× faster |
| invert | 3 elements | 230.0 | 101.4 | 2.27× faster |
| integer operator.subtract | 3 elements, int64 | 259.9 | 114.5 | 2.27× faster |
| integer maximum | 3 elements, int64 | 247.4 | 108.9 | 2.27× faster |
| Arguments: interp period | 512 elements | 10,755.0 | 4,720.0 | 2.28× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,400.0 | 2,800.0 | 2.29× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 700.0 | 2.29× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 700.0 | 2.29× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,050.0 | 2.29× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,600.0 | 699.9 | 2.29× faster |
| integer positive | 1,024 elements, int64 | 424.2 | 185.5 | 2.29× faster |
| integer operator.multiply | 3 elements, int64 | 261.2 | 113.9 | 2.29× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 1,700.0 | 2.29× faster |
| Output reuse: add | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| Output reuse: subtract | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| count nonzero | 3 elements | 218.0 | 95.0 | 2.29× faster |
| integer minimum | 3 elements, int64 | 247.4 | 107.8 | 2.29× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,310.0 | 570.0 | 2.30× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,000.0 | 2.30× faster |
| integer abs | 3 elements, int64 | 229.2 | 99.6 | 2.30× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,900.0 | 6,900.0 | 2.30× faster |
| integer absolute | 3 elements, int64 | 229.9 | 99.5 | 2.31× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 1,600.0 | 2.31× faster |
| transpose | 16 × 64 | 277.5 | 119.5 | 2.32× faster |
| Array method: all | 1,024 elements | 1,128.3 | 485.4 | 2.32× faster |
| integer operator.add | 3 elements, int64 | 267.4 | 115.0 | 2.33× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,000.0 | 430.0 | 2.33× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,500.0 | 1,500.0 | 2.33× faster |
| bool | scalar 1,024 | 177.5 | 76.0 | 2.34× faster |
| linspace: retstep=True | 512 samples | 3,085.0 | 1,320.0 | 2.34× faster |
| bool | scalar 3 | 180.0 | 77.0 | 2.34× faster |
| unravel index | 3 elements | 499.5 | 213.5 | 2.34× faster |
| sign | 3 elements | 238.9 | 101.7 | 2.35× faster |
| transpose | 1 × 3 | 281.0 | 119.5 | 2.35× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 400.0 | 170.0 | 2.35× faster |
| Output reuse: multiply | 8 × 3, float64 | 400.0 | 170.0 | 2.35× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| Output reuse: vecdot | 8 × 3, float64 | 660.0 | 280.0 | 2.36× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,900.0 | 2,500.0 | 2.36× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,100.0 | 2.36× faster |
| Arguments: tobytes order | 8 × 3, float64 | 260.0 | 110.0 | 2.36× faster |
| Output reuse: fmin | 8 × 3, float64 | 390.0 | 165.0 | 2.36× faster |
| array equal | 1,024 elements | 1,337.0 | 565.5 | 2.36× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,860.0 | 785.0 | 2.37× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 640.0 | 270.0 | 2.37× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 950.0 | 400.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 950.0 | 400.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 950.0 | 400.0 | 2.38× faster |
| Output reuse: copysign | 8 × 3, float64 | 405.0 | 170.0 | 2.38× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,500.0 | 6,500.0 | 2.38× faster |
| absolute | 3 elements | 238.7 | 99.9 | 2.39× faster |
| sqrt | 3 elements | 224.6 | 93.9 | 2.39× faster |
| abs | 3 elements | 238.5 | 99.4 | 2.40× faster |
| indices | 32 × 32 | 2,408.0 | 1,003.5 | 2.40× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,600.0 | 6,500.0 | 2.40× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,000.0 | 2.40× faster |
| sin | 3 elements | 256.7 | 106.8 | 2.40× faster |
| 3D vector absolute value | pre-existing rows | 239.9 | 99.7 | 2.41× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,650.0 | 1,100.0 | 2.41× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,400.0 | 2,650.0 | 2.42× faster |
| 2D vector absolute value | pre-existing rows | 239.6 | 99.1 | 2.42× faster |
| Output reuse: fmax | 8 × 3, float64 | 400.0 | 165.0 | 2.42× faster |
| linspace: dtype=bool | 512 samples | 3,750.0 | 1,545.0 | 2.43× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 700.0 | 2.43× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,700.0 | 6,450.0 | 2.43× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,950.0 | 800.0 | 2.44× faster |
| split | 3 elements | 3,810.5 | 1,560.5 | 2.44× faster |
| Arguments: index range | 512 × 3, float64 | 17,140.0 | 7,000.0 | 2.45× faster |
| Output reuse: sum | 512 × 3, float64 | 4,090.0 | 1,670.0 | 2.45× faster |
| frombuffer.offset | 1,024 elements | 321.0 | 131.0 | 2.45× faster |
| negative | 3 elements | 239.3 | 97.6 | 2.45× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,500.0 | 2,650.0 | 2.45× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 14,750.0 | 6,000.0 | 2.46× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,900.0 | 2,400.0 | 2.46× faster |
| integer operator.positive | 1,024 elements, int64 | 438.6 | 177.9 | 2.47× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 14,800.0 | 6,000.0 | 2.47× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 370.0 | 150.0 | 2.47× faster |
| divmod | 3 elements | 564.8 | 228.6 | 2.47× faster |
| isclose | 1,024 elements | 10,686.5 | 4,321.0 | 2.47× faster |
| Array method: min | 3 elements | 374.8 | 151.1 | 2.48× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,450.0 | 2,600.0 | 2.48× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,150.0 | 6,100.0 | 2.48× faster |
| nonzero | 3 elements | 387.5 | 155.5 | 2.49× faster |
| linspace: dtype=int64 | 512 samples | 4,095.0 | 1,640.0 | 2.50× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,000.0 | 2,400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| Arguments: tobytes order | 512 × 3, float64 | 960.0 | 380.0 | 2.53× faster |
| fliplr | 3 elements | 263.0 | 104.0 | 2.53× faster |
| Array method: max | 3 elements | 377.3 | 149.1 | 2.53× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,500.0 | 2.53× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 750.0 | 2.53× faster |
| column stack | 1,024 elements | 2,312.5 | 912.5 | 2.53× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,600.0 | 2,600.0 | 2.54× faster |
| take | 1,024 elements | 2,447.5 | 963.5 | 2.54× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,500.0 | 6,100.0 | 2.54× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,100.0 | 2,400.0 | 2.54× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| fliplr | 1,024 elements | 263.5 | 103.5 | 2.55× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,050.0 | 2.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 350.0 | 2.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 350.0 | 2.57× faster |
| 2D vector unary plus | pre-existing rows | 242.3 | 94.1 | 2.57× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,700.0 | 2,600.0 | 2.58× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,200.0 | 2,400.0 | 2.58× faster |
| reshape | 1,024 elements | 447.0 | 173.0 | 2.58× faster |
| integer operator.positive | 3 elements, int64 | 243.2 | 94.0 | 2.59× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,850.0 | 1,100.0 | 2.59× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,000.0 | 2,700.0 | 2.59× faster |
| frombuffer.offset | 3 elements | 338.5 | 130.5 | 2.59× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,850.0 | 2,250.0 | 2.60× faster |
| 3D vector unary plus | pre-existing rows | 244.7 | 94.1 | 2.60× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,355.0 | 2,825.0 | 2.60× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,900.0 | 2,650.0 | 2.60× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,250.0 | 2,400.0 | 2.60× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,300.0 | 2.62× faster |
| Array method: prod | 3 elements | 434.0 | 165.5 | 2.62× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,300.0 | 2,400.0 | 2.62× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,050.0 | 400.0 | 2.62× faster |
| integer operator.negative | 3 elements, int64 | 246.6 | 93.9 | 2.63× faster |
| linspace: array endpoints, axis=1 | 512 samples | 11,875.0 | 4,520.0 | 2.63× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,050.0 | 2,300.0 | 2.63× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,105.0 | 420.0 | 2.63× faster |
| intp | scalar 1,024 | 201.5 | 76.5 | 2.63× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,100.0 | 2.64× faster |
| Array protocol: iter | 1,024 int64 elements | 19,398.0 | 7,347.1 | 2.64× faster |
| integer operator.invert | 3 elements, int64 | 248.6 | 94.0 | 2.64× faster |
| intp | scalar 3 | 202.5 | 76.5 | 2.65× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,705.0 | 7,423.3 | 2.65× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,580.0 | 595.0 | 2.66× faster |
| integer operator.absolute | 3 elements, int64 | 243.1 | 91.4 | 2.66× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,890.0 | 710.0 | 2.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 800.0 | 300.0 | 2.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 800.0 | 300.0 | 2.67× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 800.0 | 300.0 | 2.67× faster |
| in-place power | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| Output reuse: greater equal | 8 × 3, float64 | 400.0 | 150.0 | 2.67× faster |
| Output reuse: argmin | 8 × 3, float64 | 640.0 | 240.0 | 2.67× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,950.0 | 2,600.0 | 2.67× faster |
| integer true divide | 1,024 elements, int64 | 1,685.5 | 630.0 | 2.68× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,300.0 | 2,350.0 | 2.68× faster |
| integer divide | 1,024 elements, int64 | 1,693.5 | 631.1 | 2.68× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,450.0 | 2,400.0 | 2.69× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,500.0 | 1,300.0 | 2.69× faster |
| int64 | scalar 1,024 | 202.0 | 75.0 | 2.69× faster |
| array equiv | 3 elements | 1,055.5 | 391.5 | 2.70× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,800.0 | 2,150.0 | 2.70× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,000.0 | 2.70× faster |
| Output reuse: less equal | 8 × 3, float64 | 405.0 | 150.0 | 2.70× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,650.0 | 610.0 | 2.70× faster |
| Output reuse: argmax | 8 × 3, float64 | 650.0 | 240.0 | 2.71× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 504.0 | 185.9 | 2.71× faster |
| diag | 32 elements | 961.0 | 354.0 | 2.71× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,005.0 | 370.0 | 2.72× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,550.0 | 2,400.0 | 2.73× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,550.0 | 2,400.0 | 2.73× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,100.0 | 2,600.0 | 2.73× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,200.0 | 4,100.0 | 2.73× faster |
| Output reuse: equal | 8 × 3, float64 | 410.0 | 150.0 | 2.73× faster |
| Output reuse: not equal | 8 × 3, float64 | 410.0 | 150.0 | 2.73× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 502.4 | 183.3 | 2.74× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 507.1 | 184.5 | 2.75× faster |
| matmul | 1,024 elements | 899.4 | 327.1 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,600.0 | 2,400.0 | 2.75× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 400.0 | 2.75× faster |
| in-place bitwise and | 3 elements | 550.0 | 200.0 | 2.75× faster |
| int64 | scalar 3 | 207.0 | 75.0 | 2.76× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,800.0 | 2,100.0 | 2.76× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,050.0 | 4,000.0 | 2.76× faster |
| 2D vector addition | indexed row, tuple as right operand | 513.3 | 185.4 | 2.77× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,500.0 | 900.0 | 2.78× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,530.0 | 550.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 920.0 | 330.0 | 2.79× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,708.9 | 612.6 | 2.79× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 510.1 | 182.6 | 2.79× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 499.9 | 2.80× faster |
| array equal | 3 elements | 892.0 | 318.0 | 2.81× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 518.7 | 184.6 | 2.81× faster |
| eye | 32 × 32 | 1,009.0 | 359.0 | 2.81× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 3,800.0 | 2.82× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,100.0 | 2.82× faster |
| Arguments: index range | 8 × 3, float64 | 1,240.0 | 440.0 | 2.82× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,420.0 | 4,760.0 | 2.82× faster |
| 2D vector addition | indexed row, tuple as left operand | 519.2 | 184.0 | 2.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,800.0 | 1,700.0 | 2.82× faster |
| allclose | 1,024 elements | 11,937.0 | 4,222.5 | 2.83× faster |
| column stack | 3 elements | 1,288.0 | 455.5 | 2.83× faster |
| 3D vector negation | pre-existing rows | 246.5 | 87.1 | 2.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 850.0 | 300.0 | 2.83× faster |
| Array method: sum | 1,024 elements | 588.8 | 207.6 | 2.84× faster |
| linspace: endpoint=False | 512 samples | 2,865.0 | 1,010.0 | 2.84× faster |
| squared distance | 1,024 elements | 1,357.5 | 478.0 | 2.84× faster |
| Output reuse: clip | 8 × 3, float64 | 1,250.0 | 440.0 | 2.84× faster |
| unravel index | 1,024 elements | 2,000.0 | 704.0 | 2.84× faster |
| reshape | 3 elements | 442.0 | 155.5 | 2.84× faster |
| where(condition): 2d | 512 × 2 | 4,265.0 | 1,500.0 | 2.84× faster |
| Output reuse: var | 512 × 3, float64 | 13,190.0 | 4,630.0 | 2.85× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,000.0 | 350.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| Output reuse: less | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| Output reuse: greater | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 429.8 | 150.1 | 2.86× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 430.0 | 150.0 | 2.87× faster |
| random.rand | 3 elements | 394.5 | 137.5 | 2.87× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 540.0 | 187.8 | 2.88× faster |
| diag | 3 elements | 742.5 | 258.0 | 2.88× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,900.0 | 1,700.0 | 2.88× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 502.8 | 174.4 | 2.88× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,700.0 | 3,700.0 | 2.89× faster |
| 3D vector addition | indexed row, tuple as right operand | 541.2 | 187.1 | 2.89× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 541.7 | 187.0 | 2.90× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 418.2 | 144.2 | 2.90× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 535.8 | 184.7 | 2.90× faster |
| sort | 3 elements, non-monotonic | 589.0 | 203.0 | 2.90× faster |
| outer | 1,024 elements | 7,184.5 | 2,476.0 | 2.90× faster |
| empty like | 1,024 elements | 347.5 | 119.5 | 2.91× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,100.0 | 2.91× faster |
| eye | 2 × 2 | 710.5 | 243.0 | 2.92× faster |
| 2D vector negation | pre-existing rows | 253.1 | 86.2 | 2.94× faster |
| 3D vector addition | indexed row, tuple as left operand | 539.3 | 183.4 | 2.94× faster |
| Array method: any | 3 elements | 724.0 | 246.0 | 2.94× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 950.0 | 2.95× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,305.0 | 4,500.0 | 2.96× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 268.0 | 90.5 | 2.96× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,605.0 | 540.0 | 2.97× faster |
| Arguments: var correction | 512 × 3, float64 | 13,325.0 | 4,480.0 | 2.97× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,315.0 | 4,475.0 | 2.98× faster |
| Array method: astype | 1,024 elements | 635.2 | 213.0 | 2.98× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 537.5 | 180.2 | 2.98× faster |
| variable-count repeat | 8 elements, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 900.0 | 300.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 600.0 | 200.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 600.0 | 200.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 600.0 | 200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,200.0 | 1,400.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 500.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 500.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| in-place power | 3 elements | 300.0 | 100.0 | 3.00× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 780.0 | 260.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 699.9 | 3.00× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 556.3 | 185.2 | 3.00× faster |
| operator.matmul | 1,024 elements | 892.0 | 296.5 | 3.01× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,320.0 | 770.0 | 3.01× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 534.6 | 176.9 | 3.02× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,300.0 | 760.0 | 3.03× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,850.0 | 610.0 | 3.03× faster |
| trace | 32 × 32 | 701.0 | 231.0 | 3.03× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,520.0 | 500.0 | 3.04× faster |
| matmul | 3 elements | 486.5 | 160.0 | 3.04× faster |
| Arguments: reshape copy | 8 × 3, float64 | 700.0 | 230.0 | 3.04× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,050.0 | 3.05× faster |
| diff | 1,024 elements | 1,560.0 | 511.0 | 3.05× faster |
| 2D vector addition | existing row, tuple as left operand | 413.5 | 135.0 | 3.06× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 415.6 | 135.6 | 3.06× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,600.0 | 1,500.0 | 3.07× faster |
| Arguments: index tuple | 8 × 3, float64 | 920.0 | 300.0 | 3.07× faster |
| Arguments: index tuple | 512 × 3, float64 | 920.0 | 300.0 | 3.07× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,270.0 | 740.0 | 3.07× faster |
| 2D vector subtraction | existing row, tuple as right operand | 425.8 | 138.7 | 3.07× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,300.0 | 1,400.0 | 3.07× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| Output reuse: std | 512 × 3, float64 | 13,770.0 | 4,470.0 | 3.08× faster |
| vstack | 1,024 elements | 1,949.5 | 632.0 | 3.08× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 1,100.0 | 3.09× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,890.0 | 610.0 | 3.10× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,200.0 | 2,000.0 | 3.10× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,165.0 | 1,340.0 | 3.11× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D vector subtraction | existing row, tuple as left operand | 424.5 | 136.3 | 3.11× faster |
| Output reuse: positive | 512 × 3, float64 | 810.0 | 260.0 | 3.12× faster |
| 2D vector addition | existing row, tuple as right operand | 426.4 | 136.3 | 3.13× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,660.0 | 1,480.0 | 3.15× faster |
| trace | 1 × 3 | 686.5 | 218.0 | 3.15× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,150.0 | 1,000.0 | 3.15× faster |
| Output reuse: prod | 512 × 3, float64 | 3,850.0 | 1,220.0 | 3.16× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 438.1 | 138.6 | 3.16× faster |
| Arguments: take clip | 512 × 3, float64 | 3,700.0 | 1,170.0 | 3.16× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,550.0 | 490.0 | 3.16× faster |
| 3D vector addition | existing row, tuple as right operand | 436.5 | 137.9 | 3.17× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 950.0 | 300.0 | 3.17× faster |
| 3D vector subtraction | existing row, tuple as left operand | 441.6 | 139.4 | 3.17× faster |
| vstack | 3 elements | 1,359.5 | 427.5 | 3.18× faster |
| 3D vector subtraction | existing row, tuple as right operand | 444.7 | 139.6 | 3.19× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 421.3 | 131.9 | 3.19× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,855.0 | 4,330.0 | 3.20× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,800.0 | 1,500.0 | 3.20× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 500.0 | 3.20× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| Arguments: searchsorted right | 8 elements | 640.0 | 200.0 | 3.20× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,215.0 | 690.0 | 3.21× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,350.0 | 730.0 | 3.22× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,895.0 | 4,315.0 | 3.22× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| Arguments: std correction | 512 × 3, float64 | 13,930.0 | 4,320.0 | 3.22× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 448.2 | 138.5 | 3.24× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 416.3 | 128.2 | 3.25× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,300.0 | 400.0 | 3.25× faster |
| integer divide | 3 elements, int64 | 521.2 | 160.2 | 3.25× faster |
| linalg.det | 32 × 32 | 6,353.5 | 1,952.3 | 3.25× faster |
| Arguments: unique equal nan | 512 elements | 7,720.0 | 2,370.0 | 3.26× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,440.0 | 1,360.0 | 3.26× faster |
| determinant | 32 × 32 | 6,397.5 | 1,952.3 | 3.28× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,950.0 | 900.0 | 3.28× faster |
| ravel multi index | 3 elements | 607.0 | 185.0 | 3.28× faster |
| broadcast arrays | 1,024 elements | 821.0 | 250.0 | 3.28× faster |
| 3D vector addition | existing row, tuple as left operand | 449.1 | 136.6 | 3.29× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,600.0 | 1,700.0 | 3.29× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,300.0 | 1,000.0 | 3.30× faster |
| integer true divide | 3 elements, int64 | 530.7 | 160.5 | 3.31× faster |
| diff | 3 elements | 1,284.5 | 387.0 | 3.32× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,265.0 | 380.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 450.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,000.0 | 300.0 | 3.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,000.0 | 300.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 300.0 | 3.33× faster |
| in-place left shift | 3 elements | 500.0 | 150.0 | 3.33× faster |
| cumprod | 1,024 elements | 4,278.0 | 1,274.0 | 3.36× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 444.3 | 132.2 | 3.36× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,400.0 | 1,900.0 | 3.37× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,920.0 | 570.0 | 3.37× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,725.0 | 510.0 | 3.38× faster |
| Array protocol: iter | 3 int64 elements | 401.8 | 118.7 | 3.39× faster |
| broadcast arrays | 3 elements | 841.5 | 248.5 | 3.39× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 437.4 | 128.9 | 3.39× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,750.0 | 515.0 | 3.40× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,800.0 | 1,700.0 | 3.41× faster |
| dot | 1,024 elements | 820.1 | 240.3 | 3.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,100.0 | 1,200.0 | 3.42× faster |
| meshgrid | two 32-element vectors | 7,079.5 | 2,066.5 | 3.43× faster |
| inner | 1,024 elements | 958.5 | 278.5 | 3.44× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,550.0 | 450.0 | 3.44× faster |
| positive | 1,024 elements | 641.1 | 185.8 | 3.45× faster |
| Output reuse: stack | 8 × 3, float64 | 1,590.0 | 460.0 | 3.46× faster |
| integer operator.matmul | 3 elements, int64 | 465.8 | 134.6 | 3.46× faster |
| identity | 32 × 32 | 1,324.5 | 381.5 | 3.47× faster |
| rollaxis | 1 × 3 | 510.5 | 147.0 | 3.47× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,630.0 | 1,330.0 | 3.48× faster |
| cross | 1,024 × 3 | 16,348.0 | 4,694.9 | 3.48× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,690.0 | 485.0 | 3.48× faster |
| rollaxis | 16 × 64 | 512.5 | 147.0 | 3.49× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 700.0 | 200.0 | 3.50× faster |
| distance | 1,024 elements | 1,799.0 | 513.8 | 3.50× faster |
| flatnonzero | 3 elements | 737.5 | 210.0 | 3.51× faster |
| Output reuse: mean | 512 × 3, float64 | 5,340.0 | 1,520.0 | 3.51× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,945.0 | 1,120.0 | 3.52× faster |
| take | 3 elements | 617.0 | 175.0 | 3.53× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,110.0 | 2,000.0 | 3.56× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 899.9 | 3.56× faster |
| moveaxis | 16 × 64 | 1,684.5 | 473.0 | 3.56× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,390.0 | 670.0 | 3.57× faster |
| nonzero | 1,024 elements | 2,938.5 | 823.0 | 3.57× faster |
| moveaxis | 1 × 3 | 1,696.5 | 474.5 | 3.58× faster |
| all | 1,024 elements | 1,575.8 | 440.0 | 3.58× faster |
| stack | 1,024 elements | 1,923.9 | 536.0 | 3.59× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,000.0 | 3.60× faster |
| Arguments: astype dtype | 512 × 3, float64 | 900.0 | 250.0 | 3.60× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,250.0 | 1,180.0 | 3.60× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,500.0 | 2,900.0 | 3.62× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,450.0 | 400.0 | 3.62× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,450.0 | 400.0 | 3.62× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,110.0 | 300.0 | 3.70× faster |
| vecdot | 3 elements | 453.0 | 122.0 | 3.71× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,600.0 | 700.0 | 3.71× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 699.9 | 3.71× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,115.0 | 300.0 | 3.72× faster |
| Output reuse: take | 512 × 3, float64 | 3,420.0 | 920.0 | 3.72× faster |
| squared length | 1,024 elements | 857.3 | 230.5 | 3.72× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 750.0 | 200.0 | 3.75× faster |
| full like | 3 elements | 622.0 | 165.0 | 3.77× faster |
| Arguments: full like shape | 8 × 3, float64 | 830.0 | 220.0 | 3.77× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,660.0 | 440.0 | 3.77× faster |
| flatnonzero | 1,024 elements | 3,339.5 | 879.5 | 3.80× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 780.0 | 205.0 | 3.80× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,660.0 | 1,220.0 | 3.82× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,510.0 | 1,440.0 | 3.83× faster |
| broadcast shapes | 1,024 elements | 794.0 | 207.0 | 3.84× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,425.0 | 1,675.0 | 3.84× faster |
| broadcast shapes | 3 elements | 796.0 | 207.5 | 3.84× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,550.0 | 2,750.0 | 3.84× faster |
| where | 3 elements | 487.5 | 126.8 | 3.84× faster |
| degrees | 1,024 elements | 1,211.6 | 314.4 | 3.85× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,870.0 | 485.0 | 3.86× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 810.0 | 210.0 | 3.86× faster |
| rad2deg | 1,024 elements | 1,212.0 | 314.2 | 3.86× faster |
| nansum | 1,024 elements, finite/NaN | 4,425.0 | 1,146.0 | 3.86× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 580.0 | 150.0 | 3.87× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,550.0 | 400.0 | 3.88× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,790.0 | 460.0 | 3.89× faster |
| Arguments: ones like shape | 8 × 3, float64 | 820.0 | 210.0 | 3.90× faster |
| Array protocol: repr | 1,024 int64 elements | 15,726.0 | 4,020.0 | 3.91× faster |
| identity | 2 × 2 | 1,056.5 | 270.0 | 3.91× faster |
| full | 3 elements | 487.5 | 124.5 | 3.92× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,920.0 | 745.0 | 3.92× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,550.0 | 650.0 | 3.92× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,550.0 | 650.0 | 3.92× faster |
| integer operator.true divide | 3 elements, int64 | 553.0 | 140.9 | 3.92× faster |
| operator.matmul | 3 elements | 464.0 | 118.0 | 3.93× faster |
| interp.unordered | 1,024 elements | 41,813.5 | 10,603.5 | 3.94× faster |
| unique: return index | 512 elements | 13,175.0 | 3,340.0 | 3.94× faster |
| stack | 3 elements | 1,342.9 | 338.3 | 3.97× faster |
| interp.unordered | 3 elements | 637.5 | 160.5 | 3.97× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,400.0 | 350.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 600.0 | 150.0 | 4.00× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,385.0 | 1,340.0 | 4.02× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,185.0 | 540.0 | 4.05× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,120.0 | 520.0 | 4.08× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,390.0 | 340.0 | 4.09× faster |
| searchsorted | 3 elements | 595.0 | 145.5 | 4.09× faster |
| broadcast to | 3 elements | 1,487.5 | 361.5 | 4.11× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,485.0 | 1,330.0 | 4.12× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,650.0 | 400.0 | 4.12× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| Array method: all | 3 elements | 640.2 | 154.8 | 4.14× faster |
| broadcast to | 1,024 elements | 1,503.5 | 363.5 | 4.14× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,780.0 | 430.0 | 4.14× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,450.0 | 350.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,740.0 | 1,140.0 | 4.16× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,750.0 | 420.0 | 4.17× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,350.0 | 800.0 | 4.19× faster |
| Array method: sum | 3 elements | 376.8 | 89.8 | 4.20× faster |
| repeat | 3 elements | 587.5 | 140.0 | 4.20× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| hstack | 1,024 elements | 1,522.0 | 360.8 | 4.22× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,140.0 | 270.0 | 4.22× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,120.0 | 500.0 | 4.24× faster |
| ix  | 1,024 elements | 1,455.4 | 342.9 | 4.24× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,400.0 | 800.0 | 4.25× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,700.0 | 400.0 | 4.25× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,700.0 | 400.0 | 4.25× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 850.0 | 200.0 | 4.25× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 850.0 | 200.0 | 4.25× faster |
| interp | 3 elements | 642.5 | 151.0 | 4.25× faster |
| cumsum | 1,024 elements | 4,313.0 | 1,008.0 | 4.28× faster |
| Array method: mean | 1,024 elements | 1,563.5 | 365.0 | 4.28× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| std | 1,024 elements | 6,016.0 | 1,403.5 | 4.29× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,630.0 | 380.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,730.0 | 630.0 | 4.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| Array protocol: contains | 1,024 int64 elements | 1,140.2 | 260.3 | 4.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 500.0 | 4.40× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,550.0 | 350.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,730.0 | 390.0 | 4.44× faster |
| 2D vector cross product | pre-existing rows | 313.0 | 70.2 | 4.46× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 31,125.0 | 6,935.0 | 4.49× faster |
| ix  | 3 elements | 1,489.0 | 331.5 | 4.49× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,370.0 | 750.0 | 4.49× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,350.0 | 300.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,350.0 | 300.0 | 4.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 900.0 | 200.0 | 4.50× faster |
| expand dims | 1,024 elements | 1,042.0 | 231.0 | 4.51× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,220.0 | 490.0 | 4.53× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,400.0 | 750.0 | 4.53× faster |
| expand dims | 3 elements | 1,044.0 | 230.0 | 4.54× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,300.0 | 500.0 | 4.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,300.0 | 500.0 | 4.60× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,600.0 | 6,860.0 | 4.61× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,850.0 | 400.0 | 4.62× faster |
| ravel multi index | 1,024 elements | 3,641.0 | 782.0 | 4.66× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,360.0 | 720.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,795.0 | 5,920.0 | 4.70× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,350.0 | 500.0 | 4.70× faster |
| fabs | 1,024 elements | 1,537.5 | 326.0 | 4.72× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,900.0 | 400.0 | 4.75× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,900.0 | 400.0 | 4.75× faster |
| argsort | 3 elements, non-monotonic | 744.5 | 156.0 | 4.77× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,480.0 | 310.0 | 4.77× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,480.0 | 310.0 | 4.77× faster |
| Array method: any | 1,024 elements | 1,210.5 | 252.5 | 4.79× faster |
| inner | 3 elements | 521.5 | 108.5 | 4.81× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,450.0 | 300.0 | 4.83× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,700.0 | 350.0 | 4.86× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,975.0 | 610.0 | 4.88× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,980.0 | 2,045.0 | 4.88× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,960.0 | 2,040.0 | 4.88× faster |
| around | 3 elements | 657.5 | 134.5 | 4.89× faster |
| argmax | 3 elements | 677.5 | 138.5 | 4.89× faster |
| argmin | 3 elements | 678.5 | 138.5 | 4.90× faster |
| meshgrid | two 3-element vectors | 6,352.0 | 1,292.0 | 4.92× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 29,150.0 | 5,910.0 | 4.93× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 500.0 | 100.0 | 5.00× faster |
| zeros like | 1,024 elements | 868.4 | 172.9 | 5.02× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,890.0 | 575.0 | 5.03× faster |
| sum | 1,024 elements | 1,103.6 | 218.8 | 5.04× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,330.0 | 460.0 | 5.07× faster |
| Output reuse: logical xor | 8 × 3, float64 | 915.0 | 180.0 | 5.08× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,775.0 | 5,195.0 | 5.15× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,760.0 | 5,190.0 | 5.16× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,290.0 | 440.0 | 5.20× faster |
| array | 1,024 elements | 21,041.0 | 4,016.5 | 5.24× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,085.0 | 5,150.0 | 5.26× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,175.0 | 5,165.0 | 5.26× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,940.0 | 4,725.0 | 5.28× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| zeros like: dtype=bool | 8 elements | 740.0 | 140.0 | 5.29× faster |
| Output reuse: amin | 8 × 3, float64 | 1,295.0 | 245.0 | 5.29× faster |
| zeros like: dtype=float | 512 elements | 900.0 | 170.0 | 5.29× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| Array method: mean | 3 elements | 1,315.0 | 246.5 | 5.33× faster |
| zeros like: dtype=int | 512 elements | 910.0 | 170.0 | 5.35× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,150.0 | 400.0 | 5.38× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,155.0 | 4,670.0 | 5.39× faster |
| Output reuse: logical and | 8 × 3, float64 | 970.0 | 180.0 | 5.39× faster |
| Output reuse: amax | 8 × 3, float64 | 1,300.0 | 240.0 | 5.42× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,305.0 | 610.0 | 5.42× faster |
| dot | 3 elements | 390.4 | 72.0 | 5.42× faster |
| zeros like: dtype=bool | 512 elements | 820.0 | 150.0 | 5.47× faster |
| 3D vector dot product | pre-existing rows | 397.5 | 72.6 | 5.48× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| Output reuse: radians | 512 × 3, float64 | 1,660.0 | 300.0 | 5.53× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,550.0 | 1,000.0 | 5.55× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 450.0 | 5.56× faster |
| 2D vector dot product | pre-existing rows | 393.0 | 70.4 | 5.58× faster |
| argwhere | 1,024 elements | 3,998.4 | 711.4 | 5.62× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| deg2rad | 1,024 elements | 1,213.0 | 212.9 | 5.70× faster |
| zeros like: dtype=float | 8 elements | 745.0 | 130.0 | 5.73× faster |
| round | 3 elements | 605.3 | 105.6 | 5.73× faster |
| radians | 1,024 elements | 1,225.2 | 212.7 | 5.76× faster |
| zeros like: dtype=int | 8 elements | 750.0 | 130.0 | 5.77× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,610.0 | 450.0 | 5.80× faster |
| ones like | 3 elements | 750.5 | 128.5 | 5.84× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 27,180.0 | 4,640.0 | 5.86× faster |
| Output reuse: logical or | 8 × 3, float64 | 940.0 | 160.0 | 5.88× faster |
| sum function: out | 512 × 4 × 3, float64 | 27,370.0 | 4,630.0 | 5.91× faster |
| unique: return index, return counts, return inverse | 512 elements | 20,910.0 | 3,500.0 | 5.97× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,500.0 | 920.0 | 5.98× faster |
| in-place bitwise or | 3 elements | 600.0 | 100.0 | 6.00× faster |
| in-place right shift | 3 elements | 600.0 | 100.0 | 6.00× faster |
| Output reuse: sum | 8 × 3, float64 | 1,200.0 | 200.0 | 6.00× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,085.0 | 180.0 | 6.03× faster |
| random.uniform | 3 elements | 1,094.5 | 181.0 | 6.05× faster |
| Output reuse: prod | 8 × 3, float64 | 1,150.0 | 190.0 | 6.05× faster |
| Output reuse: isneginf | 8 × 3, float64 | 860.0 | 140.0 | 6.14× faster |
| ones | 3 elements | 534.2 | 86.7 | 6.16× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,620.0 | 425.0 | 6.16× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,050.0 | 170.0 | 6.18× faster |
| Arguments: interp period | 8 elements | 5,810.0 | 940.0 | 6.18× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,490.0 | 240.0 | 6.21× faster |
| diagflat | 32 elements | 2,545.0 | 409.0 | 6.22× faster |
| unique: return index | 8 elements | 2,765.0 | 440.0 | 6.28× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,200.0 | 350.0 | 6.29× faster |
| Arguments: unique options | 512 elements | 20,690.0 | 3,280.0 | 6.31× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,900.0 | 300.0 | 6.33× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,620.0 | 410.0 | 6.39× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,250.0 | 500.0 | 6.50× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,840.0 | 280.0 | 6.57× faster |
| outer | 3 elements | 1,200.0 | 181.0 | 6.63× faster |
| tile | 1,024 elements | 2,205.5 | 328.5 | 6.71× faster |
| squared length | 3 elements | 429.3 | 63.7 | 6.74× faster |
| prod | 3 elements | 890.5 | 132.0 | 6.75× faster |
| cumsum | 3 elements | 911.5 | 134.5 | 6.78× faster |
| linspace: dtype=int64 | 8 samples | 3,190.0 | 470.0 | 6.79× faster |
| 3D vector squared length | pre-existing rows | 433.3 | 63.3 | 6.85× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,240.0 | 180.0 | 6.89× faster |
| mean | 1,024 elements | 1,866.5 | 270.5 | 6.90× faster |
| hstack | 3 elements | 970.4 | 139.9 | 6.94× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 700.0 | 100.0 | 7.00× faster |
| 2D vector squared length | pre-existing rows | 430.5 | 61.4 | 7.01× faster |
| isneginf | 3 elements | 863.5 | 123.0 | 7.02× faster |
| diagflat | 3 elements | 2,212.5 | 314.5 | 7.03× faster |
| zeros like | 3 elements | 678.9 | 96.1 | 7.06× faster |
| clip | 3 elements | 1,179.7 | 166.2 | 7.10× faster |
| any | 3 elements | 1,223.0 | 171.5 | 7.13× faster |
| ptp | 3 elements | 1,361.0 | 190.5 | 7.14× faster |
| Output reuse: any | 8 × 3, float64 | 1,230.0 | 170.0 | 7.24× faster |
| interp.periodic | 3 elements | 5,815.5 | 796.0 | 7.31× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,200.0 | 300.0 | 7.33× faster |
| Output reuse: all | 8 × 3, float64 | 1,250.0 | 170.0 | 7.35× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,030.0 | 140.0 | 7.36× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 186,660.0 | 25,310.0 | 7.37× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,180.0 | 160.0 | 7.38× faster |
| linspace: dtype=float64 | 8 samples | 2,805.0 | 380.0 | 7.38× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,775.0 | 1,720.0 | 7.43× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,535.0 | 1,650.0 | 7.60× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,570.0 | 1,650.0 | 7.62× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,070.0 | 140.0 | 7.64× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,550.0 | 200.0 | 7.75× faster |
| cumprod | 3 elements | 814.8 | 104.7 | 7.78× faster |
| indices | 2 × 2 | 1,572.0 | 199.0 | 7.90× faster |
| amin | 3 elements | 844.8 | 106.6 | 7.92× faster |
| Arguments: index memoryview | 8 × 3, float64 | 960.0 | 120.0 | 8.00× faster |
| amax | 3 elements | 854.8 | 106.8 | 8.00× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,290.0 | 160.0 | 8.06× faster |
| linspace: dtype=bool | 8 samples | 2,995.0 | 370.0 | 8.09× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,110.0 | 260.0 | 8.12× faster |
| isposinf | 3 elements | 1,038.0 | 126.5 | 8.21× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,750.0 | 210.0 | 8.33× faster |
| linspace: retstep=True | 8 samples | 2,580.0 | 300.0 | 8.60× faster |
| linspace: endpoint=False | 8 samples | 2,395.0 | 275.0 | 8.71× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,220.0 | 140.0 | 8.71× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,750.0 | 200.0 | 8.75× faster |
| sum | 3 elements | 878.2 | 99.9 | 8.79× faster |
| roll | 1,024 elements | 3,948.0 | 444.0 | 8.89× faster |
| squared distance | 3 elements | 676.1 | 75.8 | 8.92× faster |
| 3D vector squared distance | pre-existing rows | 679.5 | 76.1 | 8.93× faster |
| Output reuse: any | 512 × 3, float64 | 4,350.0 | 475.0 | 9.16× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,500.0 | 700.0 | 9.29× faster |
| 2D vector squared distance | pre-existing rows | 673.9 | 71.7 | 9.40× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,600.0 | 700.0 | 9.43× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,650.0 | 700.0 | 9.50× faster |
| linspace | 1,024 elements | 3,395.0 | 355.7 | 9.54× faster |
| any | 1,024 elements | 1,623.5 | 170.0 | 9.55× faster |
| linalg.norm | 3 elements | 778.7 | 81.4 | 9.57× faster |
| 3D vector distance | pre-existing rows | 1,089.2 | 113.8 | 9.57× faster |
| distance | 3 elements | 1,099.5 | 114.2 | 9.63× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,220.0 | 230.0 | 9.65× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,230.0 | 230.0 | 9.70× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,800.0 | 700.0 | 9.71× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,850.0 | 700.0 | 9.79× faster |
| 2D vector distance | pre-existing rows | 1,100.7 | 112.3 | 9.80× faster |
| nansum | 3 elements, finite/NaN | 2,259.5 | 230.5 | 9.80× faster |
| all | 3 elements | 1,070.3 | 109.0 | 9.82× faster |
| random.randint | 3 elements | 2,301.5 | 234.0 | 9.84× faster |
| Output reuse: all | 512 × 3, float64 | 4,630.0 | 470.0 | 9.85× faster |
| 3D vector length (norm) | pre-existing rows | 781.2 | 79.0 | 9.89× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,000.0 | 700.0 | 10.00× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,970.0 | 790.0 | 10.09× faster |
| 2D vector length (norm) | pre-existing rows | 788.3 | 77.2 | 10.21× faster |
| mean | 3 elements | 1,595.5 | 153.5 | 10.39× faster |
| determinant | 3 × 3 | 1,423.9 | 136.3 | 10.45× faster |
| linalg.det | 3 × 3 | 1,453.3 | 136.9 | 10.62× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,000.0 | 650.0 | 10.77× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 250.0 | 10.80× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,765.0 | 160.0 | 11.03× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,100.0 | 550.0 | 11.09× faster |
| Output reuse: mean | 8 × 3, float64 | 2,230.0 | 200.0 | 11.15× faster |
| tile | 3 elements | 1,681.0 | 144.5 | 11.63× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,050.0 | 600.0 | 11.75× faster |
| Output reuse: var | 8 × 3, float64 | 5,220.0 | 440.0 | 11.86× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,560.0 | 130.0 | 12.00× faster |
| linspace | 3 elements | 2,754.2 | 227.0 | 12.13× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,150.0 | 500.0 | 12.30× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,150.0 | 500.0 | 12.30× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,200.0 | 500.0 | 12.40× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,200.0 | 500.0 | 12.40× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 200.0 | 12.50× faster |
| unique: return counts | 8 elements | 4,830.0 | 380.0 | 12.71× faster |
| nanmax | 3 elements, finite/NaN | 1,589.5 | 124.0 | 12.82× faster |
| argwhere | 3 elements | 1,348.7 | 104.3 | 12.93× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,500.0 | 500.0 | 13.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,500.0 | 500.0 | 13.00× faster |
| normalize | 3 elements | 1,209.5 | 92.2 | 13.12× faster |
| roll | 3 elements | 3,527.5 | 266.5 | 13.24× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,660.0 | 200.0 | 13.30× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,380.0 | 630.0 | 13.30× faster |
| nanmin | 3 elements, finite/NaN | 1,651.5 | 124.0 | 13.32× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,700.0 | 500.0 | 13.40× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,700.0 | 500.0 | 13.40× faster |
| Output reuse: std | 8 × 3, float64 | 5,520.0 | 410.0 | 13.46× faster |
| 3D vector normalization | pre-existing rows | 1,246.1 | 91.8 | 13.57× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,920.0 | 140.0 | 13.71× faster |
| 2D vector normalization | pre-existing rows | 1,237.6 | 89.2 | 13.87× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,600.0 | 400.0 | 14.00× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,600.0 | 400.0 | 14.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,600.0 | 400.0 | 14.00× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,405.0 | 525.0 | 14.10× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,800.0 | 400.0 | 14.50× faster |
| unique: axis=0, return counts | 512 × 2 | 135,925.0 | 9,335.0 | 14.56× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,520.0 | 170.0 | 14.82× faster |
| Array protocol: contains | 3 int64 elements | 886.4 | 59.5 | 14.90× faster |
| Arguments: unique options | 8 elements | 8,345.0 | 535.0 | 15.60× faster |
| Arguments: unique equal nan | 8 elements | 4,700.0 | 300.0 | 15.67× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,400.0 | 400.0 | 16.00× faster |
| unique: axis=0, return index | 512 × 2 | 145,460.0 | 8,950.0 | 16.25× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 153,315.0 | 9,375.0 | 16.35× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,460.0 | 320.0 | 17.06× faster |
| Arguments: var correction | 8 × 3, float64 | 5,300.0 | 310.0 | 17.10× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,320.0 | 300.0 | 17.73× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,715.0 | 310.0 | 18.44× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,620.0 | 300.0 | 18.73× faster |
| Arguments: std correction | 8 × 3, float64 | 5,670.0 | 300.0 | 18.90× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,000.0 | 300.0 | 20.00× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,150.0 | 300.0 | 20.50× faster |
| std | 3 elements | 5,059.0 | 205.5 | 24.62× faster |
| unique | 3 elements | 4,800.0 | 189.5 | 25.33× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,155.0 | 650.0 | 26.39× faster |
| isclose | 3 elements | 7,933.5 | 283.0 | 28.03× faster |
| unique: axis=0, return index | 8 × 2 | 13,915.0 | 440.0 | 31.63× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 19,760.0 | 560.0 | 35.29× faster |
| unique: axis=0, return counts | 8 × 2 | 15,955.0 | 400.0 | 39.89× faster |
| allclose | 3 elements | 8,992.0 | 179.5 | 50.09× faster |
| 3D vector cross product | pre-existing rows | 9,694.0 | 96.8 | 100.14× faster |
| cross | 3 elements | 9,764.5 | 96.1 | 101.61× faster |
| Array protocol: repr | 3 int64 elements | 11,208.5 | 86.3 | 129.88× faster |
| coplanar | 4 points | 12,352.5 | 64.5 | 191.51× faster |
| coplanar | 1,024 points | 757,316.0 | 987.5 | 766.90× faster |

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
