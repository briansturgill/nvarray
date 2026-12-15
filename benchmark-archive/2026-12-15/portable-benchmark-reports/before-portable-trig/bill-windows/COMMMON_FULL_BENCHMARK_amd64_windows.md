# nvarray common-path full benchmark (amd64, windows)

**2026-12-15 12:49 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1873/1997**
Median nvarray vs NumPy: **2.50× faster** · Average nvarray vs NumPy: **4.48× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 845.0 | 3,205.0 | 3.79× slower |
| Output reuse: floor **NumPy wins** | 512 × 3, float64 | 820.0 | 3,065.0 | 3.74× slower |
| Output reuse: ceil **NumPy wins** | 512 × 3, float64 | 820.0 | 3,060.0 | 3.73× slower |
| argmin **NumPy wins** | 1,024 elements | 1,353.5 | 5,024.5 | 3.71× slower |
| maximum **NumPy wins** | 1,024 elements | 825.3 | 2,981.8 | 3.61× slower |
| minimum **NumPy wins** | 1,024 elements | 826.0 | 2,970.4 | 3.60× slower |
| Output reuse: maximum **NumPy wins** | 512 × 3, float64 | 1,440.0 | 4,660.0 | 3.24× slower |
| Output reuse: minimum **NumPy wins** | 512 × 3, float64 | 1,440.0 | 4,580.0 | 3.18× slower |
| ceil **NumPy wins** | 1,024 elements | 754.5 | 2,190.1 | 2.90× slower |
| trunc **NumPy wins** | 1,024 elements | 801.5 | 2,290.5 | 2.86× slower |
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 830.0 | 2,370.0 | 2.86× slower |
| fmin **NumPy wins** | 1,024 elements | 979.0 | 2,645.5 | 2.70× slower |
| fmax **NumPy wins** | 1,024 elements | 1,036.0 | 2,758.5 | 2.66× slower |
| argmax **NumPy wins** | 1,024 elements | 1,355.0 | 3,513.0 | 2.59× slower |
| fmin.different **NumPy wins** | 1,024 elements | 927.5 | 2,376.5 | 2.56× slower |
| floor **NumPy wins** | 1,024 elements | 759.4 | 1,696.1 | 2.23× slower |
| rint **NumPy wins** | 1,024 elements | 842.0 | 1,824.0 | 2.17× slower |
| 2D function addition with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 2,100.0 | 4,500.0 | 2.14× slower |
| Output reuse: fmin **NumPy wins** | 512 × 3, float64 | 1,430.0 | 3,020.0 | 2.11× slower |
| 2D operator addition with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 2,200.0 | 4,600.0 | 2.09× slower |
| Output reuse: sign **NumPy wins** | 512 × 3, float64 | 1,530.0 | 3,150.0 | 2.06× slower |
| Output reuse: fmax **NumPy wins** | 512 × 3, float64 | 1,520.0 | 3,020.0 | 1.99× slower |
| Output reuse: isnan **NumPy wins** | 512 × 3, float64 | 680.0 | 1,310.0 | 1.93× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 14,400.0 | 27,000.0 | 1.88× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 14,350.0 | 26,000.0 | 1.81× slower |
| Output reuse: isfinite **NumPy wins** | 512 × 3, float64 | 730.0 | 1,320.0 | 1.81× slower |
| Output reuse: round **NumPy wins** | 512 × 3, float64 | 1,610.0 | 2,880.0 | 1.79× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 2,966.8 | 5,140.6 | 1.73× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 1,650.0 | 2,740.0 | 1.66× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 1,660.0 | 2,740.0 | 1.65× slower |
| 2D cos finite-domain **NumPy wins** | 48 × 64, float64, reversed | 11,100.0 | 18,200.0 | 1.64× slower |
| 2D cos finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 10,400.0 | 16,900.0 | 1.62× slower |
| 2D function less-than with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 2,200.0 | 3,500.0 | 1.59× slower |
| 2D sin finite-domain **NumPy wins** | 48 × 64, float64, reversed | 12,500.0 | 19,550.0 | 1.56× slower |
| 2D sin finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 11,100.0 | 17,300.0 | 1.56× slower |
| Output reuse: cos **NumPy wins** | 512 × 3, float64 | 4,540.0 | 6,990.0 | 1.54× slower |
| Array method: max **NumPy wins** | 1,024 elements | 889.4 | 1,351.5 | 1.52× slower |
| Output reuse: clip **NumPy wins** | 512 × 3, float64 | 2,730.0 | 4,090.0 | 1.50× slower |
| searchsorted **NumPy wins** | 1,024 elements | 16,209.5 | 24,052.5 | 1.48× slower |
| 2D operator less-than with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 2,300.0 | 3,350.0 | 1.46× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 730.0 | 1,060.0 | 1.45× slower |
| Array method: min **NumPy wins** | 1,024 elements | 899.2 | 1,304.0 | 1.45× slower |
| Output reuse: sin **NumPy wins** | 512 × 3, float64 | 5,050.0 | 7,310.0 | 1.45× slower |
| Output reuse: sqrt **NumPy wins** | 512 × 3, float64 | 1,650.0 | 2,380.0 | 1.44× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 3,751.9 | 5,129.7 | 1.37× slower |
| logical xor **NumPy wins** | 1,024 elements | 2,136.3 | 2,876.1 | 1.35× slower |
| Output reuse: signbit **NumPy wins** | 512 × 3, float64 | 660.0 | 880.0 | 1.33× slower |
| in-place mod **NumPy wins** | 1,024 elements | 10,300.0 | 13,700.0 | 1.33× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 23,000.0 | 30,450.0 | 1.32× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,100.0 | 6,700.0 | 1.31× slower |
| sign **NumPy wins** | 1,024 elements | 1,522.5 | 1,969.8 | 1.29× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,000.0 | 6,400.0 | 1.28× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,350.0 | 6,800.0 | 1.27× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,340.0 | 1,700.0 | 1.27× slower |
| log1p **NumPy wins** | 1,024 elements | 7,921.5 | 10,031.0 | 1.27× slower |
| Output reuse: arctan **NumPy wins** | 512 × 3, float64 | 8,035.0 | 9,990.0 | 1.24× slower |
| not equal **NumPy wins** | 1,024 elements | 702.3 | 869.9 | 1.24× slower |
| sqrt **NumPy wins** | 1,024 elements | 1,150.1 | 1,422.7 | 1.24× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,400.0 | 5,400.0 | 1.23× slower |
| Output reuse: tan **NumPy wins** | 512 × 3, float64 | 6,390.0 | 7,830.0 | 1.23× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,250.0 | 5,200.0 | 1.22× slower |
| 2D tan finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 900.0 | 1,100.0 | 1.22× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,100.0 | 5,000.0 | 1.22× slower |
| Output reuse: log1p **NumPy wins** | 512 × 3, float64 | 10,080.0 | 12,225.0 | 1.21× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,300.0 | 6,400.0 | 1.21× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,200.0 | 5,000.0 | 1.19× slower |
| Output reuse: arcsin **NumPy wins** | 512 × 3, float64 | 9,745.0 | 11,595.0 | 1.19× slower |
| equal **NumPy wins** | 1,024 elements | 716.6 | 844.1 | 1.18× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 20,800.0 | 24,300.0 | 1.17× slower |
| sin **NumPy wins** | 1,024 elements | 4,239.9 | 4,807.2 | 1.13× slower |
| sort **NumPy wins** | 1,024 elements, non-monotonic, repeated | 22,219.0 | 25,103.0 | 1.13× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 21,000.0 | 23,600.0 | 1.12× slower |
| integer mod **NumPy wins** | 1,024 elements, int64 | 8,024.4 | 8,945.1 | 1.11× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,500.0 | 3,900.0 | 1.11× slower |
| integer operator.remainder **NumPy wins** | 1,024 elements, int64 | 8,015.0 | 8,921.7 | 1.11× slower |
| integer remainder **NumPy wins** | 1,024 elements, int64 | 8,029.8 | 8,933.6 | 1.11× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 4,200.0 | 1.11× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,100.0 | 6,700.0 | 1.10× slower |
| Output reuse: arctan2 **NumPy wins** | 512 × 3, float64 | 19,790.0 | 21,730.0 | 1.10× slower |
| true divide **NumPy wins** | 1,024 elements | 965.2 | 1,056.7 | 1.09× slower |
| Output reuse: arccos **NumPy wins** | 512 × 3, float64 | 9,230.0 | 10,025.0 | 1.09× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 20,100.0 | 21,750.0 | 1.08× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 21,590.0 | 23,360.0 | 1.08× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 3,700.0 | 4,000.0 | 1.08× slower |
| log **NumPy wins** | 1,024 elements | 5,880.5 | 6,355.5 | 1.08× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,000.0 | 5,400.0 | 1.08× slower |
| cos **NumPy wins** | 1,024 elements | 4,475.4 | 4,833.2 | 1.08× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,950.0 | 6,400.0 | 1.08× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 22,050.0 | 23,600.0 | 1.07× slower |
| round.decimals **NumPy wins** | 1,024 elements | 3,937.5 | 4,211.0 | 1.07× slower |
| sqrt out **NumPy wins** | 512 elements | 870.0 | 930.0 | 1.07× slower |
| log10 **NumPy wins** | 1,024 elements | 6,178.5 | 6,584.0 | 1.07× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 22,100.0 | 23,500.0 | 1.06× slower |
| Arguments: divmod partial out **NumPy wins** | 512 × 3, float64 | 18,325.0 | 19,335.0 | 1.06× slower |
| sum method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 78,930.0 | 83,140.0 | 1.05× slower |
| divide **NumPy wins** | 1,024 elements | 1,024.9 | 1,079.3 | 1.05× slower |
| asarray **NumPy wins** | 3 elements | 94.5 | 99.5 | 1.05× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,800.0 | 4,000.0 | 1.05× slower |
| random.rand **NumPy wins** | 1,024 elements | 7,105.5 | 7,462.5 | 1.05× slower |
| logical or **NumPy wins** | 1,024 elements | 1,572.3 | 1,650.6 | 1.05× slower |
| 2D mean reduction **NumPy wins** | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,800.0 | 10,200.0 | 1.04× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, reversed | 20,800.0 | 21,600.0 | 1.04× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,300.0 | 5,500.0 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 94.5 | 98.0 | 1.04× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,200.0 | 6,400.0 | 1.03× slower |
| 2D prod reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,500.0 | 3,600.0 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 93.0 | 95.5 | 1.03× slower |
| around **NumPy wins** | 1,024 elements | 1,564.5 | 1,601.5 | 1.02× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,000.0 | 5,100.0 | 1.02× slower |
| Output reuse: logical xor **NumPy wins** | 512 × 3, float64 | 3,140.0 | 3,200.0 | 1.02× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,400.0 | 6,500.0 | 1.02× slower |
| arcsin **NumPy wins** | 1,024 elements | 7,004.0 | 7,108.0 | 1.01× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 56.2 | 57.0 | 1.01× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 23,820.0 | 24,105.0 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 94.5 | 95.5 | 1.01× slower |
| Output reuse: not equal **NumPy wins** | 512 × 3, float64 | 920.0 | 925.0 | 1.01× slower |
| round **NumPy wins** | 1,024 elements | 1,562.8 | 1,571.0 | 1.01× slower |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 3,700.0 | same speed |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,300.0 | 9,300.0 | same speed |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,100.0 | 5,100.0 | same speed |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 800.0 | 800.0 | same speed |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 800.0 | same speed |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,200.0 | same speed |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,800.0 | 3,800.0 | same speed |
| Output reuse: log | 512 × 3, float64 | 8,385.0 | 8,370.0 | 1.00× faster |
| Array protocol: len | 1,024 int64 elements | 56.9 | 56.7 | 1.00× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,720.0 | 4,700.0 | 1.00× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 81,240.0 | 80,720.0 | 1.01× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,490.0 | 1,470.0 | 1.01× faster |
| Output reuse: equal | 512 × 3, float64 | 940.0 | 925.0 | 1.02× faster |
| logical and | 1,024 elements | 1,605.3 | 1,571.8 | 1.02× faster |
| Arguments: transpose axes | 512 × 3, float64 | 580.0 | 565.0 | 1.03× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,550.0 | 3,450.0 | 1.03× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,710.0 | 1,660.0 | 1.03× faster |
| interp | 1,024 elements | 8,381.0 | 8,117.5 | 1.03× faster |
| Array method: tobytes | 3 elements | 103.9 | 100.6 | 1.03× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 18,500.0 | 17,900.0 | 1.03× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,700.0 | 8,400.0 | 1.04× faster |
| Arguments: array copy | 512 × 3, float64 | 145.0 | 140.0 | 1.04× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 20,550.0 | 19,800.0 | 1.04× faster |
| around.decimals | 1,024 elements | 3,906.5 | 3,756.0 | 1.04× faster |
| Output reuse: log10 | 512 × 3, float64 | 8,640.0 | 8,300.0 | 1.04× faster |
| arctan | 1,024 elements | 7,795.5 | 7,483.0 | 1.04× faster |
| Output reuse: less | 512 × 3, float64 | 940.0 | 900.0 | 1.04× faster |
| Output reuse: greater | 512 × 3, float64 | 940.0 | 900.0 | 1.04× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 20,150.0 | 19,100.0 | 1.05× faster |
| isnan | 1,024 elements | 993.0 | 937.5 | 1.06× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 20,500.0 | 19,300.0 | 1.06× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 20,950.0 | 19,700.0 | 1.06× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,300.0 | 8,700.0 | 1.07× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,200.0 | 4,850.0 | 1.07× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,200.0 | 3,900.0 | 1.08× faster |
| Arguments: asarray copy | 512 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| hypot | 1,024 elements | 5,329.3 | 4,948.4 | 1.08× faster |
| divmod | 1,024 elements | 14,059.0 | 13,027.5 | 1.08× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 21,000.0 | 19,400.0 | 1.08× faster |
| isfinite | 1,024 elements | 1,061.5 | 975.5 | 1.09× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 20,700.0 | 19,000.0 | 1.09× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,325.0 | 3,050.0 | 1.09× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 20,900.0 | 19,100.0 | 1.09× faster |
| greater | 1,024 elements | 702.1 | 641.4 | 1.09× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 16,800.0 | 15,300.0 | 1.10× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,700.0 | 18,800.0 | 1.10× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 19,850.0 | 18,000.0 | 1.10× faster |
| Array method: tolist | 3 elements | 138.9 | 125.5 | 1.11× faster |
| less | 1,024 elements | 708.0 | 639.3 | 1.11× faster |
| ptp | 1,024 elements | 2,946.0 | 2,660.0 | 1.11× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 26,485.0 | 23,745.5 | 1.12× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 84,415.0 | 75,660.0 | 1.12× faster |
| Array method: tobytes | 1,024 elements | 260.5 | 232.7 | 1.12× faster |
| Output reuse: power | 512 × 3, float64 | 26,780.0 | 23,920.0 | 1.12× faster |
| logical not | 1,024 elements | 1,194.2 | 1,064.7 | 1.12× faster |
| Array protocol: reversed | 3 int64 elements | 350.1 | 312.0 | 1.12× faster |
| integer divmod | 1,024 elements, int64 | 9,120.3 | 8,127.0 | 1.12× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 88,551.5 | 78,746.0 | 1.12× faster |
| operator.divmod | 1,024 elements | 9,135.1 | 8,122.4 | 1.12× faster |
| sinh | 1,024 elements | 9,546.0 | 8,484.0 | 1.13× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 85,000.0 | 75,460.0 | 1.13× faster |
| integer equal | 1,024 elements, int64 | 745.0 | 660.9 | 1.13× faster |
| Output reuse: less equal | 512 × 3, float64 | 915.0 | 810.0 | 1.13× faster |
| sin out | 512 elements | 3,210.0 | 2,840.0 | 1.13× faster |
| arctan2 | 1,024 elements | 13,562.0 | 11,929.0 | 1.14× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 21,400.0 | 18,800.0 | 1.14× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,100.0 | 3,600.0 | 1.14× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 4,300.0 | 1.14× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 20,200.0 | 17,700.0 | 1.14× faster |
| Output reuse: greater equal | 512 × 3, float64 | 925.0 | 810.0 | 1.14× faster |
| Output reuse: hypot | 512 × 3, float64 | 7,560.0 | 6,620.0 | 1.14× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,600.0 | 18,900.0 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 75,913.5 | 66,349.0 | 1.14× faster |
| vecdot | 1,024 elements | 1,081.5 | 941.0 | 1.15× faster |
| Arguments: astype copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,770.0 | 3,260.0 | 1.16× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 950.0 | 1.16× faster |
| floor divide | 1,024 elements | 14,882.5 | 12,794.0 | 1.16× faster |
| integer not equal | 1,024 elements, int64 | 771.8 | 662.3 | 1.17× faster |
| left shift | 1,024 elements | 1,699.5 | 1,435.9 | 1.18× faster |
| Array method: tolist | 1,024 elements | 16,946.5 | 14,296.0 | 1.19× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 68,878.0 | 57,957.0 | 1.19× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 18,500.0 | 15,500.0 | 1.19× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,900.0 | 4,100.0 | 1.20× faster |
| Output reuse: exp | 512 × 3, float64 | 7,790.0 | 6,510.0 | 1.20× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| random.uniform | 1,024 elements | 9,098.0 | 7,552.5 | 1.20× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 55,523.5 | 46,086.5 | 1.20× faster |
| Array method: transpose | 1,024 elements | 248.0 | 205.5 | 1.21× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,950.0 | 4,100.0 | 1.21× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,915.0 | 2,410.0 | 1.21× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,050.0 | 5,000.0 | 1.21× faster |
| amin | 1,024 elements | 1,615.5 | 1,331.5 | 1.21× faster |
| integer less | 1,024 elements, int64 | 803.3 | 661.5 | 1.21× faster |
| integer greater equal | 1,024 elements, int64 | 804.5 | 660.3 | 1.22× faster |
| Array method: tolist.rows | 3 × 3 float64 | 206.0 | 169.0 | 1.22× faster |
| integer less equal | 1,024 elements, int64 | 806.5 | 661.5 | 1.22× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,600.0 | 17,700.0 | 1.22× faster |
| integer greater | 1,024 elements, int64 | 844.7 | 691.8 | 1.22× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| right shift | 1,024 elements | 2,037.4 | 1,658.6 | 1.23× faster |
| exp | 1,024 elements | 6,179.5 | 5,029.0 | 1.23× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 3,900.0 | 1.23× faster |
| vector norm: ord=3, axis=0 | 512 elements | 13,995.0 | 11,360.0 | 1.23× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,900.0 | 17,750.0 | 1.23× faster |
| less equal | 1,024 elements | 739.4 | 598.8 | 1.23× faster |
| amax | 1,024 elements | 1,550.2 | 1,254.2 | 1.24× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,400.0 | 18,100.0 | 1.24× faster |
| Array method: transpose | 3 elements | 250.5 | 202.0 | 1.24× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,600.0 | 2,900.0 | 1.24× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,600.0 | 2,900.0 | 1.24× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 5,100.0 | 4,100.0 | 1.24× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,000.0 | 4,000.0 | 1.25× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,900.0 | 7,100.0 | 1.25× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,200.0 | 17,700.0 | 1.25× faster |
| tan | 1,024 elements | 6,332.8 | 5,046.3 | 1.25× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,900.0 | 3,900.0 | 1.26× faster |
| arccos | 1,024 elements | 6,856.2 | 5,447.6 | 1.26× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,800.0 | 4,600.0 | 1.26× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,100.0 | 3,250.0 | 1.26× faster |
| Output reuse: argmin | 512 × 3, float64 | 6,010.0 | 4,760.0 | 1.26× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 14,360.0 | 11,365.0 | 1.26× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,700.0 | 5,300.0 | 1.26× faster |
| operator.right shift | 1,024 elements | 2,094.1 | 1,655.1 | 1.27× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,200.0 | 4,900.0 | 1.27× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,700.0 | 4,500.0 | 1.27× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,450.0 | 17,700.0 | 1.27× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,450.0 | 16,900.0 | 1.27× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,550.0 | 7,500.0 | 1.27× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 21,300.0 | 16,700.0 | 1.28× faster |
| operator.left shift | 1,024 elements | 1,697.7 | 1,328.8 | 1.28× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 9,600.0 | 7,500.0 | 1.28× faster |
| expm1 | 1,024 elements | 6,612.0 | 5,163.5 | 1.28× faster |
| integer operator.not equal | 1,024 elements, int64 | 827.6 | 644.0 | 1.29× faster |
| Arguments: array copy | 8 × 3, float64 | 180.0 | 140.0 | 1.29× faster |
| clip | 1,024 elements | 2,724.0 | 2,118.5 | 1.29× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,400.0 | 17,350.0 | 1.29× faster |
| pow | 1,024 elements | 18,251.0 | 14,133.0 | 1.29× faster |
| power | 1,024 elements | 18,252.0 | 14,128.5 | 1.29× faster |
| isinf | 1,024 elements | 1,066.0 | 825.0 | 1.29× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,900.0 | 17,700.0 | 1.29× faster |
| Output reuse: expm1 | 512 × 3, float64 | 9,600.0 | 7,405.0 | 1.30× faster |
| integer operator.equal | 1,024 elements, int64 | 835.4 | 643.3 | 1.30× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,600.0 | 2,000.0 | 1.30× faster |
| Output reuse: sinh | 512 × 3, float64 | 12,480.0 | 9,570.0 | 1.30× faster |
| greater equal | 1,024 elements | 724.7 | 555.5 | 1.30× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,050.0 | 3,100.0 | 1.31× faster |
| bincount | 1,024 elements | 1,594.5 | 1,220.0 | 1.31× faster |
| Arguments: asarray copy | 8 × 3, float64 | 170.0 | 130.0 | 1.31× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,200.0 | 3,200.0 | 1.31× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 3,200.0 | 1.31× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,550.0 | 1,180.0 | 1.31× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 9,800.0 | 7,450.0 | 1.32× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 5,400.0 | 4,100.0 | 1.32× faster |
| integer operator.less | 1,024 elements, int64 | 854.2 | 644.0 | 1.33× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,390.0 | 4,815.0 | 1.33× faster |
| integer operator.greater equal | 1,024 elements, int64 | 946.6 | 711.5 | 1.33× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,000.0 | 7,500.0 | 1.33× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,800.0 | 5,100.0 | 1.33× faster |
| Output reuse: log1p | 8 × 3, float64 | 550.0 | 410.0 | 1.34× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 3,070.0 | 2,280.0 | 1.35× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,590.0 | 1,180.0 | 1.35× faster |
| count nonzero | 1,024 elements | 1,132.5 | 837.0 | 1.35× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,400.0 | 3,250.0 | 1.35× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 29,875.0 | 22,055.0 | 1.35× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,350.0 | 3,200.0 | 1.36× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,950.0 | 7,300.0 | 1.36× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,500.0 | 1,100.0 | 1.36× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 21,200.0 | 15,500.0 | 1.37× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,800.0 | 3,500.0 | 1.37× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,800.0 | 3,500.0 | 1.37× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,200.0 | 12,500.0 | 1.38× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 169.0 | 122.5 | 1.38× faster |
| integer operator.less equal | 1,024 elements, int64 | 887.7 | 643.4 | 1.38× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,240.0 | 4,520.0 | 1.38× faster |
| Array method: reshape | 1,024 elements | 210.7 | 152.5 | 1.38× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,600.0 | 1,150.0 | 1.39× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 24,300.0 | 17,450.0 | 1.39× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,900.0 | 2,800.0 | 1.39× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,500.0 | 12,550.0 | 1.39× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,300.0 | 3,800.0 | 1.39× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,700.0 | 13,400.0 | 1.40× faster |
| copysign | 1,024 elements | 3,006.0 | 2,154.0 | 1.40× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,455.0 | 3,190.0 | 1.40× faster |
| integer negative | 1,024 elements, int64 | 664.9 | 475.2 | 1.40× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 27,800.0 | 19,800.0 | 1.40× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,200.0 | 3,700.0 | 1.41× faster |
| signbit | 3 elements | 564.5 | 401.5 | 1.41× faster |
| integer operator.greater | 1,024 elements, int64 | 948.0 | 674.2 | 1.41× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,100.0 | 12,850.0 | 1.41× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 24,800.0 | 17,600.0 | 1.41× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,700.0 | 13,900.0 | 1.42× faster |
| linspace: array endpoints, axis=1 | 512 samples | 26,735.0 | 18,810.0 | 1.42× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,550.0 | 3,900.0 | 1.42× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,550.0 | 4,600.0 | 1.42× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,000.0 | 6,300.0 | 1.43× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,300.0 | 6,500.0 | 1.43× faster |
| Output reuse: log10 | 8 × 3, float64 | 530.0 | 370.0 | 1.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,300.0 | 1,600.0 | 1.44× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,050.0 | 4,900.0 | 1.44× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 28,500.0 | 19,800.0 | 1.44× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,400.0 | 3,750.0 | 1.44× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,600.0 | 2,500.0 | 1.44× faster |
| isscalar | 1,024 elements | 693.0 | 480.0 | 1.44× faster |
| Output reuse: log | 8 × 3, float64 | 520.0 | 360.0 | 1.44× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,050.0 | 2,800.0 | 1.45× faster |
| float64 | scalar 3 | 150.0 | 103.0 | 1.46× faster |
| fromiter | 1,024 elements | 17,659.0 | 12,119.5 | 1.46× faster |
| Output reuse: tan | 8 × 3, float64 | 510.0 | 350.0 | 1.46× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,550.0 | 13,400.0 | 1.46× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,900.0 | 3,350.0 | 1.46× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,155.3 | 788.0 | 1.47× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,500.0 | 3,750.0 | 1.47× faster |
| Output reuse: sin | 8 × 3, float64 | 470.0 | 320.0 | 1.47× faster |
| Output reuse: cos | 8 × 3, float64 | 470.0 | 320.0 | 1.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,500.0 | 1,700.0 | 1.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,500.0 | 1,700.0 | 1.47× faster |
| in-place floor divide | 1,024 elements | 2,500.0 | 1,700.0 | 1.47× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,200.0 | 13,700.0 | 1.47× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,200.0 | 13,600.0 | 1.49× faster |
| random.randint | 1,024 elements | 12,069.5 | 8,120.5 | 1.49× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,350.0 | 4,250.0 | 1.49× faster |
| float64 | scalar 1,024 | 163.0 | 109.0 | 1.50× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,800.0 | 1,200.0 | 1.50× faster |
| Output reuse: arctan | 8 × 3, float64 | 540.0 | 360.0 | 1.50× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,400.0 | 930.0 | 1.51× faster |
| integer operator.negative | 1,024 elements, int64 | 734.8 | 488.0 | 1.51× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,500.0 | 4,300.0 | 1.51× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 4,100.0 | 2,700.0 | 1.52× faster |
| integer floor divide | 1,024 elements, int64 | 8,038.4 | 5,289.6 | 1.52× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,800.0 | 2,500.0 | 1.52× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,805.0 | 4,470.0 | 1.52× faster |
| iterable | 1,024 elements | 141.5 | 92.5 | 1.53× faster |
| Arguments: bincount weights | 512 elements | 1,270.0 | 830.0 | 1.53× faster |
| pow | 3 elements | 482.3 | 315.1 | 1.53× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,470.0 | 960.0 | 1.53× faster |
| Output reuse: stack | 512 × 3, float64 | 7,225.0 | 4,700.0 | 1.54× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,000.0 | 2,600.0 | 1.54× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,200.0 | 780.0 | 1.54× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,700.0 | 2,400.0 | 1.54× faster |
| Output reuse: divide | 512 × 3, float64 | 1,450.0 | 940.0 | 1.54× faster |
| Output reuse: arcsin | 8 × 3, float64 | 540.0 | 350.0 | 1.54× faster |
| operator.floordiv | 1,024 elements | 8,110.6 | 5,254.1 | 1.54× faster |
| in-place left shift | 1,024 elements | 1,700.0 | 1,100.0 | 1.55× faster |
| iterable | 3 elements | 142.5 | 92.0 | 1.55× faster |
| integer minimum | 1,024 elements, int64 | 799.0 | 515.0 | 1.55× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 3,400.0 | 1.56× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 5,300.0 | 3,400.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,300.0 | 3,400.0 | 1.56× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,300.0 | 3,400.0 | 1.56× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,600.0 | 2,950.0 | 1.56× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 25,500.0 | 16,300.0 | 1.56× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,300.0 | 1,470.0 | 1.56× faster |
| log2 | 1,024 elements | 9,743.5 | 6,221.5 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,700.0 | 3,000.0 | 1.57× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,800.0 | 3,700.0 | 1.57× faster |
| power | 3 elements | 492.5 | 314.0 | 1.57× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 24,500.0 | 15,600.0 | 1.57× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,400.0 | 2,800.0 | 1.57× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,770.0 | 1,760.0 | 1.57× faster |
| Array method: ravel | 3 elements | 149.6 | 94.9 | 1.58× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,100.0 | 2,600.0 | 1.58× faster |
| Array method: ravel | 1,024 elements | 149.7 | 94.9 | 1.58× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,900.0 | 3,100.0 | 1.58× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 453.0 | 286.5 | 1.58× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,800.0 | 4,300.0 | 1.58× faster |
| Arguments: astype copy | 8 × 3, float64 | 190.0 | 120.0 | 1.58× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,600.0 | 2,900.0 | 1.59× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,300.0 | 15,950.0 | 1.59× faster |
| Output reuse: copysign | 512 × 3, float64 | 3,855.0 | 2,430.0 | 1.59× faster |
| Array method: reshape | 3 elements | 216.1 | 136.0 | 1.59× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,500.0 | 16,650.0 | 1.59× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,850.0 | 4,300.0 | 1.59× faster |
| arange | 1,024 elements | 767.2 | 481.0 | 1.60× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,150.0 | 2,600.0 | 1.60× faster |
| integer maximum | 1,024 elements, int64 | 818.4 | 512.6 | 1.60× faster |
| Output reuse: square | 512 × 3, float64 | 815.0 | 510.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 500.0 | 1.60× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,730.0 | 1,700.0 | 1.61× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 3,300.0 | 1.61× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,300.0 | 3,300.0 | 1.61× faster |
| Output reuse: log2 | 512 × 3, float64 | 13,010.0 | 8,100.0 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,500.0 | 2,800.0 | 1.61× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 25,000.0 | 15,500.0 | 1.61× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 5,000.0 | 3,100.0 | 1.61× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,500.0 | 3,400.0 | 1.62× faster |
| Output reuse: logical not | 8 × 3, float64 | 405.0 | 250.0 | 1.62× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 26,900.0 | 16,600.0 | 1.62× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 2,900.0 | 1.62× faster |
| frombuffer.writable | 3 elements | 247.5 | 152.5 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 3,200.0 | 1.62× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,700.0 | 15,800.0 | 1.63× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 25,550.0 | 15,700.0 | 1.63× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,850.0 | 13,400.0 | 1.63× faster |
| remainder | 3 elements | 469.8 | 288.0 | 1.63× faster |
| frombuffer.writable | 1,024 elements | 247.5 | 151.5 | 1.63× faster |
| atleast 1d | 3 elements | 306.5 | 187.5 | 1.63× faster |
| atleast 1d | 1,024 elements | 306.5 | 187.5 | 1.63× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,100.0 | 13,500.0 | 1.64× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,600.0 | 13,800.0 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 3,050.0 | 1.64× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,150.0 | 3,750.0 | 1.64× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,650.0 | 13,200.0 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,100.0 | 3,100.0 | 1.65× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 3,100.0 | 1.65× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,250.0 | 14,100.0 | 1.65× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,300.0 | 11,700.0 | 1.65× faster |
| subtract | 3 elements | 429.9 | 260.4 | 1.65× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 7,100.0 | 4,300.0 | 1.65× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,100.0 | 13,350.0 | 1.66× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,550.0 | 11,800.0 | 1.66× faster |
| mod | 3 elements | 474.9 | 286.5 | 1.66× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 2,050.0 | 1.66× faster |
| Output reuse: negative | 512 × 3, float64 | 730.0 | 440.0 | 1.66× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,630.0 | 980.0 | 1.66× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,500.0 | 900.0 | 1.67× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 900.0 | 1.67× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,000.0 | 2,400.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,700.0 | 11,200.0 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,700.0 | 3,400.0 | 1.68× faster |
| Arguments: transpose axes | 8 × 3, float64 | 570.0 | 340.0 | 1.68× faster |
| Output reuse: exp | 8 × 3, float64 | 520.0 | 310.0 | 1.68× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,200.0 | 2,500.0 | 1.68× faster |
| Output reuse: trunc | 8 × 3, float64 | 420.0 | 250.0 | 1.68× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 640.0 | 380.0 | 1.68× faster |
| Array method: prod | 1,024 elements | 1,859.5 | 1,104.0 | 1.68× faster |
| bitwise xor | 1,024 elements | 1,106.6 | 656.4 | 1.69× faster |
| bitwise and | 1,024 elements | 1,115.5 | 661.4 | 1.69× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 3,200.0 | 1.69× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 3,200.0 | 1.69× faster |
| fmax | 3 elements | 523.0 | 309.5 | 1.69× faster |
| integer absolute | 1,024 elements, int64 | 1,013.7 | 599.6 | 1.69× faster |
| Output reuse: degrees | 8 × 3, float64 | 440.0 | 260.0 | 1.69× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,270.4 | 2,523.2 | 1.69× faster |
| integer abs | 1,024 elements, int64 | 1,016.2 | 600.3 | 1.69× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,500.0 | 12,700.0 | 1.69× faster |
| random.seed | seed value | 1,575.5 | 930.0 | 1.69× faster |
| flip | 1,024 elements | 495.0 | 292.0 | 1.70× faster |
| trunc | 3 elements | 454.5 | 268.0 | 1.70× faster |
| var | 1,024 elements | 12,688.0 | 7,475.5 | 1.70× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 1,000.0 | 1.70× faster |
| unique | 1,024 elements | 13,860.0 | 8,152.8 | 1.70× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 27,085.0 | 15,930.0 | 1.70× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,300.0 | 3,700.0 | 1.70× faster |
| multiply | 3 elements | 447.3 | 262.6 | 1.70× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,620.0 | 950.0 | 1.71× faster |
| log2 | 3 elements | 455.0 | 266.5 | 1.71× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,350.0 | 4,300.0 | 1.71× faster |
| diagonal | 1 × 3 | 785.5 | 459.0 | 1.71× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 26,940.0 | 15,720.0 | 1.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,600.0 | 2,100.0 | 1.71× faster |
| Output reuse: invert | 512 × 3, int64 | 1,200.0 | 700.0 | 1.71× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,800.0 | 12,700.0 | 1.72× faster |
| diagonal | 32 × 32 | 788.0 | 459.0 | 1.72× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,900.0 | 4,600.0 | 1.72× faster |
| flip | 3 elements | 500.0 | 291.0 | 1.72× faster |
| Output reuse: expm1 | 8 × 3, float64 | 550.0 | 320.0 | 1.72× faster |
| Arguments: fromiter count | 512 Python integers | 10,055.0 | 5,840.0 | 1.72× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,100.0 | 10,500.0 | 1.72× faster |
| Arguments: empty like shape | 8 × 3, float64 | 500.0 | 290.0 | 1.72× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 7,600.0 | 4,395.0 | 1.73× faster |
| add | 3 elements | 439.2 | 253.7 | 1.73× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,550.0 | 3,200.0 | 1.73× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 23,250.0 | 13,400.0 | 1.74× faster |
| Output reuse: log2 | 8 × 3, float64 | 590.0 | 340.0 | 1.74× faster |
| Output reuse: sinh | 8 × 3, float64 | 590.0 | 340.0 | 1.74× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,650.0 | 2,100.0 | 1.74× faster |
| frombuffer | 3 elements | 265.5 | 152.5 | 1.74× faster |
| linalg.norm | 1,024 elements | 1,482.8 | 851.2 | 1.74× faster |
| Array protocol: pickle | 1,024 int64 elements | 7,199.0 | 4,128.4 | 1.74× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 960.0 | 550.0 | 1.75× faster |
| nvarray | 3 elements | 190.7 | 109.1 | 1.75× faster |
| frombuffer | 1,024 elements | 261.5 | 149.5 | 1.75× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,900.0 | 2,800.0 | 1.75× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,150.0 | 1,800.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 2,000.0 | 1.75× faster |
| in-place power | 1,024 elements | 1,400.0 | 800.0 | 1.75× faster |
| var | 3 elements | 10,878.0 | 6,198.0 | 1.76× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 7,400.0 | 4,200.0 | 1.76× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 23,500.0 | 13,300.0 | 1.77× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,030.0 | 580.0 | 1.78× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,800.0 | 2,700.0 | 1.78× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,460.0 | 820.0 | 1.78× faster |
| Output reuse: power | 8 × 3, float64 | 1,070.0 | 600.0 | 1.78× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 28,595.0 | 16,025.0 | 1.78× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,000.0 | 2,800.0 | 1.79× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,000.0 | 2,800.0 | 1.79× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 2,800.0 | 1.79× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 5,900.0 | 3,300.0 | 1.79× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 2,900.0 | 1.79× faster |
| squeeze | 1 × 3 | 387.5 | 216.0 | 1.79× faster |
| negative | 1,024 elements | 690.5 | 384.0 | 1.80× faster |
| zeros | 3 elements | 199.0 | 110.6 | 1.80× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,600.0 | 2,000.0 | 1.80× faster |
| Arguments: empty like shape | 512 × 3, float64 | 540.0 | 300.0 | 1.80× faster |
| Output reuse: arccos | 8 × 3, float64 | 540.0 | 300.0 | 1.80× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,650.0 | 15,300.0 | 1.81× faster |
| empty | 3 elements | 189.4 | 104.8 | 1.81× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,700.0 | 2,600.0 | 1.81× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,900.0 | 2,700.0 | 1.81× faster |
| fromiter | 3 elements | 622.5 | 343.0 | 1.81× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,900.0 | 3,800.0 | 1.82× faster |
| Array protocol: unpickle | 3 int64 elements | 3,859.6 | 2,120.4 | 1.82× faster |
| integer true divide | 1,024 elements, int64 | 2,632.5 | 1,446.1 | 1.82× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 1,700.0 | 1.82× faster |
| integer divide | 1,024 elements, int64 | 2,638.5 | 1,446.2 | 1.82× faster |
| array equal | 1,024 elements | 2,148.5 | 1,177.0 | 1.83× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,200.0 | 2,300.0 | 1.83× faster |
| Output reuse: ceil | 8 × 3, float64 | 420.0 | 230.0 | 1.83× faster |
| Output reuse: sign | 8 × 3, float64 | 420.0 | 230.0 | 1.83× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 750.0 | 410.0 | 1.83× faster |
| add | 1,024 elements | 814.3 | 445.0 | 1.83× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 9,700.0 | 5,300.0 | 1.83× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,900.0 | 5,400.0 | 1.83× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,800.0 | 1.83× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,800.0 | 1.83× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,800.0 | 1.83× faster |
| where(condition): 1d | 8 elements | 440.0 | 240.0 | 1.83× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 6,050.0 | 3,300.0 | 1.83× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 550.0 | 300.0 | 1.83× faster |
| in-place right shift | 1,024 elements | 2,200.0 | 1,200.0 | 1.83× faster |
| copysign | 3 elements | 494.5 | 269.5 | 1.83× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 1,900.0 | 1.84× faster |
| multiply | 1,024 elements | 806.1 | 437.4 | 1.84× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,600.0 | 5,200.0 | 1.85× faster |
| sin out | 8 elements | 480.0 | 260.0 | 1.85× faster |
| Arguments: stack dtype | 512 × 3, float64 | 4,765.0 | 2,580.0 | 1.85× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 9,800.0 | 5,300.0 | 1.85× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,700.0 | 2,000.0 | 1.85× faster |
| Output reuse: abs | 512 × 3, float64 | 815.0 | 440.0 | 1.85× faster |
| absolute | 1,024 elements | 752.4 | 406.1 | 1.85× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,950.0 | 3,200.0 | 1.86× faster |
| Output reuse: square | 8 × 3, float64 | 410.0 | 220.0 | 1.86× faster |
| ndim | 3 elements | 219.0 | 117.5 | 1.86× faster |
| fmin | 3 elements | 518.5 | 278.0 | 1.87× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 750.0 | 1.87× faster |
| Output reuse: floor | 8 × 3, float64 | 420.0 | 225.0 | 1.87× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,200.0 | 642.7 | 1.87× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,000.0 | 3,200.0 | 1.88× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,750.0 | 2,000.0 | 1.88× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 750.0 | 400.0 | 1.88× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 750.0 | 400.0 | 1.88× faster |
| subtract | 1,024 elements | 812.9 | 433.5 | 1.88× faster |
| zeros | 1,024 elements | 348.3 | 185.7 | 1.88× faster |
| Output reuse: take | 8 × 3, float64 | 1,745.0 | 930.0 | 1.88× faster |
| abs | 1,024 elements | 753.4 | 401.5 | 1.88× faster |
| mod | 1,024 elements | 14,921.0 | 7,930.3 | 1.88× faster |
| fabs | 3 elements | 429.0 | 228.0 | 1.88× faster |
| Output reuse: remainder | 512 × 3, float64 | 23,160.0 | 12,275.0 | 1.89× faster |
| arcsinh | 3 elements | 479.5 | 254.0 | 1.89× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 900.0 | 1.89× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 900.0 | 1.89× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,700.0 | 900.0 | 1.89× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,700.0 | 900.0 | 1.89× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,600.0 | 1,900.0 | 1.89× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,500.0 | 2,900.0 | 1.90× faster |
| ndim | 1,024 elements | 221.0 | 116.5 | 1.90× faster |
| normalize | 1,024 elements | 3,072.6 | 1,619.3 | 1.90× faster |
| floor divide | 3 elements | 468.7 | 246.9 | 1.90× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 1,000.0 | 1.90× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,682.5 | 1,409.3 | 1.90× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,000.0 | 2,100.0 | 1.90× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,100.0 | 3,200.0 | 1.91× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 2,200.0 | 1.91× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,200.0 | 2,200.0 | 1.91× faster |
| Output reuse: add | 512 × 3, float64 | 1,050.0 | 550.0 | 1.91× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,350.0 | 2,800.0 | 1.91× faster |
| Output reuse: radians | 8 × 3, float64 | 440.0 | 230.0 | 1.91× faster |
| Arguments: take clip | 8 × 3, float64 | 1,380.0 | 720.0 | 1.92× faster |
| empty like | 3 elements | 340.5 | 177.5 | 1.92× faster |
| log10 | 3 elements | 445.5 | 232.0 | 1.92× faster |
| where(condition): 2d | 8 × 2 | 750.0 | 390.0 | 1.92× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,500.0 | 1,300.0 | 1.92× faster |
| remainder | 1,024 elements | 14,922.5 | 7,742.8 | 1.93× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,350.0 | 700.0 | 1.93× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,350.0 | 700.0 | 1.93× faster |
| bincount | 3 elements | 470.0 | 243.5 | 1.93× faster |
| unique with inverse indices | 512 elements, float64, reversed | 29,550.0 | 15,300.0 | 1.93× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,900.0 | 1,500.0 | 1.93× faster |
| square | 3 elements | 439.0 | 227.0 | 1.93× faster |
| integer pow | 1,024 elements, int64 | 2,135.3 | 1,104.0 | 1.93× faster |
| size | 3 elements | 265.0 | 137.0 | 1.93× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 6,000.0 | 3,100.0 | 1.94× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,550.0 | 800.0 | 1.94× faster |
| interp.periodic | 1,024 elements | 53,633.5 | 27,591.5 | 1.94× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,000.0 | 3,600.0 | 1.94× faster |
| true divide | 3 elements | 431.9 | 222.1 | 1.94× faster |
| size | 1,024 elements | 265.5 | 136.5 | 1.95× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,800.0 | 4,000.0 | 1.95× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 780.0 | 400.0 | 1.95× faster |
| Output reuse: rint | 8 × 3, float64 | 410.0 | 210.0 | 1.95× faster |
| divide | 3 elements | 422.2 | 215.2 | 1.96× faster |
| integer multiply | 1,024 elements, int64 | 1,021.6 | 520.2 | 1.96× faster |
| 3D vector addition | pre-existing rows | 492.1 | 250.4 | 1.97× faster |
| concatenate | 3 elements | 773.5 | 393.5 | 1.97× faster |
| integer power | 1,024 elements, int64 | 2,165.1 | 1,101.3 | 1.97× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,440.0 | 1,240.0 | 1.97× faster |
| operator.xor | 1,024 elements | 1,270.0 | 644.6 | 1.97× faster |
| log1p | 3 elements | 448.0 | 227.0 | 1.97× faster |
| array equiv | 1,024 elements | 2,638.5 | 1,336.0 | 1.97× faster |
| log | 3 elements | 443.0 | 224.0 | 1.98× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 4,295.0 | 2,170.0 | 1.98× faster |
| isscalar | 3 elements | 699.0 | 353.0 | 1.98× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,340.0 | 2,685.0 | 1.99× faster |
| 2D vector addition | pre-existing rows | 492.1 | 247.4 | 1.99× faster |
| nvarray | 1,024 elements | 334.9 | 168.2 | 1.99× faster |
| exp | 3 elements | 437.5 | 219.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,000.0 | 3,500.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 2,000.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 900.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 2,000.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 5,800.0 | 2,900.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,800.0 | 1,900.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,800.0 | 1,900.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 300.0 | 2.00× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,960.0 | 980.0 | 2.00× faster |
| expm1 | 3 elements | 449.5 | 224.5 | 2.00× faster |
| 3D vector component-wise multiplication | pre-existing rows | 497.1 | 247.6 | 2.01× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,080.0 | 1,530.0 | 2.01× faster |
| 2D vector component-wise multiplication | pre-existing rows | 495.1 | 245.8 | 2.01× faster |
| 3D vector subtraction | pre-existing rows | 501.4 | 248.8 | 2.02× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,090.0 | 540.0 | 2.02× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,090.0 | 540.0 | 2.02× faster |
| atleast 2d | 1,024 elements | 556.5 | 275.0 | 2.02× faster |
| Array protocol: pickle | 3 int64 elements | 5,932.6 | 2,927.1 | 2.03× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,300.0 | 3,600.0 | 2.03× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,500.0 | 3,200.0 | 2.03× faster |
| Arguments: argsort descending | 512 × 3, float64 | 14,455.0 | 7,110.0 | 2.03× faster |
| Arguments: sort descending | 512 × 3, float64 | 14,690.0 | 7,220.0 | 2.03× faster |
| atleast 2d | 3 elements | 556.5 | 273.5 | 2.03× faster |
| isinf | 3 elements | 448.5 | 220.0 | 2.04× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,600.0 | 9,100.0 | 2.04× faster |
| integer operator.power | 1,024 elements, int64 | 2,234.9 | 1,093.0 | 2.04× faster |
| 2D vector subtraction | pre-existing rows | 500.8 | 244.7 | 2.05× faster |
| Output reuse: sqrt | 8 × 3, float64 | 410.0 | 200.0 | 2.05× faster |
| reshape | 1,024 elements | 816.0 | 397.0 | 2.06× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,550.0 | 2,700.0 | 2.06× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,200.0 | 3,500.0 | 2.06× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,700.0 | 2.06× faster |
| Arguments: bincount weights | 8 elements | 700.0 | 340.0 | 2.06× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,600.0 | 3,200.0 | 2.06× faster |
| array | 3 elements | 381.3 | 184.8 | 2.06× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| sinh | 3 elements | 465.5 | 225.0 | 2.07× faster |
| bitwise or | 1,024 elements | 1,135.1 | 548.2 | 2.07× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,450.0 | 700.0 | 2.07× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,450.0 | 700.0 | 2.07× faster |
| empty | 1,024 elements | 237.4 | 114.1 | 2.08× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,700.0 | 3,700.0 | 2.08× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 17,900.0 | 8,600.0 | 2.08× faster |
| arcsin | 3 elements | 446.5 | 214.5 | 2.08× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 6,455.0 | 3,090.0 | 2.09× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,630.0 | 780.0 | 2.09× faster |
| Arguments: fromiter count | 8 Python integers | 880.0 | 420.0 | 2.10× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,200.0 | 2,000.0 | 2.10× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,100.0 | 1,000.0 | 2.10× faster |
| Output reuse: abs | 8 × 3, float64 | 420.0 | 200.0 | 2.10× faster |
| Output reuse: isfinite | 8 × 3, float64 | 420.0 | 200.0 | 2.10× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,500.0 | 8,800.0 | 2.10× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 2,000.0 | 950.0 | 2.11× faster |
| fmin.different | 3 elements | 476.0 | 225.5 | 2.11× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 900.0 | 2.11× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,600.0 | 3,600.0 | 2.11× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,800.0 | 1,800.0 | 2.11× faster |
| rint | 3 elements | 452.0 | 214.0 | 2.11× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 7,400.0 | 3,500.0 | 2.11× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,600.0 | 8,300.0 | 2.12× faster |
| matmul | 1,024 elements | 996.9 | 469.8 | 2.12× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,400.0 | 1,600.0 | 2.12× faster |
| in-place bitwise and | 1,024 elements | 1,700.0 | 800.0 | 2.12× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 680.0 | 320.0 | 2.12× faster |
| Array method: copy | 3 elements | 280.9 | 132.1 | 2.13× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 16,800.0 | 7,900.0 | 2.13× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,100.0 | 12,250.0 | 2.13× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 4,050.0 | 1,900.0 | 2.13× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,900.0 | 3,700.0 | 2.14× faster |
| Arguments: diff order axis | 512 × 3, float64 | 10,400.0 | 4,870.0 | 2.14× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,200.0 | 2,900.0 | 2.14× faster |
| logical xor | 3 elements | 432.2 | 202.0 | 2.14× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,300.0 | 2,000.0 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,450.0 | 3,000.0 | 2.15× faster |
| prod | 1,024 elements | 2,550.0 | 1,185.5 | 2.15× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,400.0 | 650.0 | 2.15× faster |
| Array method: flatten | 3 elements | 282.2 | 131.0 | 2.15× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 3,200.0 | 2.16× faster |
| Output reuse: signbit | 8 × 3, float64 | 410.0 | 190.0 | 2.16× faster |
| Output reuse: invert | 8 × 3, int64 | 410.0 | 190.0 | 2.16× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,300.0 | 600.0 | 2.17× faster |
| logical or | 3 elements | 432.8 | 199.4 | 2.17× faster |
| rad2deg | 3 elements | 387.9 | 178.6 | 2.17× faster |
| nanmin | 1,024 elements, finite/NaN | 3,648.5 | 1,679.0 | 2.17× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 25,650.0 | 11,800.0 | 2.17× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,700.0 | 1,700.0 | 2.18× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,050.0 | 11,500.0 | 2.18× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,100.0 | 2,800.0 | 2.18× faster |
| degrees | 3 elements | 406.7 | 186.6 | 2.18× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 550.0 | 2.18× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,000.0 | 3,200.0 | 2.19× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,000.0 | 3,200.0 | 2.19× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,600.0 | 2.19× faster |
| concatenate | 1,024 elements | 1,362.0 | 622.0 | 2.19× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,950.0 | 1,800.0 | 2.19× faster |
| square | 1,024 elements | 805.0 | 366.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,300.0 | 1,500.0 | 2.20× faster |
| sqrt out | 8 elements | 440.0 | 200.0 | 2.20× faster |
| bitwise invert | 1,024 elements | 1,075.4 | 488.8 | 2.20× faster |
| radians | 3 elements | 383.4 | 174.1 | 2.20× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 26,000.0 | 11,800.0 | 2.20× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,950.0 | 2.21× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,180.8 | 535.3 | 2.21× faster |
| Output reuse: right shift | 8 × 3, int64 | 750.0 | 340.0 | 2.21× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 17,900.0 | 8,100.0 | 2.21× faster |
| Output reuse: negative | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| Output reuse: isinf | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| bitwise not | 1,024 elements | 1,083.8 | 489.0 | 2.22× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,100.0 | 3,200.0 | 2.22× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,800.0 | 2.22× faster |
| invert | 1,024 elements | 1,030.9 | 463.5 | 2.22× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 31,210.0 | 14,030.0 | 2.22× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,450.0 | 2,000.0 | 2.23× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,050.0 | 11,700.0 | 2.23× faster |
| array split | 1,024 elements | 7,289.0 | 3,273.5 | 2.23× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,450.0 | 1,100.0 | 2.23× faster |
| integer mod | 3 elements, int64 | 444.2 | 199.1 | 2.23× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,250.0 | 1,450.0 | 2.24× faster |
| integer floor divide | 3 elements, int64 | 443.7 | 197.8 | 2.24× faster |
| deg2rad | 3 elements | 406.8 | 181.2 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 2,000.0 | 2.25× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 4,050.0 | 1,800.0 | 2.25× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,800.0 | 800.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| in-place bitwise or | 1,024 elements | 1,800.0 | 800.0 | 2.25× faster |
| in-place bitwise xor | 1,024 elements | 1,800.0 | 800.0 | 2.25× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 25,800.0 | 11,450.0 | 2.25× faster |
| integer remainder | 3 elements, int64 | 449.1 | 198.9 | 2.26× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,500.0 | 1,550.0 | 2.26× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 6,100.0 | 2,700.0 | 2.26× faster |
| dot | 1,024 elements | 841.2 | 370.8 | 2.27× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,750.0 | 1,650.0 | 2.27× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,800.0 | 2.28× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,400.0 | 11,150.0 | 2.28× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,700.0 | 2,500.0 | 2.28× faster |
| less equal | 3 elements | 453.0 | 198.5 | 2.28× faster |
| empty like | 1,024 elements | 388.5 | 170.0 | 2.29× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 25,600.0 | 11,200.0 | 2.29× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 700.0 | 2.29× faster |
| integer greater equal | 3 elements, int64 | 438.0 | 191.3 | 2.29× faster |
| Output reuse: concatenate | 8 × 3, float64 | 940.0 | 410.0 | 2.29× faster |
| Output reuse: left shift | 8 × 3, int64 | 780.0 | 340.0 | 2.29× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 6,200.0 | 2,700.0 | 2.30× faster |
| integer not equal | 3 elements, int64 | 423.7 | 184.5 | 2.30× faster |
| cumprod | 1,024 elements | 5,001.0 | 2,174.8 | 2.30× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,150.0 | 500.0 | 2.30× faster |
| Array method: prod | 3 elements | 745.5 | 324.0 | 2.30× faster |
| left shift | 3 elements | 430.9 | 187.1 | 2.30× faster |
| where(condition): 1d | 512 elements | 2,030.0 | 880.0 | 2.31× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 650.0 | 2.31× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 650.0 | 2.31× faster |
| less | 3 elements | 432.2 | 187.0 | 2.31× faster |
| nanmax | 1,024 elements, finite/NaN | 3,674.5 | 1,587.5 | 2.31× faster |
| integer less | 3 elements, int64 | 428.9 | 185.2 | 2.32× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 5,100.0 | 2,200.0 | 2.32× faster |
| integer equal | 3 elements, int64 | 428.4 | 184.7 | 2.32× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,000.0 | 430.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,400.0 | 600.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| integer greater | 3 elements, int64 | 432.2 | 185.0 | 2.34× faster |
| Output reuse: minimum | 8 × 3, float64 | 680.0 | 290.0 | 2.34× faster |
| 3D vector component-wise division | pre-existing rows | 490.6 | 209.1 | 2.35× faster |
| bitwise and | 3 elements | 410.9 | 174.9 | 2.35× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,700.0 | 2,000.0 | 2.35× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,700.0 | 2.35× faster |
| right shift | 3 elements | 431.9 | 183.4 | 2.35× faster |
| integer add | 3 elements, int64 | 422.8 | 179.5 | 2.36× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,780.0 | 1,180.0 | 2.36× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 17,200.0 | 7,300.0 | 2.36× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,650.0 | 700.0 | 2.36× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,650.0 | 700.0 | 2.36× faster |
| bitwise xor | 3 elements | 423.5 | 179.5 | 2.36× faster |
| operator.matmul | 1,024 elements | 1,097.0 | 464.5 | 2.36× faster |
| Output reuse: positive | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| 2D vector component-wise division | pre-existing rows | 487.6 | 205.7 | 2.37× faster |
| not equal | 3 elements | 443.9 | 187.1 | 2.37× faster |
| integer power | 3 elements, int64 | 419.8 | 176.8 | 2.37× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| Arguments: astype dtype | 8 × 3, float64 | 475.0 | 200.0 | 2.38× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 570.0 | 240.0 | 2.38× faster |
| split | 1,024 elements | 8,126.0 | 3,421.0 | 2.38× faster |
| integer pow | 3 elements, int64 | 420.7 | 177.0 | 2.38× faster |
| Output reuse: maximum | 8 × 3, float64 | 690.0 | 290.0 | 2.38× faster |
| column stack | 1,024 elements | 3,421.5 | 1,437.5 | 2.38× faster |
| greater equal | 3 elements | 440.6 | 184.7 | 2.39× faster |
| equal | 3 elements | 445.6 | 186.7 | 2.39× faster |
| signbit | 1,024 elements | 1,563.0 | 654.5 | 2.39× faster |
| around.decimals | 3 elements | 2,588.5 | 1,082.0 | 2.39× faster |
| greater | 3 elements | 442.5 | 184.4 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,400.0 | 1,000.0 | 2.40× faster |
| in-place floor divide | 3 elements | 1,200.0 | 500.0 | 2.40× faster |
| in-place mod | 3 elements | 1,200.0 | 500.0 | 2.40× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,218.8 | 506.0 | 2.41× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 4,100.0 | 1,700.0 | 2.41× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,520.0 | 630.0 | 2.41× faster |
| integer less equal | 3 elements, int64 | 439.1 | 181.8 | 2.42× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,450.0 | 600.0 | 2.42× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,450.0 | 600.0 | 2.42× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 580.0 | 240.0 | 2.42× faster |
| isnan | 3 elements | 446.5 | 184.5 | 2.42× faster |
| where(condition): 2d | 512 × 2 | 6,825.0 | 2,820.0 | 2.42× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,650.0 | 2.42× faster |
| isfinite | 3 elements | 448.5 | 185.0 | 2.42× faster |
| Output reuse: isnan | 8 × 3, float64 | 485.0 | 200.0 | 2.43× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 700.0 | 2.43× faster |
| integer operator.invert | 1,024 elements, int64 | 1,213.7 | 497.4 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 6,600.0 | 2,700.0 | 2.44× faster |
| integer operator.greater equal | 3 elements, int64 | 579.3 | 236.9 | 2.45× faster |
| bitwise or | 3 elements | 437.6 | 178.8 | 2.45× faster |
| Array method: astype | 1,024 elements | 1,087.6 | 444.0 | 2.45× faster |
| integer multiply | 3 elements, int64 | 423.0 | 172.6 | 2.45× faster |
| squared length | 1,024 elements | 870.3 | 355.0 | 2.45× faster |
| Array method: astype | 3 elements | 381.4 | 155.5 | 2.45× faster |
| round.decimals | 3 elements | 2,560.0 | 1,043.0 | 2.45× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 810.0 | 330.0 | 2.45× faster |
| Output reuse: round | 8 × 3, float64 | 1,080.0 | 440.0 | 2.45× faster |
| arctan2 | 3 elements | 470.4 | 191.6 | 2.46× faster |
| Arguments: take clip | 512 × 3, float64 | 7,015.0 | 2,845.0 | 2.47× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 11,100.0 | 4,500.0 | 2.47× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,700.0 | 2.47× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,700.0 | 2.47× faster |
| squared distance | 1,024 elements | 1,880.8 | 759.8 | 2.48× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,200.0 | 2,100.0 | 2.48× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 17,850.0 | 7,200.0 | 2.48× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,700.0 | 2,700.0 | 2.48× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,930.0 | 1,180.0 | 2.48× faster |
| copy | 3 elements | 575.5 | 231.5 | 2.49× faster |
| isneginf | 1,024 elements | 2,957.5 | 1,188.5 | 2.49× faster |
| Output reuse: ptp | 512 × 3, float64 | 31,145.0 | 12,510.0 | 2.49× faster |
| floor | 3 elements | 418.3 | 167.8 | 2.49× faster |
| tan | 3 elements | 397.8 | 159.4 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,000.0 | 400.0 | 2.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,750.0 | 700.0 | 2.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,750.0 | 700.0 | 2.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 750.0 | 300.0 | 2.50× faster |
| Output reuse: fabs | 8 × 3, float64 | 450.0 | 180.0 | 2.50× faster |
| inner | 1,024 elements | 1,139.0 | 455.5 | 2.50× faster |
| integer subtract | 3 elements, int64 | 428.8 | 171.3 | 2.50× faster |
| arange | 3 elements | 458.0 | 182.4 | 2.51× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,300.0 | 2,500.0 | 2.52× faster |
| squeeze | 1 × 16 × 64 | 396.0 | 157.0 | 2.52× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,300.0 | 2,100.0 | 2.52× faster |
| cos | 3 elements | 405.3 | 160.4 | 2.53× faster |
| sin | 3 elements | 399.8 | 158.1 | 2.53× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 4,050.0 | 1,600.0 | 2.53× faster |
| transpose | 1 × 3 | 430.0 | 169.5 | 2.54× faster |
| minimum | 3 elements | 452.2 | 178.2 | 2.54× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,600.0 | 2,600.0 | 2.54× faster |
| logical and | 3 elements | 449.9 | 177.0 | 2.54× faster |
| maximum | 3 elements | 449.8 | 176.8 | 2.54× faster |
| linspace: dtype=int64 | 512 samples | 8,080.0 | 3,170.0 | 2.55× faster |
| Array method: copy | 1,024 elements | 518.4 | 202.7 | 2.56× faster |
| hypot | 3 elements | 439.6 | 171.8 | 2.56× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,100.0 | 5,900.0 | 2.56× faster |
| integer divmod | 3 elements, int64 | 1,066.3 | 415.9 | 2.56× faster |
| operator.divmod | 3 elements | 1,158.1 | 450.5 | 2.57× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,400.0 | 2,100.0 | 2.57× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,400.0 | 2,100.0 | 2.57× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,800.0 | 700.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 700.0 | 2.57× faster |
| ceil | 3 elements | 429.8 | 167.1 | 2.57× faster |
| arccos | 3 elements | 423.9 | 164.8 | 2.57× faster |
| Arguments: take wrap | 512 × 3, float64 | 7,155.0 | 2,780.0 | 2.57× faster |
| Output reuse: hypot | 8 × 3, float64 | 760.0 | 295.0 | 2.58× faster |
| transpose | 16 × 64 | 428.5 | 166.0 | 2.58× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,550.0 | 600.0 | 2.58× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,060.0 | 410.0 | 2.59× faster |
| operator.floordiv | 3 elements | 491.5 | 190.0 | 2.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 6,100.0 | 2,350.0 | 2.60× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,200.0 | 2,000.0 | 2.60× faster |
| Array method: flatten | 1,024 elements | 527.2 | 202.3 | 2.61× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,300.0 | 2,800.0 | 2.61× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 1,800.0 | 2.61× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 945.8 | 361.7 | 2.61× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,450.0 | 1,700.0 | 2.62× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,980.0 | 1,130.0 | 2.64× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,850.0 | 700.0 | 2.64× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,850.0 | 700.0 | 2.64× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,700.0 | 2.65× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,300.0 | 2,000.0 | 2.65× faster |
| split | 3 elements | 7,200.0 | 2,712.0 | 2.65× faster |
| integer operator.remainder | 3 elements, int64 | 482.6 | 181.7 | 2.66× faster |
| result type | 1,024 elements | 215.1 | 80.9 | 2.66× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,790.0 | 1,800.0 | 2.66× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 423.5 | 159.0 | 2.66× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| Output reuse: add | 8 × 3, float64 | 640.0 | 240.0 | 2.67× faster |
| result type | 3 elements | 215.8 | 80.9 | 2.67× faster |
| operator.right shift | 3 elements | 475.4 | 177.9 | 2.67× faster |
| array split | 3 elements | 7,281.0 | 2,723.5 | 2.67× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,600.0 | 2.69× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 1,130.0 | 420.0 | 2.69× faster |
| shape | 1,024 elements | 249.5 | 92.5 | 2.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,600.0 | 1,700.0 | 2.71× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,950.0 | 720.0 | 2.71× faster |
| Output reuse: subtract | 8 × 3, float64 | 650.0 | 240.0 | 2.71× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 700.0 | 2.71× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,900.0 | 700.0 | 2.71× faster |
| count nonzero | 3 elements | 332.5 | 122.5 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,900.0 | 1,800.0 | 2.72× faster |
| positive | 3 elements | 392.5 | 144.1 | 2.72× faster |
| Output reuse: amax | 512 × 3, float64 | 15,635.0 | 5,735.0 | 2.73× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 27,190.0 | 9,970.0 | 2.73× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,200.0 | 1,900.0 | 2.74× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,600.0 | 2.75× faster |
| Output reuse: divide | 8 × 3, float64 | 660.0 | 240.0 | 2.75× faster |
| unravel index | 3 elements | 997.0 | 362.0 | 2.75× faster |
| Array protocol: reversed | 1,024 int64 elements | 33,389.0 | 12,122.0 | 2.75× faster |
| integer positive | 3 elements, int64 | 387.6 | 140.6 | 2.76× faster |
| bitwise invert | 3 elements | 408.8 | 148.2 | 2.76× faster |
| invert | 3 elements | 378.5 | 137.2 | 2.76× faster |
| Output reuse: fmax | 8 × 3, float64 | 690.0 | 250.0 | 2.76× faster |
| arcsinh | 1,024 elements | 19,749.5 | 7,153.0 | 2.76× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 1,700.0 | 2.76× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,150.0 | 1,500.0 | 2.77× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,530.0 | 552.6 | 2.77× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,800.0 | 650.0 | 2.77× faster |
| nonzero | 3 elements | 655.0 | 236.5 | 2.77× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,950.0 | 700.0 | 2.79× faster |
| Output reuse: multiply | 8 × 3, float64 | 670.0 | 240.0 | 2.79× faster |
| bitwise not | 3 elements | 411.9 | 147.5 | 2.79× faster |
| integer negative | 3 elements, int64 | 393.5 | 140.6 | 2.80× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 11,900.0 | 4,250.0 | 2.80× faster |
| Arguments: searchsorted right | 512 elements | 1,260.0 | 450.0 | 2.80× faster |
| linspace: dtype=float64 | 512 samples | 6,470.0 | 2,310.0 | 2.80× faster |
| Array protocol: contains | 1,024 int64 elements | 2,319.5 | 825.4 | 2.81× faster |
| variable-count repeat | 512 elements, int64, reversed | 18,000.0 | 6,400.0 | 2.81× faster |
| operator.left shift | 3 elements | 473.3 | 168.2 | 2.81× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 13,250.0 | 4,700.0 | 2.82× faster |
| integer operator.power | 3 elements, int64 | 460.1 | 163.0 | 2.82× faster |
| sign | 3 elements | 401.4 | 142.2 | 2.82× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| shape | 3 elements | 262.5 | 92.5 | 2.84× faster |
| integer operator.greater | 3 elements, int64 | 489.6 | 172.5 | 2.84× faster |
| Array protocol: iter | 1,024 int64 elements | 33,668.0 | 11,850.5 | 2.84× faster |
| operator.xor | 3 elements | 471.0 | 165.6 | 2.84× faster |
| integer absolute | 3 elements, int64 | 386.0 | 135.6 | 2.85× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,400.0 | 2.86× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 5,150.0 | 1,800.0 | 2.86× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 1,500.0 | 2.87× faster |
| integer maximum | 3 elements, int64 | 429.8 | 149.7 | 2.87× faster |
| integer operator.equal | 3 elements, int64 | 475.5 | 165.6 | 2.87× faster |
| integer operator.less | 3 elements, int64 | 473.1 | 164.7 | 2.87× faster |
| integer abs | 3 elements, int64 | 388.7 | 135.3 | 2.87× faster |
| variable-count repeat | 512 elements, int64, contiguous | 17,250.0 | 6,000.0 | 2.88× faster |
| integer operator.not equal | 3 elements, int64 | 473.6 | 164.6 | 2.88× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 2,050.0 | 2.88× faster |
| variable-count repeat | 512 elements, float64, reversed | 18,000.0 | 6,250.0 | 2.88× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 1,700.0 | 2.88× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 1,700.0 | 2.88× faster |
| logical not | 3 elements | 397.4 | 137.5 | 2.89× faster |
| integer operator.bitwise or | 3 elements, int64 | 480.4 | 166.2 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 1,900.0 | 2.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,800.0 | 2,000.0 | 2.90× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,100.0 | 2,100.0 | 2.90× faster |
| integer operator.bitwise and | 3 elements, int64 | 475.9 | 163.7 | 2.91× faster |
| sort | 3 elements, non-monotonic | 1,020.5 | 351.0 | 2.91× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,600.0 | 550.0 | 2.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 13,100.0 | 4,500.0 | 2.91× faster |
| Output reuse: argmax | 8 × 3, float64 | 990.0 | 340.0 | 2.91× faster |
| Output reuse: clip | 8 × 3, float64 | 2,040.0 | 700.0 | 2.91× faster |
| integer operator.less equal | 3 elements, int64 | 479.9 | 164.4 | 2.92× faster |
| indices | 32 × 32 | 4,250.0 | 1,455.0 | 2.92× faster |
| nonzero | 1,024 elements | 4,974.0 | 1,702.5 | 2.92× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 11,700.0 | 4,000.0 | 2.92× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 2,050.0 | 2.93× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,670.0 | 570.0 | 2.93× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,450.0 | 2,200.0 | 2.93× faster |
| integer minimum | 3 elements, int64 | 430.4 | 146.5 | 2.94× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,380.0 | 810.0 | 2.94× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,250.0 | 765.0 | 2.94× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 1,800.0 | 2.94× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 1,800.0 | 2.94× faster |
| where | 1,024 elements | 2,211.7 | 750.2 | 2.95× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,960.0 | 1,340.0 | 2.96× faster |
| interp.unordered | 1,024 elements | 45,109.5 | 15,194.5 | 2.97× faster |
| Output reuse: argmin | 8 × 3, float64 | 980.0 | 330.0 | 2.97× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,070.0 | 360.0 | 2.97× faster |
| integer add | 1,024 elements, int64 | 1,094.9 | 368.2 | 2.97× faster |
| Output reuse: amin | 512 × 3, float64 | 15,665.0 | 5,250.0 | 2.98× faster |
| integer operator.add | 3 elements, int64 | 462.2 | 154.6 | 2.99× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,500.0 | 500.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| in-place power | 3 elements | 600.0 | 200.0 | 3.00× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,200.0 | 400.0 | 3.00× faster |
| Output reuse: fmin | 8 × 3, float64 | 720.0 | 240.0 | 3.00× faster |
| integer operator.multiply | 3 elements, int64 | 468.2 | 154.9 | 3.02× faster |
| Arguments: interp period | 512 elements | 23,195.0 | 7,645.0 | 3.03× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 4,100.0 | 1,350.0 | 3.04× faster |
| Output reuse: copysign | 8 × 3, float64 | 700.0 | 230.0 | 3.04× faster |
| Output reuse: cumprod | 512 × 3, float64 | 6,820.0 | 2,240.0 | 3.04× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,200.0 | 4,000.0 | 3.05× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,100.0 | 2,000.0 | 3.05× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.0 | 1,800.0 | 3.06× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,200.0 | 1,700.0 | 3.06× faster |
| negative | 3 elements | 404.5 | 132.1 | 3.06× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 1,600.0 | 3.06× faster |
| sqrt | 3 elements | 387.1 | 126.4 | 3.06× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 705.0 | 230.0 | 3.07× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,200.0 | 4,300.0 | 3.07× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,300.0 | 3.08× faster |
| absolute | 3 elements | 425.6 | 138.3 | 3.08× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,850.0 | 600.0 | 3.08× faster |
| 3D vector absolute value | pre-existing rows | 425.9 | 138.1 | 3.08× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,400.0 | 4,000.0 | 3.10× faster |
| 2D vector absolute value | pre-existing rows | 426.2 | 137.4 | 3.10× faster |
| integer operator.subtract | 3 elements, int64 | 476.0 | 153.4 | 3.10× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,450.0 | 2,400.0 | 3.10× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,520.0 | 1,130.0 | 3.12× faster |
| flatnonzero | 1,024 elements | 5,579.5 | 1,786.5 | 3.12× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,000.0 | 1,600.0 | 3.12× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,000.0 | 1,600.0 | 3.12× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,000.0 | 1,600.0 | 3.12× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,600.0 | 3.12× faster |
| abs | 3 elements | 427.9 | 136.9 | 3.13× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,900.0 | 3,800.0 | 3.13× faster |
| integer subtract | 1,024 elements, int64 | 1,133.3 | 361.6 | 3.13× faster |
| Output reuse: sum | 512 × 3, float64 | 6,990.0 | 2,230.0 | 3.13× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,070.0 | 660.0 | 3.14× faster |
| arctan | 3 elements | 681.0 | 216.0 | 3.15× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,310.0 | 730.0 | 3.16× faster |
| bool | scalar 1,024 | 307.0 | 97.0 | 3.16× faster |
| Output reuse: positive | 512 × 3, float64 | 950.0 | 300.0 | 3.17× faster |
| vstack | 1,024 elements | 3,070.5 | 968.0 | 3.17× faster |
| array equiv | 3 elements | 2,023.5 | 637.5 | 3.17× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,100.0 | 3,800.0 | 3.18× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 1,600.0 | 3.19× faster |
| Arguments: tobytes order | 8 × 3, float64 | 510.0 | 160.0 | 3.19× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,750.0 | 4,300.0 | 3.20× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,750.0 | 4,300.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| diag | 3 elements | 1,280.5 | 399.5 | 3.21× faster |
| fliplr | 1,024 elements | 425.0 | 132.5 | 3.21× faster |
| take | 1,024 elements | 4,845.0 | 1,505.5 | 3.22× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,890.0 | 2,140.0 | 3.22× faster |
| bool | scalar 3 | 307.5 | 95.5 | 3.22× faster |
| unique: return counts | 512 elements | 14,000.0 | 4,345.0 | 3.22× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,600.0 | 3,600.0 | 3.22× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 1,550.0 | 3.23× faster |
| array equal | 3 elements | 1,537.5 | 476.5 | 3.23× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,520.0 | 780.0 | 3.23× faster |
| linspace: dtype=bool | 512 samples | 7,615.0 | 2,350.0 | 3.24× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,725.0 | 840.0 | 3.24× faster |
| rollaxis | 1 × 3 | 744.5 | 229.0 | 3.25× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 61,600.0 | 18,900.0 | 3.26× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,500.0 | 2,300.0 | 3.26× faster |
| linspace: retstep=True | 512 samples | 5,900.0 | 1,800.0 | 3.28× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,400.0 | 3.29× faster |
| Array method: all | 1,024 elements | 2,507.9 | 761.7 | 3.29× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,200.0 | 3,400.0 | 3.29× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 62,400.0 | 18,900.0 | 3.30× faster |
| take | 3 elements | 1,111.5 | 336.5 | 3.30× faster |
| frombuffer.offset | 1,024 elements | 564.5 | 170.5 | 3.31× faster |
| diff | 3 elements | 2,129.0 | 643.0 | 3.31× faster |
| column stack | 3 elements | 2,166.5 | 653.5 | 3.32× faster |
| 3D vector unary plus | pre-existing rows | 443.5 | 133.6 | 3.32× faster |
| 2D vector unary plus | pre-existing rows | 443.5 | 133.5 | 3.32× faster |
| Output reuse: cumsum | 512 × 3, float64 | 7,090.0 | 2,130.0 | 3.33× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 3,000.0 | 900.0 | 3.33× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 800.0 | 240.0 | 3.33× faster |
| Output reuse: not equal | 8 × 3, float64 | 700.0 | 210.0 | 3.33× faster |
| Output reuse: less equal | 8 × 3, float64 | 700.0 | 210.0 | 3.33× faster |
| Output reuse: greater equal | 8 × 3, float64 | 700.0 | 210.0 | 3.33× faster |
| frombuffer.offset | 3 elements | 555.0 | 166.5 | 3.33× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,400.0 | 3.36× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,400.0 | 3.36× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,990.0 | 890.0 | 3.36× faster |
| fliplr | 3 elements | 425.0 | 126.5 | 3.36× faster |
| distance | 1,024 elements | 2,638.9 | 783.9 | 3.37× faster |
| diag | 32 elements | 1,713.0 | 508.5 | 3.37× faster |
| 2D vector addition | indexed row, tuple as left operand | 1,018.4 | 302.1 | 3.37× faster |
| Arguments: index range | 512 × 3, float64 | 31,815.0 | 9,425.0 | 3.38× faster |
| Output reuse: equal | 8 × 3, float64 | 710.0 | 210.0 | 3.38× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 710.0 | 210.0 | 3.38× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,520.0 | 1,040.0 | 3.38× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,700.0 | 3,750.0 | 3.39× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,100.0 | 1,800.0 | 3.39× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,900.0 | 4,100.0 | 3.39× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,450.0 | 1,900.0 | 3.39× faster |
| broadcast arrays | 1,024 elements | 1,447.5 | 426.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 500.0 | 3.40× faster |
| integer operator.positive | 3 elements, int64 | 445.3 | 130.9 | 3.40× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 1,700.0 | 3.41× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,700.0 | 4,300.0 | 3.42× faster |
| linspace: endpoint=False | 512 samples | 5,170.0 | 1,510.0 | 3.42× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 16,505.0 | 4,820.0 | 3.42× faster |
| int64 | scalar 1,024 | 346.0 | 101.0 | 3.43× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 962.5 | 280.9 | 3.43× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,400.0 | 4,200.0 | 3.43× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,400.0 | 3.43× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 1,400.0 | 3.43× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,800.0 | 1,400.0 | 3.43× faster |
| Output reuse: less | 8 × 3, float64 | 720.0 | 210.0 | 3.43× faster |
| Output reuse: greater | 8 × 3, float64 | 720.0 | 210.0 | 3.43× faster |
| Array method: min | 3 elements | 681.3 | 198.6 | 3.43× faster |
| copy | 1,024 elements | 1,049.0 | 305.5 | 3.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,550.0 | 1,900.0 | 3.45× faster |
| integer operator.negative | 3 elements, int64 | 458.7 | 132.8 | 3.45× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,100.0 | 3,500.0 | 3.46× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,800.0 | 3,700.0 | 3.46× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,200.0 | 4,100.0 | 3.46× faster |
| random.rand | 3 elements | 664.0 | 191.5 | 3.47× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,800.0 | 3,400.0 | 3.47× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,955.0 | 2,290.0 | 3.47× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,965.0 | 850.0 | 3.49× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,005.0 | 288.1 | 3.49× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,077.3 | 308.6 | 3.49× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,300.0 | 1,800.0 | 3.50× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,900.0 | 3,400.0 | 3.50× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,300.0 | 1,800.0 | 3.50× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 1,600.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| Array method: max | 3 elements | 695.7 | 198.6 | 3.50× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,450.0 | 1,550.0 | 3.52× faster |
| Array protocol: iter | 3 int64 elements | 639.9 | 181.9 | 3.52× faster |
| broadcast arrays | 3 elements | 1,482.0 | 421.0 | 3.52× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,700.0 | 1,900.0 | 3.53× faster |
| moveaxis | 1 × 3 | 2,452.5 | 695.0 | 3.53× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,730.0 | 490.0 | 3.53× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,500.0 | 3.53× faster |
| Array method: sum | 1,024 elements | 962.6 | 271.6 | 3.54× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,700.0 | 3,300.0 | 3.55× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,224.4 | 344.8 | 3.55× faster |
| eye | 32 × 32 | 1,718.0 | 483.5 | 3.55× faster |
| integer operator.absolute | 3 elements, int64 | 466.9 | 131.4 | 3.55× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,150.0 | 3,700.0 | 3.55× faster |
| vstack | 3 elements | 2,338.5 | 657.0 | 3.56× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 820.0 | 230.0 | 3.57× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 1,036.3 | 290.4 | 3.57× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,500.0 | 700.0 | 3.57× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,500.0 | 700.0 | 3.57× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,500.0 | 700.0 | 3.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,500.0 | 700.0 | 3.57× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,500.0 | 700.0 | 3.57× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,500.0 | 700.0 | 3.57× faster |
| isposinf | 1,024 elements | 3,374.0 | 944.0 | 3.57× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,650.0 | 1,300.0 | 3.58× faster |
| moveaxis | 16 × 64 | 2,440.0 | 681.5 | 3.58× faster |
| isclose | 1,024 elements | 21,843.5 | 6,079.5 | 3.59× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 750.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D vector addition | indexed row, tuple as right operand | 1,040.4 | 288.7 | 3.60× faster |
| integer operator.add | 1,024 elements, int64 | 1,206.7 | 334.5 | 3.61× faster |
| Arguments: var ddof | 512 × 3, float64 | 31,300.0 | 8,675.0 | 3.61× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,350.0 | 3,700.0 | 3.61× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,435.0 | 2,060.0 | 3.61× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,540.0 | 980.0 | 3.61× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,079.1 | 298.7 | 3.61× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 998.0 | 275.7 | 3.62× faster |
| divmod | 3 elements | 1,126.2 | 310.7 | 3.62× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| cumsum | 1,024 elements | 4,289.5 | 1,181.0 | 3.63× faster |
| diff | 1,024 elements | 2,946.5 | 811.0 | 3.63× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 1,046.8 | 287.5 | 3.64× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,076.7 | 295.6 | 3.64× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 1,043.1 | 285.3 | 3.66× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,083.2 | 296.1 | 3.66× faster |
| flatnonzero | 3 elements | 1,195.5 | 326.5 | 3.66× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 27,500.0 | 7,500.0 | 3.67× faster |
| reshape | 3 elements | 1,039.0 | 283.0 | 3.67× faster |
| int64 | scalar 3 | 347.0 | 94.5 | 3.67× faster |
| integer operator.invert | 3 elements, int64 | 505.3 | 137.6 | 3.67× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,043.0 | 283.8 | 3.68× faster |
| trace | 32 × 32 | 1,361.0 | 369.5 | 3.68× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,000.0 | 3,800.0 | 3.68× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 1,058.7 | 287.2 | 3.69× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,950.0 | 800.0 | 3.69× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,750.0 | 4,000.0 | 3.69× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,300.0 | 3.69× faster |
| 3D vector negation | pre-existing rows | 459.5 | 124.3 | 3.70× faster |
| rollaxis | 16 × 64 | 852.5 | 230.5 | 3.70× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,088.5 | 294.1 | 3.70× faster |
| 2D vector negation | pre-existing rows | 458.5 | 123.6 | 3.71× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,600.0 | 700.0 | 3.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,600.0 | 700.0 | 3.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,600.0 | 700.0 | 3.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,600.0 | 700.0 | 3.71× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,085.3 | 292.1 | 3.72× faster |
| unique: return index | 512 elements | 16,465.0 | 4,430.0 | 3.72× faster |
| intp | scalar 3 | 346.0 | 93.0 | 3.72× faster |
| intp | scalar 1,024 | 350.0 | 94.0 | 3.72× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,800.0 | 750.0 | 3.73× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,100.0 | 1,900.0 | 3.74× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,850.0 | 3,700.0 | 3.74× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,000.0 | 1,600.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,700.0 | 720.0 | 3.75× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,430.0 | 1,180.0 | 3.75× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,900.0 | 3,700.0 | 3.76× faster |
| Output reuse: stack | 8 × 3, float64 | 2,600.0 | 690.0 | 3.77× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,400.0 | 3.79× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,400.0 | 3.79× faster |
| Arguments: searchsorted right | 8 elements | 1,250.0 | 330.0 | 3.79× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,900.0 | 500.0 | 3.80× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,900.0 | 500.0 | 3.80× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,820.0 | 1,265.0 | 3.81× faster |
| Output reuse: take | 512 × 3, float64 | 6,040.0 | 1,580.0 | 3.82× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,150.0 | 3,700.0 | 3.82× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 28,300.0 | 7,400.0 | 3.82× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| eye | 2 × 2 | 1,441.5 | 374.0 | 3.85× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,700.0 | 700.0 | 3.86× faster |
| stack | 1,024 elements | 3,273.8 | 847.7 | 3.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 750.0 | 3.87× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,200.0 | 1,600.0 | 3.88× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 3,100.0 | 800.0 | 3.88× faster |
| expand dims | 1,024 elements | 1,494.0 | 385.5 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.0 | 1,700.0 | 3.88× faster |
| Output reuse: prod | 512 × 3, float64 | 6,470.0 | 1,665.0 | 3.89× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,950.0 | 1,010.0 | 3.91× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,510.0 | 1,150.0 | 3.92× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,750.0 | 700.0 | 3.93× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,750.0 | 700.0 | 3.93× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,750.0 | 700.0 | 3.93× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,750.0 | 700.0 | 3.93× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,800.0 | 3,000.0 | 3.93× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 391.5 | 99.5 | 3.93× faster |
| identity | 2 × 2 | 1,781.0 | 452.5 | 3.94× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,200.0 | 1,300.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,600.0 | 2,900.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,800.0 | 700.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| identity | 32 × 32 | 2,264.5 | 564.0 | 4.02× faster |
| positive | 1,024 elements | 837.1 | 207.4 | 4.04× faster |
| allclose | 1,024 elements | 23,557.5 | 5,811.5 | 4.05× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,900.0 | 1,700.0 | 4.06× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,900.0 | 1,700.0 | 4.06× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,500.0 | 1,600.0 | 4.06× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 1,300.0 | 4.08× faster |
| Array method: any | 3 elements | 1,457.5 | 357.0 | 4.08× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,805.0 | 1,170.0 | 4.11× faster |
| 2D vector subtraction | existing row, tuple as left operand | 810.1 | 196.9 | 4.11× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,350.0 | 570.0 | 4.12× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D vector subtraction | existing row, tuple as right operand | 811.8 | 195.9 | 4.14× faster |
| full like | 3 elements | 1,045.5 | 251.0 | 4.17× faster |
| cross | 1,024 × 3 | 26,220.0 | 6,294.4 | 4.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 600.0 | 4.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,500.0 | 600.0 | 4.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| trace | 1 × 3 | 1,340.0 | 321.5 | 4.17× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 26,300.0 | 6,300.0 | 4.17× faster |
| 2D vector addition | existing row, tuple as right operand | 803.3 | 192.2 | 4.18× faster |
| ravel multi index | 3 elements | 1,163.0 | 278.0 | 4.18× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,700.0 | 1,600.0 | 4.19× faster |
| Arguments: index range | 8 × 3, float64 | 2,680.0 | 640.0 | 4.19× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 807.9 | 192.9 | 4.19× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 807.9 | 192.7 | 4.19× faster |
| meshgrid | two 32-element vectors | 14,852.5 | 3,542.5 | 4.19× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,500.0 | 1,550.0 | 4.19× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,500.0 | 1,550.0 | 4.19× faster |
| 2D vector addition | existing row, tuple as left operand | 805.8 | 191.6 | 4.21× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,430.0 | 340.0 | 4.21× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 842.6 | 200.0 | 4.21× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,950.0 | 700.0 | 4.21× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,950.0 | 700.0 | 4.21× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 806.4 | 191.1 | 4.22× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 846.8 | 200.4 | 4.23× faster |
| 3D vector addition | existing row, tuple as right operand | 844.4 | 199.8 | 4.23× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 1,300.0 | 4.23× faster |
| 3D vector subtraction | existing row, tuple as left operand | 847.2 | 200.2 | 4.23× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 14,605.0 | 3,445.0 | 4.24× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 1,250.0 | 4.24× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,550.0 | 600.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,550.0 | 600.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| broadcast to | 3 elements | 2,589.5 | 607.5 | 4.26× faster |
| ix  | 1,024 elements | 2,151.5 | 504.5 | 4.26× faster |
| Arguments: std ddof | 512 × 3, float64 | 32,650.0 | 7,645.0 | 4.27× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,990.0 | 700.0 | 4.27× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| 3D vector addition | existing row, tuple as left operand | 846.3 | 197.0 | 4.30× faster |
| full | 3 elements | 775.5 | 180.5 | 4.30× faster |
| broadcast to | 1,024 elements | 2,592.0 | 603.0 | 4.30× faster |
| Output reuse: std | 512 × 3, float64 | 28,545.0 | 6,630.0 | 4.31× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 807.7 | 187.5 | 4.31× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,500.0 | 1,500.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,500.0 | 1,500.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 854.8 | 197.1 | 4.34× faster |
| ix  | 3 elements | 2,123.2 | 488.8 | 4.34× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,100.0 | 1,400.0 | 4.36× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,230.0 | 740.0 | 4.36× faster |
| 3D vector subtraction | existing row, tuple as right operand | 861.0 | 197.2 | 4.37× faster |
| Arguments: full like shape | 512 × 3, float64 | 2,010.0 | 460.0 | 4.37× faster |
| repeat | 3 elements | 1,110.5 | 254.0 | 4.37× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,000.0 | 1,600.0 | 4.38× faster |
| integer positive | 1,024 elements, int64 | 906.7 | 206.7 | 4.39× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,160.0 | 720.0 | 4.39× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,975.0 | 450.0 | 4.39× faster |
| Output reuse: var | 512 × 3, float64 | 28,085.0 | 6,395.0 | 4.39× faster |
| integer operator.positive | 1,024 elements, int64 | 1,010.3 | 230.0 | 4.39× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,890.0 | 430.0 | 4.40× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 26,400.0 | 6,000.0 | 4.40× faster |
| vecdot | 3 elements | 896.5 | 203.0 | 4.42× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,300.0 | 1,200.0 | 4.42× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,650.0 | 600.0 | 4.42× faster |
| expand dims | 3 elements | 1,549.5 | 350.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 650.0 | 4.46× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 650.0 | 4.46× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,060.0 | 460.0 | 4.48× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,060.0 | 460.0 | 4.48× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,350.0 | 300.0 | 4.50× faster |
| Output reuse: radians | 512 × 3, float64 | 2,640.0 | 585.0 | 4.51× faster |
| integer divide | 3 elements, int64 | 1,020.3 | 226.0 | 4.51× faster |
| rad2deg | 1,024 elements | 2,035.6 | 450.4 | 4.52× faster |
| outer | 1,024 elements | 17,066.5 | 3,776.0 | 4.52× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,440.0 | 760.0 | 4.53× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,610.0 | 355.0 | 4.54× faster |
| determinant | 32 × 32 | 10,617.0 | 2,340.8 | 4.54× faster |
| degrees | 1,024 elements | 2,138.0 | 469.5 | 4.55× faster |
| integer true divide | 3 elements, int64 | 1,032.5 | 226.7 | 4.55× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,400.0 | 1,400.0 | 4.57× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,200.0 | 700.0 | 4.57× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 879.0 | 191.1 | 4.60× faster |
| stack | 3 elements | 2,336.3 | 505.4 | 4.62× faster |
| broadcast shapes | 1,024 elements | 1,447.5 | 313.0 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 1,100.0 | 4.64× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,500.0 | 1,400.0 | 4.64× faster |
| sum function: out | 8 × 4 × 3, float64 | 3,250.0 | 700.0 | 4.64× faster |
| broadcast shapes | 3 elements | 1,453.5 | 312.5 | 4.65× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,600.0 | 1,200.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,360.0 | 720.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,400.0 | 300.0 | 4.67× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,540.0 | 330.0 | 4.67× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 9,385.0 | 2,010.0 | 4.67× faster |
| matmul | 3 elements | 877.8 | 187.7 | 4.68× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,150.0 | 1,100.0 | 4.68× faster |
| full like | 1,024 elements | 1,465.5 | 313.0 | 4.68× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,495.0 | 1,600.0 | 4.68× faster |
| all | 1,024 elements | 3,319.5 | 704.8 | 4.71× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,600.0 | 1,400.0 | 4.71× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,300.0 | 700.0 | 4.71× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,630.0 | 345.0 | 4.72× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,200.0 | 1,100.0 | 4.73× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 1,100.0 | 4.73× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 25,600.0 | 5,400.0 | 4.74× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,850.0 | 600.0 | 4.75× faster |
| linalg.det | 32 × 32 | 11,064.5 | 2,321.1 | 4.77× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,100.0 | 650.0 | 4.77× faster |
| Arguments: var dtype | 512 × 3, float64 | 27,860.0 | 5,805.0 | 4.80× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,400.0 | 500.0 | 4.80× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,400.0 | 500.0 | 4.80× faster |
| Array method: mean | 1,024 elements | 2,615.0 | 544.5 | 4.80× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 1,100.0 | 4.82× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 1,100.0 | 4.82× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,400.0 | 700.0 | 4.86× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,430.0 | 910.0 | 4.87× faster |
| Arguments: index tuple | 8 × 3, float64 | 2,100.0 | 430.0 | 4.88× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,600.0 | 1,350.0 | 4.89× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 7,445.0 | 1,520.0 | 4.90× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 550.0 | 4.91× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,950.0 | 600.0 | 4.92× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,445.0 | 700.0 | 4.92× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,400.0 | 1,300.0 | 4.92× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 650.0 | 4.92× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 3,200.0 | 650.0 | 4.92× faster |
| std | 1,024 elements | 13,431.5 | 2,728.0 | 4.92× faster |
| interp | 3 elements | 1,100.5 | 223.5 | 4.92× faster |
| full | 1,024 elements | 1,045.0 | 211.0 | 4.95× faster |
| searchsorted | 3 elements | 1,041.5 | 210.0 | 4.96× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,450.0 | 1,300.0 | 4.96× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,990.0 | 400.0 | 4.97× faster |
| where | 3 elements | 964.4 | 193.8 | 4.98× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,535.0 | 710.0 | 4.98× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,500.0 | 1,300.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,500.0 | 1,300.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,500.0 | 1,300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,500.0 | 1,300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,610.0 | 320.0 | 5.03× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,295.0 | 850.0 | 5.05× faster |
| Output reuse: mean | 512 × 3, float64 | 10,110.0 | 1,995.0 | 5.07× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,600.0 | 1,300.0 | 5.08× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,100.0 | 1,000.0 | 5.10× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,200.0 | 4,700.0 | 5.15× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,075.0 | 2,340.0 | 5.16× faster |
| Arguments: unique equal nan | 512 elements | 14,665.0 | 2,830.0 | 5.18× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,300.0 | 250.0 | 5.20× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,300.0 | 250.0 | 5.20× faster |
| Arguments: var correction | 512 × 3, float64 | 31,315.0 | 5,970.0 | 5.25× faster |
| hstack | 1,024 elements | 2,370.4 | 451.6 | 5.25× faster |
| Arguments: prod dtype | 512 × 3, float64 | 8,980.0 | 1,710.0 | 5.25× faster |
| Array protocol: repr | 1,024 int64 elements | 34,589.0 | 6,535.9 | 5.29× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,900.0 | 1,300.0 | 5.31× faster |
| Arguments: std correction | 512 × 3, float64 | 32,435.0 | 6,070.0 | 5.34× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,070.0 | 200.0 | 5.35× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 10,690.0 | 1,980.0 | 5.40× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 10,445.0 | 1,930.0 | 5.41× faster |
| fabs | 1,024 elements | 2,705.5 | 499.5 | 5.42× faster |
| Array method: sum | 3 elements | 627.6 | 115.1 | 5.45× faster |
| in-place bitwise or | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise xor | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place left shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,460.0 | 810.0 | 5.51× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,185.0 | 3,470.0 | 5.53× faster |
| Arguments: std dtype | 512 × 3, float64 | 34,315.0 | 6,200.0 | 5.53× faster |
| meshgrid | two 3-element vectors | 13,421.0 | 2,422.0 | 5.54× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,275.0 | 410.0 | 5.55× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,475.0 | 805.0 | 5.56× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,900.0 | 700.0 | 5.57× faster |
| integer operator.matmul | 3 elements, int64 | 1,002.5 | 179.9 | 5.57× faster |
| array | 1,024 elements | 35,951.5 | 6,422.5 | 5.60× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| integer operator.true divide | 3 elements, int64 | 1,063.5 | 189.1 | 5.62× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,800.0 | 1,200.0 | 5.67× faster |
| repeat | 1,024 elements | 7,479.5 | 1,316.5 | 5.68× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,850.0 | 500.0 | 5.70× faster |
| argmax | 3 elements | 1,093.0 | 191.5 | 5.71× faster |
| 2D vector cross product | pre-existing rows | 507.1 | 88.6 | 5.72× faster |
| argmin | 3 elements | 1,097.5 | 191.0 | 5.75× faster |
| zeros like: dtype=bool | 8 elements | 1,270.0 | 220.0 | 5.77× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| Arguments: array split axis | 8 × 3, float64 | 6,740.0 | 1,160.0 | 5.81× faster |
| sum | 1,024 elements | 1,701.9 | 289.7 | 5.87× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,835.0 | 1,160.0 | 5.89× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,950.0 | 500.0 | 5.90× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,500.0 | 1,100.0 | 5.91× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 69,655.0 | 11,750.0 | 5.93× faster |
| nansum | 1,024 elements, finite/NaN | 10,508.5 | 1,772.0 | 5.93× faster |
| Arguments: array split axis | 512 × 3, float64 | 6,590.0 | 1,100.0 | 5.99× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 9,600.0 | 1,600.0 | 6.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 4,200.0 | 700.0 | 6.00× faster |
| in-place bitwise and | 3 elements | 1,200.0 | 200.0 | 6.00× faster |
| in-place right shift | 3 elements | 1,200.0 | 200.0 | 6.00× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 77,190.0 | 12,860.0 | 6.00× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,745.0 | 790.0 | 6.01× faster |
| zeros like: dtype=float | 8 elements | 1,270.0 | 210.0 | 6.05× faster |
| argsort | 3 elements, non-monotonic | 1,376.0 | 227.0 | 6.06× faster |
| Array method: mean | 3 elements | 2,258.5 | 372.0 | 6.07× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,510.0 | 3,200.0 | 6.10× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 71,735.0 | 11,765.0 | 6.10× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,940.0 | 810.0 | 6.10× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 76,885.0 | 12,605.0 | 6.10× faster |
| around | 3 elements | 1,106.5 | 180.5 | 6.13× faster |
| zeros like: dtype=int | 8 elements | 1,290.0 | 210.0 | 6.14× faster |
| ravel multi index | 1,024 elements | 6,400.5 | 1,034.0 | 6.19× faster |
| operator.matmul | 3 elements | 960.0 | 155.0 | 6.19× faster |
| zeros like: dtype=bool | 512 elements | 1,370.0 | 220.0 | 6.23× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 400.0 | 6.25× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 4,445.0 | 710.0 | 6.26× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,900.0 | 1,100.0 | 6.27× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,970.0 | 780.0 | 6.37× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,700.0 | 1,050.0 | 6.38× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,400.0 | 1,000.0 | 6.40× faster |
| zeros like: dtype=int | 512 elements | 1,480.0 | 230.0 | 6.43× faster |
| zeros like: dtype=float | 512 elements | 1,490.0 | 230.0 | 6.48× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 11,690.0 | 1,800.0 | 6.49× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 400.0 | 6.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,600.0 | 400.0 | 6.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,300.0 | 200.0 | 6.50× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,880.0 | 750.0 | 6.51× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,830.0 | 280.0 | 6.54× faster |
| Arguments: prod dtype | 8 × 3, float64 | 3,015.0 | 460.0 | 6.55× faster |
| argwhere | 1,024 elements | 7,403.7 | 1,129.5 | 6.55× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 26,950.0 | 4,100.0 | 6.57× faster |
| Array method: all | 3 elements | 1,328.7 | 200.7 | 6.62× faster |
| deg2rad | 1,024 elements | 2,118.3 | 319.4 | 6.63× faster |
| zeros like | 1,024 elements | 1,357.7 | 204.4 | 6.64× faster |
| Output reuse: amin | 8 × 3, float64 | 2,140.0 | 320.0 | 6.69× faster |
| radians | 1,024 elements | 2,037.7 | 303.6 | 6.71× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,450.0 | 2,150.0 | 6.72× faster |
| Output reuse: sum | 8 × 3, float64 | 1,950.0 | 290.0 | 6.72× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,750.0 | 260.0 | 6.73× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,830.0 | 270.0 | 6.78× faster |
| Output reuse: amax | 8 × 3, float64 | 2,180.0 | 320.0 | 6.81× faster |
| ones | 1,024 elements | 1,236.9 | 180.0 | 6.87× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,395.0 | 490.0 | 6.93× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,200.0 | 600.0 | 7.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| tile | 3 elements | 3,029.0 | 430.5 | 7.04× faster |
| unique: return index, return counts, return inverse | 512 elements | 34,230.0 | 4,830.0 | 7.09× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,385.0 | 1,040.0 | 7.10× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,710.0 | 240.0 | 7.12× faster |
| zeros like | 3 elements | 1,024.1 | 143.6 | 7.13× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,860.0 | 400.0 | 7.15× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,435.0 | 480.0 | 7.16× faster |
| unique with inverse indices | 512 elements, int64, reversed | 29,450.0 | 4,100.0 | 7.18× faster |
| ones like | 3 elements | 1,326.0 | 184.5 | 7.19× faster |
| inner | 3 elements | 1,005.5 | 139.5 | 7.21× faster |
| prod | 3 elements | 1,365.5 | 189.0 | 7.22× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,330.0 | 460.0 | 7.24× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| indices | 2 × 2 | 2,733.5 | 375.5 | 7.28× faster |
| Array method: any | 1,024 elements | 2,651.0 | 363.5 | 7.29× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,485.0 | 340.0 | 7.31× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,470.0 | 200.0 | 7.35× faster |
| ones like | 1,024 elements | 1,616.0 | 219.0 | 7.38× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 14,800.0 | 2,000.0 | 7.40× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,260.0 | 8,130.0 | 7.54× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,475.0 | 8,130.0 | 7.56× faster |
| Arguments: interp period | 8 elements | 12,545.0 | 1,640.0 | 7.65× faster |
| ptp | 3 elements | 2,387.0 | 311.0 | 7.68× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,605.0 | 725.0 | 7.73× faster |
| Arguments: diff order axis | 8 × 3, float64 | 5,355.0 | 690.0 | 7.76× faster |
| Output reuse: prod | 8 × 3, float64 | 1,950.0 | 250.0 | 7.80× faster |
| mean method: out | 512 × 4 × 3, float64 | 62,000.0 | 7,915.0 | 7.83× faster |
| mean | 1,024 elements | 3,075.5 | 392.5 | 7.84× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 62,460.0 | 7,965.0 | 7.84× faster |
| cumsum | 3 elements | 1,601.0 | 204.0 | 7.85× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 58,495.0 | 7,450.0 | 7.85× faster |
| round | 3 elements | 1,087.7 | 138.3 | 7.86× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,810.0 | 230.0 | 7.87× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 62,235.0 | 7,900.0 | 7.88× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 62,295.0 | 7,860.0 | 7.93× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,480.0 | 690.0 | 7.94× faster |
| random.uniform | 3 elements | 1,923.5 | 241.5 | 7.96× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,000.0 | 500.0 | 8.00× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,290.0 | 410.0 | 8.02× faster |
| ones | 3 elements | 940.5 | 117.2 | 8.02× faster |
| mean function: out | 512 × 4 × 3, float64 | 62,220.0 | 7,720.0 | 8.06× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,275.0 | 7,460.0 | 8.08× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 318,415.0 | 39,200.0 | 8.12× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 62,880.0 | 7,680.0 | 8.19× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,570.0 | 680.0 | 8.19× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,100.0 | 500.0 | 8.20× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 63,045.0 | 7,645.0 | 8.25× faster |
| interp.unordered | 3 elements | 1,887.0 | 226.5 | 8.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,530.0 | 660.0 | 8.38× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,370.0 | 280.0 | 8.46× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 63,040.0 | 7,440.0 | 8.47× faster |
| linspace | 1,024 elements | 6,119.2 | 716.0 | 8.55× faster |
| hstack | 3 elements | 1,634.3 | 190.8 | 8.57× faster |
| 3D vector dot product | pre-existing rows | 752.9 | 87.4 | 8.61× faster |
| diagflat | 32 elements | 5,299.0 | 615.0 | 8.62× faster |
| interp.periodic | 3 elements | 11,907.0 | 1,381.5 | 8.62× faster |
| clip | 3 elements | 2,019.8 | 233.4 | 8.65× faster |
| any | 3 elements | 2,213.0 | 255.5 | 8.66× faster |
| isneginf | 3 elements | 1,587.0 | 182.5 | 8.70× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,740.0 | 200.0 | 8.70× faster |
| dot | 3 elements | 719.0 | 82.5 | 8.72× faster |
| outer | 3 elements | 2,278.0 | 261.0 | 8.73× faster |
| 2D vector dot product | pre-existing rows | 755.9 | 86.5 | 8.74× faster |
| sum method: out | 512 × 4 × 3, float64 | 59,855.0 | 6,830.0 | 8.76× faster |
| Arguments: unique options | 512 elements | 37,905.0 | 4,270.0 | 8.88× faster |
| linspace: dtype=int64 | 8 samples | 6,330.0 | 710.0 | 8.92× faster |
| Output reuse: all | 8 × 3, float64 | 2,140.0 | 240.0 | 8.92× faster |
| unique: return index | 8 elements | 5,810.0 | 650.0 | 8.94× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 60,255.0 | 6,695.0 | 9.00× faster |
| sum function: out | 512 × 4 × 3, float64 | 60,740.0 | 6,640.0 | 9.15× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,950.0 | 1,800.0 | 9.42× faster |
| tile | 1,024 elements | 3,880.5 | 409.5 | 9.48× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,200.0 | 1,700.0 | 9.53× faster |
| Output reuse: any | 8 × 3, float64 | 2,195.0 | 230.0 | 9.54× faster |
| diagflat | 3 elements | 4,638.0 | 485.5 | 9.55× faster |
| amax | 3 elements | 1,296.2 | 135.5 | 9.57× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 17,300.0 | 1,800.0 | 9.61× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,840.0 | 190.0 | 9.68× faster |
| amin | 3 elements | 1,320.2 | 135.4 | 9.75× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 18,800.0 | 1,900.0 | 9.89× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 65,195.0 | 6,575.0 | 9.92× faster |
| linspace: dtype=float64 | 8 samples | 5,660.0 | 570.0 | 9.93× faster |
| Output reuse: all | 512 × 3, float64 | 9,755.0 | 980.0 | 9.95× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 21,000.0 | 2,090.0 | 10.05× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,920.0 | 2,080.0 | 10.06× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 9,170.0 | 910.0 | 10.08× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 21,605.0 | 2,140.0 | 10.10× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,150.0 | 210.0 | 10.24× faster |
| cumprod | 3 elements | 1,477.9 | 141.5 | 10.44× faster |
| sum | 3 elements | 1,378.9 | 132.0 | 10.45× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,300.0 | 220.0 | 10.45× faster |
| linspace: dtype=bool | 8 samples | 5,820.0 | 550.0 | 10.58× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,200.0 | 300.0 | 10.67× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,410.0 | 410.0 | 10.76× faster |
| 3D vector squared length | pre-existing rows | 819.5 | 75.7 | 10.83× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 17,465.0 | 1,610.0 | 10.85× faster |
| unique: axis=0, return counts | 512 × 2 | 247,995.0 | 22,540.0 | 11.00× faster |
| squared length | 3 elements | 786.4 | 71.0 | 11.08× faster |
| 2D vector squared length | pre-existing rows | 829.2 | 74.1 | 11.19× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,590.0 | 410.0 | 11.20× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,380.0 | 300.0 | 11.27× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,600.0 | 230.0 | 11.30× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,600.0 | 1,200.0 | 11.33× faster |
| nansum | 3 elements, finite/NaN | 4,148.0 | 366.0 | 11.33× faster |
| isposinf | 3 elements | 2,023.0 | 178.0 | 11.37× faster |
| mean | 3 elements | 2,559.0 | 220.0 | 11.63× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,400.0 | 1,150.0 | 11.65× faster |
| linspace: endpoint=False | 8 samples | 4,710.0 | 400.0 | 11.78× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,430.0 | 290.0 | 11.83× faster |
| unique: axis=0, return index | 512 × 2 | 268,625.0 | 22,515.0 | 11.93× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,450.0 | 1,200.0 | 12.04× faster |
| linspace: retstep=True | 8 samples | 5,120.0 | 425.0 | 12.05× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 288,540.0 | 23,695.0 | 12.18× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,450.0 | 1,100.0 | 12.23× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,960.0 | 160.0 | 12.25× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,500.0 | 1,100.0 | 12.27× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,000.0 | 400.0 | 12.50× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,150.0 | 1,100.0 | 12.86× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,200.0 | 1,100.0 | 12.91× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,200.0 | 400.0 | 13.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,300.0 | 1,100.0 | 13.00× faster |
| all | 3 elements | 2,001.8 | 140.4 | 14.26× faster |
| 2D vector length (norm) | pre-existing rows | 1,421.1 | 99.6 | 14.27× faster |
| squared distance | 3 elements | 1,290.0 | 90.1 | 14.32× faster |
| 3D vector distance | pre-existing rows | 2,084.7 | 145.0 | 14.38× faster |
| 3D vector squared distance | pre-existing rows | 1,362.4 | 94.0 | 14.49× faster |
| unravel index | 1,024 elements | 17,018.0 | 1,173.0 | 14.51× faster |
| 2D vector distance | pre-existing rows | 2,065.3 | 142.3 | 14.51× faster |
| distance | 3 elements | 1,994.7 | 137.1 | 14.55× faster |
| random.randint | 3 elements | 4,760.0 | 323.5 | 14.71× faster |
| linalg.norm | 3 elements | 1,350.8 | 91.3 | 14.80× faster |
| 3D vector length (norm) | pre-existing rows | 1,436.8 | 96.9 | 14.83× faster |
| 2D vector squared distance | pre-existing rows | 1,359.5 | 91.1 | 14.92× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,985.0 | 200.0 | 14.93× faster |
| roll | 1,024 elements | 8,235.0 | 543.5 | 15.15× faster |
| any | 1,024 elements | 3,914.0 | 255.0 | 15.35× faster |
| argwhere | 3 elements | 2,318.0 | 150.8 | 15.37× faster |
| 2D vector normalization | pre-existing rows | 2,350.4 | 151.4 | 15.52× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,585.0 | 230.0 | 15.59× faster |
| linspace: array endpoints, axis=1 | 8 samples | 16,280.0 | 1,040.0 | 15.65× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,600.0 | 800.0 | 15.75× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,650.0 | 800.0 | 15.81× faster |
| Output reuse: mean | 8 × 3, float64 | 4,380.0 | 275.0 | 15.93× faster |
| determinant | 3 × 3 | 2,857.5 | 178.1 | 16.04× faster |
| 3D vector normalization | pre-existing rows | 2,411.3 | 149.9 | 16.09× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,950.0 | 800.0 | 16.19× faster |
| linalg.det | 3 × 3 | 2,891.8 | 177.4 | 16.30× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,950.0 | 850.0 | 16.41× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 4,110.0 | 250.0 | 16.44× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,200.0 | 800.0 | 16.50× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,600.0 | 800.0 | 17.00× faster |
| Output reuse: var | 8 × 3, float64 | 10,730.0 | 630.0 | 17.03× faster |
| Output reuse: any | 512 × 3, float64 | 9,300.0 | 540.0 | 17.22× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,900.0 | 800.0 | 17.38× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,050.0 | 800.0 | 17.56× faster |
| normalize | 3 elements | 2,223.2 | 125.0 | 17.79× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,460.0 | 250.0 | 17.84× faster |
| roll | 3 elements | 8,113.0 | 453.0 | 17.91× faster |
| Output reuse: std | 8 × 3, float64 | 11,260.0 | 620.0 | 18.16× faster |
| unique: return counts | 8 elements | 10,220.0 | 560.0 | 18.25× faster |
| nanmax | 3 elements, finite/NaN | 3,126.5 | 170.5 | 18.34× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,600.0 | 600.0 | 19.33× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 13,600.0 | 700.0 | 19.43× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,475.0 | 280.0 | 19.55× faster |
| nanmin | 3 elements, finite/NaN | 3,344.0 | 170.5 | 19.61× faster |
| unique with inverse indices | 8 elements, int64, reversed | 13,900.0 | 700.0 | 19.86× faster |
| linspace | 3 elements | 4,852.8 | 242.8 | 19.99× faster |
| unique: return index, return counts, return inverse | 8 elements | 19,095.0 | 915.0 | 20.87× faster |
| Arguments: var ddof | 8 × 3, float64 | 12,610.0 | 600.0 | 21.02× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 15,300.0 | 700.0 | 21.86× faster |
| unique with inverse indices | 8 elements, float64, reversed | 15,300.0 | 700.0 | 21.86× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,500.0 | 500.0 | 23.00× faster |
| Array protocol: contains | 3 int64 elements | 1,755.5 | 74.8 | 23.47× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,850.0 | 500.0 | 23.70× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,000.0 | 500.0 | 24.00× faster |
| Arguments: std ddof | 8 × 3, float64 | 13,165.0 | 535.0 | 24.61× faster |
| Arguments: unique options | 8 elements | 21,510.0 | 820.0 | 26.23× faster |
| unique | 3 elements | 7,400.0 | 278.5 | 26.57× faster |
| Arguments: unique equal nan | 8 elements | 11,260.0 | 420.0 | 26.81× faster |
| Arguments: var correction | 8 × 3, float64 | 12,350.0 | 460.0 | 26.85× faster |
| std | 3 elements | 11,276.0 | 383.5 | 29.40× faster |
| Arguments: var dtype | 8 × 3, float64 | 12,450.0 | 420.0 | 29.64× faster |
| Arguments: std correction | 8 × 3, float64 | 12,940.0 | 415.0 | 31.18× faster |
| Arguments: std dtype | 8 × 3, float64 | 13,110.0 | 410.0 | 31.98× faster |
| isclose | 3 elements | 16,593.5 | 469.0 | 35.38× faster |
| unique: axis=0, return index | 8 × 2 | 33,980.0 | 670.0 | 50.72× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 49,005.0 | 955.0 | 51.31× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 52,505.0 | 950.0 | 55.27× faster |
| unique: axis=0, return counts | 8 × 2 | 41,620.0 | 680.0 | 61.21× faster |
| allclose | 3 elements | 20,985.5 | 335.5 | 62.55× faster |
| 3D vector cross product | pre-existing rows | 18,335.0 | 143.4 | 127.86× faster |
| cross | 3 elements | 17,911.5 | 135.4 | 132.29× faster |
| Array protocol: repr | 3 int64 elements | 22,806.0 | 106.5 | 214.14× faster |
| coplanar | 4 points | 22,343.5 | 70.5 | 316.93× faster |
| coplanar | 1,024 points | 1,376,628.0 | 2,079.0 | 662.16× faster |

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
