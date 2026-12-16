# nvarray common-path full benchmark (arm64, windows)

**2026-12-15 18:55 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1850/1997**
Median nvarray vs NumPy: **2.29× faster** · Average nvarray vs NumPy: **3.88× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 450.0 | 1,510.0 | 3.36× slower |
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 450.0 | 1,500.0 | 3.33× slower |
| argmin **NumPy wins** | 1,024 elements | 1,211.5 | 4,035.5 | 3.33× slower |
| minimum **NumPy wins** | 1,024 elements | 503.8 | 1,506.7 | 2.99× slower |
| maximum **NumPy wins** | 1,024 elements | 504.2 | 1,502.7 | 2.98× slower |
| argmax **NumPy wins** | 1,024 elements | 1,214.5 | 3,432.0 | 2.83× slower |
| fmax **NumPy wins** | 1,024 elements | 543.5 | 1,374.0 | 2.53× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 815.0 | 1,980.0 | 2.43× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 830.0 | 2,000.0 | 2.41× slower |
| fmin.different **NumPy wins** | 1,024 elements | 512.5 | 1,217.5 | 2.38× slower |
| rint **NumPy wins** | 1,024 elements | 450.0 | 1,042.0 | 2.32× slower |
| 2D operator addition with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 1,000.0 | 2,300.0 | 2.30× slower |
| 2D function addition with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 1,000.0 | 2,300.0 | 2.30× slower |
| trunc **NumPy wins** | 1,024 elements | 464.5 | 1,064.0 | 2.29× slower |
| Output reuse: round **NumPy wins** | 512 × 3, float64 | 860.0 | 1,760.0 | 2.05× slower |
| right shift **NumPy wins** | 1,024 elements | 527.4 | 1,054.9 | 2.00× slower |
| 2D function less-than with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 1,100.0 | 2,200.0 | 2.00× slower |
| fmin **NumPy wins** | 1,024 elements | 544.5 | 1,077.0 | 1.98× slower |
| 2D operator less-than with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 1,100.0 | 2,100.0 | 1.91× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 553.1 | 1,046.2 | 1.89× slower |
| Output reuse: right shift **NumPy wins** | 512 × 3, int64 | 700.0 | 1,270.0 | 1.81× slower |
| Output reuse: argmin **NumPy wins** | 512 × 3, float64 | 2,585.0 | 4,520.0 | 1.75× slower |
| Output reuse: signbit **NumPy wins** | 512 × 3, float64 | 400.0 | 695.0 | 1.74× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 4,300.0 | 1.72× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 4,300.0 | 1.72× slower |
| searchsorted **NumPy wins** | 1,024 elements | 9,677.5 | 16,330.5 | 1.69× slower |
| Array method: max **NumPy wins** | 1,024 elements | 514.9 | 858.0 | 1.67× slower |
| Array method: min **NumPy wins** | 1,024 elements | 517.4 | 857.1 | 1.66× slower |
| random.rand **NumPy wins** | 1,024 elements | 3,888.5 | 6,434.0 | 1.65× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 4,300.0 | 1.65× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 4,400.0 | 1.63× slower |
| isnan **NumPy wins** | 1,024 elements | 439.5 | 714.0 | 1.62× slower |
| Output reuse: left shift **NumPy wins** | 512 × 3, int64 | 710.0 | 1,150.0 | 1.62× slower |
| isfinite **NumPy wins** | 1,024 elements | 429.5 | 694.0 | 1.62× slower |
| Output reuse: argmax **NumPy wins** | 512 × 3, float64 | 2,590.0 | 4,070.0 | 1.57× slower |
| isinf **NumPy wins** | 1,024 elements | 442.5 | 693.0 | 1.57× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 1,381.4 | 2,130.8 | 1.54× slower |
| Output reuse: copysign **NumPy wins** | 512 × 3, float64 | 980.0 | 1,510.0 | 1.54× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,300.0 | 2,000.0 | 1.54× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 4,300.0 | 1.54× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 4,300.0 | 1.54× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 830.0 | 1,250.0 | 1.51× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 4,300.0 | 1.48× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 4,300.0 | 1.48× slower |
| copysign **NumPy wins** | 1,024 elements | 736.0 | 1,073.0 | 1.46× slower |
| left shift **NumPy wins** | 1,024 elements | 509.6 | 730.6 | 1.43× slower |
| logical xor **NumPy wins** | 1,024 elements | 924.6 | 1,323.2 | 1.43× slower |
| Output reuse: invert **NumPy wins** | 512 × 3, int64 | 465.0 | 655.0 | 1.41× slower |
| Output reuse: fmax **NumPy wins** | 512 × 3, float64 | 820.0 | 1,150.0 | 1.40× slower |
| Output reuse: sqrt **NumPy wins** | 512 × 3, float64 | 770.0 | 1,060.0 | 1.38× slower |
| Output reuse: fmin **NumPy wins** | 512 × 3, float64 | 830.0 | 1,140.0 | 1.37× slower |
| random.uniform **NumPy wins** | 1,024 elements | 4,732.5 | 6,478.5 | 1.37× slower |
| operator.left shift **NumPy wins** | 1,024 elements | 529.4 | 720.8 | 1.36× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 1,572.4 | 2,127.7 | 1.35× slower |
| divmod **NumPy wins** | 1,024 elements | 7,896.9 | 10,678.0 | 1.35× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 3,500.0 | 1.35× slower |
| integer mod **NumPy wins** | 1,024 elements, int64 | 1,414.1 | 1,883.8 | 1.33× slower |
| logical and **NumPy wins** | 1,024 elements | 1,020.7 | 1,356.2 | 1.33× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,650.0 | 3,500.0 | 1.32× slower |
| divide **NumPy wins** | 1,024 elements | 499.0 | 654.6 | 1.31× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 3,400.0 | 1.31× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,300.0 | 1,700.0 | 1.31× slower |
| floor divide **NumPy wins** | 1,024 elements | 7,783.0 | 10,158.0 | 1.31× slower |
| integer remainder **NumPy wins** | 1,024 elements, int64 | 1,409.7 | 1,838.6 | 1.30× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 9,300.0 | 12,000.0 | 1.29× slower |
| true divide **NumPy wins** | 1,024 elements | 504.0 | 647.5 | 1.28× slower |
| random.randint **NumPy wins** | 1,024 elements | 8,315.5 | 10,673.0 | 1.28× slower |
| integer operator.remainder **NumPy wins** | 1,024 elements, int64 | 1,425.9 | 1,824.4 | 1.28× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 13,900.0 | 17,700.0 | 1.27× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 11,700.0 | 1.27× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 3,400.0 | 1.26× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 14,100.0 | 17,750.0 | 1.26× slower |
| Output reuse: sign **NumPy wins** | 512 × 3, float64 | 990.0 | 1,240.0 | 1.25× slower |
| integer floor divide **NumPy wins** | 1,024 elements, int64 | 1,411.7 | 1,736.0 | 1.23× slower |
| Output reuse: minimum **NumPy wins** | 512 × 3, float64 | 940.0 | 1,150.0 | 1.22× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 14,400.0 | 17,550.0 | 1.22× slower |
| signbit **NumPy wins** | 1,024 elements | 411.0 | 500.0 | 1.22× slower |
| 2D reflected XOR **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 1,450.0 | 1.21× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 11,700.0 | 1.21× slower |
| operator.floordiv **NumPy wins** | 1,024 elements | 1,427.8 | 1,719.7 | 1.20× slower |
| logical not **NumPy wins** | 1,024 elements | 677.2 | 815.3 | 1.20× slower |
| Output reuse: maximum **NumPy wins** | 512 × 3, float64 | 975.0 | 1,170.0 | 1.20× slower |
| round **NumPy wins** | 1,024 elements | 838.1 | 1,003.8 | 1.20× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 10,000.0 | 11,900.0 | 1.19× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 14,800.0 | 17,600.0 | 1.19× slower |
| Arguments: divmod partial out **NumPy wins** | 512 × 3, float64 | 13,430.0 | 15,945.0 | 1.19× slower |
| operator.divmod **NumPy wins** | 1,024 elements | 1,971.0 | 2,321.8 | 1.18× slower |
| in-place mod **NumPy wins** | 1,024 elements | 1,700.0 | 2,000.0 | 1.18× slower |
| Arguments: round decimals **NumPy wins** | 512 × 3, float64 | 2,220.0 | 2,610.0 | 1.18× slower |
| integer divmod **NumPy wins** | 1,024 elements, int64 | 1,999.3 | 2,336.5 | 1.17× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 3,600.0 | 1.16× slower |
| Output reuse: bitwise and **NumPy wins** | 512 × 3, int64 | 700.0 | 810.0 | 1.16× slower |
| Output reuse: bitwise or **NumPy wins** | 512 × 3, int64 | 700.0 | 810.0 | 1.16× slower |
| around **NumPy wins** | 1,024 elements | 919.5 | 1,062.0 | 1.15× slower |
| Output reuse: bitwise xor **NumPy wins** | 512 × 3, int64 | 710.0 | 810.0 | 1.14× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 12,835.0 | 14,495.0 | 1.13× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 3,500.0 | 1.13× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 3,500.0 | 1.13× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 3,500.0 | 1.13× slower |
| sqrt **NumPy wins** | 1,024 elements | 625.0 | 702.2 | 1.12× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 12,530.0 | 13,990.0 | 1.12× slower |
| Output reuse: clip **NumPy wins** | 512 × 3, float64 | 2,310.0 | 2,570.0 | 1.11× slower |
| bitwise or **NumPy wins** | 1,024 elements | 475.8 | 526.0 | 1.11× slower |
| bitwise xor **NumPy wins** | 1,024 elements | 479.8 | 526.0 | 1.10× slower |
| bitwise and **NumPy wins** | 1,024 elements | 484.4 | 527.9 | 1.09× slower |
| integer negative **NumPy wins** | 1,024 elements, int64 | 413.8 | 448.7 | 1.08× slower |
| log10 **NumPy wins** | 1,024 elements | 4,747.0 | 5,110.5 | 1.08× slower |
| integer equal **NumPy wins** | 1,024 elements, int64 | 444.7 | 474.6 | 1.07× slower |
| asarray **NumPy wins** | 1,024 elements | 76.5 | 81.5 | 1.07× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 13,900.0 | 14,800.0 | 1.06× slower |
| asarray **NumPy wins** | 3 elements | 77.0 | 81.5 | 1.06× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 13,900.0 | 14,700.0 | 1.06× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 13,900.0 | 14,700.0 | 1.06× slower |
| invert **NumPy wins** | 1,024 elements | 424.6 | 447.6 | 1.05× slower |
| bitwise invert **NumPy wins** | 1,024 elements | 426.2 | 447.9 | 1.05× slower |
| integer less **NumPy wins** | 1,024 elements, int64 | 440.9 | 463.2 | 1.05× slower |
| integer operator.bitwise or **NumPy wins** | 1,024 elements, int64 | 490.0 | 514.7 | 1.05× slower |
| operator.xor **NumPy wins** | 1,024 elements | 490.3 | 514.9 | 1.05× slower |
| Arguments: asarray copy **NumPy wins** | 8 × 3, float64 | 100.0 | 105.0 | 1.05× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 14,100.0 | 14,800.0 | 1.05× slower |
| bitwise not **NumPy wins** | 1,024 elements | 428.5 | 448.4 | 1.05× slower |
| 2D log10 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 13,500.0 | 14,000.0 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 77.0 | 79.5 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 77.0 | 79.5 | 1.03× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 20,150.0 | 20,800.0 | 1.03× slower |
| Output reuse: log10 **NumPy wins** | 512 × 3, float64 | 6,830.0 | 7,020.0 | 1.03× slower |
| integer operator.bitwise and **NumPy wins** | 1,024 elements, int64 | 503.0 | 515.9 | 1.03× slower |
| integer greater equal **NumPy wins** | 1,024 elements, int64 | 442.5 | 453.8 | 1.03× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, reversed | 20,300.0 | 20,800.0 | 1.02× slower |
| 2D log10 finite-domain **NumPy wins** | 48 × 64, float64, reversed | 13,700.0 | 14,000.0 | 1.02× slower |
| Output reuse: arcsinh **NumPy wins** | 512 × 3, float64 | 9,815.0 | 9,990.0 | 1.02× slower |
| power **NumPy wins** | 1,024 elements | 6,828.2 | 6,914.5 | 1.01× slower |
| pow **NumPy wins** | 1,024 elements | 6,854.4 | 6,919.0 | 1.01× slower |
| logical or **NumPy wins** | 1,024 elements | 1,026.2 | 1,035.6 | 1.01× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 14,500.0 | 14,600.0 | 1.01× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 14,500.0 | 14,600.0 | 1.01× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 14,500.0 | 14,600.0 | 1.01× slower |
| integer operator.negative **NumPy wins** | 1,024 elements, int64 | 435.8 | 437.7 | 1.00× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 14,500.0 | 14,500.1 | 1.00× slower |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 5,200.0 | same speed |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 2,100.0 | same speed |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 700.0 | 700.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 51.1 | 51.1 | same speed |
| in-place left shift | 1,024 elements | 800.0 | 800.0 | same speed |
| in-place right shift | 1,024 elements | 800.0 | 800.0 | same speed |
| Arguments: array copy | 8 × 3, float64 | 100.0 | 100.0 | same speed |
| Arguments: asarray copy | 512 × 3, float64 | 100.0 | 100.0 | same speed |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 900.0 | 899.9 | 1.00× faster |
| arcsinh | 1,024 elements | 6,742.0 | 6,727.5 | 1.00× faster |
| Array protocol: len | 3 int64 elements | 51.2 | 51.0 | 1.00× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,800.0 | 14,700.0 | 1.01× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,200.0 | 11,100.0 | 1.01× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 5,250.0 | 1.01× faster |
| integer greater | 1,024 elements, int64 | 456.7 | 452.0 | 1.01× faster |
| Output reuse: power | 512 × 3, float64 | 10,190.0 | 10,080.0 | 1.01× faster |
| Output reuse: sinh | 512 × 3, float64 | 7,160.0 | 7,080.0 | 1.01× faster |
| integer operator.invert | 1,024 elements, int64 | 446.5 | 441.3 | 1.01× faster |
| ptp | 1,024 elements | 1,684.0 | 1,661.5 | 1.01× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15,000.0 | 14,700.0 | 1.02× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,070.0 | 6,920.0 | 1.02× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,100.0 | 13,800.0 | 1.02× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,170.0 | 6,030.0 | 1.02× faster |
| arctan2 | 1,024 elements | 8,675.2 | 8,477.7 | 1.02× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,300.0 | 8,100.0 | 1.02× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,200.0 | 8,000.0 | 1.03× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,480.0 | 4,360.0 | 1.03× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,200.0 | 5,060.0 | 1.03× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 8,650.0 | 1.03× faster |
| integer operator.less equal | 1,024 elements, int64 | 457.6 | 444.7 | 1.03× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,370.0 | 11,040.0 | 1.03× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,500.0 | 6,300.0 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,350.0 | 11,000.0 | 1.03× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,500.0 | 5,330.0 | 1.03× faster |
| Output reuse: cos | 512 × 3, float64 | 4,160.0 | 4,030.0 | 1.03× faster |
| Array method: tobytes | 1,024 elements | 200.2 | 193.9 | 1.03× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,250.0 | 13,800.0 | 1.03× faster |
| Output reuse: log | 512 × 3, float64 | 4,525.0 | 4,380.0 | 1.03× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 9,000.0 | 1.03× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 8,800.0 | 1.03× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 11,700.0 | 1.03× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,000.0 | 8,700.0 | 1.03× faster |
| sinh | 1,024 elements | 4,937.5 | 4,770.5 | 1.04× faster |
| Output reuse: tan | 512 × 3, float64 | 4,575.0 | 4,420.0 | 1.04× faster |
| tan | 1,024 elements | 3,732.5 | 3,594.3 | 1.04× faster |
| Output reuse: sin | 512 × 3, float64 | 4,530.0 | 4,360.0 | 1.04× faster |
| around.decimals | 1,024 elements | 2,237.5 | 2,149.5 | 1.04× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,450.0 | 8,100.0 | 1.04× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,500.0 | 9,100.0 | 1.04× faster |
| integer abs | 1,024 elements, int64 | 429.0 | 410.8 | 1.04× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,410.0 | 4,220.0 | 1.05× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,600.0 | 11,100.0 | 1.05× faster |
| integer operator.less | 1,024 elements, int64 | 463.3 | 443.2 | 1.05× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,200.0 | 8,800.0 | 1.05× faster |
| arcsin | 1,024 elements | 4,235.5 | 4,037.5 | 1.05× faster |
| sin | 1,024 elements | 4,127.6 | 3,934.3 | 1.05× faster |
| integer operator.greater equal | 1,024 elements, int64 | 460.4 | 438.5 | 1.05× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,400.0 | 8,000.0 | 1.05× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,300.0 | 11,700.0 | 1.05× faster |
| integer absolute | 1,024 elements, int64 | 435.2 | 413.9 | 1.05× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,150.0 | 8,700.0 | 1.05× faster |
| Output reuse: exp | 512 × 3, float64 | 3,240.0 | 3,080.0 | 1.05× faster |
| Arguments: array copy | 512 × 3, float64 | 100.0 | 95.0 | 1.05× faster |
| Array method: tolist | 3 elements | 104.3 | 98.9 | 1.05× faster |
| round.decimals | 1,024 elements | 2,286.5 | 2,168.0 | 1.05× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,500.0 | 10,900.0 | 1.06× faster |
| integer not equal | 1,024 elements, int64 | 481.4 | 456.0 | 1.06× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,400.0 | 8,900.0 | 1.06× faster |
| integer operator.greater | 1,024 elements, int64 | 465.7 | 439.4 | 1.06× faster |
| arctan | 1,024 elements | 3,606.5 | 3,400.5 | 1.06× faster |
| log2 | 1,024 elements | 3,137.0 | 2,945.5 | 1.07× faster |
| sqrt out | 512 elements | 460.0 | 430.0 | 1.07× faster |
| sin out | 512 elements | 2,730.0 | 2,550.0 | 1.07× faster |
| Array method: tobytes | 3 elements | 84.2 | 78.5 | 1.07× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,680.0 | 1,560.0 | 1.08× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,800.0 | 6,300.0 | 1.08× faster |
| cos | 1,024 elements | 2,848.4 | 2,636.5 | 1.08× faster |
| expm1 | 1,024 elements | 2,989.5 | 2,765.5 | 1.08× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,340.0 | 2,160.0 | 1.08× faster |
| log | 1,024 elements | 3,218.0 | 2,962.0 | 1.09× faster |
| integer operator.equal | 1,024 elements, int64 | 480.6 | 439.5 | 1.09× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,050.0 | 3,700.0 | 1.09× faster |
| integer less equal | 1,024 elements, int64 | 504.7 | 460.7 | 1.10× faster |
| integer operator.not equal | 1,024 elements, int64 | 485.1 | 439.6 | 1.10× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 50,399.0 | 45,566.0 | 1.11× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 4,700.0 | 1.11× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 56,223.0 | 50,662.0 | 1.11× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 450.0 | 1.11× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.0 | 450.0 | 1.11× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,900.0 | 3,500.0 | 1.11× faster |
| integer operator.absolute | 1,024 elements, int64 | 450.8 | 404.3 | 1.12× faster |
| Array protocol: reversed | 3 int64 elements | 215.8 | 192.6 | 1.12× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 4,700.0 | 1.13× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 3,100.0 | 1.13× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 4,600.0 | 1.13× faster |
| sign | 1,024 elements | 953.1 | 837.0 | 1.14× faster |
| arccos | 1,024 elements | 4,563.4 | 4,003.3 | 1.14× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,000.0 | 3,500.0 | 1.14× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 4,700.0 | 1.15× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 2,000.0 | 1.15× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,300.0 | 2,000.0 | 1.15× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,000.0 | 3,450.0 | 1.16× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,300.0 | 3,700.0 | 1.16× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 600.0 | 1.17× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 2,400.0 | 1.17× faster |
| Output reuse: isfinite | 512 × 3, float64 | 420.0 | 360.0 | 1.17× faster |
| Output reuse: isinf | 512 × 3, float64 | 435.0 | 370.0 | 1.18× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,630.0 | 2,235.0 | 1.18× faster |
| Array method: tolist.rows | 3 × 3 float64 | 161.0 | 136.5 | 1.18× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,360.0 | 1,150.0 | 1.18× faster |
| log1p | 1,024 elements | 5,554.0 | 4,665.5 | 1.19× faster |
| Array method: tolist | 1,024 elements | 12,130.0 | 10,117.5 | 1.20× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| exp | 1,024 elements | 2,550.0 | 2,118.0 | 1.20× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 120.5 | 100.0 | 1.20× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,350.0 | 1,950.0 | 1.21× faster |
| Output reuse: isnan | 512 × 3, float64 | 440.0 | 365.0 | 1.21× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,530.0 | 3,750.0 | 1.21× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,900.0 | 1.21× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,900.0 | 1.21× faster |
| hypot | 1,024 elements | 3,043.8 | 2,513.8 | 1.21× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,140.0 | 2,590.0 | 1.21× faster |
| amax | 1,024 elements | 990.0 | 816.2 | 1.21× faster |
| Output reuse: floor | 512 × 3, float64 | 450.0 | 370.0 | 1.22× faster |
| Output reuse: ceil | 512 × 3, float64 | 450.0 | 370.0 | 1.22× faster |
| Arguments: astype copy | 8 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,340.0 | 2,730.0 | 1.22× faster |
| amin | 1,024 elements | 1,000.4 | 817.0 | 1.22× faster |
| Array method: transpose | 1,024 elements | 182.5 | 149.0 | 1.22× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 4,000.0 | 3,250.0 | 1.23× faster |
| Array method: transpose | 3 elements | 184.5 | 149.5 | 1.23× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,950.0 | 3,200.0 | 1.23× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 1,700.0 | 1.24× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 410.0 | 330.0 | 1.24× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 4,100.0 | 1.24× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,100.0 | 4,100.0 | 1.24× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,100.0 | 4,100.0 | 1.24× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,560.0 | 1,250.0 | 1.25× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 750.0 | 600.0 | 1.25× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,000.0 | 1,600.0 | 1.25× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 2,000.0 | 1.25× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,210.0 | 20,140.0 | 1.25× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,265.0 | 20,130.0 | 1.26× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,400.0 | 1,100.0 | 1.27× faster |
| Array method: prod | 1,024 elements | 1,704.5 | 1,337.0 | 1.27× faster |
| Array method: ravel | 3 elements | 100.3 | 78.6 | 1.28× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,800.0 | 1.28× faster |
| Array method: ravel | 1,024 elements | 100.5 | 78.6 | 1.28× faster |
| count nonzero | 1,024 elements | 596.0 | 465.0 | 1.28× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 2,100.0 | 1.29× faster |
| Output reuse: log10 | 8 × 3, float64 | 360.0 | 280.0 | 1.29× faster |
| Output reuse: sinh | 8 × 3, float64 | 360.0 | 280.0 | 1.29× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,870.0 | 20,105.0 | 1.29× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 25,940.0 | 20,095.0 | 1.29× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 51,436.0 | 39,783.0 | 1.29× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,700.0 | 1.29× faster |
| Output reuse: arcsin | 8 × 3, float64 | 350.0 | 270.0 | 1.30× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 4,000.0 | 1.30× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 47,128.5 | 36,201.5 | 1.30× faster |
| Output reuse: divmod | 8 × 3, float64 | 920.0 | 700.0 | 1.31× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,970.0 | 4,520.0 | 1.32× faster |
| clip | 1,024 elements | 1,963.2 | 1,481.6 | 1.33× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,795.0 | 20,170.0 | 1.33× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,010.0 | 4,520.0 | 1.33× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 1,500.0 | 1.33× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 1,500.0 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 600.0 | 450.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 400.0 | 300.0 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 120.0 | 90.0 | 1.33× faster |
| Output reuse: log1p | 8 × 3, float64 | 360.0 | 270.0 | 1.33× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,915.0 | 20,160.0 | 1.34× faster |
| bincount | 1,024 elements | 1,558.5 | 1,163.5 | 1.34× faster |
| pow | 3 elements | 282.8 | 210.8 | 1.34× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,055.0 | 20,120.0 | 1.34× faster |
| Output reuse: log2 | 8 × 3, float64 | 310.0 | 230.0 | 1.35× faster |
| add | 1,024 elements | 581.4 | 431.1 | 1.35× faster |
| power | 3 elements | 283.8 | 210.4 | 1.35× faster |
| Output reuse: degrees | 8 × 3, float64 | 270.0 | 200.0 | 1.35× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,250.0 | 20,105.0 | 1.36× faster |
| fromiter | 1,024 elements | 14,177.5 | 10,443.5 | 1.36× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,375.3 | 1,011.4 | 1.36× faster |
| Output reuse: arctan | 8 × 3, float64 | 340.0 | 250.0 | 1.36× faster |
| Arguments: fromiter count | 512 Python integers | 7,320.0 | 5,375.0 | 1.36× faster |
| Array method: reshape | 1,024 elements | 151.4 | 110.5 | 1.37× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 650.0 | 1.38× faster |
| iterable | 3 elements | 108.0 | 78.0 | 1.38× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,300.0 | 9,600.0 | 1.39× faster |
| iterable | 1,024 elements | 107.5 | 77.5 | 1.39× faster |
| frombuffer.writable | 1,024 elements | 166.0 | 119.5 | 1.39× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,500.0 | 9,700.0 | 1.39× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,300.0 | 9,550.0 | 1.39× faster |
| frombuffer.writable | 3 elements | 166.5 | 119.5 | 1.39× faster |
| Output reuse: logical not | 8 × 3, float64 | 265.0 | 190.0 | 1.39× faster |
| float64 | scalar 3 | 109.5 | 78.5 | 1.39× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,020.0 | 730.0 | 1.40× faster |
| float64 | scalar 1,024 | 109.0 | 78.0 | 1.40× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 2,000.0 | 1.40× faster |
| integer maximum | 1,024 elements, int64 | 518.5 | 369.1 | 1.40× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,500.0 | 9,600.0 | 1.41× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,800.0 | 11,210.0 | 1.41× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,700.0 | 1.41× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,200.0 | 850.0 | 1.41× faster |
| add | 3 elements | 292.0 | 205.8 | 1.42× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,550.0 | 1.42× faster |
| subtract | 3 elements | 267.2 | 188.2 | 1.42× faster |
| Output reuse: log | 8 × 3, float64 | 320.0 | 225.0 | 1.42× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,000.0 | 1,400.0 | 1.43× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 350.0 | 1.43× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 1,400.0 | 1.43× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 1,400.0 | 1.43× faster |
| Output reuse: exp | 8 × 3, float64 | 300.0 | 210.0 | 1.43× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 2,300.0 | 1.43× faster |
| Output reuse: expm1 | 8 × 3, float64 | 330.0 | 230.0 | 1.43× faster |
| Output reuse: stack | 512 × 3, float64 | 4,480.0 | 3,120.0 | 1.44× faster |
| integer minimum | 1,024 elements, int64 | 530.6 | 369.5 | 1.44× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,300.0 | 1,600.0 | 1.44× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,500.0 | 1.44× faster |
| Output reuse: trunc | 8 × 3, float64 | 260.0 | 180.0 | 1.44× faster |
| remainder | 3 elements | 287.9 | 199.3 | 1.44× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,920.0 | 10,965.0 | 1.45× faster |
| frombuffer | 1,024 elements | 170.0 | 117.0 | 1.45× faster |
| Arguments: bincount weights | 512 elements | 1,090.0 | 750.0 | 1.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,600.0 | 1,100.0 | 1.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,600.0 | 1,100.0 | 1.45× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,650.0 | 1.45× faster |
| frombuffer | 3 elements | 170.5 | 117.0 | 1.46× faster |
| isneginf | 1,024 elements | 1,373.5 | 941.5 | 1.46× faster |
| zeros | 1,024 elements | 249.1 | 170.6 | 1.46× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,300.0 | 9,100.0 | 1.46× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 16,095.0 | 11,000.0 | 1.46× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,200.0 | 9,000.0 | 1.47× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,200.0 | 1,500.0 | 1.47× faster |
| remainder | 1,024 elements | 7,513.4 | 5,122.4 | 1.47× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 1,700.0 | 1.47× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 1,700.0 | 1.47× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 170.0 | 1.47× faster |
| mod | 1,024 elements | 7,550.0 | 5,118.9 | 1.47× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 2,100.0 | 1.48× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 1,150.0 | 1.48× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 340.0 | 230.0 | 1.48× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 2,500.0 | 1.48× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,200.0 | 8,900.0 | 1.48× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,500.0 | 9,100.0 | 1.48× faster |
| nvarray | 1,024 elements | 248.0 | 166.0 | 1.49× faster |
| multiply | 3 elements | 278.4 | 186.2 | 1.50× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,150.0 | 2,100.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 400.0 | 1.50× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 900.0 | 600.0 | 1.50× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 900.0 | 600.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 450.0 | 300.0 | 1.50× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,700.0 | 1,800.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 300.0 | 200.0 | 1.50× faster |
| in-place power | 3 elements | 300.0 | 200.0 | 1.50× faster |
| Output reuse: floor divide | 8 × 3, float64 | 630.0 | 420.0 | 1.50× faster |
| random.seed | seed value | 1,431.0 | 952.0 | 1.50× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 890.0 | 590.0 | 1.51× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,400.0 | 2,250.0 | 1.51× faster |
| ceil | 1,024 elements | 419.3 | 276.0 | 1.52× faster |
| mod | 3 elements | 302.3 | 198.9 | 1.52× faster |
| Output reuse: arccos | 8 × 3, float64 | 350.0 | 230.0 | 1.52× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,730.0 | 2,450.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 2,100.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,050.0 | 2,000.0 | 1.53× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 900.0 | 590.0 | 1.53× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,700.0 | 1.53× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,600.0 | 1,700.0 | 1.53× faster |
| Arguments: fromiter count | 8 Python integers | 520.0 | 340.0 | 1.53× faster |
| Output reuse: square | 8 × 3, float64 | 260.0 | 170.0 | 1.53× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,010.0 | 660.0 | 1.53× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,326.5 | 1,517.5 | 1.53× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,300.0 | 1,500.0 | 1.53× faster |
| nvarray | 3 elements | 135.0 | 87.9 | 1.54× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,150.0 | 2,050.0 | 1.54× faster |
| zeros | 3 elements | 134.7 | 87.0 | 1.55× faster |
| floor | 1,024 elements | 430.1 | 277.5 | 1.55× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 2,000.0 | 1.55× faster |
| Output reuse: square | 512 × 3, float64 | 450.0 | 290.0 | 1.55× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,900.0 | 8,300.0 | 1.55× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 450.0 | 1.56× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,350.0 | 1,510.0 | 1.56× faster |
| Array method: reshape | 3 elements | 150.9 | 96.6 | 1.56× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 13,300.0 | 8,500.0 | 1.56× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,300.0 | 8,500.0 | 1.56× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,350.0 | 1,500.0 | 1.57× faster |
| Arguments: empty like shape | 8 × 3, float64 | 290.0 | 185.0 | 1.57× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 13,300.0 | 8,450.0 | 1.57× faster |
| abs | 1,024 elements | 422.9 | 268.2 | 1.58× faster |
| not equal | 1,024 elements | 595.4 | 377.4 | 1.58× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,900.0 | 3,100.0 | 1.58× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,900.0 | 3,100.0 | 1.58× faster |
| equal | 1,024 elements | 596.4 | 376.4 | 1.58× faster |
| greater equal | 1,024 elements | 597.5 | 376.7 | 1.59× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,700.0 | 1,700.0 | 1.59× faster |
| interp.periodic | 1,024 elements | 25,662.5 | 16,109.5 | 1.59× faster |
| empty | 3 elements | 135.3 | 84.8 | 1.60× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,835.0 | 1,150.0 | 1.60× faster |
| less equal | 1,024 elements | 597.8 | 374.0 | 1.60× faster |
| in-place bitwise xor | 1,024 elements | 799.9 | 500.0 | 1.60× faster |
| less | 1,024 elements | 598.7 | 374.2 | 1.60× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 500.0 | 1.60× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 500.0 | 1.60× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| in-place bitwise and | 1,024 elements | 800.0 | 500.0 | 1.60× faster |
| in-place bitwise or | 1,024 elements | 800.0 | 500.0 | 1.60× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 499.9 | 1.60× faster |
| concatenate | 3 elements | 442.5 | 276.0 | 1.60× faster |
| greater | 1,024 elements | 599.6 | 373.8 | 1.60× faster |
| absolute | 1,024 elements | 421.5 | 262.7 | 1.60× faster |
| negative | 1,024 elements | 420.8 | 262.2 | 1.60× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 2,300.0 | 1.61× faster |
| floor divide | 3 elements | 301.6 | 187.4 | 1.61× faster |
| Output reuse: tan | 8 × 3, float64 | 330.0 | 205.0 | 1.61× faster |
| divide | 3 elements | 261.0 | 162.0 | 1.61× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| true divide | 3 elements | 262.5 | 162.0 | 1.62× faster |
| fromiter | 3 elements | 397.5 | 245.0 | 1.62× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 400.0 | 1.62× faster |
| ndim | 3 elements | 156.5 | 96.0 | 1.63× faster |
| Output reuse: cos | 8 × 3, float64 | 310.0 | 190.0 | 1.63× faster |
| Arguments: transpose axes | 8 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| Arguments: transpose axes | 512 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,050.0 | 640.0 | 1.64× faster |
| ndim | 1,024 elements | 157.5 | 96.0 | 1.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,150.0 | 700.0 | 1.64× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 13,150.0 | 8,000.0 | 1.64× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,800.0 | 1,700.0 | 1.65× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,800.0 | 1,700.0 | 1.65× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,800.0 | 1,700.0 | 1.65× faster |
| Output reuse: radians | 8 × 3, float64 | 280.0 | 170.0 | 1.65× faster |
| 3D vector subtraction | pre-existing rows | 282.5 | 171.4 | 1.65× faster |
| prod | 1,024 elements | 2,164.0 | 1,312.0 | 1.65× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,200.0 | 8,000.0 | 1.65× faster |
| Output reuse: sin | 8 × 3, float64 | 330.0 | 200.0 | 1.65× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,951.0 | 2,393.9 | 1.65× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,800.0 | 2,300.0 | 1.65× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,750.0 | 7,700.0 | 1.66× faster |
| squeeze | 1 × 3 | 257.0 | 155.0 | 1.66× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,800.0 | 7,700.0 | 1.66× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 999.9 | 600.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 999.9 | 600.0 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 450.0 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,500.0 | 3,300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| 3D vector component-wise multiplication | pre-existing rows | 282.1 | 169.0 | 1.67× faster |
| vecdot | 1,024 elements | 906.5 | 542.5 | 1.67× faster |
| trunc | 3 elements | 275.0 | 164.5 | 1.67× faster |
| Output reuse: power | 8 × 3, float64 | 570.0 | 340.0 | 1.68× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,600.0 | 1,550.0 | 1.68× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,350.0 | 1,400.0 | 1.68× faster |
| 2D vector subtraction | pre-existing rows | 284.5 | 169.2 | 1.68× faster |
| 3D vector addition | pre-existing rows | 283.0 | 168.1 | 1.68× faster |
| subtract | 1,024 elements | 491.7 | 291.6 | 1.69× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 1,600.0 | 1.69× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 490.0 | 290.0 | 1.69× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,550.0 | 2,100.0 | 1.69× faster |
| Arguments: take clip | 8 × 3, float64 | 710.0 | 420.0 | 1.69× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 500.0 | 295.0 | 1.69× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,600.0 | 3,300.0 | 1.70× faster |
| diagonal | 1 × 3 | 460.0 | 271.0 | 1.70× faster |
| interp | 1,024 elements | 5,371.5 | 3,161.0 | 1.70× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 850.0 | 500.0 | 1.70× faster |
| square | 3 elements | 284.0 | 166.5 | 1.71× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,800.0 | 3,400.0 | 1.71× faster |
| sin out | 8 elements | 290.0 | 170.0 | 1.71× faster |
| where(condition): 1d | 8 elements | 290.0 | 170.0 | 1.71× faster |
| multiply | 1,024 elements | 497.9 | 291.7 | 1.71× faster |
| Output reuse: divide | 512 × 3, float64 | 700.0 | 410.0 | 1.71× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,565.0 | 7,350.0 | 1.71× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D vector addition | pre-existing rows | 284.3 | 165.7 | 1.72× faster |
| 2D vector component-wise multiplication | pre-existing rows | 285.5 | 166.2 | 1.72× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,500.0 | 3,200.0 | 1.72× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,500.0 | 6,100.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| var | 3 elements | 4,840.5 | 2,810.0 | 1.72× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,600.0 | 3,250.0 | 1.72× faster |
| var | 1,024 elements | 5,757.0 | 3,341.0 | 1.72× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 500.0 | 290.0 | 1.72× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,700.0 | 3,300.0 | 1.73× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,280.0 | 740.0 | 1.73× faster |
| Arguments: empty like shape | 512 × 3, float64 | 320.0 | 185.0 | 1.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,500.0 | 1.73× faster |
| copysign | 3 elements | 295.5 | 170.0 | 1.74× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,635.0 | 17,040.0 | 1.74× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,350.0 | 1,350.0 | 1.74× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 253.7 | 145.6 | 1.74× faster |
| diagonal | 32 × 32 | 473.5 | 271.0 | 1.75× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,400.0 | 5,950.0 | 1.75× faster |
| empty | 1,024 elements | 160.6 | 91.8 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 699.9 | 400.0 | 1.75× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,150.0 | 1,800.0 | 1.75× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,500.0 | 6,000.0 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,350.0 | 5,900.0 | 1.75× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,500.0 | 6,550.0 | 1.76× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,700.0 | 1.76× faster |
| fmax | 3 elements | 304.5 | 172.5 | 1.77× faster |
| fabs | 3 elements | 274.5 | 155.5 | 1.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,300.0 | 1.77× faster |
| fmin | 3 elements | 300.5 | 169.5 | 1.77× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,420.0 | 800.0 | 1.77× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,305.0 | 17,070.0 | 1.78× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 450.0 | 1.78× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 800.0 | 450.0 | 1.78× faster |
| where(condition): 2d | 8 × 2 | 480.0 | 270.0 | 1.78× faster |
| atleast 1d | 3 elements | 233.0 | 131.0 | 1.78× faster |
| atleast 1d | 1,024 elements | 234.0 | 131.5 | 1.78× faster |
| Output reuse: abs | 512 × 3, float64 | 455.0 | 255.0 | 1.78× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| Output reuse: sqrt | 8 × 3, float64 | 250.0 | 140.0 | 1.79× faster |
| Output reuse: signbit | 8 × 3, float64 | 250.0 | 140.0 | 1.79× faster |
| array | 3 elements | 242.9 | 135.9 | 1.79× faster |
| flip | 1,024 elements | 355.0 | 198.5 | 1.79× faster |
| Arguments: searchsorted right | 512 elements | 680.0 | 380.0 | 1.79× faster |
| Array method: copy | 3 elements | 172.4 | 96.2 | 1.79× faster |
| Output reuse: take | 8 × 3, float64 | 1,040.0 | 580.0 | 1.79× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,700.0 | 5,950.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 360.0 | 200.0 | 1.80× faster |
| Output reuse: negative | 512 × 3, float64 | 450.0 | 250.0 | 1.80× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,900.0 | 6,600.0 | 1.80× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 920.0 | 510.0 | 1.80× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,595.0 | 8,635.0 | 1.81× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,750.0 | 6,500.0 | 1.81× faster |
| Array protocol: unpickle | 3 int64 elements | 2,016.4 | 1,114.4 | 1.81× faster |
| arange | 1,024 elements | 477.8 | 263.7 | 1.81× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,900.0 | 6,000.0 | 1.82× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,550.0 | 5,800.0 | 1.82× faster |
| empty like | 3 elements | 223.0 | 122.5 | 1.82× faster |
| flip | 3 elements | 360.5 | 198.0 | 1.82× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,550.0 | 1,400.0 | 1.82× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,550.0 | 1,400.0 | 1.82× faster |
| arcsinh | 3 elements | 287.0 | 157.5 | 1.82× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,700.0 | 1.82× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,950.0 | 6,000.0 | 1.83× faster |
| degrees | 3 elements | 241.0 | 131.9 | 1.83× faster |
| size | 1,024 elements | 186.5 | 102.0 | 1.83× faster |
| isposinf | 1,024 elements | 1,689.5 | 924.0 | 1.83× faster |
| Array method: flatten | 3 elements | 178.0 | 97.3 | 1.83× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,550.0 | 6,300.0 | 1.83× faster |
| size | 3 elements | 188.0 | 102.5 | 1.83× faster |
| rad2deg | 3 elements | 241.5 | 131.6 | 1.84× faster |
| Output reuse: equal | 512 × 3, float64 | 790.0 | 430.0 | 1.84× faster |
| integer floor divide | 3 elements, int64 | 264.6 | 143.9 | 1.84× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 590.0 | 320.0 | 1.84× faster |
| arctan | 3 elements | 274.0 | 148.5 | 1.85× faster |
| sinh | 3 elements | 287.0 | 155.5 | 1.85× faster |
| ones | 1,024 elements | 774.8 | 418.5 | 1.85× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,350.0 | 1.85× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,350.0 | 1.85× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 315.0 | 170.0 | 1.85× faster |
| Output reuse: abs | 8 × 3, float64 | 260.0 | 140.0 | 1.86× faster |
| Output reuse: positive | 8 × 3, float64 | 260.0 | 140.0 | 1.86× faster |
| Output reuse: isnan | 8 × 3, float64 | 260.0 | 140.0 | 1.86× faster |
| Output reuse: isinf | 8 × 3, float64 | 260.0 | 140.0 | 1.86× faster |
| Output reuse: greater equal | 512 × 3, float64 | 780.0 | 420.0 | 1.86× faster |
| square | 1,024 elements | 472.5 | 254.0 | 1.86× faster |
| log1p | 3 elements | 280.5 | 150.5 | 1.86× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,550.0 | 1.87× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 400.0 | 1.88× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 400.0 | 1.88× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 400.0 | 1.88× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 400.0 | 1.88× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,000.0 | 3,200.0 | 1.88× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,600.0 | 1.88× faster |
| fmin.different | 3 elements | 277.5 | 148.0 | 1.88× faster |
| rint | 3 elements | 265.5 | 141.5 | 1.88× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,560.0 | 830.0 | 1.88× faster |
| Output reuse: less | 512 × 3, float64 | 790.0 | 420.0 | 1.88× faster |
| Output reuse: less equal | 512 × 3, float64 | 790.0 | 420.0 | 1.88× faster |
| Output reuse: greater | 512 × 3, float64 | 790.0 | 420.0 | 1.88× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 320.0 | 170.0 | 1.88× faster |
| arcsin | 3 elements | 276.5 | 146.5 | 1.89× faster |
| deg2rad | 3 elements | 243.1 | 128.8 | 1.89× faster |
| integer add | 1,024 elements, int64 | 475.3 | 251.6 | 1.89× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,600.0 | 1,900.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,600.0 | 1,900.0 | 1.89× faster |
| Arguments: take wrap | 8 × 3, float64 | 740.0 | 390.0 | 1.90× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 950.0 | 500.0 | 1.90× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 950.0 | 500.0 | 1.90× faster |
| Arguments: bincount weights | 8 elements | 380.0 | 200.0 | 1.90× faster |
| unique: return counts | 512 elements | 7,385.0 | 3,880.0 | 1.90× faster |
| Output reuse: not equal | 512 × 3, float64 | 800.0 | 420.0 | 1.90× faster |
| Array method: copy | 1,024 elements | 361.4 | 189.2 | 1.91× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,370.0 | 4,380.0 | 1.91× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,150.0 | 1.91× faster |
| bincount | 3 elements | 276.5 | 144.5 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,200.0 | 1.92× faster |
| integer not equal | 3 elements, int64 | 271.2 | 141.4 | 1.92× faster |
| expm1 | 3 elements | 276.5 | 144.0 | 1.92× faster |
| integer equal | 3 elements, int64 | 267.9 | 139.4 | 1.92× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| sqrt out | 8 elements | 250.0 | 130.0 | 1.92× faster |
| Output reuse: floor | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: invert | 8 × 3, int64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: left shift | 8 × 3, int64 | 500.0 | 260.0 | 1.92× faster |
| integer less | 3 elements, int64 | 266.5 | 138.5 | 1.92× faster |
| Output reuse: isfinite | 8 × 3, float64 | 260.0 | 135.0 | 1.93× faster |
| integer pow | 3 elements, int64 | 265.6 | 137.8 | 1.93× faster |
| radians | 3 elements | 247.7 | 128.5 | 1.93× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| Output reuse: sign | 8 × 3, float64 | 270.0 | 140.0 | 1.93× faster |
| logical xor | 3 elements | 265.8 | 137.7 | 1.93× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 1,500.0 | 1.93× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,500.0 | 1.93× faster |
| integer subtract | 1,024 elements, int64 | 482.7 | 249.3 | 1.94× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| log10 | 3 elements | 279.0 | 144.0 | 1.94× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 1,800.0 | 1.94× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,700.0 | 1,900.0 | 1.95× faster |
| unique | 1,024 elements | 12,547.5 | 6,437.2 | 1.95× faster |
| exp | 3 elements | 270.0 | 138.5 | 1.95× faster |
| not equal | 3 elements | 275.6 | 141.3 | 1.95× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,150.0 | 1,100.0 | 1.95× faster |
| equal | 3 elements | 273.8 | 140.0 | 1.96× faster |
| integer mod | 3 elements, int64 | 266.3 | 136.0 | 1.96× faster |
| integer greater equal | 3 elements, int64 | 270.9 | 138.3 | 1.96× faster |
| integer power | 3 elements, int64 | 272.5 | 139.1 | 1.96× faster |
| Output reuse: right shift | 8 × 3, int64 | 490.0 | 250.0 | 1.96× faster |
| isscalar | 1,024 elements | 444.5 | 226.5 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,500.0 | 2,800.0 | 1.96× faster |
| bitwise and | 3 elements | 269.3 | 137.0 | 1.97× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,540.0 | 17,060.0 | 1.97× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 590.0 | 300.0 | 1.97× faster |
| log2 | 3 elements | 268.5 | 136.5 | 1.97× faster |
| left shift | 3 elements | 266.8 | 135.5 | 1.97× faster |
| logical or | 3 elements | 273.0 | 138.5 | 1.97× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,750.0 | 1,900.0 | 1.97× faster |
| full | 1,024 elements | 712.5 | 361.0 | 1.97× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,060.0 | 9,150.0 | 1.97× faster |
| isscalar | 3 elements | 440.0 | 222.5 | 1.98× faster |
| integer greater | 3 elements, int64 | 273.4 | 138.1 | 1.98× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,690.0 | 17,010.0 | 1.98× faster |
| greater equal | 3 elements | 275.5 | 138.7 | 1.99× faster |
| bitwise or | 3 elements | 268.6 | 135.1 | 1.99× faster |
| 3D vector component-wise division | pre-existing rows | 281.5 | 141.5 | 1.99× faster |
| right shift | 3 elements | 265.9 | 133.6 | 1.99× faster |
| operator.divmod | 3 elements | 594.2 | 298.3 | 1.99× faster |
| integer less equal | 3 elements, int64 | 282.4 | 141.5 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 799.9 | 400.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 799.9 | 400.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,600.0 | 2,800.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,600.0 | 2,800.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,600.0 | 2,800.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 350.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 350.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 1,900.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 800.0 | 400.0 | 2.00× faster |
| in-place floor divide | 3 elements | 600.0 | 300.0 | 2.00× faster |
| in-place mod | 3 elements | 600.0 | 300.0 | 2.00× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,540.0 | 1,770.0 | 2.00× faster |
| Output reuse: negative | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: ceil | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| less equal | 3 elements | 276.9 | 138.2 | 2.00× faster |
| greater | 3 elements | 277.0 | 138.2 | 2.00× faster |
| less | 3 elements | 277.0 | 138.2 | 2.00× faster |
| bitwise xor | 3 elements | 271.4 | 135.3 | 2.01× faster |
| signbit | 3 elements | 268.0 | 133.5 | 2.01× faster |
| integer power | 1,024 elements, int64 | 1,306.0 | 649.8 | 2.01× faster |
| integer pow | 1,024 elements, int64 | 1,319.9 | 655.7 | 2.01× faster |
| 2D vector component-wise division | pre-existing rows | 279.2 | 138.7 | 2.01× faster |
| nanmin | 1,024 elements, finite/NaN | 1,862.5 | 925.0 | 2.01× faster |
| integer add | 3 elements, int64 | 266.2 | 131.8 | 2.02× faster |
| linspace: dtype=float64 | 512 samples | 3,450.0 | 1,705.0 | 2.02× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,650.0 | 1,800.0 | 2.03× faster |
| arctan2 | 3 elements | 286.7 | 141.0 | 2.03× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,100.0 | 3,000.0 | 2.03× faster |
| nanmax | 1,024 elements, finite/NaN | 1,882.0 | 925.0 | 2.03× faster |
| Array method: astype | 3 elements | 225.9 | 111.0 | 2.04× faster |
| Array method: flatten | 1,024 elements | 370.1 | 181.8 | 2.04× faster |
| where | 1,024 elements | 1,140.2 | 558.9 | 2.04× faster |
| integer remainder | 3 elements, int64 | 275.3 | 134.9 | 2.04× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,950.0 | 7,800.0 | 2.04× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 1,100.0 | 2.05× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,250.0 | 1,100.0 | 2.05× faster |
| isinf | 3 elements | 271.5 | 132.5 | 2.05× faster |
| integer multiply | 3 elements, int64 | 269.1 | 131.2 | 2.05× faster |
| Output reuse: amin | 512 × 3, float64 | 9,280.0 | 4,520.0 | 2.05× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,450.0 | 8,000.0 | 2.06× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,700.0 | 2.06× faster |
| integer divmod | 3 elements, int64 | 588.9 | 285.8 | 2.06× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,600.0 | 2.06× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,900.0 | 7,700.0 | 2.06× faster |
| integer subtract | 3 elements, int64 | 269.4 | 130.4 | 2.07× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| isfinite | 3 elements | 275.0 | 133.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,900.0 | 1,400.0 | 2.07× faster |
| Output reuse: concatenate | 8 × 3, float64 | 580.0 | 280.0 | 2.07× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,180.0 | 3,940.0 | 2.08× faster |
| squeeze | 1 × 16 × 64 | 253.5 | 122.0 | 2.08× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 16,000.0 | 7,700.0 | 2.08× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,270.0 | 610.0 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,099.9 | 7,700.0 | 2.09× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| integer operator.power | 1,024 elements, int64 | 1,324.5 | 633.4 | 2.09× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,370.0 | 1,610.0 | 2.09× faster |
| isnan | 3 elements | 277.5 | 132.5 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,050.0 | 2.10× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,300.0 | 4,900.0 | 2.10× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,300.0 | 4,900.0 | 2.10× faster |
| Array protocol: pickle | 3 int64 elements | 3,258.9 | 1,549.8 | 2.10× faster |
| concatenate | 1,024 elements | 971.0 | 461.5 | 2.10× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,900.0 | 4,700.0 | 2.11× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,800.0 | 7,500.0 | 2.11× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,800.0 | 7,500.0 | 2.11× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 885.0 | 420.0 | 2.11× faster |
| integer multiply | 1,024 elements, int64 | 773.0 | 366.8 | 2.11× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,490.0 | 1,180.0 | 2.11× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 16,250.0 | 7,700.0 | 2.11× faster |
| log | 3 elements | 284.5 | 134.5 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,700.0 | 2.12× faster |
| array split | 1,024 elements | 3,981.0 | 1,873.5 | 2.12× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 800.0 | 2.12× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 850.0 | 400.0 | 2.12× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 1,600.0 | 2.12× faster |
| logical and | 3 elements | 272.2 | 128.0 | 2.13× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,000.0 | 4,700.0 | 2.13× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,550.0 | 2.13× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,940.0 | 1,380.0 | 2.13× faster |
| integer operator.add | 1,024 elements, int64 | 499.7 | 234.4 | 2.13× faster |
| ceil | 3 elements | 244.8 | 114.8 | 2.13× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,500.0 | 2.13× faster |
| Output reuse: remainder | 8 × 3, float64 | 640.0 | 300.0 | 2.13× faster |
| Output reuse: add | 512 × 3, float64 | 640.0 | 300.0 | 2.13× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,350.0 | 1,100.0 | 2.14× faster |
| atleast 2d | 3 elements | 407.0 | 190.5 | 2.14× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,650.0 | 1,700.0 | 2.15× faster |
| full like | 1,024 elements | 864.0 | 401.5 | 2.15× faster |
| floor | 3 elements | 246.6 | 114.5 | 2.15× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,450.0 | 1,600.0 | 2.16× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,030.0 | 940.0 | 2.16× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 650.0 | 300.0 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 650.0 | 300.0 | 2.17× faster |
| where(condition): 1d | 512 elements | 1,170.0 | 540.0 | 2.17× faster |
| Arguments: astype dtype | 8 × 3, float64 | 260.0 | 120.0 | 2.17× faster |
| Output reuse: subtract | 512 × 3, float64 | 650.0 | 300.0 | 2.17× faster |
| atleast 2d | 1,024 elements | 412.5 | 190.0 | 2.17× faster |
| hypot | 3 elements | 271.8 | 124.9 | 2.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,600.0 | 1,650.0 | 2.18× faster |
| repeat | 1,024 elements | 1,791.5 | 820.5 | 2.18× faster |
| round.decimals | 3 elements | 1,619.0 | 740.0 | 2.19× faster |
| Output reuse: vecdot | 8 × 3, float64 | 625.0 | 285.0 | 2.19× faster |
| arange | 3 elements | 287.0 | 130.8 | 2.19× faster |
| Output reuse: amax | 512 × 3, float64 | 9,265.0 | 4,215.0 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| normalize | 1,024 elements | 1,992.1 | 905.4 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,100.0 | 499.9 | 2.20× faster |
| operator.floordiv | 3 elements | 283.2 | 128.7 | 2.20× faster |
| Output reuse: round | 8 × 3, float64 | 640.0 | 290.0 | 2.21× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,340.0 | 1,060.0 | 2.21× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,550.0 | 1,600.0 | 2.22× faster |
| Output reuse: multiply | 512 × 3, float64 | 645.0 | 290.0 | 2.22× faster |
| sin | 3 elements | 254.0 | 114.0 | 2.23× faster |
| Output reuse: fabs | 8 × 3, float64 | 290.0 | 130.0 | 2.23× faster |
| integer positive | 1,024 elements, int64 | 420.3 | 187.7 | 2.24× faster |
| integer operator.subtract | 1,024 elements, int64 | 526.0 | 234.7 | 2.24× faster |
| result type | 3 elements | 152.0 | 67.7 | 2.25× faster |
| copy | 1,024 elements | 530.0 | 236.0 | 2.25× faster |
| result type | 1,024 elements | 151.7 | 67.5 | 2.25× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| shape | 3 elements | 175.5 | 78.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 399.9 | 2.25× faster |
| split | 1,024 elements | 4,409.0 | 1,952.5 | 2.26× faster |
| Output reuse: minimum | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| maximum | 3 elements | 274.1 | 121.1 | 2.26× faster |
| copy | 3 elements | 346.5 | 153.0 | 2.26× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 293.5 | 129.5 | 2.27× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 750.0 | 2.27× faster |
| operator.right shift | 3 elements | 279.7 | 123.3 | 2.27× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 590.0 | 260.0 | 2.27× faster |
| around.decimals | 3 elements | 1,596.5 | 703.5 | 2.27× faster |
| linalg.norm | 1,024 elements | 1,257.8 | 553.4 | 2.27× faster |
| array split | 3 elements | 3,398.0 | 1,494.0 | 2.27× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,450.0 | 2.28× faster |
| shape | 1,024 elements | 178.0 | 78.0 | 2.28× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 350.0 | 2.29× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,050.0 | 2.29× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 350.0 | 2.29× faster |
| operator.left shift | 3 elements | 281.8 | 123.1 | 2.29× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,350.0 | 1,900.0 | 2.29× faster |
| integer operator.multiply | 1,024 elements, int64 | 806.4 | 351.8 | 2.29× faster |
| ones like | 1,024 elements | 1,019.0 | 443.5 | 2.30× faster |
| operator.xor | 3 elements | 281.7 | 122.6 | 2.30× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,000.0 | 2.30× faster |
| integer operator.bitwise and | 3 elements, int64 | 283.1 | 123.0 | 2.30× faster |
| integer operator.less equal | 3 elements, int64 | 284.3 | 123.3 | 2.31× faster |
| integer operator.power | 3 elements, int64 | 281.4 | 122.0 | 2.31× faster |
| minimum | 3 elements | 277.0 | 119.9 | 2.31× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 1,600.0 | 2.31× faster |
| arccos | 3 elements | 250.8 | 108.1 | 2.32× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,500.0 | 2,800.0 | 2.32× faster |
| integer positive | 3 elements, int64 | 242.5 | 104.3 | 2.33× faster |
| integer operator.equal | 3 elements, int64 | 285.8 | 122.9 | 2.33× faster |
| integer operator.less | 3 elements, int64 | 287.7 | 123.6 | 2.33× faster |
| integer operator.greater equal | 3 elements, int64 | 287.2 | 123.1 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 700.0 | 300.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 700.0 | 300.0 | 2.33× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,050.0 | 450.0 | 2.33× faster |
| Output reuse: add | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| integer operator.remainder | 3 elements, int64 | 279.3 | 119.6 | 2.34× faster |
| integer operator.not equal | 3 elements, int64 | 286.9 | 122.6 | 2.34× faster |
| integer operator.bitwise or | 3 elements, int64 | 289.0 | 123.0 | 2.35× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,350.0 | 1,000.0 | 2.35× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,000.0 | 1,700.0 | 2.35× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,000.0 | 1,700.0 | 2.35× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,800.0 | 6,700.0 | 2.36× faster |
| Arguments: interp period | 512 elements | 11,095.0 | 4,700.0 | 2.36× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,325.0 | 560.0 | 2.37× faster |
| transpose | 1 × 3 | 289.0 | 122.0 | 2.37× faster |
| integer negative | 3 elements, int64 | 243.5 | 102.7 | 2.37× faster |
| positive | 3 elements | 245.6 | 103.5 | 2.37× faster |
| tan | 3 elements | 252.4 | 106.3 | 2.37× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 950.0 | 400.0 | 2.38× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 950.0 | 400.0 | 2.38× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,070.0 | 450.0 | 2.38× faster |
| bitwise invert | 3 elements | 243.8 | 102.5 | 2.38× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,700.0 | 6,600.0 | 2.38× faster |
| integer operator.greater | 3 elements, int64 | 293.9 | 123.5 | 2.38× faster |
| transpose | 16 × 64 | 289.5 | 121.5 | 2.38× faster |
| cos | 3 elements | 247.1 | 103.7 | 2.38× faster |
| Array method: all | 1,024 elements | 1,164.8 | 488.5 | 2.38× faster |
| sum method: out | 8 × 4 × 3, float64 | 990.0 | 415.0 | 2.39× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,400.0 | 6,450.0 | 2.39× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,300.0 | 1,800.0 | 2.39× faster |
| invert | 3 elements | 244.2 | 102.1 | 2.39× faster |
| bitwise not | 3 elements | 244.1 | 102.0 | 2.39× faster |
| logical not | 3 elements | 248.0 | 103.6 | 2.39× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,800.0 | 6,600.0 | 2.39× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,800.0 | 6,600.0 | 2.39× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,450.0 | 6,450.0 | 2.40× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,080.0 | 450.0 | 2.40× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,920.0 | 800.0 | 2.40× faster |
| sign | 3 elements | 250.7 | 104.2 | 2.41× faster |
| Output reuse: sum | 512 × 3, float64 | 4,030.0 | 1,675.0 | 2.41× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 650.0 | 270.0 | 2.41× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,650.0 | 1,100.0 | 2.41× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,650.0 | 1,100.0 | 2.41× faster |
| integer abs | 3 elements, int64 | 247.2 | 102.6 | 2.41× faster |
| Output reuse: subtract | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| Arguments: tobytes order | 512 × 3, float64 | 955.0 | 395.0 | 2.42× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,250.0 | 6,300.0 | 2.42× faster |
| Output reuse: hypot | 8 × 3, float64 | 485.0 | 200.0 | 2.43× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,700.0 | 700.0 | 2.43× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 850.0 | 350.0 | 2.43× faster |
| linspace: retstep=True | 512 samples | 3,230.0 | 1,330.0 | 2.43× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,600.0 | 6,400.0 | 2.44× faster |
| integer maximum | 3 elements, int64 | 264.5 | 108.5 | 2.44× faster |
| integer absolute | 3 elements, int64 | 249.9 | 102.5 | 2.44× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| split | 3 elements | 3,830.0 | 1,562.5 | 2.45× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,100.0 | 2.45× faster |
| Arguments: tobytes order | 8 × 3, float64 | 270.0 | 110.0 | 2.45× faster |
| array equiv | 1,024 elements | 1,623.0 | 661.0 | 2.46× faster |
| Arguments: index range | 512 × 3, float64 | 17,140.0 | 6,980.0 | 2.46× faster |
| integer operator.add | 3 elements, int64 | 283.2 | 115.3 | 2.46× faster |
| Output reuse: maximum | 8 × 3, float64 | 430.0 | 175.0 | 2.46× faster |
| integer operator.positive | 1,024 elements, int64 | 441.9 | 179.8 | 2.46× faster |
| integer minimum | 3 elements, int64 | 265.3 | 107.5 | 2.47× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| Output reuse: multiply | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| Output reuse: divide | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| integer operator.subtract | 3 elements, int64 | 285.3 | 115.4 | 2.47× faster |
| array equal | 1,024 elements | 1,382.5 | 556.5 | 2.48× faster |
| indices | 32 × 32 | 2,483.5 | 998.5 | 2.49× faster |
| unravel index | 3 elements | 542.5 | 218.0 | 2.49× faster |
| bool | scalar 1,024 | 197.0 | 79.0 | 2.49× faster |
| integer operator.multiply | 3 elements, int64 | 287.0 | 115.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 999.9 | 400.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 999.9 | 400.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 999.9 | 400.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 999.9 | 400.0 | 2.50× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,500.0 | 2,600.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| bool | scalar 3 | 197.5 | 79.0 | 2.50× faster |
| count nonzero | 3 elements | 230.5 | 92.0 | 2.51× faster |
| 3D vector absolute value | pre-existing rows | 250.1 | 99.6 | 2.51× faster |
| linspace: dtype=bool | 512 samples | 3,900.0 | 1,550.0 | 2.52× faster |
| take | 1,024 elements | 2,443.0 | 966.5 | 2.53× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,500.0 | 2.53× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,850.0 | 2,700.0 | 2.54× faster |
| fliplr | 1,024 elements | 274.0 | 108.0 | 2.54× faster |
| abs | 3 elements | 249.9 | 98.5 | 2.54× faster |
| absolute | 3 elements | 250.3 | 98.5 | 2.54× faster |
| 2D vector absolute value | pre-existing rows | 250.6 | 98.6 | 2.54× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 420.0 | 165.0 | 2.55× faster |
| frombuffer.offset | 3 elements | 344.5 | 135.0 | 2.55× faster |
| frombuffer.offset | 1,024 elements | 344.0 | 134.5 | 2.56× faster |
| isclose | 1,024 elements | 11,034.5 | 4,307.5 | 2.56× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,050.0 | 2.57× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 350.0 | 2.57× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 350.0 | 2.57× faster |
| Output reuse: copysign | 8 × 3, float64 | 425.0 | 165.0 | 2.58× faster |
| column stack | 1,024 elements | 2,343.5 | 909.5 | 2.58× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,700.0 | 2,600.0 | 2.58× faster |
| negative | 3 elements | 248.5 | 96.4 | 2.58× faster |
| linspace: dtype=int64 | 512 samples | 4,230.0 | 1,640.0 | 2.58× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,550.0 | 2,920.0 | 2.59× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,590.0 | 610.0 | 2.61× faster |
| fliplr | 3 elements | 282.0 | 108.0 | 2.61× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 650.0 | 2.62× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,800.0 | 2,600.0 | 2.62× faster |
| nonzero | 3 elements | 406.5 | 155.0 | 2.62× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,300.0 | 2,400.0 | 2.62× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,300.0 | 2,400.0 | 2.62× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,050.0 | 400.0 | 2.62× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 1,400.0 | 2.64× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,450.0 | 1,300.0 | 2.65× faster |
| sqrt | 3 elements | 248.5 | 93.4 | 2.66× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,055.0 | 4,530.0 | 2.66× faster |
| integer operator.negative | 3 elements, int64 | 257.0 | 96.5 | 2.66× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 799.9 | 300.0 | 2.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 800.0 | 300.0 | 2.67× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 1,350.0 | 2.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,800.0 | 2,550.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| in-place power | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| Array protocol: iter | 1,024 int64 elements | 19,631.0 | 7,351.8 | 2.67× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,870.0 | 700.0 | 2.67× faster |
| reshape | 1,024 elements | 461.0 | 172.5 | 2.67× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,899.0 | 7,423.7 | 2.68× faster |
| 3D vector unary plus | pre-existing rows | 260.3 | 96.9 | 2.69× faster |
| Output reuse: fmax | 8 × 3, float64 | 430.0 | 160.0 | 2.69× faster |
| Output reuse: fmin | 8 × 3, float64 | 430.0 | 160.0 | 2.69× faster |
| 2D vector unary plus | pre-existing rows | 260.6 | 96.8 | 2.69× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,500.0 | 1,300.0 | 2.69× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,105.0 | 410.0 | 2.70× faster |
| integer operator.positive | 3 elements, int64 | 258.9 | 96.0 | 2.70× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,000.0 | 2.70× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,100.0 | 4,100.0 | 2.71× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,500.0 | 2,400.0 | 2.71× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,500.0 | 2,400.0 | 2.71× faster |
| where(condition): 2d | 512 × 2 | 4,255.0 | 1,570.0 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 950.0 | 350.0 | 2.71× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,200.0 | 2,650.0 | 2.72× faster |
| integer operator.invert | 3 elements, int64 | 258.4 | 95.1 | 2.72× faster |
| integer divide | 1,024 elements, int64 | 1,713.5 | 628.5 | 2.73× faster |
| integer true divide | 1,024 elements, int64 | 1,715.0 | 629.0 | 2.73× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,100.0 | 2.73× faster |
| divmod | 3 elements | 612.1 | 224.4 | 2.73× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,550.0 | 1,300.0 | 2.73× faster |
| Array method: max | 3 elements | 411.0 | 150.5 | 2.73× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 410.0 | 150.0 | 2.73× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,300.0 | 2,300.0 | 2.74× faster |
| Array method: min | 3 elements | 412.9 | 150.3 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,100.0 | 400.0 | 2.75× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 400.0 | 2.75× faster |
| Output reuse: argmin | 8 × 3, float64 | 660.0 | 240.0 | 2.75× faster |
| integer operator.absolute | 3 elements, int64 | 261.6 | 94.6 | 2.77× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,200.0 | 2,600.0 | 2.77× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 2,600.0 | 2.77× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,100.0 | 4,000.0 | 2.77× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,400.0 | 2,300.0 | 2.78× faster |
| unravel index | 1,024 elements | 1,932.0 | 694.0 | 2.78× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 700.0 | 250.0 | 2.80× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,200.0 | 1,500.0 | 2.80× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,200.0 | 1,500.0 | 2.80× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,655.0 | 590.0 | 2.81× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,250.0 | 800.0 | 2.81× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 3,800.0 | 2.82× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,100.0 | 2.82× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,505.0 | 4,780.0 | 2.83× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,500.0 | 2,300.0 | 2.83× faster |
| Output reuse: argmax | 8 × 3, float64 | 650.0 | 230.0 | 2.83× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,590.0 | 560.0 | 2.84× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,100.0 | 2,500.0 | 2.84× faster |
| diag | 32 elements | 1,004.0 | 353.5 | 2.84× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,738.4 | 611.0 | 2.85× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 257.5 | 90.5 | 2.85× faster |
| matmul | 1,024 elements | 952.6 | 334.3 | 2.85× faster |
| Array method: sum | 1,024 elements | 591.7 | 207.6 | 2.85× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,000.0 | 350.0 | 2.86× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,000.0 | 350.0 | 2.86× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,000.0 | 350.0 | 2.86× faster |
| allclose | 1,024 elements | 12,083.5 | 4,226.0 | 2.86× faster |
| Arguments: index range | 8 × 3, float64 | 1,290.0 | 450.0 | 2.87× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 430.0 | 150.0 | 2.87× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,600.0 | 2,300.0 | 2.87× faster |
| sort | 1,024 elements, non-monotonic, repeated | 11,223.0 | 3,883.5 | 2.89× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,700.0 | 3,700.0 | 2.89× faster |
| Array method: prod | 3 elements | 471.0 | 162.5 | 2.90× faster |
| array equiv | 3 elements | 1,133.5 | 391.0 | 2.90× faster |
| Output reuse: var | 512 × 3, float64 | 13,395.0 | 4,610.0 | 2.91× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,400.0 | 2,200.0 | 2.91× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,100.0 | 2.91× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,500.0 | 1,200.0 | 2.92× faster |
| 3D vector negation | pre-existing rows | 264.6 | 90.5 | 2.92× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,150.0 | 2,100.0 | 2.93× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,000.0 | 1,700.0 | 2.94× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,000.0 | 1,700.0 | 2.94× faster |
| Output reuse: clip | 8 × 3, float64 | 1,295.0 | 440.0 | 2.94× faster |
| 2D vector negation | pre-existing rows | 265.0 | 89.8 | 2.95× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,200.0 | 2,100.0 | 2.95× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,200.0 | 2,100.0 | 2.95× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,800.0 | 2,300.0 | 2.96× faster |
| squared distance | 1,024 elements | 1,411.7 | 477.3 | 2.96× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 950.0 | 320.0 | 2.97× faster |
| linspace: endpoint=False | 512 samples | 3,000.0 | 1,010.0 | 2.97× faster |
| eye | 32 × 32 | 1,048.0 | 351.5 | 2.98× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,330.0 | 780.0 | 2.99× faster |
| random.rand | 3 elements | 419.0 | 140.0 | 2.99× faster |
| variable-count repeat | 8 elements, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 900.0 | 300.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 600.0 | 200.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 500.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,200.0 | 2,400.0 | 3.00× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 300.0 | 3.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 300.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 200.0 | 3.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 200.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 555.2 | 184.8 | 3.00× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,430.0 | 4,450.0 | 3.02× faster |
| intp | scalar 3 | 226.5 | 75.0 | 3.02× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,250.0 | 2,400.0 | 3.02× faster |
| diag | 3 elements | 780.5 | 258.0 | 3.03× faster |
| 2D vector addition | indexed row, tuple as left operand | 552.5 | 182.5 | 3.03× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 552.2 | 182.3 | 3.03× faster |
| sort | 3 elements, non-monotonic | 597.5 | 197.0 | 3.03× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,070.0 | 1,340.0 | 3.04× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,610.0 | 530.0 | 3.04× faster |
| Output reuse: positive | 512 × 3, float64 | 790.0 | 260.0 | 3.04× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,585.0 | 4,470.0 | 3.04× faster |
| Arguments: var correction | 512 × 3, float64 | 13,590.0 | 4,470.0 | 3.04× faster |
| int64 | scalar 1,024 | 226.5 | 74.5 | 3.04× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,050.0 | 3.05× faster |
| intp | scalar 1,024 | 226.0 | 74.0 | 3.05× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 559.6 | 183.1 | 3.06× faster |
| int64 | scalar 3 | 228.0 | 74.5 | 3.06× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,420.0 | 790.0 | 3.06× faster |
| 2D vector addition | indexed row, tuple as right operand | 558.7 | 182.1 | 3.07× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 564.5 | 183.9 | 3.07× faster |
| Output reuse: equal | 8 × 3, float64 | 430.0 | 140.0 | 3.07× faster |
| Output reuse: less equal | 8 × 3, float64 | 430.0 | 140.0 | 3.07× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 454.9 | 147.7 | 3.08× faster |
| Arguments: index tuple | 512 × 3, float64 | 955.0 | 310.0 | 3.08× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| Array method: any | 3 elements | 772.5 | 249.5 | 3.10× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,100.0 | 1,000.0 | 3.10× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 578.8 | 186.6 | 3.10× faster |
| column stack | 3 elements | 1,316.5 | 424.0 | 3.10× faster |
| Output reuse: less | 8 × 3, float64 | 435.0 | 140.0 | 3.11× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,150.0 | 2,300.0 | 3.11× faster |
| matmul | 3 elements | 504.6 | 162.1 | 3.11× faster |
| Array method: astype | 1,024 elements | 662.4 | 212.5 | 3.12× faster |
| reshape | 3 elements | 484.0 | 155.0 | 3.12× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 579.1 | 185.4 | 3.12× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,390.0 | 765.0 | 3.12× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,250.0 | 2,000.0 | 3.12× faster |
| Output reuse: std | 512 × 3, float64 | 13,940.0 | 4,450.0 | 3.13× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 1,500.0 | 3.13× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 579.7 | 185.0 | 3.13× faster |
| eye | 2 × 2 | 765.5 | 244.0 | 3.14× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,680.0 | 1,490.0 | 3.14× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| Arguments: searchsorted right | 8 elements | 660.0 | 210.0 | 3.14× faster |
| Output reuse: not equal | 8 × 3, float64 | 440.0 | 140.0 | 3.14× faster |
| Output reuse: greater | 8 × 3, float64 | 440.0 | 140.0 | 3.14× faster |
| Output reuse: greater equal | 8 × 3, float64 | 440.0 | 140.0 | 3.14× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 584.9 | 184.8 | 3.17× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,940.0 | 610.0 | 3.18× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,940.0 | 610.0 | 3.18× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,100.0 | 3.18× faster |
| Arguments: take clip | 512 × 3, float64 | 3,730.0 | 1,170.0 | 3.19× faster |
| vstack | 1,024 elements | 1,994.5 | 625.0 | 3.19× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 830.0 | 260.0 | 3.19× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 500.0 | 3.20× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 500.0 | 3.20× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 500.0 | 3.20× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,570.0 | 490.0 | 3.20× faster |
| 3D vector addition | indexed row, tuple as right operand | 590.3 | 183.6 | 3.22× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 559.0 | 173.8 | 3.22× faster |
| Arguments: index tuple | 8 × 3, float64 | 965.0 | 300.0 | 3.22× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 3D vector addition | indexed row, tuple as left operand | 593.9 | 184.2 | 3.22× faster |
| operator.matmul | 1,024 elements | 930.5 | 288.0 | 3.23× faster |
| vstack | 3 elements | 1,401.5 | 433.5 | 3.23× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,410.0 | 1,360.0 | 3.24× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 650.0 | 200.0 | 3.25× faster |
| diff | 1,024 elements | 1,606.0 | 493.0 | 3.26× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 576.8 | 176.9 | 3.26× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 586.8 | 179.5 | 3.27× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,420.0 | 740.0 | 3.27× faster |
| Arguments: reshape copy | 8 × 3, float64 | 720.0 | 220.0 | 3.27× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,075.0 | 4,300.0 | 3.27× faster |
| empty like | 1,024 elements | 393.0 | 120.0 | 3.27× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,125.0 | 4,310.0 | 3.28× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,950.0 | 900.0 | 3.28× faster |
| Arguments: std correction | 512 × 3, float64 | 14,155.0 | 4,300.0 | 3.29× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 580.1 | 176.2 | 3.29× faster |
| Arguments: unique equal nan | 512 elements | 7,895.0 | 2,390.0 | 3.30× faster |
| Array protocol: iter | 3 int64 elements | 395.2 | 119.6 | 3.30× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,300.0 | 1,900.0 | 3.32× faster |
| determinant | 32 × 32 | 6,432.1 | 1,939.5 | 3.32× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,630.0 | 490.0 | 3.33× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 900.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,000.0 | 300.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,000.0 | 300.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 300.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,000.0 | 300.0 | 3.33× faster |
| array equal | 3 elements | 1,059.0 | 317.5 | 3.34× faster |
| linalg.det | 32 × 32 | 6,509.7 | 1,948.2 | 3.34× faster |
| 2D vector subtraction | existing row, tuple as right operand | 463.3 | 137.8 | 3.36× faster |
| cumprod | 1,024 elements | 4,275.8 | 1,271.0 | 3.36× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,750.0 | 520.0 | 3.37× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,750.0 | 520.0 | 3.37× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,050.0 | 1,200.0 | 3.38× faster |
| trace | 32 × 32 | 776.5 | 230.0 | 3.38× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,290.0 | 380.0 | 3.39× faster |
| broadcast arrays | 3 elements | 861.0 | 253.5 | 3.40× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,000.0 | 3.40× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,910.0 | 560.0 | 3.41× faster |
| trace | 1 × 3 | 751.5 | 220.0 | 3.42× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 465.4 | 136.1 | 3.42× faster |
| positive | 1,024 elements | 643.6 | 187.8 | 3.43× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,650.0 | 3,100.0 | 3.44× faster |
| broadcast arrays | 1,024 elements | 863.0 | 251.0 | 3.44× faster |
| outer | 1,024 elements | 8,568.0 | 2,488.5 | 3.44× faster |
| 2D vector subtraction | existing row, tuple as left operand | 474.8 | 137.8 | 3.45× faster |
| nonzero | 1,024 elements | 2,982.5 | 864.5 | 3.45× faster |
| diff | 3 elements | 1,336.5 | 386.0 | 3.46× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,680.0 | 485.0 | 3.46× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,900.0 | 1,700.0 | 3.47× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,400.0 | 690.0 | 3.48× faster |
| inner | 1,024 elements | 967.0 | 277.5 | 3.48× faster |
| 2D vector addition | existing row, tuple as left operand | 471.5 | 135.1 | 3.49× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,645.0 | 1,330.0 | 3.49× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D vector addition | existing row, tuple as right operand | 474.1 | 135.4 | 3.50× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 461.6 | 131.8 | 3.50× faster |
| Output reuse: mean | 512 × 3, float64 | 5,360.0 | 1,530.0 | 3.50× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 475.7 | 135.4 | 3.51× faster |
| 3D vector subtraction | existing row, tuple as left operand | 491.8 | 139.5 | 3.53× faster |
| dot | 1,024 elements | 849.4 | 240.2 | 3.54× faster |
| 3D vector subtraction | existing row, tuple as right operand | 495.5 | 140.0 | 3.54× faster |
| stack | 1,024 elements | 1,884.9 | 532.3 | 3.54× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,010.0 | 1,130.0 | 3.55× faster |
| integer divide | 3 elements, int64 | 566.8 | 159.6 | 3.55× faster |
| 3D vector addition | existing row, tuple as left operand | 484.8 | 136.4 | 3.55× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 450.0 | 3.56× faster |
| 3D vector addition | existing row, tuple as right operand | 487.0 | 136.8 | 3.56× faster |
| Output reuse: stack | 8 × 3, float64 | 1,640.0 | 460.0 | 3.57× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,110.0 | 1,990.0 | 3.57× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 489.6 | 137.0 | 3.57× faster |
| Output reuse: prod | 512 × 3, float64 | 3,850.0 | 1,075.0 | 3.58× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,750.0 | 3,000.0 | 3.58× faster |
| rollaxis | 1 × 3 | 531.0 | 148.0 | 3.59× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,100.0 | 1,700.0 | 3.59× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,000.0 | 3.60× faster |
| Arguments: astype dtype | 512 × 3, float64 | 900.0 | 250.0 | 3.60× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,250.0 | 1,180.0 | 3.60× faster |
| rollaxis | 16 × 64 | 533.5 | 148.0 | 3.60× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 497.2 | 137.9 | 3.61× faster |
| moveaxis | 16 × 64 | 1,737.0 | 481.0 | 3.61× faster |
| integer true divide | 3 elements, int64 | 576.1 | 159.4 | 3.61× faster |
| ravel multi index | 3 elements | 654.5 | 181.0 | 3.62× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 461.8 | 127.7 | 3.62× faster |
| all | 1,024 elements | 1,589.3 | 436.8 | 3.64× faster |
| moveaxis | 1 × 3 | 1,746.0 | 479.5 | 3.64× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 850.0 | 3.65× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 482.9 | 132.0 | 3.66× faster |
| take | 3 elements | 641.0 | 175.0 | 3.66× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,500.0 | 680.0 | 3.68× faster |
| flatnonzero | 1,024 elements | 3,377.0 | 917.0 | 3.68× faster |
| identity | 32 × 32 | 1,396.0 | 378.5 | 3.69× faster |
| integer operator.matmul | 3 elements, int64 | 501.8 | 135.4 | 3.71× faster |
| Output reuse: take | 512 × 3, float64 | 3,490.0 | 940.0 | 3.71× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 700.0 | 3.71× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 501.5 | 133.9 | 3.75× faster |
| distance | 1,024 elements | 1,924.5 | 513.8 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 750.0 | 200.0 | 3.75× faster |
| cross | 1,024 × 3 | 16,510.0 | 4,397.8 | 3.75× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,660.0 | 440.0 | 3.77× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,900.0 | 500.0 | 3.80× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,140.0 | 300.0 | 3.80× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,870.0 | 490.0 | 3.82× faster |
| squared length | 1,024 elements | 878.2 | 229.9 | 3.82× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,410.0 | 1,675.0 | 3.83× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,150.0 | 300.0 | 3.83× faster |
| rad2deg | 1,024 elements | 1,210.8 | 315.4 | 3.84× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,690.0 | 1,220.0 | 3.84× faster |
| degrees | 1,024 elements | 1,213.3 | 315.0 | 3.85× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| meshgrid | two 32-element vectors | 7,185.0 | 1,861.0 | 3.86× faster |
| flatnonzero | 3 elements | 804.5 | 208.0 | 3.87× faster |
| nansum | 1,024 elements, finite/NaN | 4,519.5 | 1,167.5 | 3.87× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,550.0 | 400.0 | 3.88× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,395.0 | 360.0 | 3.88× faster |
| identity | 2 × 2 | 1,085.0 | 278.5 | 3.90× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 860.0 | 220.0 | 3.91× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,595.0 | 1,430.0 | 3.91× faster |
| vecdot | 3 elements | 473.5 | 121.0 | 3.91× faster |
| ix  | 1,024 elements | 1,539.9 | 386.7 | 3.98× faster |
| Array protocol: repr | 1,024 int64 elements | 15,973.0 | 3,995.1 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 350.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 350.0 | 4.00× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,040.0 | 760.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| in-place bitwise and | 3 elements | 600.0 | 150.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 399.9 | 4.00× faster |
| unique: return index | 512 elements | 13,245.0 | 3,290.0 | 4.03× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,365.0 | 1,330.0 | 4.03× faster |
| Arguments: full like shape | 8 × 3, float64 | 890.0 | 220.0 | 4.05× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 810.0 | 200.0 | 4.05× faster |
| where | 3 elements | 523.1 | 128.8 | 4.06× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,870.0 | 460.0 | 4.07× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,550.0 | 380.0 | 4.08× faster |
| full like | 3 elements | 681.0 | 166.0 | 4.10× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,395.0 | 340.0 | 4.10× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,670.0 | 650.0 | 4.11× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,470.0 | 1,330.0 | 4.11× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,650.0 | 400.0 | 4.12× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,270.0 | 550.0 | 4.13× faster |
| stack | 3 elements | 1,400.1 | 338.9 | 4.13× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,190.0 | 530.0 | 4.13× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 750.0 | 4.13× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 580.0 | 140.0 | 4.14× faster |
| interp.unordered | 3 elements | 676.0 | 162.5 | 4.16× faster |
| integer operator.true divide | 3 elements, int64 | 583.2 | 140.0 | 4.17× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,770.0 | 1,140.0 | 4.18× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,850.0 | 440.0 | 4.20× faster |
| full | 3 elements | 528.0 | 125.5 | 4.21× faster |
| broadcast shapes | 1,024 elements | 869.5 | 206.0 | 4.22× faster |
| broadcast shapes | 3 elements | 874.5 | 207.0 | 4.22× faster |
| operator.matmul | 3 elements | 499.5 | 118.0 | 4.23× faster |
| interp.unordered | 1,024 elements | 44,802.0 | 10,575.0 | 4.24× faster |
| broadcast to | 1,024 elements | 1,564.0 | 368.5 | 4.24× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,700.0 | 400.0 | 4.25× faster |
| broadcast to | 3 elements | 1,566.0 | 367.5 | 4.26× faster |
| cumsum | 1,024 elements | 4,316.0 | 1,010.5 | 4.27× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| Arguments: ones like shape | 8 × 3, float64 | 900.0 | 210.0 | 4.29× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,160.0 | 270.0 | 4.30× faster |
| Array method: all | 3 elements | 676.7 | 156.9 | 4.31× faster |
| searchsorted | 3 elements | 637.0 | 147.0 | 4.33× faster |
| std | 1,024 elements | 6,115.0 | 1,405.5 | 4.35× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,050.0 | 700.0 | 4.36× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,840.0 | 420.0 | 4.38× faster |
| repeat | 3 elements | 613.5 | 140.0 | 4.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 500.0 | 4.40× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,200.0 | 500.0 | 4.40× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,550.0 | 350.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,550.0 | 350.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,220.0 | 500.0 | 4.44× faster |
| Array method: sum | 3 elements | 402.0 | 90.4 | 4.45× faster |
| Array method: mean | 1,024 elements | 1,630.5 | 364.5 | 4.47× faster |
| interp | 3 elements | 682.5 | 152.5 | 4.48× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 900.0 | 200.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 900.0 | 200.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 900.0 | 200.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 900.0 | 200.0 | 4.50× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 200.0 | 4.50× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,850.0 | 630.0 | 4.52× faster |
| hstack | 1,024 elements | 1,573.7 | 346.7 | 4.54× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,275.0 | 500.0 | 4.55× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,650.0 | 800.0 | 4.56× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,650.0 | 799.9 | 4.56× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,690.0 | 370.0 | 4.57× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 31,700.0 | 6,940.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 350.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 350.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,600.0 | 350.0 | 4.57× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| expand dims | 3 elements | 1,064.5 | 231.5 | 4.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,300.0 | 500.0 | 4.60× faster |
| ix  | 3 elements | 1,515.3 | 329.0 | 4.61× faster |
| expand dims | 1,024 elements | 1,063.0 | 230.5 | 4.61× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,710.0 | 370.0 | 4.62× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,510.0 | 6,805.0 | 4.63× faster |
| Array protocol: contains | 1,024 int64 elements | 1,203.7 | 259.2 | 4.64× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 450.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,500.0 | 750.0 | 4.67× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,500.0 | 750.0 | 4.67× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,840.0 | 5,910.0 | 4.71× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 550.0 | 4.73× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,850.0 | 600.0 | 4.75× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,900.0 | 400.0 | 4.75× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,900.0 | 400.0 | 4.75× faster |
| ravel multi index | 1,024 elements | 3,704.0 | 779.5 | 4.75× faster |
| argmin | 3 elements | 691.0 | 145.0 | 4.77× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,480.0 | 310.0 | 4.77× faster |
| fabs | 1,024 elements | 1,557.0 | 323.0 | 4.82× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,530.0 | 5,895.0 | 4.84× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,390.0 | 700.0 | 4.84× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 350.0 | 4.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,700.0 | 350.0 | 4.86× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,700.0 | 350.0 | 4.86× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,930.0 | 2,040.0 | 4.87× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,510.0 | 310.0 | 4.87× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,940.0 | 2,040.0 | 4.87× faster |
| argmax | 3 elements | 691.5 | 140.5 | 4.92× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 3,005.0 | 610.0 | 4.93× faster |
| Array method: any | 1,024 elements | 1,260.0 | 255.5 | 4.93× faster |
| 2D vector cross product | pre-existing rows | 347.6 | 70.2 | 4.95× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| sum | 1,024 elements | 1,107.6 | 219.4 | 5.05× faster |
| meshgrid | two 3-element vectors | 6,525.0 | 1,291.0 | 5.05× faster |
| inner | 3 elements | 539.0 | 106.5 | 5.06× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 750.0 | 5.07× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,550.0 | 500.0 | 5.10× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,745.0 | 5,210.0 | 5.13× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,705.0 | 5,190.0 | 5.15× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| around | 3 elements | 707.5 | 135.5 | 5.22× faster |
| argsort | 3 elements, non-monotonic | 802.0 | 153.5 | 5.22× faster |
| array | 1,024 elements | 20,982.0 | 4,011.3 | 5.23× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,360.0 | 450.0 | 5.24× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,150.0 | 600.0 | 5.25× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,075.0 | 5,150.0 | 5.26× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,085.0 | 5,145.0 | 5.26× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,390.0 | 450.0 | 5.31× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,885.0 | 4,670.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,990.0 | 560.0 | 5.34× faster |
| Output reuse: amax | 8 × 3, float64 | 1,285.0 | 240.0 | 5.35× faster |
| zeros like | 1,024 elements | 914.1 | 169.1 | 5.41× faster |
| Output reuse: radians | 512 × 3, float64 | 1,650.0 | 305.0 | 5.41× faster |
| Output reuse: amin | 8 × 3, float64 | 1,305.0 | 240.0 | 5.44× faster |
| Output reuse: logical and | 8 × 3, float64 | 980.0 | 180.0 | 5.44× faster |
| Output reuse: logical xor | 8 × 3, float64 | 980.0 | 180.0 | 5.44× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,200.0 | 400.0 | 5.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,650.0 | 300.0 | 5.50× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,570.0 | 4,630.0 | 5.52× faster |
| zeros like: dtype=int | 512 elements | 940.0 | 170.0 | 5.53× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,750.0 | 4,650.0 | 5.54× faster |
| zeros like: dtype=float | 512 elements | 950.0 | 170.0 | 5.59× faster |
| deg2rad | 1,024 elements | 1,211.7 | 216.5 | 5.60× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,600.0 | 1,000.0 | 5.60× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,025.0 | 4,465.0 | 5.60× faster |
| radians | 1,024 elements | 1,213.9 | 216.3 | 5.61× faster |
| argwhere | 1,024 elements | 4,033.1 | 713.5 | 5.65× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| Array method: mean | 3 elements | 1,414.0 | 247.0 | 5.72× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,300.0 | 400.0 | 5.75× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,450.0 | 600.0 | 5.75× faster |
| dot | 3 elements | 420.1 | 73.0 | 5.75× faster |
| zeros like: dtype=int | 8 elements | 810.0 | 140.0 | 5.79× faster |
| 2D vector dot product | pre-existing rows | 417.1 | 72.0 | 5.79× faster |
| 3D vector dot product | pre-existing rows | 421.4 | 72.5 | 5.81× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 550.0 | 5.82× faster |
| zeros like: dtype=bool | 8 elements | 820.0 | 140.0 | 5.86× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,370.0 | 570.0 | 5.91× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,550.0 | 600.0 | 5.92× faster |
| round | 3 elements | 627.4 | 106.0 | 5.92× faster |
| zeros like: dtype=bool | 512 elements | 860.0 | 145.0 | 5.93× faster |
| Output reuse: sum | 8 × 3, float64 | 1,190.0 | 200.0 | 5.95× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,685.0 | 450.0 | 5.97× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 250.0 | 6.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 550.0 | 6.00× faster |
| in-place bitwise or | 3 elements | 600.0 | 100.0 | 6.00× faster |
| in-place bitwise xor | 3 elements | 600.0 | 100.0 | 6.00× faster |
| in-place left shift | 3 elements | 600.0 | 100.0 | 6.00× faster |
| in-place right shift | 3 elements | 600.0 | 100.0 | 6.00× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,110.0 | 185.0 | 6.00× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,550.0 | 910.0 | 6.10× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,165.0 | 3,470.0 | 6.10× faster |
| zeros like: dtype=float | 8 elements | 800.0 | 130.0 | 6.15× faster |
| Output reuse: logical or | 8 × 3, float64 | 990.0 | 160.0 | 6.19× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,560.0 | 250.0 | 6.24× faster |
| Arguments: unique options | 512 elements | 20,800.0 | 3,310.0 | 6.28× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,550.0 | 400.0 | 6.38× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| Output reuse: prod | 8 × 3, float64 | 1,155.0 | 180.0 | 6.42× faster |
| ones like | 3 elements | 829.5 | 128.5 | 6.46× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,250.0 | 500.0 | 6.50× faster |
| Output reuse: isneginf | 8 × 3, float64 | 910.0 | 140.0 | 6.50× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,670.0 | 410.0 | 6.51× faster |
| Arguments: interp period | 8 elements | 6,110.0 | 930.0 | 6.57× faster |
| diagflat | 32 elements | 2,725.0 | 414.5 | 6.57× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,700.0 | 410.0 | 6.59× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,120.0 | 170.0 | 6.59× faster |
| random.uniform | 3 elements | 1,176.5 | 177.5 | 6.63× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,830.0 | 275.0 | 6.65× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 13,901.0 | 2,084.5 | 6.67× faster |
| ones | 3 elements | 598.3 | 89.2 | 6.71× faster |
| cumsum | 3 elements | 922.5 | 137.0 | 6.73× faster |
| unique: return index | 8 elements | 2,915.0 | 430.0 | 6.78× faster |
| prod | 3 elements | 933.0 | 135.0 | 6.91× faster |
| isneginf | 3 elements | 913.0 | 132.0 | 6.92× faster |
| mean | 1,024 elements | 1,899.5 | 273.0 | 6.96× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,260.0 | 180.0 | 7.00× faster |
| 3D vector squared length | pre-existing rows | 447.0 | 62.8 | 7.12× faster |
| squared length | 3 elements | 453.8 | 63.3 | 7.17× faster |
| Output reuse: any | 8 × 3, float64 | 1,220.0 | 170.0 | 7.18× faster |
| hstack | 3 elements | 1,031.0 | 143.3 | 7.19× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,250.0 | 1,700.0 | 7.21× faster |
| 2D vector squared length | pre-existing rows | 448.1 | 61.7 | 7.26× faster |
| linspace: dtype=int64 | 8 samples | 3,420.0 | 470.0 | 7.28× faster |
| tile | 1,024 elements | 2,286.5 | 313.5 | 7.29× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,200.0 | 300.0 | 7.33× faster |
| any | 3 elements | 1,212.5 | 164.0 | 7.39× faster |
| Output reuse: all | 8 × 3, float64 | 1,220.0 | 165.0 | 7.39× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 186,455.0 | 25,145.0 | 7.42× faster |
| clip | 3 elements | 1,237.1 | 166.1 | 7.45× faster |
| interp.periodic | 3 elements | 5,945.0 | 794.5 | 7.48× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| zeros like | 3 elements | 729.8 | 97.2 | 7.51× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,955.0 | 1,720.0 | 7.53× faster |
| diagflat | 3 elements | 2,387.5 | 314.5 | 7.59× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,645.0 | 1,660.0 | 7.62× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,200.0 | 1,600.0 | 7.62× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,620.0 | 1,650.0 | 7.65× faster |
| ptp | 3 elements | 1,481.0 | 191.0 | 7.75× faster |
| outer | 3 elements | 1,411.0 | 181.0 | 7.80× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,100.0 | 140.0 | 7.86× faster |
| cumprod | 3 elements | 832.3 | 105.1 | 7.92× faster |
| linspace: dtype=float64 | 8 samples | 3,000.0 | 375.0 | 8.00× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,120.0 | 140.0 | 8.00× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,200.0 | 150.0 | 8.00× faster |
| amin | 3 elements | 890.2 | 108.2 | 8.23× faster |
| amax | 3 elements | 894.8 | 108.0 | 8.29× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,000.0 | 120.0 | 8.33× faster |
| indices | 2 × 2 | 1,651.0 | 197.0 | 8.38× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,110.0 | 250.0 | 8.44× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,270.0 | 150.0 | 8.47× faster |
| isposinf | 3 elements | 1,130.5 | 133.5 | 8.47× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,360.0 | 160.0 | 8.50× faster |
| linspace: dtype=bool | 8 samples | 3,200.0 | 370.0 | 8.65× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| sum | 3 elements | 916.8 | 102.7 | 8.93× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 300.0 | 9.00× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,800.0 | 200.0 | 9.00× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,800.0 | 200.0 | 9.00× faster |
| Output reuse: any | 512 × 3, float64 | 4,320.0 | 470.0 | 9.19× faster |
| linspace: retstep=True | 8 samples | 2,770.0 | 300.0 | 9.23× faster |
| linspace: endpoint=False | 8 samples | 2,560.0 | 270.0 | 9.48× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,900.0 | 200.0 | 9.50× faster |
| squared distance | 3 elements | 718.5 | 75.2 | 9.55× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,700.0 | 700.0 | 9.57× faster |
| linspace | 1,024 elements | 3,433.6 | 354.5 | 9.69× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,800.0 | 700.0 | 9.71× faster |
| roll | 1,024 elements | 4,275.5 | 439.5 | 9.73× faster |
| 3D vector squared distance | pre-existing rows | 730.5 | 74.8 | 9.77× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,850.0 | 700.0 | 9.79× faster |
| Output reuse: all | 512 × 3, float64 | 4,655.0 | 470.0 | 9.90× faster |
| 2D vector squared distance | pre-existing rows | 717.2 | 72.0 | 9.96× faster |
| distance | 3 elements | 1,145.9 | 113.7 | 10.08× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,400.0 | 235.0 | 10.21× faster |
| any | 1,024 elements | 1,678.0 | 164.0 | 10.23× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,190.0 | 800.0 | 10.24× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,200.0 | 700.0 | 10.29× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,200.0 | 700.0 | 10.29× faster |
| nansum | 3 elements, finite/NaN | 2,410.0 | 234.0 | 10.30× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,370.0 | 230.0 | 10.30× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,700.0 | 650.0 | 10.31× faster |
| 3D vector distance | pre-existing rows | 1,168.4 | 113.2 | 10.32× faster |
| all | 3 elements | 1,104.4 | 106.0 | 10.42× faster |
| 2D vector distance | pre-existing rows | 1,159.8 | 111.3 | 10.42× faster |
| random.randint | 3 elements | 2,485.0 | 237.5 | 10.46× faster |
| 2D vector length (norm) | pre-existing rows | 830.8 | 78.9 | 10.53× faster |
| linalg.norm | 3 elements | 846.6 | 80.0 | 10.58× faster |
| 3D vector length (norm) | pre-existing rows | 854.9 | 79.8 | 10.71× faster |
| mean | 3 elements | 1,673.5 | 155.5 | 10.76× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,830.0 | 170.0 | 10.76× faster |
| determinant | 3 × 3 | 1,473.8 | 136.3 | 10.81× faster |
| linalg.det | 3 × 3 | 1,510.4 | 135.9 | 11.11× faster |
| Output reuse: mean | 8 × 3, float64 | 2,345.0 | 200.0 | 11.72× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,150.0 | 600.0 | 11.92× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,200.0 | 600.0 | 12.00× faster |
| tile | 3 elements | 1,791.5 | 143.0 | 12.53× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,400.0 | 500.0 | 12.80× faster |
| Output reuse: var | 8 × 3, float64 | 5,540.0 | 430.0 | 12.88× faster |
| unique: return counts | 8 elements | 5,030.0 | 390.0 | 12.90× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,700.0 | 130.0 | 13.08× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,600.0 | 500.0 | 13.20× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,650.0 | 500.0 | 13.30× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,700.1 | 500.0 | 13.40× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,690.0 | 640.0 | 13.58× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,800.0 | 500.0 | 13.60× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,850.0 | 500.0 | 13.70× faster |
| argwhere | 3 elements | 1,439.6 | 104.9 | 13.72× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,060.0 | 150.0 | 13.73× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,750.0 | 200.0 | 13.75× faster |
| nanmax | 3 elements, finite/NaN | 1,705.0 | 121.0 | 14.09× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,050.0 | 500.0 | 14.10× faster |
| 3D vector normalization | pre-existing rows | 1,328.1 | 94.0 | 14.13× faster |
| normalize | 3 elements | 1,364.5 | 95.8 | 14.24× faster |
| Output reuse: std | 8 × 3, float64 | 5,840.0 | 410.0 | 14.24× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,550.0 | 530.0 | 14.25× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,750.0 | 400.0 | 14.38× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,750.0 | 400.0 | 14.38× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,200.0 | 500.0 | 14.40× faster |
| 2D vector normalization | pre-existing rows | 1,329.6 | 91.5 | 14.53× faster |
| nanmin | 3 elements, finite/NaN | 1,732.5 | 118.0 | 14.68× faster |
| unique: axis=0, return counts | 512 × 2 | 136,450.0 | 9,245.0 | 14.76× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,000.0 | 400.0 | 15.00× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,560.0 | 170.0 | 15.06× faster |
| linspace | 3 elements | 2,686.6 | 176.4 | 15.23× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 400.0 | 15.25× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,250.0 | 400.0 | 15.62× faster |
| Arguments: unique equal nan | 8 elements | 4,855.0 | 310.0 | 15.66× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,400.0 | 400.0 | 16.00× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 400.0 | 16.00× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,450.0 | 400.0 | 16.12× faster |
| unique: axis=0, return index | 512 × 2 | 145,405.0 | 8,930.0 | 16.28× faster |
| Arguments: unique options | 8 elements | 8,685.0 | 530.0 | 16.39× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 153,375.0 | 9,330.0 | 16.44× faster |
| Array protocol: contains | 3 int64 elements | 982.2 | 59.6 | 16.48× faster |
| roll | 3 elements | 4,530.5 | 266.5 | 17.00× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,790.0 | 320.0 | 18.09× faster |
| Arguments: var correction | 8 × 3, float64 | 5,660.0 | 310.0 | 18.26× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,600.0 | 300.0 | 18.67× faster |
| Arguments: std correction | 8 × 3, float64 | 5,975.0 | 300.0 | 19.92× faster |
| Arguments: std ddof | 8 × 3, float64 | 6,060.0 | 300.0 | 20.20× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,945.0 | 290.0 | 20.50× faster |
| std | 3 elements | 5,209.5 | 204.5 | 25.47× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,645.0 | 680.0 | 25.95× faster |
| unique | 3 elements | 5,000.0 | 189.3 | 26.41× faster |
| isclose | 3 elements | 8,534.5 | 271.5 | 31.43× faster |
| unique: axis=0, return index | 8 × 2 | 14,530.0 | 420.0 | 34.60× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 20,100.0 | 555.0 | 36.22× faster |
| unique: axis=0, return counts | 8 × 2 | 16,340.0 | 410.0 | 39.85× faster |
| allclose | 3 elements | 9,450.5 | 182.5 | 51.78× faster |
| 3D vector cross product | pre-existing rows | 10,108.0 | 98.7 | 102.41× faster |
| cross | 3 elements | 10,170.0 | 98.8 | 102.94× faster |
| Array protocol: repr | 3 int64 elements | 11,407.5 | 86.1 | 132.49× faster |
| coplanar | 4 points | 12,750.5 | 66.0 | 193.19× faster |
| coplanar | 1,024 points | 800,021.5 | 989.0 | 808.92× faster |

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
