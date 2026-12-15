# nvarray common-path full benchmark (amd64, windows)

**2026-12-14 18:52 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1854/1997**
Median nvarray vs NumPy: **2.70× faster** · Average nvarray vs NumPy: **4.64× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: floor **NumPy wins** | 512 × 3, float64 | 830.0 | 3,465.0 | 4.17× slower |
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 860.0 | 3,520.0 | 4.09× slower |
| Output reuse: ceil **NumPy wins** | 512 × 3, float64 | 820.0 | 3,065.0 | 3.74× slower |
| maximum **NumPy wins** | 1,024 elements | 820.0 | 2,990.7 | 3.65× slower |
| minimum **NumPy wins** | 1,024 elements | 862.9 | 3,122.3 | 3.62× slower |
| argmin **NumPy wins** | 1,024 elements | 1,293.0 | 4,567.5 | 3.53× slower |
| Output reuse: maximum **NumPy wins** | 512 × 3, float64 | 1,420.0 | 5,010.0 | 3.53× slower |
| Output reuse: minimum **NumPy wins** | 512 × 3, float64 | 1,470.0 | 5,030.0 | 3.42× slower |
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 840.0 | 2,670.0 | 3.18× slower |
| trunc **NumPy wins** | 1,024 elements | 752.0 | 2,182.5 | 2.90× slower |
| fmin **NumPy wins** | 1,024 elements | 860.0 | 2,340.0 | 2.72× slower |
| floor **NumPy wins** | 1,024 elements | 753.0 | 2,039.4 | 2.71× slower |
| argmax **NumPy wins** | 1,024 elements | 1,268.5 | 3,429.5 | 2.70× slower |
| fmin.different **NumPy wins** | 1,024 elements | 805.5 | 2,138.5 | 2.65× slower |
| Output reuse: fmin **NumPy wins** | 512 × 3, float64 | 1,490.0 | 3,830.0 | 2.57× slower |
| ceil **NumPy wins** | 1,024 elements | 745.1 | 1,824.0 | 2.45× slower |
| fmax **NumPy wins** | 1,024 elements | 879.0 | 2,052.5 | 2.34× slower |
| Output reuse: sign **NumPy wins** | 512 × 3, float64 | 1,500.0 | 3,440.0 | 2.29× slower |
| Output reuse: fmax **NumPy wins** | 512 × 3, float64 | 1,460.0 | 3,220.0 | 2.21× slower |
| rint **NumPy wins** | 1,024 elements | 738.5 | 1,599.5 | 2.17× slower |
| Output reuse: isnan **NumPy wins** | 512 × 3, float64 | 670.0 | 1,440.0 | 2.15× slower |
| Output reuse: isfinite **NumPy wins** | 512 × 3, float64 | 710.0 | 1,450.0 | 2.04× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 1,430.0 | 2,800.0 | 1.96× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 1,430.0 | 2,790.0 | 1.95× slower |
| Output reuse: arccos **NumPy wins** | 512 × 3, float64 | 9,265.0 | 17,525.0 | 1.89× slower |
| 2D function addition with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 2,300.0 | 4,200.0 | 1.83× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 13,000.0 | 23,600.0 | 1.82× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 12,100.0 | 21,700.0 | 1.79× slower |
| 2D operator addition with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 2,300.0 | 4,000.0 | 1.74× slower |
| Output reuse: round **NumPy wins** | 512 × 3, float64 | 1,850.0 | 3,200.0 | 1.73× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 710.0 | 1,180.0 | 1.66× slower |
| Output reuse: power **NumPy wins** | 512 × 3, float64 | 26,905.0 | 43,760.0 | 1.63× slower |
| 2D cos finite-domain **NumPy wins** | 48 × 64, float64, reversed | 9,900.0 | 16,000.0 | 1.62× slower |
| Output reuse: arctan **NumPy wins** | 512 × 3, float64 | 8,150.0 | 13,160.0 | 1.61× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 2,728.9 | 4,396.8 | 1.61× slower |
| 2D cos finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 9,200.0 | 14,800.0 | 1.61× slower |
| Output reuse: arcsin **NumPy wins** | 512 × 3, float64 | 9,660.0 | 15,310.0 | 1.58× slower |
| 2D sin finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 9,500.0 | 14,900.0 | 1.57× slower |
| 2D sin finite-domain **NumPy wins** | 48 × 64, float64, reversed | 10,500.0 | 16,300.0 | 1.55× slower |
| Output reuse: sin **NumPy wins** | 512 × 3, float64 | 4,940.0 | 7,450.0 | 1.51× slower |
| Output reuse: signbit **NumPy wins** | 512 × 3, float64 | 660.0 | 980.0 | 1.48× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,315.0 | 1,920.0 | 1.46× slower |
| Output reuse: cos **NumPy wins** | 512 × 3, float64 | 4,565.0 | 6,660.0 | 1.46× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 17,700.0 | 25,400.0 | 1.44× slower |
| Array method: max **NumPy wins** | 1,024 elements | 945.5 | 1,356.6 | 1.43× slower |
| Output reuse: arctan2 **NumPy wins** | 512 × 3, float64 | 19,635.0 | 27,455.0 | 1.40× slower |
| pow **NumPy wins** | 1,024 elements | 17,866.0 | 24,741.0 | 1.38× slower |
| arctan **NumPy wins** | 1,024 elements | 5,883.5 | 8,125.0 | 1.38× slower |
| 2D function less-than with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 2,400.0 | 3,300.0 | 1.38× slower |
| Output reuse: sqrt **NumPy wins** | 512 × 3, float64 | 1,580.0 | 2,170.0 | 1.37× slower |
| sign **NumPy wins** | 1,024 elements | 1,579.7 | 2,157.1 | 1.37× slower |
| arcsin **NumPy wins** | 1,024 elements | 6,773.5 | 9,236.5 | 1.36× slower |
| Array method: min **NumPy wins** | 1,024 elements | 957.3 | 1,302.5 | 1.36× slower |
| logical xor **NumPy wins** | 1,024 elements | 2,123.2 | 2,858.4 | 1.35× slower |
| in-place mod **NumPy wins** | 1,024 elements | 8,500.0 | 11,400.0 | 1.34× slower |
| Output reuse: clip **NumPy wins** | 512 × 3, float64 | 3,190.0 | 4,270.0 | 1.34× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 17,800.0 | 23,800.0 | 1.34× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 3,354.4 | 4,463.6 | 1.33× slower |
| Output reuse: log10 **NumPy wins** | 512 × 3, float64 | 8,180.0 | 10,790.0 | 1.32× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, reversed | 18,800.0 | 24,700.0 | 1.31× slower |
| Output reuse: sinh **NumPy wins** | 512 × 3, float64 | 12,200.0 | 15,865.0 | 1.30× slower |
| Output reuse: log **NumPy wins** | 512 × 3, float64 | 7,805.0 | 10,115.0 | 1.30× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 23,720.0 | 30,285.0 | 1.28× slower |
| Output reuse: log1p **NumPy wins** | 512 × 3, float64 | 9,910.0 | 12,590.0 | 1.27× slower |
| power **NumPy wins** | 1,024 elements | 18,028.5 | 22,802.2 | 1.26× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, reversed | 19,000.0 | 23,800.0 | 1.25× slower |
| 2D tan finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 800.0 | 1,000.0 | 1.25× slower |
| 2D operator less-than with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 2,500.0 | 3,100.0 | 1.24× slower |
| searchsorted **NumPy wins** | 1,024 elements | 15,262.5 | 18,493.0 | 1.21× slower |
| 2D subtract with broadcast output **NumPy wins** | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 2,300.0 | 1.21× slower |
| arccos **NumPy wins** | 1,024 elements | 6,676.3 | 8,066.8 | 1.21× slower |
| sqrt **NumPy wins** | 1,024 elements | 1,176.1 | 1,418.9 | 1.21× slower |
| not equal **NumPy wins** | 1,024 elements | 722.7 | 871.6 | 1.21× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,400.0 | 6,500.0 | 1.20× slower |
| equal **NumPy wins** | 1,024 elements | 720.6 | 865.2 | 1.20× slower |
| 2D arctan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 18,200.0 | 21,800.0 | 1.20× slower |
| 2D log10 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 16,200.0 | 19,400.0 | 1.20× slower |
| Output reuse: equal **NumPy wins** | 512 × 3, float64 | 930.0 | 1,110.0 | 1.19× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,300.0 | 6,300.0 | 1.19× slower |
| Output reuse: tan **NumPy wins** | 512 × 3, float64 | 6,290.0 | 7,465.0 | 1.19× slower |
| Arguments: round decimals **NumPy wins** | 512 × 3, float64 | 4,145.0 | 4,910.0 | 1.18× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,600.0 | 6,600.0 | 1.18× slower |
| 2D arctan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 18,600.0 | 21,800.0 | 1.17× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 3,500.0 | 4,100.0 | 1.17× slower |
| sort **NumPy wins** | 1,024 elements, non-monotonic, repeated | 20,637.5 | 23,931.5 | 1.16× slower |
| arctan2 **NumPy wins** | 1,024 elements | 13,550.0 | 15,647.5 | 1.15× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,500.0 | 6,350.0 | 1.15× slower |
| 2D log finite-domain **NumPy wins** | 48 × 64, float64, reversed | 15,600.0 | 17,800.0 | 1.14× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 21,000.0 | 23,900.0 | 1.14× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,400.0 | 5,000.0 | 1.14× slower |
| 2D log finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 15,400.0 | 17,500.0 | 1.14× slower |
| 2D log1p finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 20,100.0 | 22,800.0 | 1.13× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,500.0 | 5,100.0 | 1.13× slower |
| 2D log10 finite-domain **NumPy wins** | 48 × 64, float64, reversed | 16,600.0 | 18,800.0 | 1.13× slower |
| sin **NumPy wins** | 1,024 elements | 4,301.3 | 4,849.7 | 1.13× slower |
| integer mod **NumPy wins** | 1,024 elements, int64 | 7,997.2 | 8,952.7 | 1.12× slower |
| integer remainder **NumPy wins** | 1,024 elements, int64 | 8,009.6 | 8,950.4 | 1.12× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 21,700.0 | 24,100.0 | 1.11× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 21,850.0 | 24,200.0 | 1.11× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,700.0 | 5,200.0 | 1.11× slower |
| cos **NumPy wins** | 1,024 elements | 4,295.9 | 4,747.2 | 1.11× slower |
| 2D log1p finite-domain **NumPy wins** | 48 × 64, float64, reversed | 20,800.0 | 22,900.0 | 1.10× slower |
| 2D arccos finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 1,000.0 | 1,100.0 | 1.10× slower |
| log10 **NumPy wins** | 1,024 elements | 5,875.0 | 6,427.0 | 1.09× slower |
| integer operator.remainder **NumPy wins** | 1,024 elements, int64 | 8,009.1 | 8,738.5 | 1.09× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,700.0 | 5,100.0 | 1.09× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 22,100.0 | 23,750.0 | 1.07× slower |
| Arguments: clip bounds **NumPy wins** | 512 × 3, float64 | 2,980.0 | 3,200.0 | 1.07× slower |
| true divide **NumPy wins** | 1,024 elements | 1,010.2 | 1,080.0 | 1.07× slower |
| divide **NumPy wins** | 1,024 elements | 1,022.8 | 1,091.3 | 1.07× slower |
| Output reuse: greater **NumPy wins** | 512 × 3, float64 | 920.0 | 980.0 | 1.07× slower |
| log **NumPy wins** | 1,024 elements | 5,691.5 | 6,043.5 | 1.06× slower |
| logical or **NumPy wins** | 1,024 elements | 1,624.5 | 1,715.2 | 1.06× slower |
| Output reuse: hypot **NumPy wins** | 512 × 3, float64 | 7,440.0 | 7,850.0 | 1.06× slower |
| Output reuse: not equal **NumPy wins** | 512 × 3, float64 | 920.0 | 970.0 | 1.05× slower |
| Arguments: divmod partial out **NumPy wins** | 512 × 3, float64 | 17,990.0 | 18,960.0 | 1.05× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 23,265.0 | 24,470.0 | 1.05× slower |
| Output reuse: logical xor **NumPy wins** | 512 × 3, float64 | 3,420.0 | 3,585.0 | 1.05× slower |
| asarray **NumPy wins** | 3 elements | 93.0 | 97.0 | 1.04× slower |
| 2D sinh finite-domain **NumPy wins** | 48 × 64, float64, reversed | 25,300.0 | 26,300.0 | 1.04× slower |
| 2D expm1 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 15,800.0 | 16,400.0 | 1.04× slower |
| round **NumPy wins** | 1,024 elements | 1,555.3 | 1,613.2 | 1.04× slower |
| sinh **NumPy wins** | 1,024 elements | 8,440.5 | 8,725.0 | 1.03× slower |
| Output reuse: less **NumPy wins** | 512 × 3, float64 | 950.0 | 980.0 | 1.03× slower |
| sqrt out **NumPy wins** | 512 elements | 825.0 | 850.0 | 1.03× slower |
| 2D axis 1 sum **NumPy wins** | 48 × 64 source, float64, reversed | 3,700.0 | 3,800.0 | 1.03× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,800.0 | 3,900.0 | 1.03× slower |
| random.rand **NumPy wins** | 1,024 elements | 7,113.0 | 7,297.0 | 1.03× slower |
| around **NumPy wins** | 1,024 elements | 1,672.5 | 1,712.5 | 1.02× slower |
| 2D sinh finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 25,100.0 | 25,700.0 | 1.02× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,300.0 | 6,400.0 | 1.02× slower |
| log1p **NumPy wins** | 1,024 elements | 7,602.5 | 7,717.5 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 93.5 | 94.5 | 1.01× slower |
| 2D expm1 finite-domain **NumPy wins** | 48 × 64, float64, reversed | 16,400.0 | 16,500.0 | 1.01× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 52.4 | 52.7 | 1.01× slower |
| asarray **NumPy wins** | 1,024 elements | 95.0 | 95.5 | 1.01× slower |
| logical and **NumPy wins** | 1,024 elements | 1,610.0 | 1,613.5 | 1.00× slower |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 3,900.0 | same speed |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 700.0 | 700.0 | same speed |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 700.0 | 700.0 | same speed |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 1,000.0 | same speed |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 1,000.0 | same speed |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 900.0 | 900.0 | same speed |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,500.0 | 6,450.0 | 1.01× faster |
| ascontiguousarray | 1,024 elements | 95.0 | 94.0 | 1.01× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 72,880.0 | 71,965.0 | 1.01× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 13,900.0 | 13,700.0 | 1.01× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,400.0 | 6,300.0 | 1.02× faster |
| Array protocol: len | 3 int64 elements | 53.2 | 52.3 | 1.02× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,400.0 | 5,300.0 | 1.02× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,900.0 | 3,800.0 | 1.03× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,350.0 | 5,200.0 | 1.03× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,370.0 | 3,270.0 | 1.03× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,500.0 | 6,300.0 | 1.03× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 75,630.0 | 73,260.0 | 1.03× faster |
| isnan | 1,024 elements | 980.0 | 943.0 | 1.04× faster |
| Output reuse: exp | 512 × 3, float64 | 7,590.0 | 7,275.0 | 1.04× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,400.0 | 9,000.0 | 1.04× faster |
| Output reuse: less equal | 512 × 3, float64 | 930.0 | 890.0 | 1.04× faster |
| Output reuse: greater equal | 512 × 3, float64 | 930.0 | 890.0 | 1.04× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,000.0 | 3,800.0 | 1.05× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,600.0 | 9,100.0 | 1.05× faster |
| round.decimals | 1,024 elements | 4,198.0 | 3,977.5 | 1.06× faster |
| Array method: tobytes | 1,024 elements | 260.9 | 246.8 | 1.06× faster |
| Output reuse: expm1 | 512 × 3, float64 | 9,500.0 | 8,980.0 | 1.06× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,400.0 | 5,100.0 | 1.06× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 21,000.0 | 19,700.0 | 1.07× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,660.0 | 1,550.0 | 1.07× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 24,764.5 | 23,118.5 | 1.07× faster |
| divmod | 1,024 elements | 14,261.0 | 13,289.0 | 1.07× faster |
| right shift | 1,024 elements | 1,884.5 | 1,754.0 | 1.07× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,300.0 | 4,000.0 | 1.07× faster |
| isfinite | 1,024 elements | 1,009.5 | 937.0 | 1.08× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,150.0 | 19,600.0 | 1.08× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,500.0 | 8,800.0 | 1.08× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 21,350.0 | 19,750.0 | 1.08× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,500.0 | 6,000.0 | 1.08× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,890.0 | 1,740.0 | 1.09× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,800.0 | 19,100.0 | 1.09× faster |
| Array method: tobytes | 3 elements | 103.8 | 95.2 | 1.09× faster |
| hypot | 1,024 elements | 5,352.1 | 4,885.5 | 1.10× faster |
| Array method: tolist | 3 elements | 135.8 | 123.9 | 1.10× faster |
| Array method: tolist.rows | 3 × 3 float64 | 193.5 | 176.0 | 1.10× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,350.0 | 8,500.0 | 1.10× faster |
| logical not | 1,024 elements | 1,197.5 | 1,088.3 | 1.10× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,300.0 | 4,800.0 | 1.10× faster |
| greater | 1,024 elements | 711.1 | 641.6 | 1.11× faster |
| sin out | 512 elements | 2,930.0 | 2,640.0 | 1.11× faster |
| Array protocol: reversed | 3 int64 elements | 340.1 | 306.4 | 1.11× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 15,000.0 | 13,500.0 | 1.11× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 135.0 | 1.11× faster |
| ptp | 1,024 elements | 2,951.5 | 2,650.5 | 1.11× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,900.0 | 3,500.0 | 1.11× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 86,651.0 | 77,703.5 | 1.12× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,700.0 | 6,000.0 | 1.12× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 82,185.0 | 73,210.0 | 1.12× faster |
| operator.divmod | 1,024 elements | 9,170.9 | 8,163.8 | 1.12× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| integer divmod | 1,024 elements, int64 | 9,145.0 | 8,128.6 | 1.13× faster |
| Output reuse: argmin | 512 × 3, float64 | 5,920.0 | 5,260.0 | 1.13× faster |
| less | 1,024 elements | 729.7 | 644.5 | 1.13× faster |
| around.decimals | 1,024 elements | 4,214.5 | 3,711.0 | 1.14× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,250.0 | 1,100.0 | 1.14× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 83,090.0 | 73,095.0 | 1.14× faster |
| integer equal | 1,024 elements, int64 | 754.0 | 660.8 | 1.14× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 74,875.0 | 65,512.5 | 1.14× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,500.0 | 18,800.0 | 1.14× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,800.0 | 3,300.0 | 1.15× faster |
| floor divide | 1,024 elements | 15,155.5 | 13,127.0 | 1.15× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,100.0 | 3,550.0 | 1.15× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 950.0 | 1.16× faster |
| vecdot | 1,024 elements | 971.0 | 838.0 | 1.16× faster |
| interp | 1,024 elements | 7,821.5 | 6,739.5 | 1.16× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,400.0 | 18,400.0 | 1.16× faster |
| Array method: tolist | 1,024 elements | 17,010.5 | 14,593.5 | 1.17× faster |
| exp | 1,024 elements | 5,593.0 | 4,782.5 | 1.17× faster |
| Output reuse: arcsin | 8 × 3, float64 | 550.0 | 470.0 | 1.17× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 21,800.0 | 18,600.0 | 1.17× faster |
| Output reuse: arctan | 8 × 3, float64 | 540.0 | 460.0 | 1.17× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 21,900.0 | 18,600.0 | 1.18× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 69,330.5 | 58,517.5 | 1.18× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 54,939.0 | 46,356.0 | 1.19× faster |
| Arguments: array copy | 512 × 3, float64 | 160.0 | 135.0 | 1.19× faster |
| left shift | 1,024 elements | 1,624.8 | 1,369.5 | 1.19× faster |
| operator.right shift | 1,024 elements | 2,130.0 | 1,795.1 | 1.19× faster |
| clip | 1,024 elements | 2,769.7 | 2,328.6 | 1.19× faster |
| integer not equal | 1,024 elements, int64 | 787.1 | 660.0 | 1.19× faster |
| integer less | 1,024 elements, int64 | 795.8 | 659.3 | 1.21× faster |
| expm1 | 1,024 elements | 6,381.5 | 5,231.0 | 1.22× faster |
| integer greater | 1,024 elements, int64 | 805.3 | 659.9 | 1.22× faster |
| integer less equal | 1,024 elements, int64 | 809.1 | 660.2 | 1.23× faster |
| random.uniform | 1,024 elements | 9,074.5 | 7,392.0 | 1.23× faster |
| tan | 1,024 elements | 6,314.1 | 5,135.7 | 1.23× faster |
| Arguments: asarray copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,685.0 | 5,425.0 | 1.23× faster |
| Output reuse: log10 | 8 × 3, float64 | 530.0 | 430.0 | 1.23× faster |
| Output reuse: sinh | 8 × 3, float64 | 580.0 | 470.0 | 1.23× faster |
| Output reuse: sin | 8 × 3, float64 | 470.0 | 380.0 | 1.24× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,900.0 | 2,340.0 | 1.24× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 3,700.0 | 1.24× faster |
| integer greater equal | 1,024 elements, int64 | 820.7 | 659.3 | 1.24× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,100.0 | 4,900.0 | 1.24× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,100.0 | 4,900.0 | 1.24× faster |
| less equal | 1,024 elements | 710.3 | 569.8 | 1.25× faster |
| greater equal | 1,024 elements | 711.3 | 570.2 | 1.25× faster |
| Output reuse: log1p | 8 × 3, float64 | 550.0 | 440.0 | 1.25× faster |
| Output reuse: log | 8 × 3, float64 | 530.0 | 420.0 | 1.26× faster |
| Output reuse: tan | 8 × 3, float64 | 505.0 | 400.0 | 1.26× faster |
| operator.left shift | 1,024 elements | 1,714.9 | 1,358.3 | 1.26× faster |
| isinf | 1,024 elements | 998.5 | 788.5 | 1.27× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 3,700.0 | 1.27× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 13,800.0 | 10,855.0 | 1.27× faster |
| vector norm: ord=3, axis=0 | 512 elements | 13,825.0 | 10,860.0 | 1.27× faster |
| Output reuse: arccos | 8 × 3, float64 | 535.0 | 420.0 | 1.27× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,850.0 | 3,800.0 | 1.28× faster |
| Output reuse: cos | 8 × 3, float64 | 485.0 | 380.0 | 1.28× faster |
| Array method: transpose | 3 elements | 237.0 | 185.0 | 1.28× faster |
| Array method: transpose | 1,024 elements | 234.0 | 182.5 | 1.28× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| bincount | 1,024 elements | 1,488.5 | 1,155.5 | 1.29× faster |
| amin | 1,024 elements | 1,595.7 | 1,238.2 | 1.29× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,300.0 | 1,000.0 | 1.30× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,100.0 | 3,900.0 | 1.31× faster |
| Arguments: array copy | 8 × 3, float64 | 170.0 | 130.0 | 1.31× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,600.0 | 7,300.0 | 1.32× faster |
| integer operator.not equal | 1,024 elements, int64 | 834.5 | 634.2 | 1.32× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,950.0 | 3,000.0 | 1.32× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 165.5 | 125.5 | 1.32× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,750.0 | 17,250.0 | 1.32× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,500.0 | 7,200.0 | 1.32× faster |
| integer operator.less | 1,024 elements, int64 | 837.7 | 634.0 | 1.32× faster |
| Output reuse: log2 | 512 × 3, float64 | 13,040.0 | 9,850.0 | 1.32× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,900.0 | 3,700.0 | 1.32× faster |
| integer operator.equal | 1,024 elements, int64 | 834.0 | 629.2 | 1.33× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,700.0 | 4,300.0 | 1.33× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,700.0 | 17,850.0 | 1.33× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 23,800.0 | 17,900.0 | 1.33× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,200.0 | 3,900.0 | 1.33× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,000.0 | 7,500.0 | 1.33× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,200.0 | 17,400.0 | 1.33× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,800.0 | 4,350.0 | 1.33× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,600.0 | 16,900.0 | 1.34× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,900.0 | 7,400.0 | 1.34× faster |
| amax | 1,024 elements | 1,678.5 | 1,252.6 | 1.34× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,500.0 | 17,500.0 | 1.34× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,300.0 | 3,200.0 | 1.34× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,300.0 | 3,200.0 | 1.34× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,750.0 | 16,900.0 | 1.35× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,600.0 | 17,500.0 | 1.35× faster |
| pow | 3 elements | 485.0 | 359.1 | 1.35× faster |
| count nonzero | 1,024 elements | 1,028.0 | 757.0 | 1.36× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,700.0 | 1,250.0 | 1.36× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,500.0 | 1,100.0 | 1.36× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,500.0 | 1,100.0 | 1.36× faster |
| Output reuse: divide | 512 × 3, float64 | 1,460.0 | 1,070.0 | 1.36× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,650.0 | 3,400.0 | 1.37× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,600.0 | 1,900.0 | 1.37× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,000.0 | 7,300.0 | 1.37× faster |
| power | 3 elements | 495.9 | 361.9 | 1.37× faster |
| integer operator.greater equal | 1,024 elements, int64 | 875.7 | 639.0 | 1.37× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 960.0 | 700.0 | 1.37× faster |
| integer negative | 1,024 elements, int64 | 680.8 | 495.4 | 1.37× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,200.0 | 1,600.0 | 1.38× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,200.0 | 1,600.0 | 1.38× faster |
| Arguments: bincount weights | 512 elements | 1,100.0 | 800.0 | 1.38× faster |
| integer operator.greater | 1,024 elements, int64 | 885.2 | 642.6 | 1.38× faster |
| Output reuse: copysign | 512 × 3, float64 | 3,780.0 | 2,740.0 | 1.38× faster |
| Output reuse: power | 8 × 3, float64 | 1,080.0 | 780.0 | 1.38× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,485.0 | 4,680.0 | 1.39× faster |
| Output reuse: exp | 8 × 3, float64 | 500.0 | 360.0 | 1.39× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,600.0 | 3,300.0 | 1.39× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,350.0 | 6,700.0 | 1.40× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,500.0 | 7,500.0 | 1.40× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,260.0 | 900.0 | 1.40× faster |
| integer operator.less equal | 1,024 elements, int64 | 879.6 | 627.6 | 1.40× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,600.0 | 6,800.0 | 1.41× faster |
| Output reuse: trunc | 8 × 3, float64 | 410.0 | 290.0 | 1.41× faster |
| Arguments: astype copy | 8 × 3, float64 | 170.0 | 120.0 | 1.42× faster |
| iterable | 3 elements | 124.0 | 87.5 | 1.42× faster |
| Output reuse: fmin | 8 × 3, float64 | 710.0 | 500.0 | 1.42× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 30,405.0 | 21,410.0 | 1.42× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,350.0 | 950.0 | 1.42× faster |
| Output reuse: expm1 | 8 × 3, float64 | 540.0 | 380.0 | 1.42× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 25,450.0 | 17,900.0 | 1.42× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,780.0 | 1,250.0 | 1.42× faster |
| float64 | scalar 3 | 129.0 | 90.5 | 1.43× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 21,100.0 | 14,800.0 | 1.43× faster |
| Output reuse: vecdot | 512 × 3, float64 | 7,090.0 | 4,965.0 | 1.43× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,000.0 | 3,500.0 | 1.43× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,000.0 | 3,500.0 | 1.43× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,150.0 | 3,600.0 | 1.43× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,790.0 | 1,250.0 | 1.43× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,980.0 | 2,080.0 | 1.43× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 3,000.0 | 1.43× faster |
| float64 | scalar 1,024 | 129.0 | 90.0 | 1.43× faster |
| Output reuse: logical and | 512 × 3, float64 | 5,075.0 | 3,540.0 | 1.43× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,600.0 | 3,200.0 | 1.44× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 25,950.0 | 18,000.0 | 1.44× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| Array method: reshape | 1,024 elements | 219.7 | 151.8 | 1.45× faster |
| in-place floor divide | 1,024 elements | 2,100.0 | 1,450.0 | 1.45× faster |
| Output reuse: degrees | 8 × 3, float64 | 420.0 | 290.0 | 1.45× faster |
| Output reuse: remainder | 512 × 3, float64 | 23,165.0 | 15,965.0 | 1.45× faster |
| copysign | 1,024 elements | 2,835.5 | 1,954.0 | 1.45× faster |
| iterable | 1,024 elements | 128.5 | 88.5 | 1.45× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,900.0 | 13,000.0 | 1.45× faster |
| signbit | 1,024 elements | 949.0 | 649.0 | 1.46× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 4,100.0 | 2,800.0 | 1.46× faster |
| Arguments: fromiter count | 512 Python integers | 8,550.0 | 5,825.0 | 1.47× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,500.0 | 12,600.0 | 1.47× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,250.0 | 13,100.0 | 1.47× faster |
| Output reuse: log2 | 8 × 3, float64 | 590.0 | 400.0 | 1.48× faster |
| Output reuse: square | 512 × 3, float64 | 830.0 | 560.0 | 1.48× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,900.0 | 3,300.0 | 1.48× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,900.0 | 3,300.0 | 1.48× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,200.0 | 3,500.0 | 1.49× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,200.0 | 3,500.0 | 1.49× faster |
| linspace: array endpoints, axis=1 | 512 samples | 27,015.0 | 18,170.0 | 1.49× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,235.0 | 4,190.0 | 1.49× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,500.0 | 12,400.0 | 1.49× faster |
| fromiter | 1,024 elements | 17,483.0 | 11,712.5 | 1.49× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 3,400.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,100.0 | 3,400.0 | 1.50× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,700.0 | 3,800.0 | 1.50× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,700.0 | 4,450.0 | 1.51× faster |
| integer floor divide | 1,024 elements, int64 | 8,011.9 | 5,319.2 | 1.51× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,800.0 | 4,500.0 | 1.51× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,185.0 | 1,445.0 | 1.51× faster |
| integer operator.negative | 1,024 elements, int64 | 695.2 | 459.3 | 1.51× faster |
| Output reuse: floor | 8 × 3, float64 | 410.0 | 270.0 | 1.52× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,800.0 | 2,500.0 | 1.52× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,600.0 | 14,200.0 | 1.52× faster |
| flip | 3 elements | 473.0 | 310.5 | 1.52× faster |
| random.randint | 1,024 elements | 12,268.5 | 8,050.0 | 1.52× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,900.0 | 3,200.0 | 1.53× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,900.0 | 3,200.0 | 1.53× faster |
| operator.floordiv | 1,024 elements | 8,159.2 | 5,313.6 | 1.54× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 21,250.0 | 13,800.0 | 1.54× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,310.0 | 850.0 | 1.54× faster |
| Array method: ravel | 1,024 elements | 148.6 | 96.3 | 1.54× faster |
| integer minimum | 1,024 elements, int64 | 781.5 | 504.7 | 1.55× faster |
| log2 | 1,024 elements | 8,838.0 | 5,701.0 | 1.55× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,200.0 | 14,300.0 | 1.55× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,200.0 | 2,700.0 | 1.56× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,200.0 | 2,700.0 | 1.56× faster |
| random.seed | seed value | 1,444.5 | 928.5 | 1.56× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,550.0 | 13,200.0 | 1.56× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 21,200.0 | 13,600.0 | 1.56× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,900.0 | 2,500.0 | 1.56× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,750.0 | 13,300.0 | 1.56× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,250.0 | 800.0 | 1.56× faster |
| integer maximum | 1,024 elements, int64 | 793.1 | 506.5 | 1.57× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 3,000.0 | 1.57× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,500.0 | 3,500.0 | 1.57× faster |
| Array method: ravel | 3 elements | 150.6 | 95.8 | 1.57× faster |
| Output reuse: logical not | 8 × 3, float64 | 425.0 | 270.0 | 1.57× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,280.0 | 810.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,900.0 | 3,100.0 | 1.58× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 23,400.0 | 14,800.0 | 1.58× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,000.0 | 4,400.0 | 1.59× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 2,200.0 | 1.59× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 3,700.0 | 1.59× faster |
| Array method: prod | 1,024 elements | 1,770.5 | 1,108.0 | 1.60× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,000.0 | 2,500.0 | 1.60× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,650.0 | 2,900.0 | 1.60× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,700.0 | 2,300.0 | 1.61× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,200.0 | 2,600.0 | 1.62× faster |
| Arguments: empty like shape | 8 × 3, float64 | 420.0 | 260.0 | 1.62× faster |
| Output reuse: sign | 8 × 3, float64 | 420.0 | 260.0 | 1.62× faster |
| Output reuse: radians | 8 × 3, float64 | 430.0 | 265.0 | 1.62× faster |
| Array method: reshape | 3 elements | 219.5 | 134.9 | 1.63× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,660.0 | 1,630.0 | 1.63× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 4,000.0 | 2,450.0 | 1.63× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 3,300.0 | 1.64× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,800.0 | 1,100.0 | 1.64× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 3,600.0 | 1.64× faster |
| Output reuse: ceil | 8 × 3, float64 | 410.0 | 250.0 | 1.64× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 445.3 | 271.1 | 1.64× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,900.0 | 4,200.0 | 1.64× faster |
| frombuffer.writable | 1,024 elements | 271.5 | 165.0 | 1.65× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,950.0 | 2,400.0 | 1.65× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,030.0 | 625.0 | 1.65× faster |
| Arguments: transpose axes | 8 × 3, float64 | 480.0 | 290.0 | 1.66× faster |
| Output reuse: abs | 512 × 3, float64 | 830.0 | 500.0 | 1.66× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,650.0 | 2,800.0 | 1.66× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,150.0 | 3,700.0 | 1.66× faster |
| bitwise and | 1,024 elements | 1,112.9 | 669.2 | 1.66× faster |
| Output reuse: negative | 512 × 3, float64 | 815.0 | 490.0 | 1.66× faster |
| in-place left shift | 1,024 elements | 1,500.0 | 900.0 | 1.67× faster |
| Output reuse: rint | 8 × 3, float64 | 400.0 | 240.0 | 1.67× faster |
| frombuffer.writable | 3 elements | 275.5 | 165.0 | 1.67× faster |
| arange | 1,024 elements | 796.2 | 475.4 | 1.67× faster |
| flip | 1,024 elements | 458.5 | 273.5 | 1.68× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,700.0 | 2,800.0 | 1.68× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,900.0 | 4,700.0 | 1.68× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,700.0 | 2,200.0 | 1.68× faster |
| Arguments: take clip | 8 × 3, float64 | 1,110.0 | 660.0 | 1.68× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,400.0 | 3,200.0 | 1.69× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 540.0 | 320.0 | 1.69× faster |
| Arguments: transpose axes | 512 × 3, float64 | 490.0 | 290.0 | 1.69× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 27,100.0 | 16,000.0 | 1.69× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 27,300.0 | 16,100.0 | 1.70× faster |
| unique | 1,024 elements | 13,682.0 | 8,060.2 | 1.70× faster |
| subtract | 3 elements | 419.2 | 245.9 | 1.70× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 27,650.0 | 16,200.0 | 1.71× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,300.0 | 3,100.0 | 1.71× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 3,100.0 | 1.71× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 2,800.0 | 1.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,800.0 | 2,800.0 | 1.71× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| remainder | 3 elements | 452.4 | 263.8 | 1.71× faster |
| multiply | 3 elements | 435.5 | 253.7 | 1.72× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 26,800.0 | 15,600.0 | 1.72× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 2,850.0 | 1.72× faster |
| frombuffer | 1,024 elements | 282.0 | 164.0 | 1.72× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,050.0 | 13,400.0 | 1.72× faster |
| add | 3 elements | 435.9 | 253.0 | 1.72× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,800.0 | 15,550.0 | 1.72× faster |
| atleast 1d | 1,024 elements | 318.0 | 184.5 | 1.72× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 5,000.0 | 2,900.0 | 1.72× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,500.0 | 15,350.0 | 1.73× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,700.0 | 3,300.0 | 1.73× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,750.0 | 13,750.0 | 1.73× faster |
| mod | 3 elements | 474.1 | 274.4 | 1.73× faster |
| integer true divide | 1,024 elements, int64 | 2,751.3 | 1,591.9 | 1.73× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 27,850.0 | 16,100.0 | 1.73× faster |
| bitwise xor | 1,024 elements | 1,160.3 | 669.9 | 1.73× faster |
| atleast 1d | 3 elements | 321.5 | 185.5 | 1.73× faster |
| nvarray | 3 elements | 188.1 | 108.5 | 1.73× faster |
| concatenate | 3 elements | 733.5 | 423.0 | 1.73× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,800.0 | 15,400.0 | 1.74× faster |
| negative | 1,024 elements | 692.6 | 397.7 | 1.74× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,350.0 | 13,400.0 | 1.74× faster |
| linalg.norm | 1,024 elements | 1,480.6 | 848.8 | 1.74× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,640.0 | 940.0 | 1.74× faster |
| Output reuse: add | 512 × 3, float64 | 1,030.0 | 590.0 | 1.75× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,030.0 | 590.0 | 1.75× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,900.0 | 13,100.0 | 1.75× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,600.0 | 3,200.0 | 1.75× faster |
| var | 1,024 elements | 10,961.0 | 6,262.0 | 1.75× faster |
| zeros | 3 elements | 190.6 | 108.8 | 1.75× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,385.0 | 790.0 | 1.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,800.0 | 3,300.0 | 1.76× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,450.0 | 3,100.0 | 1.76× faster |
| empty | 3 elements | 184.6 | 104.9 | 1.76× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,100.0 | 13,100.0 | 1.76× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 24,000.0 | 13,600.0 | 1.76× faster |
| copysign | 3 elements | 432.0 | 244.5 | 1.77× faster |
| Output reuse: take | 8 × 3, float64 | 1,750.0 | 990.0 | 1.77× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,900.0 | 5,600.0 | 1.77× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,600.0 | 2,600.0 | 1.77× faster |
| diagonal | 1 × 3 | 708.0 | 400.0 | 1.77× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,200.0 | 11,400.0 | 1.77× faster |
| interp.periodic | 1,024 elements | 50,984.5 | 28,753.5 | 1.77× faster |
| Array protocol: unpickle | 3 int64 elements | 3,662.2 | 2,062.8 | 1.78× faster |
| Output reuse: floor divide | 8 × 3, float64 | 995.0 | 560.0 | 1.78× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,400.0 | 3,600.0 | 1.78× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,600.0 | 12,700.0 | 1.78× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,700.0 | 3,200.0 | 1.78× faster |
| where(condition): 1d | 8 elements | 410.0 | 230.0 | 1.78× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 4,100.0 | 2,300.0 | 1.78× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 820.0 | 460.0 | 1.78× faster |
| Array protocol: pickle | 1,024 int64 elements | 6,943.3 | 3,894.1 | 1.78× faster |
| diagonal | 32 × 32 | 711.0 | 398.5 | 1.78× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,850.0 | 12,800.0 | 1.79× faster |
| add | 1,024 elements | 785.3 | 439.8 | 1.79× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,000.0 | 2,800.0 | 1.79× faster |
| Output reuse: square | 8 × 3, float64 | 420.0 | 235.0 | 1.79× faster |
| frombuffer | 3 elements | 290.5 | 162.5 | 1.79× faster |
| isscalar | 3 elements | 662.0 | 369.5 | 1.79× faster |
| fromiter | 3 elements | 634.0 | 353.5 | 1.79× faster |
| integer abs | 1,024 elements, int64 | 1,069.3 | 595.8 | 1.79× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 9,700.0 | 5,400.0 | 1.80× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 8,000.0 | 4,450.0 | 1.80× faster |
| integer absolute | 1,024 elements, int64 | 1,071.6 | 595.5 | 1.80× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,600.0 | 2,000.0 | 1.80× faster |
| in-place right shift | 1,024 elements | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 20,350.0 | 11,300.0 | 1.80× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,328.5 | 2,401.3 | 1.80× faster |
| Arguments: empty like shape | 512 × 3, float64 | 470.0 | 260.0 | 1.81× faster |
| trunc | 3 elements | 406.0 | 224.5 | 1.81× faster |
| Arguments: sort descending | 512 × 3, float64 | 13,080.0 | 7,230.0 | 1.81× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 5,800.0 | 3,200.0 | 1.81× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,800.0 | 3,200.0 | 1.81× faster |
| Arguments: stack dtype | 512 × 3, float64 | 4,995.0 | 2,755.0 | 1.81× faster |
| subtract | 1,024 elements | 772.7 | 425.3 | 1.82× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 6,000.0 | 3,300.0 | 1.82× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,760.0 | 7,015.0 | 1.82× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,130.0 | 620.0 | 1.82× faster |
| Output reuse: sqrt | 8 × 3, float64 | 420.0 | 230.0 | 1.83× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,500.0 | 3,000.0 | 1.83× faster |
| multiply | 1,024 elements | 797.0 | 434.0 | 1.84× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,600.0 | 2,500.0 | 1.84× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 27,465.0 | 14,905.0 | 1.84× faster |
| array equal | 1,024 elements | 1,975.0 | 1,071.5 | 1.84× faster |
| log | 3 elements | 400.0 | 217.0 | 1.84× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,800.0 | 2,600.0 | 1.85× faster |
| integer divide | 1,024 elements, int64 | 2,674.6 | 1,448.4 | 1.85× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,350.0 | 5,600.0 | 1.85× faster |
| fmax | 3 elements | 455.0 | 246.0 | 1.85× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,700.0 | 2,000.0 | 1.85× faster |
| ndim | 3 elements | 204.5 | 110.5 | 1.85× faster |
| ndim | 1,024 elements | 205.0 | 110.5 | 1.86× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,200.0 | 2,800.0 | 1.86× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,150.0 | 3,300.0 | 1.86× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,100.0 | 2,200.0 | 1.86× faster |
| Output reuse: isnan | 8 × 3, float64 | 410.0 | 220.0 | 1.86× faster |
| Output reuse: isinf | 8 × 3, float64 | 410.0 | 220.0 | 1.86× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 3,000.0 | 1.87× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 25,400.0 | 13,600.0 | 1.87× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,088.0 | 581.0 | 1.87× faster |
| absolute | 1,024 elements | 732.0 | 390.8 | 1.87× faster |
| square | 3 elements | 376.5 | 201.0 | 1.87× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 27,730.0 | 14,800.0 | 1.87× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| fabs | 3 elements | 372.0 | 198.0 | 1.88× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 28,470.0 | 15,115.0 | 1.88× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,000.0 | 2,650.0 | 1.89× faster |
| abs | 1,024 elements | 737.5 | 390.7 | 1.89× faster |
| squeeze | 1 × 3 | 363.5 | 192.5 | 1.89× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,100.0 | 2,700.0 | 1.89× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 850.0 | 450.0 | 1.89× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 2,800.0 | 1.89× faster |
| where(condition): 2d | 8 × 2 | 720.0 | 380.0 | 1.89× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,600.0 | 1,900.0 | 1.89× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,900.0 | 10,500.0 | 1.90× faster |
| operator.xor | 1,024 elements | 1,251.0 | 659.4 | 1.90× faster |
| normalize | 1,024 elements | 3,070.1 | 1,616.7 | 1.90× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,220.4 | 642.6 | 1.90× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,800.0 | 2,000.0 | 1.90× faster |
| integer pow | 1,024 elements, int64 | 2,160.0 | 1,136.2 | 1.90× faster |
| zeros | 1,024 elements | 336.4 | 176.9 | 1.90× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,900.0 | 5,200.0 | 1.90× faster |
| arctan | 3 elements | 406.5 | 213.5 | 1.90× faster |
| Output reuse: positive | 8 × 3, float64 | 400.0 | 210.0 | 1.90× faster |
| Arguments: fromiter count | 8 Python integers | 820.0 | 430.0 | 1.91× faster |
| floor divide | 3 elements | 482.1 | 252.8 | 1.91× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 27,245.0 | 14,265.0 | 1.91× faster |
| arcsin | 3 elements | 400.5 | 209.5 | 1.91× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,676.5 | 1,399.3 | 1.91× faster |
| sin out | 8 elements | 440.0 | 230.0 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,550.0 | 2,900.0 | 1.91× faster |
| log10 | 3 elements | 384.0 | 200.5 | 1.92× faster |
| empty like | 3 elements | 340.0 | 177.5 | 1.92× faster |
| Output reuse: invert | 512 × 3, int64 | 1,400.0 | 730.0 | 1.92× faster |
| size | 3 elements | 245.5 | 128.0 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,650.0 | 1,900.0 | 1.92× faster |
| integer power | 1,024 elements, int64 | 2,186.6 | 1,137.2 | 1.92× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 750.0 | 390.0 | 1.92× faster |
| Output reuse: stack | 512 × 3, float64 | 8,200.0 | 4,250.0 | 1.93× faster |
| size | 1,024 elements | 247.0 | 128.0 | 1.93× faster |
| fmin | 3 elements | 460.5 | 238.5 | 1.93× faster |
| true divide | 3 elements | 413.3 | 213.5 | 1.94× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 6,200.0 | 3,200.0 | 1.94× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,700.0 | 1.94× faster |
| bitwise or | 1,024 elements | 1,065.7 | 546.7 | 1.95× faster |
| Output reuse: negative | 8 × 3, float64 | 410.0 | 210.0 | 1.95× faster |
| isscalar | 1,024 elements | 647.5 | 331.5 | 1.95× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 2,300.0 | 1.96× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,880.0 | 960.0 | 1.96× faster |
| remainder | 1,024 elements | 14,343.0 | 7,320.1 | 1.96× faster |
| sinh | 3 elements | 421.5 | 215.0 | 1.96× faster |
| expm1 | 3 elements | 394.5 | 201.0 | 1.96× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 2,700.0 | 1.96× faster |
| var | 3 elements | 9,431.5 | 4,803.0 | 1.96× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 2,800.0 | 1.96× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,580.0 | 800.0 | 1.97× faster |
| divide | 3 elements | 432.7 | 218.8 | 1.98× faster |
| mod | 1,024 elements | 15,037.5 | 7,595.6 | 1.98× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,200.0 | 3,100.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,200.0 | 3,600.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,400.0 | 3,200.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,000.0 | 2,500.0 | 2.00× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,300.0 | 2,150.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 350.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,700.0 | 1,850.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 350.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 250.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| in-place power | 1,024 elements | 1,200.0 | 600.0 | 2.00× faster |
| Output reuse: abs | 8 × 3, float64 | 420.0 | 210.0 | 2.00× faster |
| Output reuse: isfinite | 8 × 3, float64 | 410.0 | 205.0 | 2.00× faster |
| Output reuse: signbit | 8 × 3, float64 | 400.0 | 200.0 | 2.00× faster |
| unique with inverse indices | 512 elements, float64, reversed | 27,600.0 | 13,750.0 | 2.01× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 29,575.0 | 14,720.0 | 2.01× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,250.0 | 3,100.0 | 2.02× faster |
| nvarray | 1,024 elements | 330.0 | 163.6 | 2.02× faster |
| exp | 3 elements | 414.0 | 205.0 | 2.02× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 505.0 | 250.0 | 2.02× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,010.0 | 1,490.0 | 2.02× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 790.0 | 390.0 | 2.03× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,800.0 | 3,350.0 | 2.03× faster |
| rint | 3 elements | 402.5 | 198.0 | 2.03× faster |
| log2 | 3 elements | 393.5 | 192.5 | 2.04× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,620.0 | 1,280.0 | 2.05× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,300.0 | 2,100.0 | 2.05× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,300.0 | 2,100.0 | 2.05× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 21,500.0 | 10,500.0 | 2.05× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 800.0 | 390.0 | 2.05× faster |
| arcsinh | 1,024 elements | 18,085.0 | 8,780.5 | 2.06× faster |
| integer operator.power | 1,024 elements, int64 | 2,253.7 | 1,093.7 | 2.06× faster |
| atleast 2d | 1,024 elements | 566.0 | 274.5 | 2.06× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,600.0 | 3,200.0 | 2.06× faster |
| 3D vector addition | pre-existing rows | 478.4 | 231.7 | 2.06× faster |
| 3D vector component-wise multiplication | pre-existing rows | 483.7 | 234.1 | 2.07× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 6,000.0 | 2,900.0 | 2.07× faster |
| log1p | 3 elements | 411.0 | 198.5 | 2.07× faster |
| arcsinh | 3 elements | 450.5 | 217.5 | 2.07× faster |
| array equiv | 1,024 elements | 2,465.0 | 1,188.5 | 2.07× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,600.0 | 2,700.0 | 2.07× faster |
| array | 3 elements | 371.9 | 179.1 | 2.08× faster |
| atleast 2d | 3 elements | 568.0 | 273.5 | 2.08× faster |
| 2D vector addition | pre-existing rows | 474.6 | 228.5 | 2.08× faster |
| integer multiply | 1,024 elements, int64 | 1,084.4 | 520.9 | 2.08× faster |
| 2D vector component-wise multiplication | pre-existing rows | 479.4 | 230.1 | 2.08× faster |
| empty | 1,024 elements | 234.5 | 112.1 | 2.09× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,700.0 | 3,200.0 | 2.09× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 2,100.0 | 1,000.0 | 2.10× faster |
| Array protocol: pickle | 3 int64 elements | 5,802.8 | 2,760.7 | 2.10× faster |
| 3D vector subtraction | pre-existing rows | 495.1 | 235.4 | 2.10× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,750.0 | 3,200.0 | 2.11× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,800.0 | 2.11× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,800.0 | 2.11× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 900.0 | 2.11× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 900.0 | 2.11× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 900.0 | 2.11× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,800.0 | 1,800.0 | 2.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,800.0 | 850.0 | 2.12× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,200.0 | 3,400.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,700.0 | 800.0 | 2.12× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,250.0 | 2,000.0 | 2.12× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,700.0 | 800.0 | 2.12× faster |
| fmin.different | 3 elements | 420.0 | 197.5 | 2.13× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 4,000.0 | 1,880.0 | 2.13× faster |
| 2D vector subtraction | pre-existing rows | 493.7 | 231.8 | 2.13× faster |
| Array method: flatten | 3 elements | 278.2 | 130.6 | 2.13× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,500.0 | 3,500.0 | 2.14× faster |
| in-place bitwise or | 1,024 elements | 1,500.0 | 700.0 | 2.14× faster |
| in-place bitwise xor | 1,024 elements | 1,500.0 | 700.0 | 2.14× faster |
| prod | 1,024 elements | 2,564.5 | 1,194.0 | 2.15× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,800.0 | 2,700.0 | 2.15× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 580.0 | 270.0 | 2.15× faster |
| square | 1,024 elements | 692.0 | 321.5 | 2.15× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,900.0 | 3,200.0 | 2.16× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 3,200.0 | 2.16× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 3,200.0 | 2.16× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,200.0 | 8,900.0 | 2.16× faster |
| concatenate | 1,024 elements | 1,356.0 | 627.5 | 2.16× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,950.0 | 900.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,300.0 | 600.0 | 2.17× faster |
| Output reuse: subtract | 8 × 3, float64 | 650.0 | 300.0 | 2.17× faster |
| Output reuse: concatenate | 512 × 3, float64 | 6,070.0 | 2,800.0 | 2.17× faster |
| invert | 1,024 elements | 1,036.5 | 477.8 | 2.17× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,300.0 | 2,900.0 | 2.17× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,300.0 | 2,900.0 | 2.17× faster |
| Array method: copy | 3 elements | 276.4 | 127.2 | 2.17× faster |
| bitwise not | 1,024 elements | 1,037.3 | 477.3 | 2.17× faster |
| matmul | 1,024 elements | 1,028.7 | 472.5 | 2.18× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,300.0 | 8,400.0 | 2.18× faster |
| bincount | 3 elements | 433.5 | 198.5 | 2.18× faster |
| bitwise invert | 1,024 elements | 1,045.3 | 478.6 | 2.18× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,290.0 | 590.0 | 2.19× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,000.0 | 3,200.0 | 2.19× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,600.0 | 8,500.0 | 2.19× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,840.0 | 840.0 | 2.19× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,300.0 | 8,800.0 | 2.19× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,770.0 | 1,260.0 | 2.20× faster |
| logical xor | 3 elements | 449.0 | 204.1 | 2.20× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 2,000.0 | 2.20× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,200.0 | 1,000.0 | 2.20× faster |
| Output reuse: right shift | 8 × 3, int64 | 775.0 | 350.0 | 2.21× faster |
| logical or | 3 elements | 436.2 | 196.9 | 2.22× faster |
| integer mod | 3 elements, int64 | 442.9 | 199.4 | 2.22× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 4,000.0 | 1,800.0 | 2.22× faster |
| copy | 3 elements | 483.5 | 217.5 | 2.22× faster |
| isneginf | 1,024 elements | 2,661.5 | 1,196.5 | 2.22× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,800.0 | 3,050.0 | 2.23× faster |
| dot | 1,024 elements | 806.6 | 360.2 | 2.24× faster |
| nanmin | 1,024 elements, finite/NaN | 3,152.5 | 1,404.0 | 2.25× faster |
| arctan2 | 3 elements | 469.3 | 208.7 | 2.25× faster |
| where(condition): 1d | 512 elements | 1,890.0 | 840.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 540.0 | 240.0 | 2.25× faster |
| integer remainder | 3 elements, int64 | 450.9 | 200.2 | 2.25× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 750.0 | 2.27× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,430.0 | 630.0 | 2.27× faster |
| Output reuse: left shift | 8 × 3, int64 | 750.0 | 330.0 | 2.27× faster |
| integer floor divide | 3 elements, int64 | 454.2 | 198.9 | 2.28× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,400.0 | 2,800.0 | 2.29× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 4,000.0 | 1,750.0 | 2.29× faster |
| rad2deg | 3 elements | 406.0 | 177.6 | 2.29× faster |
| integer equal | 3 elements, int64 | 422.4 | 184.5 | 2.29× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 11,800.0 | 5,150.0 | 2.29× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 27,050.0 | 11,800.0 | 2.29× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,350.0 | 3,200.0 | 2.30× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,600.0 | 2,000.0 | 2.30× faster |
| degrees | 3 elements | 411.3 | 178.3 | 2.31× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,550.0 | 11,500.0 | 2.31× faster |
| integer power | 3 elements, int64 | 419.7 | 181.6 | 2.31× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,400.0 | 3,200.0 | 2.31× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 6,300.0 | 2,720.0 | 2.32× faster |
| empty like | 1,024 elements | 388.0 | 167.5 | 2.32× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,350.0 | 2,300.0 | 2.33× faster |
| integer less equal | 3 elements, int64 | 428.6 | 183.8 | 2.33× faster |
| integer operator.invert | 1,024 elements, int64 | 1,055.5 | 452.5 | 2.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,600.0 | 2,400.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 2,100.0 | 900.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,100.0 | 900.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,100.0 | 900.0 | 2.33× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 5,600.0 | 2,400.0 | 2.33× faster |
| sqrt out | 8 elements | 420.0 | 180.0 | 2.33× faster |
| integer greater | 3 elements, int64 | 435.7 | 186.7 | 2.33× faster |
| nanmax | 1,024 elements, finite/NaN | 3,273.5 | 1,402.5 | 2.33× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 27,700.0 | 11,850.0 | 2.34× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,550.0 | 11,350.0 | 2.34× faster |
| integer greater equal | 3 elements, int64 | 431.1 | 184.2 | 2.34× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 27,400.0 | 11,700.0 | 2.34× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,500.0 | 3,200.0 | 2.34× faster |
| radians | 3 elements | 408.3 | 174.0 | 2.35× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 26,300.0 | 11,200.0 | 2.35× faster |
| left shift | 3 elements | 424.9 | 180.9 | 2.35× faster |
| cumprod | 1,024 elements | 5,108.0 | 2,174.4 | 2.35× faster |
| Array method: astype | 1,024 elements | 1,051.5 | 447.6 | 2.35× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,700.0 | 2,000.0 | 2.35× faster |
| integer pow | 3 elements, int64 | 425.4 | 180.8 | 2.35× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 1,700.0 | 2.35× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 1,700.0 | 2.35× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 1,700.0 | 2.35× faster |
| Arguments: astype dtype | 8 × 3, float64 | 400.0 | 170.0 | 2.35× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,650.0 | 2,400.0 | 2.35× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,650.0 | 700.0 | 2.36× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,650.0 | 700.0 | 2.36× faster |
| not equal | 3 elements | 445.7 | 188.8 | 2.36× faster |
| column stack | 1,024 elements | 3,523.0 | 1,491.0 | 2.36× faster |
| Output reuse: fabs | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| right shift | 3 elements | 418.1 | 176.3 | 2.37× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 27,750.0 | 11,700.0 | 2.37× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,238.9 | 522.1 | 2.37× faster |
| integer not equal | 3 elements, int64 | 440.5 | 185.6 | 2.37× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,175.8 | 495.3 | 2.37× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,800.0 | 1,600.0 | 2.38× faster |
| signbit | 3 elements | 433.5 | 182.5 | 2.38× faster |
| greater | 3 elements | 443.7 | 186.7 | 2.38× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 4,050.0 | 1,700.0 | 2.38× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,550.0 | 650.0 | 2.38× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,800.0 | 2.39× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 2,150.0 | 900.0 | 2.39× faster |
| greater equal | 3 elements | 446.2 | 186.6 | 2.39× faster |
| equal | 3 elements | 440.4 | 184.1 | 2.39× faster |
| integer less | 3 elements, int64 | 438.4 | 183.1 | 2.39× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 53,400.0 | 22,300.0 | 2.39× faster |
| array split | 1,024 elements | 6,760.0 | 2,819.5 | 2.40× faster |
| bitwise xor | 3 elements | 425.7 | 177.1 | 2.40× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 26,700.0 | 11,100.0 | 2.41× faster |
| where(condition): 2d | 512 × 2 | 6,640.0 | 2,760.0 | 2.41× faster |
| less equal | 3 elements | 447.0 | 185.6 | 2.41× faster |
| bitwise and | 3 elements | 427.1 | 177.2 | 2.41× faster |
| less | 3 elements | 443.5 | 183.8 | 2.41× faster |
| deg2rad | 3 elements | 420.5 | 174.0 | 2.42× faster |
| bitwise or | 3 elements | 434.9 | 179.7 | 2.42× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,600.0 | 1,900.0 | 2.42× faster |
| around.decimals | 3 elements | 2,653.5 | 1,095.5 | 2.42× faster |
| 3D vector component-wise division | pre-existing rows | 478.9 | 197.6 | 2.42× faster |
| isinf | 3 elements | 445.5 | 183.5 | 2.43× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D vector component-wise division | pre-existing rows | 468.0 | 192.7 | 2.43× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,650.0 | 1,500.0 | 2.43× faster |
| split | 1,024 elements | 7,440.0 | 3,057.0 | 2.43× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,150.0 | 1,700.0 | 2.44× faster |
| isnan | 3 elements | 461.5 | 189.0 | 2.44× faster |
| Output reuse: concatenate | 8 × 3, float64 | 930.0 | 380.0 | 2.45× faster |
| Output reuse: remainder | 8 × 3, float64 | 980.0 | 400.0 | 2.45× faster |
| integer add | 3 elements, int64 | 441.1 | 179.9 | 2.45× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,700.0 | 1,100.0 | 2.45× faster |
| integer multiply | 3 elements, int64 | 427.7 | 174.1 | 2.46× faster |
| squared length | 1,024 elements | 853.0 | 346.9 | 2.46× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,700.0 | 2.47× faster |
| linspace: dtype=int64 | 512 samples | 7,865.0 | 3,180.0 | 2.47× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,700.0 | 1,900.0 | 2.47× faster |
| operator.matmul | 1,024 elements | 1,005.0 | 406.0 | 2.48× faster |
| Array method: astype | 3 elements | 379.3 | 152.2 | 2.49× faster |
| squeeze | 1 × 16 × 64 | 370.5 | 148.5 | 2.49× faster |
| floor | 3 elements | 405.4 | 162.3 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 6,000.0 | 2,400.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,750.0 | 1,500.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,750.0 | 700.0 | 2.50× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,750.0 | 700.0 | 2.50× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,750.0 | 700.0 | 2.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,000.0 | 800.0 | 2.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| in-place power | 3 elements | 500.0 | 200.0 | 2.50× faster |
| in-place bitwise and | 1,024 elements | 1,500.0 | 600.0 | 2.50× faster |
| Output reuse: invert | 8 × 3, int64 | 450.0 | 180.0 | 2.50× faster |
| sin | 3 elements | 402.6 | 160.4 | 2.51× faster |
| arccos | 3 elements | 409.3 | 163.0 | 2.51× faster |
| maximum | 3 elements | 440.3 | 174.8 | 2.52× faster |
| integer subtract | 3 elements, int64 | 430.9 | 171.0 | 2.52× faster |
| isfinite | 3 elements | 465.5 | 184.5 | 2.52× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,700.0 | 2.53× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,700.0 | 2.53× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,700.0 | 2.53× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,700.0 | 2.53× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,700.0 | 2.53× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 1,500.0 | 2.53× faster |
| ceil | 3 elements | 403.8 | 159.1 | 2.54× faster |
| Arguments: bincount weights | 8 elements | 660.0 | 260.0 | 2.54× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,100.0 | 2,400.0 | 2.54× faster |
| operator.divmod | 3 elements | 1,146.5 | 449.7 | 2.55× faster |
| Output reuse: maximum | 8 × 3, float64 | 690.0 | 270.0 | 2.56× faster |
| inner | 1,024 elements | 1,034.0 | 404.0 | 2.56× faster |
| integer divmod | 3 elements, int64 | 1,090.2 | 424.6 | 2.57× faster |
| transpose | 1 × 3 | 389.0 | 151.5 | 2.57× faster |
| logical and | 3 elements | 434.4 | 169.1 | 2.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 900.0 | 350.0 | 2.57× faster |
| Arguments: searchsorted right | 512 elements | 1,080.0 | 420.0 | 2.57× faster |
| cos | 3 elements | 399.7 | 155.4 | 2.57× faster |
| Arguments: interp period | 512 elements | 20,710.0 | 8,050.0 | 2.57× faster |
| round.decimals | 3 elements | 2,738.0 | 1,063.0 | 2.58× faster |
| hypot | 3 elements | 435.2 | 168.9 | 2.58× faster |
| Output reuse: minimum | 8 × 3, float64 | 710.0 | 275.0 | 2.58× faster |
| arange | 3 elements | 441.2 | 170.8 | 2.58× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,550.0 | 600.0 | 2.58× faster |
| tan | 3 elements | 413.6 | 159.8 | 2.59× faster |
| array split | 3 elements | 5,859.0 | 2,258.0 | 2.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,300.0 | 500.0 | 2.60× faster |
| integer operator.remainder | 3 elements, int64 | 474.6 | 182.5 | 2.60× faster |
| transpose | 16 × 64 | 388.0 | 148.5 | 2.61× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 650.0 | 2.62× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 56,850.0 | 21,700.0 | 2.62× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 2,100.0 | 800.0 | 2.62× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,100.0 | 800.0 | 2.62× faster |
| in-place mod | 3 elements | 1,050.0 | 400.0 | 2.62× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,630.0 | 1,760.0 | 2.63× faster |
| Output reuse: amin | 512 × 3, float64 | 15,730.0 | 5,975.0 | 2.63× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,950.0 | 1,500.0 | 2.63× faster |
| result type | 1,024 elements | 211.7 | 80.3 | 2.64× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,060.0 | 400.0 | 2.65× faster |
| Array method: copy | 1,024 elements | 529.1 | 199.6 | 2.65× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,950.0 | 1,490.0 | 2.65× faster |
| shape | 3 elements | 228.0 | 86.0 | 2.65× faster |
| shape | 1,024 elements | 228.5 | 86.0 | 2.66× faster |
| Output reuse: round | 8 × 3, float64 | 1,090.0 | 410.0 | 2.66× faster |
| copy | 1,024 elements | 1,176.5 | 442.5 | 2.66× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,000.0 | 1,500.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,500.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,200.0 | 2,700.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| result type | 3 elements | 211.8 | 79.4 | 2.67× faster |
| split | 3 elements | 6,606.5 | 2,472.5 | 2.67× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,150.0 | 430.0 | 2.67× faster |
| Output reuse: hypot | 8 × 3, float64 | 790.0 | 295.0 | 2.68× faster |
| Array method: flatten | 1,024 elements | 535.0 | 199.6 | 2.68× faster |
| count nonzero | 3 elements | 303.5 | 113.0 | 2.69× faster |
| squared distance | 1,024 elements | 1,894.0 | 703.8 | 2.69× faster |
| Output reuse: copysign | 8 × 3, float64 | 700.0 | 260.0 | 2.69× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,400.0 | 2,000.0 | 2.70× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,400.0 | 2,000.0 | 2.70× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,400.0 | 2,000.0 | 2.70× faster |
| Output reuse: amax | 512 × 3, float64 | 15,255.0 | 5,640.0 | 2.70× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,900.0 | 2,550.0 | 2.71× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 950.0 | 350.0 | 2.71× faster |
| operator.floordiv | 3 elements | 502.6 | 185.1 | 2.72× faster |
| minimum | 3 elements | 482.9 | 177.7 | 2.72× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,800.0 | 2,500.0 | 2.72× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,900.0 | 1,800.0 | 2.72× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 550.0 | 2.73× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 4,100.0 | 1,500.0 | 2.73× faster |
| Output reuse: divide | 8 × 3, float64 | 630.0 | 230.0 | 2.74× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,950.0 | 1,800.0 | 2.75× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,500.0 | 2,000.0 | 2.75× faster |
| in-place floor divide | 3 elements | 1,100.0 | 400.0 | 2.75× faster |
| nonzero | 3 elements | 581.0 | 210.5 | 2.76× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,700.0 | 1,700.0 | 2.76× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,400.0 | 1,950.0 | 2.77× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 970.0 | 350.0 | 2.77× faster |
| integer minimum | 3 elements, int64 | 395.0 | 142.4 | 2.77× faster |
| Array protocol: reversed | 1,024 int64 elements | 32,390.0 | 11,669.0 | 2.78× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,000.0 | 1,800.0 | 2.78× faster |
| integer positive | 3 elements, int64 | 399.1 | 143.6 | 2.78× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,400.0 | 2.79× faster |
| interp.unordered | 1,024 elements | 37,721.5 | 13,536.0 | 2.79× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,350.0 | 1,200.0 | 2.79× faster |
| Output reuse: not equal | 8 × 3, float64 | 670.0 | 240.0 | 2.79× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,900.0 | 1,750.0 | 2.80× faster |
| Output reuse: fmax | 8 × 3, float64 | 700.0 | 250.0 | 2.80× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,000.0 | 5,350.0 | 2.80× faster |
| integer negative | 3 elements, int64 | 385.5 | 137.4 | 2.81× faster |
| bitwise invert | 3 elements | 394.1 | 140.3 | 2.81× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,381.7 | 491.5 | 2.81× faster |
| linspace: dtype=float64 | 512 samples | 6,270.0 | 2,230.0 | 2.81× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 434.5 | 154.5 | 2.81× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,600.0 | 2.81× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,950.0 | 1,400.0 | 2.82× faster |
| operator.right shift | 3 elements | 477.4 | 169.1 | 2.82× faster |
| invert | 3 elements | 397.6 | 140.8 | 2.82× faster |
| positive | 3 elements | 395.9 | 140.0 | 2.83× faster |
| integer operator.power | 3 elements, int64 | 457.1 | 161.5 | 2.83× faster |
| Array protocol: contains | 1,024 int64 elements | 2,230.0 | 787.4 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,895.0 | 1,020.0 | 2.84× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,400.0 | 1,900.0 | 2.84× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,000.0 | 350.0 | 2.86× faster |
| operator.left shift | 3 elements | 482.0 | 168.7 | 2.86× faster |
| operator.xor | 3 elements | 485.4 | 169.8 | 2.86× faster |
| unravel index | 3 elements | 895.0 | 313.0 | 2.86× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,300.0 | 2,200.0 | 2.86× faster |
| sign | 3 elements | 405.0 | 141.0 | 2.87× faster |
| bitwise not | 3 elements | 402.5 | 140.0 | 2.88× faster |
| integer abs | 3 elements, int64 | 384.4 | 133.7 | 2.88× faster |
| integer operator.bitwise or | 3 elements, int64 | 478.0 | 166.0 | 2.88× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,900.0 | 1,700.0 | 2.88× faster |
| Output reuse: isposinf | 512 × 3, float64 | 3,460.0 | 1,200.0 | 2.88× faster |
| integer operator.bitwise and | 3 elements, int64 | 468.2 | 162.1 | 2.89× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,600.0 | 900.0 | 2.89× faster |
| integer absolute | 3 elements, int64 | 384.7 | 133.1 | 2.89× faster |
| variable-count repeat | 512 elements, int64, reversed | 16,200.0 | 5,600.0 | 2.89× faster |
| integer operator.equal | 3 elements, int64 | 468.5 | 161.8 | 2.90× faster |
| integer operator.less equal | 3 elements, int64 | 466.5 | 160.8 | 2.90× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 12,200.0 | 4,200.0 | 2.90× faster |
| integer operator.not equal | 3 elements, int64 | 464.8 | 160.0 | 2.91× faster |
| Array protocol: iter | 1,024 int64 elements | 32,756.0 | 11,274.5 | 2.91× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 550.0 | 2.91× faster |
| Output reuse: add | 8 × 3, float64 | 670.0 | 230.0 | 2.91× faster |
| Output reuse: multiply | 8 × 3, float64 | 670.0 | 230.0 | 2.91× faster |
| integer operator.greater equal | 3 elements, int64 | 471.7 | 161.5 | 2.92× faster |
| logical not | 3 elements | 400.7 | 137.1 | 2.92× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 4,100.0 | 1,400.0 | 2.93× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 1,600.0 | 2.94× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 1,600.0 | 2.94× faster |
| integer operator.greater | 3 elements, int64 | 470.7 | 160.2 | 2.94× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,430.0 | 12,375.0 | 2.94× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,300.0 | 1,800.0 | 2.94× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 1,800.0 | 2.94× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 12,100.0 | 4,100.0 | 2.95× faster |
| integer maximum | 3 elements, int64 | 427.8 | 144.8 | 2.95× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,100.0 | 5,100.0 | 2.96× faster |
| where | 1,024 elements | 2,148.0 | 724.8 | 2.96× faster |
| integer operator.less | 3 elements, int64 | 477.3 | 160.6 | 2.97× faster |
| indices | 32 × 32 | 3,823.0 | 1,281.5 | 2.98× faster |
| Output reuse: clip | 8 × 3, float64 | 2,060.0 | 690.0 | 2.99× faster |
| nonzero | 1,024 elements | 4,569.0 | 1,523.5 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,400.0 | 1,800.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 1,800.0 | 3.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,800.0 | 600.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 600.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 600.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 600.0 | 3.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 600.0 | 3.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,800.0 | 600.0 | 3.00× faster |
| Arguments: tobytes order | 8 × 3, float64 | 450.0 | 150.0 | 3.00× faster |
| vstack | 1,024 elements | 3,236.0 | 1,078.0 | 3.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 12,350.0 | 4,100.0 | 3.01× faster |
| integer operator.multiply | 3 elements, int64 | 461.1 | 153.0 | 3.01× faster |
| Output reuse: less equal | 8 × 3, float64 | 695.0 | 230.0 | 3.02× faster |
| integer operator.add | 3 elements, int64 | 464.7 | 153.7 | 3.02× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 1,750.0 | 3.03× faster |
| Array method: prod | 3 elements | 662.0 | 218.5 | 3.03× faster |
| Output reuse: equal | 8 × 3, float64 | 700.0 | 230.0 | 3.04× faster |
| Output reuse: less | 8 × 3, float64 | 700.0 | 230.0 | 3.04× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,035.0 | 340.0 | 3.04× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,990.0 | 1,310.0 | 3.05× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,400.0 | 2,100.0 | 3.05× faster |
| flatnonzero | 1,024 elements | 4,908.0 | 1,609.5 | 3.05× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,100.0 | 2,000.0 | 3.05× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,100.0 | 2,000.0 | 3.05× faster |
| integer operator.subtract | 3 elements, int64 | 466.9 | 152.9 | 3.05× faster |
| variable-count repeat | 512 elements, float64, reversed | 16,500.0 | 5,400.0 | 3.06× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,500.0 | 3.07× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 4,300.0 | 1,400.0 | 3.07× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,110.0 | 2,960.0 | 3.08× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,850.0 | 600.0 | 3.08× faster |
| Output reuse: greater | 8 × 3, float64 | 710.0 | 230.0 | 3.09× faster |
| Array method: all | 1,024 elements | 2,362.2 | 763.8 | 3.09× faster |
| vstack | 3 elements | 2,382.5 | 770.0 | 3.09× faster |
| integer subtract | 1,024 elements, int64 | 1,150.1 | 371.7 | 3.09× faster |
| abs | 3 elements | 407.4 | 131.6 | 3.10× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,200.0 | 2,000.0 | 3.10× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,605.0 | 840.0 | 3.10× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,140.0 | 690.0 | 3.10× faster |
| 3D vector absolute value | pre-existing rows | 408.9 | 131.2 | 3.12× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 882.2 | 282.3 | 3.13× faster |
| absolute | 3 elements | 410.2 | 131.2 | 3.13× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D vector absolute value | pre-existing rows | 408.0 | 129.6 | 3.15× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 4,100.0 | 1,300.0 | 3.15× faster |
| negative | 3 elements | 408.7 | 129.4 | 3.16× faster |
| column stack | 3 elements | 2,201.5 | 696.0 | 3.16× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,900.0 | 600.0 | 3.17× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 600.0 | 3.17× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 600.0 | 3.17× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 600.0 | 3.17× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 600.0 | 3.17× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 600.0 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,900.0 | 600.0 | 3.17× faster |
| Arguments: index range | 512 × 3, float64 | 29,040.0 | 9,145.0 | 3.18× faster |
| integer add | 1,024 elements, int64 | 1,199.6 | 377.3 | 3.18× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 700.0 | 220.0 | 3.18× faster |
| diag | 3 elements | 1,137.5 | 356.5 | 3.19× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,270.0 | 710.0 | 3.20× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 1,500.0 | 3.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,600.0 | 500.0 | 3.20× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,790.0 | 870.0 | 3.21× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,700.0 | 840.0 | 3.21× faster |
| bool | scalar 3 | 272.5 | 84.5 | 3.22× faster |
| bool | scalar 1,024 | 272.5 | 84.5 | 3.22× faster |
| unique: return counts | 512 elements | 13,740.0 | 4,260.0 | 3.23× faster |
| Output reuse: positive | 512 × 3, float64 | 1,000.0 | 310.0 | 3.23× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,130.0 | 660.0 | 3.23× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,850.0 | 1,500.0 | 3.23× faster |
| frombuffer.offset | 3 elements | 605.0 | 187.0 | 3.24× faster |
| take | 1,024 elements | 4,387.5 | 1,354.5 | 3.24× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 1,600.0 | 3.25× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 1,600.0 | 3.25× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 13,000.0 | 4,000.0 | 3.25× faster |
| sqrt | 3 elements | 399.0 | 122.5 | 3.26× faster |
| Output reuse: argmin | 8 × 3, float64 | 980.0 | 300.0 | 3.27× faster |
| Output reuse: argmax | 8 × 3, float64 | 980.0 | 300.0 | 3.27× faster |
| frombuffer.offset | 1,024 elements | 595.5 | 182.0 | 3.27× faster |
| reshape | 3 elements | 763.5 | 233.0 | 3.28× faster |
| Output reuse: sum | 512 × 3, float64 | 7,885.0 | 2,400.0 | 3.29× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,400.0 | 3.29× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,335.0 | 710.0 | 3.29× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,370.0 | 720.0 | 3.29× faster |
| array equiv | 3 elements | 1,850.0 | 562.0 | 3.29× faster |
| array equal | 3 elements | 1,381.0 | 419.0 | 3.30× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,100.0 | 2,150.0 | 3.30× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,600.0 | 2,300.0 | 3.30× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,600.0 | 2,300.0 | 3.30× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 760.0 | 230.0 | 3.30× faster |
| fliplr | 1,024 elements | 395.5 | 119.5 | 3.31× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,600.0 | 3.31× faster |
| linspace: retstep=True | 512 samples | 5,740.0 | 1,730.0 | 3.32× faster |
| fliplr | 3 elements | 394.0 | 118.5 | 3.32× faster |
| sort | 3 elements, non-monotonic | 930.0 | 279.5 | 3.33× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,150.0 | 645.0 | 3.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 2,000.0 | 600.0 | 3.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 2,000.0 | 600.0 | 3.33× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,800.0 | 840.0 | 3.33× faster |
| 2D vector addition | indexed row, tuple as right operand | 877.2 | 262.7 | 3.34× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,060.0 | 2,410.0 | 3.34× faster |
| integer operator.invert | 3 elements, int64 | 415.7 | 124.2 | 3.35× faster |
| linspace: dtype=bool | 512 samples | 7,410.0 | 2,210.0 | 3.35× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,690.0 | 1,100.0 | 3.35× faster |
| integer operator.negative | 3 elements, int64 | 421.3 | 125.5 | 3.36× faster |
| integer operator.add | 1,024 elements, int64 | 1,116.2 | 332.5 | 3.36× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,400.0 | 3.36× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 1,400.0 | 3.36× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,400.0 | 3.36× faster |
| diag | 32 elements | 1,539.5 | 458.5 | 3.36× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 1,600.0 | 3.38× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,600.0 | 3.38× faster |
| reshape | 1,024 elements | 800.0 | 237.0 | 3.38× faster |
| broadcast arrays | 3 elements | 1,289.5 | 382.0 | 3.38× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,163.3 | 344.5 | 3.38× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 24,700.0 | 7,300.0 | 3.38× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,550.0 | 4,300.0 | 3.38× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 780.0 | 230.0 | 3.39× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,900.0 | 3,800.0 | 3.39× faster |
| stack | 1,024 elements | 3,090.8 | 909.7 | 3.40× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| eye | 32 × 32 | 1,635.0 | 480.0 | 3.41× faster |
| moveaxis | 1 × 3 | 2,331.0 | 680.0 | 3.43× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,400.0 | 4,200.0 | 3.43× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 1,400.0 | 3.43× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.0 | 1,600.0 | 3.44× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 13,100.0 | 3,800.0 | 3.45× faster |
| 3D vector unary plus | pre-existing rows | 436.0 | 126.4 | 3.45× faster |
| isclose | 1,024 elements | 19,188.0 | 5,559.0 | 3.45× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 550.0 | 3.45× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,900.0 | 550.0 | 3.45× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,900.0 | 550.0 | 3.45× faster |
| isposinf | 1,024 elements | 2,974.0 | 860.0 | 3.46× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,850.0 | 1,400.0 | 3.46× faster |
| Output reuse: stack | 8 × 3, float64 | 2,570.0 | 740.0 | 3.47× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,600.0 | 1,900.0 | 3.47× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,200.0 | 3,800.0 | 3.47× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 15,925.0 | 4,580.0 | 3.48× faster |
| integer operator.positive | 3 elements, int64 | 434.8 | 124.9 | 3.48× faster |
| distance | 1,024 elements | 2,728.7 | 782.9 | 3.49× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 363.0 | 104.0 | 3.49× faster |
| 2D vector unary plus | pre-existing rows | 442.1 | 126.6 | 3.49× faster |
| integer operator.absolute | 3 elements, int64 | 416.5 | 119.2 | 3.49× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,900.0 | 1,400.0 | 3.50× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 2,100.0 | 600.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,400.0 | 400.0 | 3.50× faster |
| Output reuse: greater equal | 8 × 3, float64 | 700.0 | 200.0 | 3.50× faster |
| flatnonzero | 3 elements | 1,117.5 | 318.5 | 3.51× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,450.0 | 4,100.0 | 3.52× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 1,500.0 | 3.53× faster |
| random.rand | 3 elements | 668.0 | 189.0 | 3.53× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,500.0 | 4,100.0 | 3.54× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 710.0 | 200.0 | 3.55× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 919.6 | 258.7 | 3.55× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,400.0 | 1,800.0 | 3.56× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,075.0 | 2,270.0 | 3.56× faster |
| moveaxis | 16 × 64 | 2,420.0 | 680.0 | 3.56× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,200.0 | 3,700.0 | 3.57× faster |
| linspace: endpoint=False | 512 samples | 5,140.0 | 1,440.0 | 3.57× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,500.0 | 700.0 | 3.57× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,800.0 | 1,900.0 | 3.58× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,760.0 | 490.0 | 3.59× faster |
| diff | 3 elements | 1,934.0 | 538.0 | 3.59× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 960.8 | 264.6 | 3.63× faster |
| cumsum | 1,024 elements | 4,345.5 | 1,191.5 | 3.65× faster |
| broadcast arrays | 1,024 elements | 1,331.0 | 364.5 | 3.65× faster |
| intp | scalar 3 | 307.5 | 84.0 | 3.66× faster |
| Array method: max | 3 elements | 741.4 | 202.4 | 3.66× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,600.0 | 1,800.0 | 3.67× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 967.0 | 263.7 | 3.67× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 931.9 | 254.0 | 3.67× faster |
| 3D vector addition | indexed row, tuple as right operand | 982.2 | 267.7 | 3.67× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,450.0 | 4,200.0 | 3.68× faster |
| int64 | scalar 3 | 308.0 | 83.5 | 3.69× faster |
| Array method: sum | 1,024 elements | 1,008.9 | 272.7 | 3.70× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,850.0 | 500.0 | 3.70× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 5,000.0 | 1,350.0 | 3.70× faster |
| int64 | scalar 1,024 | 308.0 | 83.0 | 3.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,400.0 | 3.71× faster |
| unique: return index | 512 elements | 16,180.0 | 4,350.0 | 3.72× faster |
| divmod | 3 elements | 1,150.2 | 309.2 | 3.72× faster |
| allclose | 1,024 elements | 21,930.0 | 5,886.0 | 3.73× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 972.7 | 261.0 | 3.73× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,460.0 | 660.0 | 3.73× faster |
| Output reuse: prod | 512 × 3, float64 | 6,195.0 | 1,660.0 | 3.73× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 1,500.0 | 3.73× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,700.0 | 3,400.0 | 3.74× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,700.0 | 3,400.0 | 3.74× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 7,120.0 | 1,900.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,500.0 | 400.0 | 3.75× faster |
| stack | 3 elements | 2,312.5 | 614.1 | 3.77× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,013.9 | 268.5 | 3.78× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,610.0 | 955.0 | 3.78× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,400.0 | 3.79× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,400.0 | 3.79× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 26,500.0 | 7,000.0 | 3.79× faster |
| trace | 32 × 32 | 1,227.0 | 324.0 | 3.79× faster |
| rollaxis | 1 × 3 | 692.5 | 182.5 | 3.79× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,900.0 | 500.0 | 3.80× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,900.0 | 500.0 | 3.80× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,900.0 | 500.0 | 3.80× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,900.0 | 500.0 | 3.80× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,900.0 | 500.0 | 3.80× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,900.0 | 500.0 | 3.80× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,900.0 | 500.0 | 3.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,900.0 | 500.0 | 3.80× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,900.0 | 500.0 | 3.80× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,900.0 | 500.0 | 3.80× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 1,000.6 | 263.1 | 3.80× faster |
| Array method: min | 3 elements | 756.7 | 198.3 | 3.82× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,150.0 | 3,700.0 | 3.82× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 1,004.9 | 262.6 | 3.83× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,700.0 | 4,100.0 | 3.83× faster |
| intp | scalar 1,024 | 314.5 | 82.0 | 3.84× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,300.0 | 1,900.0 | 3.84× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 1,009.2 | 262.5 | 3.84× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 5,000.0 | 1,300.0 | 3.85× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,400.0 | 4,000.0 | 3.85× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,100.0 | 3,400.0 | 3.85× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,700.0 | 700.0 | 3.86× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,037.0 | 268.7 | 3.86× faster |
| 2D vector negation | pre-existing rows | 444.5 | 114.8 | 3.87× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,034.2 | 267.1 | 3.87× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,200.0 | 1,600.0 | 3.88× faster |
| 3D vector negation | pre-existing rows | 449.0 | 115.8 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.0 | 1,700.0 | 3.88× faster |
| eye | 2 × 2 | 1,416.5 | 364.5 | 3.89× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,500.0 | 3,700.0 | 3.92× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 5,100.0 | 1,300.0 | 3.92× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,700.0 | 4,000.0 | 3.92× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.0 | 1,400.0 | 3.93× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,360.0 | 3,400.0 | 3.93× faster |
| Arguments: take clip | 512 × 3, float64 | 5,900.0 | 1,500.0 | 3.93× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,660.0 | 930.0 | 3.94× faster |
| Array protocol: iter | 3 int64 elements | 631.2 | 160.3 | 3.94× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,000.0 | 3,300.0 | 3.94× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,000.0 | 3,300.0 | 3.94× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,054.3 | 267.6 | 3.94× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,820.0 | 460.0 | 3.96× faster |
| positive | 1,024 elements | 833.0 | 210.2 | 3.96× faster |
| 2D vector addition | indexed row, tuple as left operand | 1,039.0 | 262.1 | 3.96× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,500.0 | 3,400.0 | 3.97× faster |
| diff | 1,024 elements | 2,860.5 | 719.5 | 3.98× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 1,400.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 2,000.0 | 500.0 | 4.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 2,000.0 | 500.0 | 4.00× faster |
| expand dims | 3 elements | 1,478.0 | 369.0 | 4.01× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,069.0 | 266.7 | 4.01× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,735.0 | 1,180.0 | 4.01× faster |
| rollaxis | 16 × 64 | 734.5 | 182.5 | 4.02× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,850.0 | 1,700.0 | 4.03× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,370.0 | 340.0 | 4.03× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,660.0 | 410.0 | 4.05× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,600.0 | 3,600.0 | 4.06× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,500.0 | 1,600.0 | 4.06× faster |
| Arguments: index range | 8 × 3, float64 | 2,605.0 | 640.0 | 4.07× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,850.0 | 700.0 | 4.07× faster |
| expand dims | 1,024 elements | 1,498.5 | 368.0 | 4.07× faster |
| take | 3 elements | 987.0 | 242.0 | 4.08× faster |
| Arguments: searchsorted right | 8 elements | 1,150.0 | 280.0 | 4.11× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,040.0 | 1,470.0 | 4.11× faster |
| Output reuse: take | 512 × 3, float64 | 6,600.0 | 1,600.0 | 4.12× faster |
| meshgrid | two 32-element vectors | 12,841.0 | 3,109.5 | 4.13× faster |
| trace | 1 × 3 | 1,180.0 | 285.5 | 4.13× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 6,740.0 | 1,630.0 | 4.13× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,900.0 | 700.0 | 4.14× faster |
| identity | 2 × 2 | 1,683.0 | 405.5 | 4.15× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,615.0 | 1,110.0 | 4.16× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,700.0 | 1,600.0 | 4.19× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 15,100.0 | 3,600.0 | 4.19× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,900.0 | 450.0 | 4.22× faster |
| identity | 32 × 32 | 2,234.0 | 529.0 | 4.22× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 1,300.0 | 4.23× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,695.0 | 400.0 | 4.24× faster |
| ix  | 1,024 elements | 2,120.4 | 500.0 | 4.24× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,740.0 | 410.0 | 4.24× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,830.0 | 1,840.0 | 4.26× faster |
| Output reuse: radians | 512 × 3, float64 | 2,640.0 | 620.0 | 4.26× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,500.0 | 350.0 | 4.29× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,375.0 | 320.0 | 4.30× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,900.0 | 3,700.0 | 4.30× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,740.0 | 1,100.0 | 4.31× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,900.0 | 1,600.0 | 4.31× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,380.0 | 320.0 | 4.31× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 16,000.0 | 3,700.0 | 4.32× faster |
| ravel multi index | 3 elements | 1,078.0 | 249.0 | 4.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,600.0 | 3,600.0 | 4.33× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,000.0 | 3,000.0 | 4.33× faster |
| 2D vector subtraction | existing row, tuple as right operand | 766.9 | 176.6 | 4.34× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,950.0 | 1,600.0 | 4.34× faster |
| determinant | 32 × 32 | 10,829.0 | 2,490.3 | 4.35× faster |
| 2D vector subtraction | existing row, tuple as left operand | 769.7 | 176.9 | 4.35× faster |
| 2D vector addition | existing row, tuple as left operand | 755.8 | 173.7 | 4.35× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,830.0 | 880.0 | 4.35× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,050.0 | 700.0 | 4.36× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,050.0 | 700.0 | 4.36× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,765.0 | 1,090.0 | 4.37× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 757.9 | 173.3 | 4.37× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 768.6 | 175.7 | 4.37× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| full | 3 elements | 818.0 | 186.5 | 4.39× faster |
| 2D vector addition | existing row, tuple as right operand | 764.5 | 173.8 | 4.40× faster |
| ix  | 3 elements | 2,139.9 | 486.4 | 4.40× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,500.0 | 1,250.0 | 4.40× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,300.0 | 1,200.0 | 4.42× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,900.0 | 3,600.0 | 4.42× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,100.0 | 700.0 | 4.43× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 775.8 | 175.0 | 4.43× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 801.9 | 180.4 | 4.45× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,900.0 | 2,900.0 | 4.45× faster |
| Output reuse: var | 512 × 3, float64 | 31,220.0 | 7,010.0 | 4.45× faster |
| degrees | 1,024 elements | 2,054.7 | 460.7 | 4.46× faster |
| rad2deg | 1,024 elements | 2,059.3 | 461.0 | 4.47× faster |
| outer | 1,024 elements | 16,161.5 | 3,616.0 | 4.47× faster |
| 3D vector subtraction | existing row, tuple as left operand | 809.1 | 180.8 | 4.48× faster |
| 3D vector subtraction | existing row, tuple as right operand | 807.9 | 180.4 | 4.48× faster |
| Arguments: prod dtype | 512 × 3, float64 | 7,935.0 | 1,770.0 | 4.48× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,930.0 | 430.0 | 4.49× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 1,200.0 | 4.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,400.0 | 1,200.0 | 4.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,350.0 | 300.0 | 4.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,350.0 | 300.0 | 4.50× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,800.0 | 400.0 | 4.50× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,800.0 | 400.0 | 4.50× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,800.0 | 5,500.0 | 4.51× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 806.3 | 178.6 | 4.51× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 22,600.0 | 5,000.0 | 4.52× faster |
| integer true divide | 3 elements, int64 | 1,002.1 | 221.6 | 4.52× faster |
| 3D vector addition | existing row, tuple as right operand | 799.4 | 176.6 | 4.53× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,800.0 | 1,500.0 | 4.53× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,360.0 | 520.0 | 4.54× faster |
| 3D vector addition | existing row, tuple as left operand | 805.4 | 177.1 | 4.55× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 762.6 | 167.1 | 4.56× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,850.0 | 1,500.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| full like | 3 elements | 1,159.0 | 253.5 | 4.57× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,470.0 | 1,630.0 | 4.58× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,750.0 | 600.0 | 4.58× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,750.0 | 600.0 | 4.58× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,560.0 | 340.0 | 4.59× faster |
| cross | 1,024 × 3 | 27,991.0 | 6,090.6 | 4.60× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 820.9 | 178.1 | 4.61× faster |
| integer divide | 3 elements, int64 | 997.1 | 216.3 | 4.61× faster |
| Output reuse: std | 512 × 3, float64 | 32,870.0 | 7,130.0 | 4.61× faster |
| Array method: any | 3 elements | 1,556.5 | 336.0 | 4.63× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,460.0 | 315.0 | 4.63× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,250.0 | 700.0 | 4.64× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,250.0 | 700.0 | 4.64× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 800.9 | 171.9 | 4.66× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 1,500.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,800.0 | 600.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| interp.unordered | 3 elements | 962.0 | 206.0 | 4.67× faster |
| integer positive | 1,024 elements, int64 | 990.5 | 211.9 | 4.67× faster |
| all | 1,024 elements | 3,239.3 | 688.0 | 4.71× faster |
| linalg.det | 32 × 32 | 11,019.5 | 2,338.5 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,600.0 | 1,400.0 | 4.71× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,425.0 | 6,220.0 | 4.73× faster |
| vecdot | 3 elements | 800.0 | 168.5 | 4.75× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,330.0 | 5,965.0 | 4.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,700.0 | 1,200.0 | 4.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,850.0 | 600.0 | 4.75× faster |
| broadcast to | 1,024 elements | 2,200.5 | 463.0 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,350.0 | 700.0 | 4.79× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,700.0 | 1,400.0 | 4.79× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,155.0 | 6,085.0 | 4.79× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,260.0 | 470.0 | 4.81× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,310.0 | 480.0 | 4.81× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 1,100.0 | 4.82× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,900.0 | 600.0 | 4.83× faster |
| Arguments: var correction | 512 × 3, float64 | 28,300.0 | 5,850.0 | 4.84× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 10,490.0 | 2,160.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,800.0 | 1,400.0 | 4.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,305.0 | 680.0 | 4.86× faster |
| broadcast shapes | 3 elements | 1,329.5 | 272.5 | 4.88× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,350.0 | 1,300.0 | 4.88× faster |
| full like | 1,024 elements | 1,474.0 | 301.0 | 4.90× faster |
| Arguments: std correction | 512 × 3, float64 | 29,035.0 | 5,925.0 | 4.90× faster |
| Output reuse: nanmin | 512 × 3, float64 | 17,990.0 | 3,670.0 | 4.90× faster |
| broadcast shapes | 1,024 elements | 1,352.0 | 275.5 | 4.91× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,400.0 | 1,100.0 | 4.91× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 1,100.0 | 4.91× faster |
| full | 1,024 elements | 1,156.0 | 235.0 | 4.92× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,150.0 | 1,250.0 | 4.92× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,500.0 | 1,930.0 | 4.92× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,915.0 | 2,010.0 | 4.93× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,695.0 | 5,815.0 | 4.93× faster |
| Arguments: unique equal nan | 512 elements | 13,645.0 | 2,760.0 | 4.94× faster |
| where | 3 elements | 938.1 | 189.3 | 4.96× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,205.0 | 2,460.0 | 4.96× faster |
| matmul | 3 elements | 922.1 | 185.2 | 4.98× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,500.0 | 300.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise and | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise or | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place left shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place right shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| std | 1,024 elements | 11,751.5 | 2,344.5 | 5.01× faster |
| integer operator.positive | 1,024 elements, int64 | 953.8 | 189.2 | 5.04× faster |
| interp | 3 elements | 1,011.0 | 200.5 | 5.04× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,050.0 | 600.0 | 5.08× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 550.0 | 5.09× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,800.0 | 550.0 | 5.09× faster |
| searchsorted | 3 elements | 977.0 | 191.5 | 5.10× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,100.0 | 600.0 | 5.17× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,100.0 | 600.0 | 5.17× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,700.0 | 1,100.0 | 5.18× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 1,000.0 | 5.20× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| repeat | 3 elements | 1,010.0 | 193.5 | 5.22× faster |
| Output reuse: mean | 512 × 3, float64 | 10,925.0 | 2,090.0 | 5.23× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,720.0 | 710.0 | 5.24× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,150.0 | 600.0 | 5.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,050.0 | 200.0 | 5.25× faster |
| Array protocol: repr | 1,024 int64 elements | 32,795.5 | 6,245.1 | 5.25× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,850.0 | 1,300.0 | 5.27× faster |
| sum function: out | 8 × 4 × 3, float64 | 3,120.0 | 590.0 | 5.29× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 1,000.0 | 5.30× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,650.0 | 500.0 | 5.30× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,060.0 | 200.0 | 5.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,900.0 | 1,300.0 | 5.31× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 1,300.0 | 5.31× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,525.0 | 660.0 | 5.34× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,480.0 | 650.0 | 5.35× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,000.0 | 1,300.0 | 5.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,000.0 | 1,300.0 | 5.38× faster |
| fabs | 1,024 elements | 2,348.5 | 435.5 | 5.39× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,050.0 | 1,300.0 | 5.42× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,525.0 | 650.0 | 5.42× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,800.0 | 700.0 | 5.43× faster |
| integer operator.true divide | 3 elements, int64 | 1,041.3 | 191.4 | 5.44× faster |
| integer operator.matmul | 3 elements, int64 | 907.0 | 166.4 | 5.45× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,170.0 | 3,515.0 | 5.45× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 550.0 | 5.45× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,600.0 | 1,200.0 | 5.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,750.0 | 500.0 | 5.50× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,300.0 | 600.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,100.0 | 200.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,100.0 | 200.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,100.0 | 200.0 | 5.50× faster |
| hstack | 1,024 elements | 2,425.9 | 439.4 | 5.52× faster |
| argmin | 3 elements | 994.0 | 179.5 | 5.54× faster |
| Array method: mean | 1,024 elements | 2,752.5 | 497.0 | 5.54× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,650.0 | 1,200.0 | 5.54× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,900.0 | 700.0 | 5.57× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 8,950.0 | 1,600.0 | 5.59× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,295.0 | 410.0 | 5.60× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,600.0 | 1,000.0 | 5.60× faster |
| meshgrid | two 3-element vectors | 11,603.5 | 2,060.5 | 5.63× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,800.0 | 1,200.0 | 5.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,800.0 | 1,200.0 | 5.67× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,800.0 | 1,200.0 | 5.67× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,790.0 | 1,020.0 | 5.68× faster |
| argmax | 3 elements | 1,021.0 | 179.5 | 5.69× faster |
| 2D vector cross product | pre-existing rows | 485.7 | 84.7 | 5.73× faster |
| array | 1,024 elements | 36,082.0 | 6,284.5 | 5.74× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,900.0 | 1,200.0 | 5.75× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| zeros like: dtype=bool | 8 elements | 1,220.0 | 210.0 | 5.81× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,500.0 | 770.0 | 5.84× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,515.0 | 770.0 | 5.86× faster |
| repeat | 1,024 elements | 6,800.5 | 1,155.0 | 5.89× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,400.0 | 745.0 | 5.91× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 11,105.0 | 1,880.0 | 5.91× faster |
| nansum | 1,024 elements, finite/NaN | 10,494.5 | 1,759.0 | 5.97× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 10,150.0 | 1,700.0 | 5.97× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| sum | 1,024 elements | 1,734.2 | 287.8 | 6.03× faster |
| around | 3 elements | 1,179.5 | 195.0 | 6.05× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 68,230.0 | 11,170.0 | 6.11× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,500.0 | 900.0 | 6.11× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,440.0 | 560.0 | 6.14× faster |
| ravel multi index | 1,024 elements | 6,144.0 | 997.5 | 6.16× faster |
| argsort | 3 elements, non-monotonic | 1,309.5 | 212.5 | 6.16× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 74,415.0 | 12,050.0 | 6.18× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 75,475.0 | 12,150.0 | 6.21× faster |
| broadcast to | 3 elements | 2,891.0 | 463.5 | 6.24× faster |
| Array method: sum | 3 elements | 723.2 | 115.3 | 6.27× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,475.0 | 710.0 | 6.30× faster |
| operator.matmul | 3 elements | 882.5 | 140.0 | 6.30× faster |
| zeros like: dtype=bool | 512 elements | 1,340.0 | 210.0 | 6.38× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,940.0 | 460.0 | 6.39× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| radians | 1,024 elements | 2,060.7 | 318.9 | 6.46× faster |
| Arguments: array split axis | 8 × 3, float64 | 6,535.0 | 1,010.0 | 6.47× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,500.0 | 1,000.0 | 6.50× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 68,990.0 | 10,585.0 | 6.52× faster |
| zeros like: dtype=int | 8 elements | 1,240.0 | 190.0 | 6.53× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,330.0 | 510.0 | 6.53× faster |
| argwhere | 1,024 elements | 7,265.0 | 1,110.2 | 6.54× faster |
| zeros like: dtype=float | 8 elements | 1,250.0 | 190.0 | 6.58× faster |
| deg2rad | 1,024 elements | 2,069.1 | 314.0 | 6.59× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.0 | 1,000.0 | 6.60× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,730.0 | 260.0 | 6.65× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,700.0 | 1,000.0 | 6.70× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,700.0 | 400.0 | 6.75× faster |
| zeros like: dtype=int | 512 elements | 1,420.0 | 210.0 | 6.76× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 25,150.0 | 3,700.0 | 6.80× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,800.0 | 1,000.0 | 6.80× faster |
| Array method: mean | 3 elements | 2,197.5 | 323.0 | 6.80× faster |
| zeros like: dtype=float | 512 elements | 1,430.0 | 210.0 | 6.81× faster |
| ones | 1,024 elements | 1,199.4 | 175.6 | 6.83× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,735.0 | 400.0 | 6.84× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,610.0 | 8,945.0 | 6.89× faster |
| unique: return index, return counts, return inverse | 512 elements | 33,770.0 | 4,870.0 | 6.93× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,070.0 | 730.0 | 6.95× faster |
| prod | 3 elements | 1,381.5 | 198.5 | 6.96× faster |
| Array method: all | 3 elements | 1,407.5 | 202.0 | 6.97× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| ones like | 1,024 elements | 1,678.5 | 237.0 | 7.08× faster |
| Arguments: unique options | 512 elements | 33,370.0 | 4,680.0 | 7.13× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 7,220.0 | 1,010.0 | 7.15× faster |
| inner | 3 elements | 886.5 | 124.0 | 7.15× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,100.0 | 2,100.0 | 7.19× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,870.0 | 260.0 | 7.19× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,880.0 | 260.0 | 7.23× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| ones like | 3 elements | 1,349.0 | 186.0 | 7.25× faster |
| Array method: any | 1,024 elements | 2,462.5 | 339.0 | 7.26× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,500.0 | 480.0 | 7.29× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 52,315.0 | 7,120.0 | 7.35× faster |
| Output reuse: amin | 8 × 3, float64 | 2,290.0 | 310.0 | 7.39× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 7,020.0 | 945.0 | 7.43× faster |
| indices | 2 × 2 | 2,448.5 | 327.5 | 7.48× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,870.0 | 250.0 | 7.48× faster |
| unique with inverse indices | 512 elements, int64, reversed | 27,700.0 | 3,700.0 | 7.49× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,500.0 | 600.0 | 7.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,500.0 | 600.0 | 7.50× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 56,265.0 | 7,460.0 | 7.54× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,100.0 | 2,000.0 | 7.55× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,140.0 | 680.0 | 7.56× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,740.0 | 230.0 | 7.57× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,120.0 | 670.0 | 7.64× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,530.0 | 460.0 | 7.67× faster |
| Output reuse: amax | 8 × 3, float64 | 2,310.0 | 300.0 | 7.70× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 5,125.0 | 665.0 | 7.71× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,625.0 | 600.0 | 7.71× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,470.0 | 190.0 | 7.74× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| zeros like | 1,024 elements | 1,486.9 | 191.6 | 7.76× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,855.0 | 7,700.0 | 7.77× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,260.0 | 290.0 | 7.79× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,080.0 | 7,490.0 | 7.89× faster |
| mean method: out | 512 × 4 × 3, float64 | 60,545.0 | 7,645.0 | 7.92× faster |
| ones | 3 elements | 909.2 | 114.0 | 7.98× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 59,525.0 | 7,450.0 | 7.99× faster |
| random.uniform | 3 elements | 1,934.0 | 242.0 | 7.99× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 350.0 | 8.00× faster |
| Arguments: interp period | 8 elements | 11,940.0 | 1,490.0 | 8.01× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 60,430.0 | 7,540.0 | 8.01× faster |
| mean | 1,024 elements | 3,168.5 | 395.0 | 8.02× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,300.0 | 285.0 | 8.07× faster |
| round | 3 elements | 1,112.7 | 137.5 | 8.09× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,255.0 | 400.0 | 8.14× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,870.0 | 7,430.0 | 8.19× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 327,140.0 | 39,800.0 | 8.22× faster |
| Output reuse: sum | 8 × 3, float64 | 2,140.0 | 260.0 | 8.23× faster |
| Output reuse: prod | 8 × 3, float64 | 2,060.0 | 250.0 | 8.24× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,795.0 | 945.0 | 8.25× faster |
| mean function: out | 512 × 4 × 3, float64 | 61,920.0 | 7,505.0 | 8.25× faster |
| cumsum | 3 elements | 1,666.5 | 201.0 | 8.29× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 61,735.0 | 7,390.0 | 8.35× faster |
| sum function: out | 512 × 4 × 3, float64 | 56,625.0 | 6,735.0 | 8.41× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,470.0 | 650.0 | 8.42× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 61,845.0 | 7,345.0 | 8.42× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,550.0 | 300.0 | 8.50× faster |
| hstack | 3 elements | 1,648.0 | 190.4 | 8.66× faster |
| linspace: dtype=int64 | 8 samples | 6,495.0 | 750.0 | 8.66× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| unique: return index | 8 elements | 5,640.0 | 650.0 | 8.68× faster |
| linspace | 1,024 elements | 6,178.2 | 711.6 | 8.68× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,660.0 | 190.0 | 8.74× faster |
| isneginf | 3 elements | 1,545.0 | 176.5 | 8.75× faster |
| dot | 3 elements | 709.1 | 80.8 | 8.78× faster |
| 2D vector dot product | pre-existing rows | 726.4 | 82.1 | 8.85× faster |
| tile | 1,024 elements | 3,162.5 | 356.5 | 8.87× faster |
| interp.periodic | 3 elements | 10,551.5 | 1,187.5 | 8.89× faster |
| 3D vector dot product | pre-existing rows | 728.2 | 81.9 | 8.89× faster |
| diagflat | 32 elements | 4,763.0 | 534.5 | 8.91× faster |
| ptp | 3 elements | 2,367.0 | 264.5 | 8.95× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,560.0 | 620.0 | 8.97× faster |
| clip | 3 elements | 2,059.9 | 229.6 | 8.97× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| outer | 3 elements | 2,143.0 | 238.0 | 9.00× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 57,635.0 | 6,390.0 | 9.02× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,750.0 | 300.0 | 9.17× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,715.0 | 620.0 | 9.22× faster |
| sum method: out | 512 × 4 × 3, float64 | 55,925.0 | 5,980.0 | 9.35× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,715.0 | 610.0 | 9.37× faster |
| Output reuse: all | 512 × 3, float64 | 10,170.0 | 1,080.0 | 9.42× faster |
| any | 3 elements | 2,404.0 | 253.5 | 9.48× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,750.0 | 500.0 | 9.50× faster |
| zeros like | 3 elements | 1,192.6 | 125.5 | 9.50× faster |
| Output reuse: all | 8 × 3, float64 | 2,290.0 | 240.0 | 9.54× faster |
| diagflat | 3 elements | 4,128.0 | 430.0 | 9.60× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 300.0 | 9.67× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 300.0 | 9.67× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 17,400.0 | 1,800.0 | 9.67× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 57,425.0 | 5,930.0 | 9.68× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,860.0 | 190.0 | 9.79× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,700.0 | 1,800.0 | 9.83× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,070.0 | 210.0 | 9.86× faster |
| linspace: dtype=float64 | 8 samples | 5,655.0 | 570.0 | 9.92× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 17,900.0 | 1,800.0 | 9.94× faster |
| Output reuse: any | 8 × 3, float64 | 2,310.0 | 230.0 | 10.04× faster |
| amax | 3 elements | 1,339.1 | 131.8 | 10.16× faster |
| amin | 3 elements | 1,340.7 | 131.5 | 10.20× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 18,000.0 | 1,750.0 | 10.29× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,210.0 | 400.0 | 10.53× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,790.0 | 1,970.0 | 10.55× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 21,710.0 | 2,050.0 | 10.59× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,440.0 | 230.0 | 10.61× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 300.0 | 10.67× faster |
| sum | 3 elements | 1,380.2 | 129.1 | 10.69× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 21,015.0 | 1,965.0 | 10.69× faster |
| unique: axis=0, return counts | 512 × 2 | 230,200.0 | 21,400.0 | 10.76× faster |
| cumprod | 3 elements | 1,533.2 | 141.7 | 10.82× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 17,865.0 | 1,635.0 | 10.93× faster |
| isposinf | 3 elements | 2,023.5 | 181.5 | 11.15× faster |
| 3D vector squared length | pre-existing rows | 789.5 | 70.5 | 11.20× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,265.0 | 380.0 | 11.22× faster |
| linspace: dtype=bool | 8 samples | 6,070.0 | 540.0 | 11.24× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,930.0 | 170.0 | 11.35× faster |
| 2D vector squared length | pre-existing rows | 796.3 | 70.1 | 11.36× faster |
| squared length | 3 elements | 783.6 | 68.1 | 11.51× faster |
| unique: axis=0, return index | 512 × 2 | 252,390.0 | 21,380.0 | 11.80× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,600.0 | 220.0 | 11.82× faster |
| mean | 3 elements | 2,761.5 | 231.5 | 11.93× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,600.0 | 300.0 | 12.00× faster |
| linspace: endpoint=False | 8 samples | 4,810.0 | 390.0 | 12.33× faster |
| linspace: retstep=True | 8 samples | 5,080.0 | 410.0 | 12.39× faster |
| nansum | 3 elements, finite/NaN | 4,399.0 | 355.0 | 12.39× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 275,665.0 | 21,965.0 | 12.55× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,610.0 | 280.0 | 12.89× faster |
| tile | 3 elements | 2,530.5 | 195.5 | 12.94× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,400.0 | 1,100.0 | 13.09× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,400.0 | 1,100.0 | 13.09× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,500.0 | 1,100.0 | 13.18× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,620.0 | 270.0 | 13.41× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,450.0 | 400.0 | 13.62× faster |
| distance | 3 elements | 1,968.2 | 140.3 | 14.03× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,450.0 | 1,100.0 | 14.05× faster |
| unravel index | 1,024 elements | 14,929.0 | 1,060.0 | 14.08× faster |
| 3D vector squared distance | pre-existing rows | 1,293.4 | 89.2 | 14.50× faster |
| 3D vector length (norm) | pre-existing rows | 1,371.1 | 93.9 | 14.60× faster |
| squared distance | 3 elements | 1,266.9 | 86.4 | 14.66× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,400.0 | 1,050.0 | 14.67× faster |
| linalg.norm | 3 elements | 1,351.3 | 91.9 | 14.70× faster |
| 2D vector length (norm) | pre-existing rows | 1,389.4 | 93.5 | 14.86× faster |
| 3D vector distance | pre-existing rows | 2,063.8 | 138.3 | 14.92× faster |
| 2D vector distance | pre-existing rows | 2,029.7 | 135.0 | 15.03× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 15,100.0 | 1,000.0 | 15.10× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,890.0 | 190.0 | 15.21× faster |
| 2D vector squared distance | pre-existing rows | 1,312.7 | 86.2 | 15.23× faster |
| roll | 1,024 elements | 8,421.0 | 549.0 | 15.34× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,400.0 | 1,000.0 | 15.40× faster |
| argwhere | 3 elements | 2,310.2 | 149.5 | 15.45× faster |
| any | 1,024 elements | 3,960.0 | 254.0 | 15.59× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 15,950.0 | 1,000.0 | 15.95× faster |
| all | 3 elements | 2,222.2 | 138.9 | 16.00× faster |
| determinant | 3 × 3 | 2,922.3 | 179.2 | 16.31× faster |
| Output reuse: any | 512 × 3, float64 | 9,295.0 | 565.0 | 16.45× faster |
| linspace: array endpoints, axis=1 | 8 samples | 16,825.0 | 1,020.0 | 16.50× faster |
| linalg.det | 3 × 3 | 2,941.1 | 176.9 | 16.63× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 4,215.0 | 250.0 | 16.86× faster |
| roll | 3 elements | 7,461.5 | 442.5 | 16.86× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,590.0 | 210.0 | 17.10× faster |
| Output reuse: mean | 8 × 3, float64 | 4,550.0 | 260.0 | 17.50× faster |
| random.randint | 3 elements | 4,932.0 | 276.0 | 17.87× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,830.0 | 270.0 | 17.89× faster |
| normalize | 3 elements | 2,216.6 | 123.5 | 17.95× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,600.0 | 800.0 | 18.25× faster |
| nanmax | 3 elements, finite/NaN | 2,756.0 | 151.0 | 18.25× faster |
| Output reuse: var | 8 × 3, float64 | 10,970.0 | 600.0 | 18.28× faster |
| 3D vector normalization | pre-existing rows | 2,315.4 | 125.0 | 18.52× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,600.0 | 300.0 | 18.67× faster |
| nanmin | 3 elements, finite/NaN | 2,810.5 | 150.5 | 18.67× faster |
| unique: return counts | 8 elements | 10,150.0 | 540.0 | 18.80× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 15,050.0 | 800.0 | 18.81× faster |
| 2D vector normalization | pre-existing rows | 2,298.6 | 120.9 | 19.01× faster |
| Output reuse: std | 8 × 3, float64 | 11,395.0 | 590.0 | 19.31× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,550.0 | 800.0 | 19.44× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,800.0 | 700.0 | 19.71× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,900.0 | 750.0 | 19.87× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,200.0 | 700.0 | 20.29× faster |
| linspace | 3 elements | 4,950.5 | 239.3 | 20.69× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,800.0 | 600.0 | 21.33× faster |
| unique: return index, return counts, return inverse | 8 elements | 19,035.0 | 890.0 | 21.39× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,900.0 | 600.0 | 21.50× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,755.0 | 260.0 | 22.13× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 15,700.0 | 700.0 | 22.43× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,700.0 | 700.0 | 22.43× faster |
| unique with inverse indices | 8 elements, int64, reversed | 13,750.0 | 600.0 | 22.92× faster |
| Arguments: var ddof | 8 × 3, float64 | 12,075.0 | 500.0 | 24.15× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,500.0 | 600.0 | 24.17× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,550.0 | 600.0 | 24.25× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,200.0 | 500.0 | 24.40× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,290.0 | 460.0 | 24.54× faster |
| Array protocol: contains | 3 int64 elements | 1,720.5 | 70.1 | 24.54× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,700.0 | 500.0 | 25.40× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,800.0 | 500.0 | 25.60× faster |
| Arguments: unique equal nan | 8 elements | 11,030.0 | 430.0 | 25.65× faster |
| Arguments: var correction | 8 × 3, float64 | 12,230.0 | 460.0 | 26.59× faster |
| Arguments: unique options | 8 elements | 20,895.0 | 760.0 | 27.49× faster |
| unique | 3 elements | 7,400.0 | 263.1 | 28.13× faster |
| Arguments: var dtype | 8 × 3, float64 | 12,440.0 | 440.0 | 28.27× faster |
| Arguments: std correction | 8 × 3, float64 | 12,760.0 | 420.0 | 30.38× faster |
| Arguments: std dtype | 8 × 3, float64 | 12,840.0 | 410.0 | 31.32× faster |
| isclose | 3 elements | 14,842.5 | 441.5 | 33.62× faster |
| std | 3 elements | 9,954.5 | 280.0 | 35.55× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 48,635.0 | 980.0 | 49.63× faster |
| unique: axis=0, return index | 8 × 2 | 34,305.0 | 650.0 | 52.78× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 51,805.0 | 930.0 | 55.70× faster |
| unique: axis=0, return counts | 8 × 2 | 40,205.0 | 660.0 | 60.92× faster |
| allclose | 3 elements | 16,883.0 | 254.5 | 66.34× faster |
| cross | 3 elements | 18,315.0 | 137.1 | 133.59× faster |
| 3D vector cross product | pre-existing rows | 17,947.0 | 134.2 | 133.73× faster |
| Array protocol: repr | 3 int64 elements | 22,539.0 | 104.8 | 215.07× faster |
| coplanar | 4 points | 22,551.0 | 69.0 | 326.83× faster |
| coplanar | 1,024 points | 1,383,111.5 | 2,213.0 | 624.99× faster |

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
