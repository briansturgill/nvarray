# nvarray common-path full benchmark (amd64, windows)

**2026-12-15 20:32 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1906/1997**
Median nvarray vs NumPy: **2.64× faster** · Average nvarray vs NumPy: **4.74× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: floor **NumPy wins** | 512 × 3, float64 | 960.0 | 3,290.0 | 3.43× slower |
| Output reuse: ceil **NumPy wins** | 512 × 3, float64 | 960.0 | 3,280.0 | 3.42× slower |
| argmin **NumPy wins** | 1,024 elements | 1,505.0 | 4,689.5 | 3.12× slower |
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 940.0 | 2,910.0 | 3.10× slower |
| maximum **NumPy wins** | 1,024 elements | 904.7 | 2,620.3 | 2.90× slower |
| argmax **NumPy wins** | 1,024 elements | 1,257.5 | 3,633.0 | 2.89× slower |
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 950.0 | 2,580.0 | 2.72× slower |
| minimum **NumPy wins** | 1,024 elements | 879.8 | 2,358.0 | 2.68× slower |
| fmin **NumPy wins** | 1,024 elements | 872.5 | 2,337.0 | 2.68× slower |
| fmin.different **NumPy wins** | 1,024 elements | 837.0 | 2,151.0 | 2.57× slower |
| ceil **NumPy wins** | 1,024 elements | 748.8 | 1,853.1 | 2.47× slower |
| floor **NumPy wins** | 1,024 elements | 761.9 | 1,829.6 | 2.40× slower |
| rint **NumPy wins** | 1,024 elements | 776.0 | 1,841.0 | 2.37× slower |
| fmax **NumPy wins** | 1,024 elements | 892.0 | 2,050.5 | 2.30× slower |
| trunc **NumPy wins** | 1,024 elements | 782.0 | 1,637.5 | 2.09× slower |
| 2D function addition with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 2,100.0 | 4,000.0 | 1.90× slower |
| 2D operator addition with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 2,200.0 | 4,000.0 | 1.82× slower |
| Output reuse: round **NumPy wins** | 512 × 3, float64 | 1,845.0 | 3,350.0 | 1.82× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 1,490.0 | 2,610.0 | 1.75× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 1,530.0 | 2,620.0 | 1.71× slower |
| 2D function less-than with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 2,200.0 | 3,500.0 | 1.59× slower |
| logical xor **NumPy wins** | 1,024 elements | 2,512.6 | 3,727.7 | 1.48× slower |
| 2D operator less-than with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 2,300.0 | 3,400.0 | 1.48× slower |
| Array method: min **NumPy wins** | 1,024 elements | 907.4 | 1,337.1 | 1.47× slower |
| Array method: max **NumPy wins** | 1,024 elements | 920.9 | 1,340.3 | 1.46× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 3,241.0 | 4,385.9 | 1.35× slower |
| logical and **NumPy wins** | 1,024 elements | 1,708.3 | 2,305.9 | 1.35× slower |
| Arguments: round decimals **NumPy wins** | 512 × 3, float64 | 4,405.0 | 5,860.0 | 1.33× slower |
| searchsorted **NumPy wins** | 1,024 elements | 15,410.0 | 19,859.5 | 1.29× slower |
| Output reuse: clip **NumPy wins** | 512 × 3, float64 | 3,185.0 | 4,045.0 | 1.27× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,200.0 | 6,600.0 | 1.27× slower |
| Output reuse: maximum **NumPy wins** | 512 × 3, float64 | 1,660.0 | 2,065.0 | 1.24× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,150.0 | 6,400.0 | 1.24× slower |
| in-place mod **NumPy wins** | 1,024 elements | 9,000.0 | 11,100.0 | 1.23× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 21,700.0 | 26,600.0 | 1.23× slower |
| Output reuse: signbit **NumPy wins** | 512 × 3, float64 | 760.0 | 930.0 | 1.22× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 20,900.0 | 25,400.0 | 1.22× slower |
| Output reuse: minimum **NumPy wins** | 512 × 3, float64 | 1,690.0 | 2,050.0 | 1.21× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,300.0 | 6,400.0 | 1.21× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,300.0 | 6,400.0 | 1.21× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,510.0 | 1,820.0 | 1.21× slower |
| isnan **NumPy wins** | 1,024 elements | 1,017.0 | 1,223.5 | 1.20× slower |
| Output reuse: sign **NumPy wins** | 512 × 3, float64 | 1,730.0 | 2,060.0 | 1.19× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,200.0 | 5,000.0 | 1.19× slower |
| Output reuse: fmax **NumPy wins** | 512 × 3, float64 | 1,690.0 | 2,010.0 | 1.19× slower |
| not equal **NumPy wins** | 1,024 elements | 722.1 | 857.6 | 1.19× slower |
| equal **NumPy wins** | 1,024 elements | 744.9 | 882.6 | 1.18× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 24,100.0 | 28,450.0 | 1.18× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,500.0 | 5,300.0 | 1.18× slower |
| Output reuse: fmin **NumPy wins** | 512 × 3, float64 | 1,680.0 | 1,960.0 | 1.17× slower |
| logical or **NumPy wins** | 1,024 elements | 1,630.0 | 1,892.1 | 1.16× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,500.0 | 5,200.0 | 1.16× slower |
| 2D reflected XOR **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 3,600.0 | 4,100.0 | 1.14× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 21,600.0 | 24,250.0 | 1.12× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 21,500.0 | 24,000.0 | 1.12× slower |
| Arguments: divmod partial out **NumPy wins** | 512 × 3, float64 | 18,665.0 | 20,820.0 | 1.12× slower |
| round **NumPy wins** | 1,024 elements | 1,799.4 | 2,003.4 | 1.11× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 21,500.0 | 23,900.0 | 1.11× slower |
| around **NumPy wins** | 1,024 elements | 1,808.0 | 1,969.0 | 1.09× slower |
| integer remainder **NumPy wins** | 1,024 elements, int64 | 9,002.8 | 9,785.4 | 1.09× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 22,100.0 | 24,000.0 | 1.09× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 24,150.0 | 26,100.0 | 1.08× slower |
| Arguments: clip bounds **NumPy wins** | 512 × 3, float64 | 3,275.0 | 3,510.0 | 1.07× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,700.0 | 3,900.0 | 1.05× slower |
| integer operator.remainder **NumPy wins** | 1,024 elements, int64 | 8,221.7 | 8,623.1 | 1.05× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 59,100.0 | 61,500.0 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 94.0 | 97.5 | 1.04× slower |
| 2D log1p finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 23,300.0 | 24,100.0 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 93.5 | 96.5 | 1.03× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,300.0 | 6,500.0 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 94.5 | 97.5 | 1.03× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,750.0 | 4,900.0 | 1.03× slower |
| Output reuse: argmax **NumPy wins** | 512 × 3, float64 | 7,110.0 | 7,290.0 | 1.03× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,900.0 | 5,000.0 | 1.02× slower |
| Array method: tobytes **NumPy wins** | 3 elements | 98.2 | 100.2 | 1.02× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,100.0 | 5,200.0 | 1.02× slower |
| 2D log1p finite-domain **NumPy wins** | 48 × 64, float64, reversed | 23,600.0 | 24,000.0 | 1.02× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 3,111.5 | 3,164.0 | 1.02× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,200.0 | 6,300.0 | 1.02× slower |
| sum method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 79,095.0 | 80,370.0 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 95.0 | 96.5 | 1.02× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 13,350.0 | 13,500.0 | 1.01× slower |
| 2D log2 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 29,000.0 | 29,300.0 | 1.01× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 54.3 | 54.8 | 1.01× slower |
| random.rand **NumPy wins** | 1,024 elements | 7,257.0 | 7,307.5 | 1.01× slower |
| 2D exp finite-domain **NumPy wins** | 48 × 64, float64, reversed | 17,000.0 | 17,100.0 | 1.01× slower |
| 2D log finite-domain **NumPy wins** | 48 × 64, float64, reversed | 17,700.0 | 17,800.0 | 1.01× slower |
| 2D expm1 finite-domain **NumPy wins** | 48 × 64, float64, reversed | 18,600.0 | 18,700.0 | 1.01× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 19,700.0 | 19,800.0 | 1.01× slower |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,400.0 | 9,400.0 | same speed |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,600.0 | 3,600.0 | same speed |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 64,850.0 | 64,800.0 | 1.00× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 17,900.0 | 17,800.0 | 1.01× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 16,900.0 | 16,800.0 | 1.01× faster |
| Array protocol: len | 3 int64 elements | 54.9 | 54.4 | 1.01× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,350.0 | 5,300.0 | 1.01× faster |
| Array protocol: reversed | 3 int64 elements | 336.5 | 332.7 | 1.01× faster |
| Output reuse: divmod | 512 × 3, float64 | 23,755.0 | 23,455.0 | 1.01× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 26,400.0 | 26,000.0 | 1.02× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,400.0 | 6,300.0 | 1.02× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 29,800.0 | 29,300.0 | 1.02× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 81,275.0 | 79,720.0 | 1.02× faster |
| Array method: tobytes | 1,024 elements | 248.9 | 244.0 | 1.02× faster |
| arcsinh | 1,024 elements | 18,636.5 | 18,249.5 | 1.02× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,050.0 | 18,650.0 | 1.02× faster |
| arcsin | 1,024 elements | 6,623.0 | 6,471.5 | 1.02× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 17,400.0 | 17,000.0 | 1.02× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,650.0 | 20,100.0 | 1.03× faster |
| power | 1,024 elements | 17,923.0 | 17,418.0 | 1.03× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 13,900.0 | 13,500.0 | 1.03× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,700.0 | 6,500.0 | 1.03× faster |
| Arguments: array copy | 512 × 3, float64 | 160.0 | 155.0 | 1.03× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 22,000.0 | 21,300.0 | 1.03× faster |
| Output reuse: tan | 512 × 3, float64 | 7,105.0 | 6,875.0 | 1.03× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 18,350.0 | 17,750.0 | 1.03× faster |
| tan | 1,024 elements | 6,481.3 | 6,257.3 | 1.04× faster |
| pow | 1,024 elements | 17,994.0 | 17,372.0 | 1.04× faster |
| divmod | 1,024 elements | 14,641.5 | 14,128.0 | 1.04× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 20,550.0 | 19,800.0 | 1.04× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,300.0 | 5,100.0 | 1.04× faster |
| log2 | 1,024 elements | 8,986.0 | 8,646.5 | 1.04× faster |
| sin out | 512 elements | 2,880.0 | 2,770.0 | 1.04× faster |
| around.decimals | 1,024 elements | 4,379.5 | 4,212.0 | 1.04× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,640.0 | 3,500.0 | 1.04× faster |
| exp | 1,024 elements | 5,446.5 | 5,229.0 | 1.04× faster |
| integer mod | 1,024 elements, int64 | 10,331.6 | 9,918.0 | 1.04× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 20,800.0 | 19,900.0 | 1.05× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,300.0 | 2,200.0 | 1.05× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,970.0 | 1,880.0 | 1.05× faster |
| Output reuse: arcsin | 512 × 3, float64 | 10,705.0 | 10,195.0 | 1.05× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 31,405.0 | 29,900.0 | 1.05× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,900.0 | 9,400.0 | 1.05× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 780.0 | 740.0 | 1.05× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,700.0 | 3,500.0 | 1.06× faster |
| log10 | 1,024 elements | 5,802.0 | 5,484.5 | 1.06× faster |
| sinh | 1,024 elements | 8,517.0 | 8,037.0 | 1.06× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 9,900.0 | 1.06× faster |
| round.decimals | 1,024 elements | 4,448.5 | 4,193.0 | 1.06× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,250.0 | 4,000.0 | 1.06× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 22,100.0 | 20,800.0 | 1.06× faster |
| Output reuse: log2 | 512 × 3, float64 | 14,920.0 | 14,015.0 | 1.06× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,800.0 | 9,200.0 | 1.07× faster |
| Arguments: asarray copy | 512 × 3, float64 | 160.0 | 150.0 | 1.07× faster |
| Output reuse: sinh | 512 × 3, float64 | 13,780.0 | 12,900.0 | 1.07× faster |
| integer divmod | 1,024 elements, int64 | 10,311.0 | 9,619.3 | 1.07× faster |
| arctan2 | 1,024 elements | 13,847.0 | 12,910.0 | 1.07× faster |
| Array method: tolist | 3 elements | 132.3 | 123.3 | 1.07× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,750.0 | 1,630.0 | 1.07× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 19,200.0 | 17,850.0 | 1.08× faster |
| Output reuse: log | 512 × 3, float64 | 8,695.0 | 8,080.0 | 1.08× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 3,900.0 | 1.08× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,750.0 | 9,050.0 | 1.08× faster |
| Output reuse: power | 512 × 3, float64 | 30,335.0 | 28,030.0 | 1.08× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,900.0 | 3,600.0 | 1.08× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,150.0 | 19,500.0 | 1.08× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,920.0 | 2,690.0 | 1.09× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,800.0 | 3,500.0 | 1.09× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,500.0 | 19,800.0 | 1.09× faster |
| log1p | 1,024 elements | 7,650.5 | 7,037.0 | 1.09× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 21,600.0 | 19,700.0 | 1.10× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,950.0 | 3,600.0 | 1.10× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 20,100.0 | 18,300.0 | 1.10× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 20,500.0 | 18,600.0 | 1.10× faster |
| expm1 | 1,024 elements | 6,422.5 | 5,825.0 | 1.10× faster |
| arccos | 1,024 elements | 6,687.3 | 6,061.8 | 1.10× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 21,905.0 | 19,815.0 | 1.11× faster |
| logical not | 1,024 elements | 1,204.0 | 1,089.0 | 1.11× faster |
| Output reuse: arccos | 512 × 3, float64 | 10,340.0 | 9,350.0 | 1.11× faster |
| operator.divmod | 1,024 elements | 9,234.5 | 8,337.9 | 1.11× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,950.0 | 19,800.0 | 1.11× faster |
| hypot | 1,024 elements | 5,359.4 | 4,833.1 | 1.11× faster |
| interp | 1,024 elements | 7,759.5 | 6,987.5 | 1.11× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 135.0 | 1.11× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,780.0 | 1,600.0 | 1.11× faster |
| less | 1,024 elements | 725.9 | 652.1 | 1.11× faster |
| log | 1,024 elements | 5,819.5 | 5,213.0 | 1.12× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 19,900.0 | 17,800.0 | 1.12× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 81,360.0 | 72,495.0 | 1.12× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 29,200.0 | 26,000.0 | 1.12× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,050.0 | 8,900.0 | 1.13× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 89,712.0 | 79,406.0 | 1.13× faster |
| greater | 1,024 elements | 737.0 | 651.5 | 1.13× faster |
| Arguments: astype copy | 512 × 3, float64 | 170.0 | 150.0 | 1.13× faster |
| Output reuse: equal | 512 × 3, float64 | 1,090.0 | 960.0 | 1.14× faster |
| true divide | 1,024 elements | 1,022.3 | 898.7 | 1.14× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 10,700.0 | 9,400.0 | 1.14× faster |
| divide | 1,024 elements | 1,030.7 | 901.7 | 1.14× faster |
| ptp | 1,024 elements | 3,051.0 | 2,667.5 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 77,011.5 | 66,909.5 | 1.15× faster |
| cos | 1,024 elements | 4,311.1 | 3,745.2 | 1.15× faster |
| Output reuse: arctan | 512 × 3, float64 | 9,210.0 | 7,990.0 | 1.15× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Output reuse: hypot | 512 × 3, float64 | 8,565.0 | 7,420.0 | 1.15× faster |
| Output reuse: not equal | 512 × 3, float64 | 1,080.0 | 935.0 | 1.16× faster |
| Output reuse: log1p | 512 × 3, float64 | 13,285.0 | 11,490.0 | 1.16× faster |
| sqrt out | 8 elements | 440.0 | 380.0 | 1.16× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,400.0 | 1,200.0 | 1.17× faster |
| Array method: tolist | 1,024 elements | 16,977.0 | 14,482.0 | 1.17× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 68,452.5 | 58,305.5 | 1.17× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 1,100.0 | 1.18× faster |
| Output reuse: arcsin | 8 × 3, float64 | 520.0 | 440.0 | 1.18× faster |
| Output reuse: less | 512 × 3, float64 | 1,090.0 | 920.0 | 1.18× faster |
| Output reuse: log2 | 8 × 3, float64 | 570.0 | 480.0 | 1.19× faster |
| bincount | 1,024 elements | 1,589.0 | 1,338.0 | 1.19× faster |
| integer less | 1,024 elements, int64 | 804.3 | 676.6 | 1.19× faster |
| integer greater equal | 1,024 elements, int64 | 798.3 | 671.4 | 1.19× faster |
| Output reuse: log10 | 512 × 3, float64 | 10,200.0 | 8,560.0 | 1.19× faster |
| vecdot | 1,024 elements | 984.0 | 825.5 | 1.19× faster |
| Output reuse: greater | 512 × 3, float64 | 1,110.0 | 930.0 | 1.19× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 55,026.0 | 46,057.5 | 1.19× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 3,500.0 | 1.20× faster |
| Output reuse: log1p | 8 × 3, float64 | 540.0 | 450.0 | 1.20× faster |
| integer greater | 1,024 elements, int64 | 811.6 | 673.7 | 1.20× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,610.0 | 2,990.0 | 1.21× faster |
| integer not equal | 1,024 elements, int64 | 799.2 | 661.9 | 1.21× faster |
| integer equal | 1,024 elements, int64 | 796.8 | 659.3 | 1.21× faster |
| Output reuse: sin | 512 × 3, float64 | 5,630.0 | 4,630.0 | 1.22× faster |
| Output reuse: sinh | 8 × 3, float64 | 560.0 | 460.0 | 1.22× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| arctan | 1,024 elements | 6,235.5 | 5,099.5 | 1.22× faster |
| Output reuse: floor divide | 512 × 3, float64 | 25,340.0 | 20,705.0 | 1.22× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,400.0 | 9,300.0 | 1.23× faster |
| greater equal | 1,024 elements | 723.5 | 589.0 | 1.23× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| floor divide | 1,024 elements | 15,305.5 | 12,410.5 | 1.23× faster |
| integer less equal | 1,024 elements, int64 | 832.0 | 672.1 | 1.24× faster |
| amax | 1,024 elements | 1,665.1 | 1,342.1 | 1.24× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 4,100.0 | 3,300.0 | 1.24× faster |
| Output reuse: expm1 | 8 × 3, float64 | 510.0 | 410.0 | 1.24× faster |
| Array method: transpose | 1,024 elements | 267.0 | 214.5 | 1.24× faster |
| less equal | 1,024 elements | 766.0 | 615.3 | 1.24× faster |
| Output reuse: exp | 512 × 3, float64 | 10,200.0 | 8,190.0 | 1.25× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 88,535.0 | 70,895.0 | 1.25× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| amin | 1,024 elements | 1,635.5 | 1,299.0 | 1.26× faster |
| Output reuse: exp | 8 × 3, float64 | 480.0 | 380.0 | 1.26× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,900.0 | 1,500.0 | 1.27× faster |
| random.uniform | 1,024 elements | 9,350.5 | 7,374.0 | 1.27× faster |
| Array method: transpose | 3 elements | 276.0 | 217.0 | 1.27× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,600.0 | 4,400.0 | 1.27× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,100.0 | 4,000.0 | 1.27× faster |
| Array method: tolist.rows | 3 × 3 float64 | 208.0 | 163.0 | 1.28× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,700.0 | 7,600.0 | 1.28× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,400.0 | 5,000.0 | 1.28× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,250.0 | 4,100.0 | 1.28× faster |
| Arguments: bincount weights | 512 elements | 1,230.0 | 960.0 | 1.28× faster |
| Output reuse: log | 8 × 3, float64 | 500.0 | 390.0 | 1.28× faster |
| Output reuse: argmin | 512 × 3, float64 | 6,685.0 | 5,210.0 | 1.28× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 5,400.0 | 4,200.0 | 1.29× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 23,200.0 | 17,950.0 | 1.29× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,700.0 | 7,500.0 | 1.29× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,400.0 | 3,400.0 | 1.29× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,700.0 | 4,400.0 | 1.30× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 5,450.0 | 4,200.0 | 1.30× faster |
| Output reuse: greater equal | 512 × 3, float64 | 1,080.0 | 830.0 | 1.30× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,300.0 | 3,300.0 | 1.30× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,300.0 | 3,300.0 | 1.30× faster |
| Output reuse: less equal | 512 × 3, float64 | 1,100.0 | 840.0 | 1.31× faster |
| sqrt | 1,024 elements | 1,299.3 | 990.1 | 1.31× faster |
| sign | 1,024 elements | 1,540.0 | 1,172.4 | 1.31× faster |
| Output reuse: arctan | 8 × 3, float64 | 500.0 | 380.0 | 1.32× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 24,150.0 | 18,300.0 | 1.32× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,600.0 | 5,000.0 | 1.32× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,850.0 | 17,300.0 | 1.32× faster |
| integer operator.not equal | 1,024 elements, int64 | 868.6 | 654.8 | 1.33× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,955.0 | 5,240.0 | 1.33× faster |
| integer operator.less | 1,024 elements, int64 | 873.9 | 657.5 | 1.33× faster |
| clip | 1,024 elements | 3,184.8 | 2,392.9 | 1.33× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,450.0 | 17,600.0 | 1.33× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,600.0 | 7,200.0 | 1.33× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 5,600.0 | 4,200.0 | 1.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 750.0 | 1.33× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,800.0 | 2,850.0 | 1.33× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,250.0 | 17,400.0 | 1.34× faster |
| sin | 1,024 elements | 4,649.8 | 3,474.2 | 1.34× faster |
| isinf | 1,024 elements | 962.5 | 718.5 | 1.34× faster |
| Arguments: fromiter count | 512 Python integers | 9,150.0 | 6,795.0 | 1.35× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 180.0 | 133.5 | 1.35× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,400.0 | 7,700.0 | 1.35× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,600.0 | 3,400.0 | 1.35× faster |
| Output reuse: degrees | 8 × 3, float64 | 420.0 | 310.0 | 1.35× faster |
| integer operator.equal | 1,024 elements, int64 | 890.6 | 656.9 | 1.36× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 23,000.0 | 16,950.0 | 1.36× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 5,700.0 | 4,200.0 | 1.36× faster |
| copysign | 1,024 elements | 2,735.5 | 2,010.0 | 1.36× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 14,815.0 | 10,880.0 | 1.36× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,500.0 | 3,300.0 | 1.36× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 3,000.0 | 2,200.0 | 1.36× faster |
| Output reuse: logical not | 8 × 3, float64 | 410.0 | 300.0 | 1.37× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,850.0 | 16,700.0 | 1.37× faster |
| operator.floordiv | 1,024 elements | 8,091.0 | 5,903.1 | 1.37× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 5,900.0 | 4,300.0 | 1.37× faster |
| vector norm: ord=3, axis=0 | 512 elements | 14,770.0 | 10,760.0 | 1.37× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,100.0 | 16,700.0 | 1.38× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 650.0 | 1.38× faster |
| integer floor divide | 1,024 elements, int64 | 10,005.0 | 7,222.4 | 1.39× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,100.0 | 1,500.0 | 1.40× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,600.0 | 4,700.0 | 1.40× faster |
| Output reuse: arccos | 8 × 3, float64 | 520.0 | 370.0 | 1.41× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,700.0 | 6,900.0 | 1.41× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,395.0 | 990.0 | 1.41× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,500.0 | 7,450.0 | 1.41× faster |
| integer operator.greater | 1,024 elements, int64 | 923.5 | 655.1 | 1.41× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,300.0 | 7,300.0 | 1.41× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,390.0 | 4,520.0 | 1.41× faster |
| isfinite | 1,024 elements | 1,055.0 | 746.0 | 1.41× faster |
| integer operator.greater equal | 1,024 elements, int64 | 927.3 | 655.1 | 1.42× faster |
| sqrt out | 512 elements | 915.0 | 645.0 | 1.42× faster |
| float64 | scalar 3 | 131.5 | 92.5 | 1.42× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,000.0 | 2,800.0 | 1.43× faster |
| Output reuse: trunc | 8 × 3, float64 | 400.0 | 280.0 | 1.43× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 29,940.0 | 20,900.0 | 1.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,300.0 | 1,600.0 | 1.44× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 3,120.0 | 2,165.0 | 1.44× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,900.0 | 3,400.0 | 1.44× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,900.0 | 3,400.0 | 1.44× faster |
| float64 | scalar 1,024 | 129.0 | 89.5 | 1.44× faster |
| integer operator.less equal | 1,024 elements, int64 | 947.9 | 654.3 | 1.45× faster |
| Output reuse: log10 | 8 × 3, float64 | 580.0 | 400.0 | 1.45× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,800.0 | 3,300.0 | 1.45× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,100.0 | 3,500.0 | 1.46× faster |
| Array method: reshape | 1,024 elements | 216.0 | 147.9 | 1.46× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,100.0 | 2,800.0 | 1.46× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 10,400.0 | 7,100.0 | 1.46× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,950.0 | 12,250.0 | 1.47× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,100.0 | 13,000.0 | 1.47× faster |
| Output reuse: tan | 8 × 3, float64 | 485.0 | 330.0 | 1.47× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,000.0 | 3,400.0 | 1.47× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 5,600.0 | 3,800.0 | 1.47× faster |
| fromiter | 1,024 elements | 17,776.0 | 12,003.0 | 1.48× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,750.0 | 3,200.0 | 1.48× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,050.0 | 3,400.0 | 1.49× faster |
| Output reuse: power | 8 × 3, float64 | 1,090.0 | 730.0 | 1.49× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 5,700.0 | 3,800.0 | 1.50× faster |
| Output reuse: radians | 8 × 3, float64 | 420.0 | 280.0 | 1.50× faster |
| Output reuse: square | 8 × 3, float64 | 390.0 | 260.0 | 1.50× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 21,000.0 | 13,950.0 | 1.51× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,000.0 | 12,600.0 | 1.51× faster |
| linspace: array endpoints, axis=1 | 512 samples | 27,080.0 | 17,940.0 | 1.51× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,950.0 | 12,550.0 | 1.51× faster |
| power | 3 elements | 482.0 | 319.0 | 1.51× faster |
| pow | 3 elements | 482.2 | 319.1 | 1.51× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,300.0 | 3,500.0 | 1.51× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,350.0 | 1,550.0 | 1.52× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,700.0 | 3,100.0 | 1.52× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,100.0 | 2,700.0 | 1.52× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,950.0 | 2,600.0 | 1.52× faster |
| Output reuse: isnan | 512 × 3, float64 | 790.0 | 520.0 | 1.52× faster |
| iterable | 3 elements | 133.0 | 87.5 | 1.52× faster |
| Output reuse: expm1 | 512 × 3, float64 | 14,380.0 | 9,460.0 | 1.52× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,400.0 | 4,200.0 | 1.52× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,400.0 | 4,200.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,500.0 | 3,600.0 | 1.53× faster |
| integer maximum | 1,024 elements, int64 | 804.4 | 526.0 | 1.53× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,600.0 | 1,700.0 | 1.53× faster |
| Output reuse: floor | 8 × 3, float64 | 400.0 | 260.0 | 1.54× faster |
| Output reuse: ceil | 8 × 3, float64 | 400.0 | 260.0 | 1.54× faster |
| Output reuse: vecdot | 512 × 3, float64 | 7,320.0 | 4,750.0 | 1.54× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,700.0 | 2,400.0 | 1.54× faster |
| iterable | 1,024 elements | 135.0 | 87.5 | 1.54× faster |
| signbit | 1,024 elements | 879.5 | 570.0 | 1.54× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,950.0 | 3,200.0 | 1.55× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 21,850.0 | 14,100.0 | 1.55× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,000.0 | 4,500.0 | 1.56× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 3,400.0 | 1.56× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 5,300.0 | 3,400.0 | 1.56× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 2,300.0 | 1.57× faster |
| right shift | 1,024 elements | 1,952.4 | 1,247.3 | 1.57× faster |
| Array method: ravel | 1,024 elements | 148.7 | 94.9 | 1.57× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 21,250.0 | 13,550.0 | 1.57× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,490.0 | 950.0 | 1.57× faster |
| random.randint | 1,024 elements | 12,260.5 | 7,802.5 | 1.57× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,400.0 | 2,800.0 | 1.57× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,600.0 | 4,200.0 | 1.57× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,600.0 | 13,100.0 | 1.57× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,650.0 | 2,950.0 | 1.58× faster |
| Output reuse: isfinite | 512 × 3, float64 | 820.0 | 520.0 | 1.58× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 3,100.0 | 1.58× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,850.0 | 3,700.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,600.0 | 2,900.0 | 1.59× faster |
| Output reuse: cos | 8 × 3, float64 | 460.0 | 290.0 | 1.59× faster |
| remainder | 3 elements | 468.2 | 294.5 | 1.59× faster |
| Array method: ravel | 3 elements | 147.7 | 92.8 | 1.59× faster |
| random.seed | seed value | 1,472.5 | 924.5 | 1.59× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,850.0 | 4,300.0 | 1.59× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,700.0 | 4,200.0 | 1.60× faster |
| Output reuse: isinf | 512 × 3, float64 | 830.0 | 520.0 | 1.60× faster |
| Array method: reshape | 3 elements | 213.7 | 133.7 | 1.60× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 3,000.0 | 1.60× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,800.0 | 3,000.0 | 1.60× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 4,000.0 | 2,500.0 | 1.60× faster |
| Output reuse: rint | 8 × 3, float64 | 400.0 | 250.0 | 1.60× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,010.0 | 630.0 | 1.60× faster |
| atleast 1d | 3 elements | 301.0 | 187.5 | 1.61× faster |
| atleast 1d | 1,024 elements | 300.5 | 187.0 | 1.61× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,700.0 | 2,300.0 | 1.61× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,740.0 | 1,080.0 | 1.61× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 28,985.0 | 17,965.0 | 1.61× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,280.0 | 1,410.0 | 1.62× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,700.0 | 2,900.0 | 1.62× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,700.0 | 2,900.0 | 1.62× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,700.0 | 2,900.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,900.0 | 2,400.0 | 1.62× faster |
| frombuffer.writable | 1,024 elements | 269.0 | 165.5 | 1.63× faster |
| Arguments: argsort descending | 512 × 3, float64 | 13,235.0 | 8,140.0 | 1.63× faster |
| multiply | 3 elements | 426.5 | 261.8 | 1.63× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 491.8 | 301.6 | 1.63× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,370.0 | 840.0 | 1.63× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,400.0 | 3,300.0 | 1.64× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,000.0 | 3,050.0 | 1.64× faster |
| frombuffer.writable | 3 elements | 269.0 | 164.0 | 1.64× faster |
| subtract | 3 elements | 420.6 | 256.1 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,600.0 | 2,800.0 | 1.64× faster |
| in-place floor divide | 1,024 elements | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,100.0 | 3,700.0 | 1.65× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,100.0 | 3,700.0 | 1.65× faster |
| mod | 3 elements | 463.9 | 281.0 | 1.65× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 2,900.0 | 1.66× faster |
| invert | 1,024 elements | 1,039.4 | 627.8 | 1.66× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,300.0 | 3,200.0 | 1.66× faster |
| bitwise invert | 1,024 elements | 1,041.1 | 628.0 | 1.66× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,900.0 | 2,950.0 | 1.66× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 26,500.0 | 15,950.0 | 1.66× faster |
| bitwise not | 1,024 elements | 1,043.0 | 627.4 | 1.66× faster |
| Array method: prod | 1,024 elements | 1,880.5 | 1,131.0 | 1.66× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,300.0 | 14,000.0 | 1.66× faster |
| integer minimum | 1,024 elements, int64 | 870.7 | 522.8 | 1.67× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 3,300.0 | 1.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 2,000.0 | 1,200.0 | 1.67× faster |
| operator.right shift | 1,024 elements | 2,022.2 | 1,211.1 | 1.67× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,750.0 | 13,600.0 | 1.67× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,795.0 | 1,670.0 | 1.67× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,200.0 | 4,300.0 | 1.67× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,323.9 | 2,577.9 | 1.68× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,780.0 | 1,060.0 | 1.68× faster |
| Output reuse: divide | 512 × 3, float64 | 1,720.0 | 1,020.0 | 1.69× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 25,850.0 | 15,300.0 | 1.69× faster |
| add | 1,024 elements | 864.0 | 511.0 | 1.69× faster |
| arange | 1,024 elements | 818.7 | 483.6 | 1.69× faster |
| Output reuse: sqrt | 8 × 3, float64 | 390.0 | 230.0 | 1.70× faster |
| integer divide | 1,024 elements, int64 | 2,837.9 | 1,671.0 | 1.70× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,950.0 | 14,100.0 | 1.70× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,500.0 | 15,600.0 | 1.70× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 5,100.0 | 3,000.0 | 1.70× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 2,000.0 | 1.70× faster |
| Arguments: transpose axes | 8 × 3, float64 | 510.0 | 300.0 | 1.70× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,910.0 | 1,120.0 | 1.71× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,950.0 | 15,800.0 | 1.71× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 580.0 | 340.0 | 1.71× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,000.0 | 4,100.0 | 1.71× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,200.0 | 4,800.0 | 1.71× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 27,000.0 | 15,800.0 | 1.71× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 940.0 | 550.0 | 1.71× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 3,100.0 | 1.71× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,300.0 | 3,100.0 | 1.71× faster |
| Arguments: stack dtype | 512 × 3, float64 | 5,215.0 | 3,050.0 | 1.71× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,500.0 | 3,800.0 | 1.71× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,300.0 | 760.0 | 1.71× faster |
| Arguments: empty like shape | 8 × 3, float64 | 420.0 | 245.0 | 1.71× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,500.0 | 3,200.0 | 1.72× faster |
| frombuffer | 1,024 elements | 282.0 | 164.0 | 1.72× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,850.0 | 15,600.0 | 1.72× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 27,900.0 | 16,200.0 | 1.72× faster |
| Arguments: fromiter count | 8 Python integers | 810.0 | 470.0 | 1.72× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,300.0 | 13,500.0 | 1.73× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,200.0 | 11,700.0 | 1.73× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 1,100.0 | 1.73× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,650.0 | 13,100.0 | 1.73× faster |
| Arguments: transpose axes | 512 × 3, float64 | 520.0 | 300.0 | 1.73× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,900.0 | 1.74× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,600.0 | 3,800.0 | 1.74× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,300.0 | 3,050.0 | 1.74× faster |
| bitwise or | 1,024 elements | 1,160.6 | 667.8 | 1.74× faster |
| Output reuse: isnan | 8 × 3, float64 | 400.0 | 230.0 | 1.74× faster |
| Output reuse: isinf | 8 × 3, float64 | 400.0 | 230.0 | 1.74× faster |
| Output reuse: isfinite | 8 × 3, float64 | 400.0 | 230.0 | 1.74× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 27,200.0 | 15,600.0 | 1.74× faster |
| frombuffer | 3 elements | 283.0 | 162.0 | 1.75× faster |
| integer operator.invert | 1,024 elements, int64 | 1,092.8 | 624.9 | 1.75× faster |
| multiply | 1,024 elements | 799.3 | 457.0 | 1.75× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,200.0 | 2,400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 2,000.0 | 1.75× faster |
| Arguments: empty like shape | 512 × 3, float64 | 490.0 | 280.0 | 1.75× faster |
| Arguments: sort descending | 512 × 3, float64 | 13,655.0 | 7,795.0 | 1.75× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,350.0 | 13,300.0 | 1.76× faster |
| nvarray | 3 elements | 191.7 | 109.0 | 1.76× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,400.0 | 13,300.0 | 1.76× faster |
| Output reuse: copysign | 512 × 3, float64 | 4,540.0 | 2,580.0 | 1.76× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,700.0 | 2,100.0 | 1.76× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 20,200.0 | 11,450.0 | 1.76× faster |
| Output reuse: logical and | 512 × 3, float64 | 5,225.0 | 2,960.0 | 1.77× faster |
| subtract | 1,024 elements | 802.4 | 454.2 | 1.77× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,075.0 | 1,740.0 | 1.77× faster |
| flip | 3 elements | 479.5 | 270.5 | 1.77× faster |
| Output reuse: signbit | 8 × 3, float64 | 390.0 | 220.0 | 1.77× faster |
| zeros | 3 elements | 195.2 | 109.9 | 1.78× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,193.2 | 671.6 | 1.78× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 1,800.0 | 1.78× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,760.0 | 990.0 | 1.78× faster |
| Output reuse: square | 512 × 3, float64 | 960.0 | 540.0 | 1.78× faster |
| integer abs | 1,024 elements, int64 | 1,109.4 | 623.3 | 1.78× faster |
| flip | 1,024 elements | 483.0 | 271.0 | 1.78× faster |
| integer absolute | 1,024 elements, int64 | 1,112.2 | 624.0 | 1.78× faster |
| negative | 1,024 elements | 800.4 | 447.9 | 1.79× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,700.0 | 12,700.0 | 1.79× faster |
| where(condition): 2d | 8 × 2 | 715.0 | 400.0 | 1.79× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 27,215.0 | 15,220.0 | 1.79× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 27,365.0 | 15,295.0 | 1.79× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,900.0 | 1.79× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 1,900.0 | 1.79× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,900.0 | 1.79× faster |
| integer true divide | 1,024 elements, int64 | 2,954.4 | 1,648.7 | 1.79× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,100.0 | 3,400.0 | 1.79× faster |
| squeeze | 1 × 3 | 363.5 | 202.5 | 1.80× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,420.0 | 790.0 | 1.80× faster |
| Output reuse: stack | 512 × 3, float64 | 8,580.0 | 4,770.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,900.0 | 11,000.0 | 1.81× faster |
| zeros | 1,024 elements | 337.9 | 186.7 | 1.81× faster |
| add | 3 elements | 512.5 | 283.0 | 1.81× faster |
| var | 1,024 elements | 11,869.5 | 6,546.5 | 1.81× faster |
| trunc | 3 elements | 412.5 | 227.5 | 1.81× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 1,100.0 | 1.82× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 2,000.0 | 1,100.0 | 1.82× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,000.0 | 2,200.0 | 1.82× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,585.0 | 3,060.0 | 1.83× faster |
| sin out | 8 elements | 420.0 | 230.0 | 1.83× faster |
| where(condition): 1d | 8 elements | 420.0 | 230.0 | 1.83× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 2,900.0 | 1.83× faster |
| Output reuse: sin | 8 × 3, float64 | 530.0 | 290.0 | 1.83× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,800.0 | 1.83× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,890.0 | 1,030.0 | 1.83× faster |
| array equal | 1,024 elements | 2,140.5 | 1,162.0 | 1.84× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 1,900.0 | 1.84× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,900.0 | 1.84× faster |
| Output reuse: invert | 512 × 3, int64 | 1,400.0 | 760.0 | 1.84× faster |
| fabs | 3 elements | 389.0 | 211.0 | 1.84× faster |
| ndim | 1,024 elements | 204.0 | 110.5 | 1.85× faster |
| Array protocol: pickle | 1,024 int64 elements | 7,161.7 | 3,877.9 | 1.85× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 6,100.0 | 3,300.0 | 1.85× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,700.0 | 2,000.0 | 1.85× faster |
| Arguments: take clip | 8 × 3, float64 | 1,260.0 | 680.0 | 1.85× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,950.0 | 10,750.0 | 1.86× faster |
| Output reuse: positive | 8 × 3, float64 | 390.0 | 210.0 | 1.86× faster |
| Array protocol: unpickle | 3 int64 elements | 3,863.3 | 2,080.0 | 1.86× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 8,000.0 | 4,300.0 | 1.86× faster |
| abs | 1,024 elements | 743.0 | 398.7 | 1.86× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 2,200.0 | 1.86× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,100.0 | 2,200.0 | 1.86× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,850.0 | 2,600.0 | 1.87× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 3,000.0 | 1.87× faster |
| copysign | 3 elements | 452.0 | 242.0 | 1.87× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,734.4 | 1,463.3 | 1.87× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,800.0 | 3,100.0 | 1.87× faster |
| empty | 3 elements | 199.6 | 106.6 | 1.87× faster |
| floor divide | 3 elements | 468.3 | 250.0 | 1.87× faster |
| linalg.norm | 1,024 elements | 1,772.7 | 945.9 | 1.87× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 750.0 | 400.0 | 1.88× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 525.0 | 280.0 | 1.88× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,700.0 | 2,500.0 | 1.88× faster |
| ndim | 3 elements | 207.0 | 110.0 | 1.88× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,147.4 | 609.7 | 1.88× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,900.0 | 2,600.0 | 1.88× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 900.0 | 1.89× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,700.0 | 900.0 | 1.89× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,700.0 | 900.0 | 1.89× faster |
| in-place left shift | 1,024 elements | 1,700.0 | 900.0 | 1.89× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,300.0 | 2,800.0 | 1.89× faster |
| absolute | 1,024 elements | 738.8 | 389.4 | 1.90× faster |
| isscalar | 3 elements | 628.0 | 331.0 | 1.90× faster |
| size | 1,024 elements | 242.0 | 127.5 | 1.90× faster |
| size | 3 elements | 243.0 | 128.0 | 1.90× faster |
| true divide | 3 elements | 415.8 | 218.9 | 1.90× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,900.0 | 1,000.0 | 1.90× faster |
| interp.periodic | 1,024 elements | 51,349.0 | 27,006.5 | 1.90× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,000.0 | 2,100.0 | 1.90× faster |
| Output reuse: negative | 8 × 3, float64 | 400.0 | 210.0 | 1.90× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,100.0 | 3,200.0 | 1.91× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,200.0 | 2,200.0 | 1.91× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| in-place right shift | 1,024 elements | 2,100.0 | 1,100.0 | 1.91× faster |
| divide | 3 elements | 418.2 | 218.6 | 1.91× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,700.0 | 3,500.0 | 1.91× faster |
| unique | 1,024 elements | 15,283.0 | 7,972.4 | 1.92× faster |
| empty like | 3 elements | 339.5 | 177.0 | 1.92× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,100.0 | 3,700.0 | 1.92× faster |
| diagonal | 32 × 32 | 722.0 | 376.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,650.0 | 1,900.0 | 1.92× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,100.0 | 5,250.0 | 1.92× faster |
| fmax | 3 elements | 467.5 | 242.5 | 1.93× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,400.0 | 2,800.0 | 1.93× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,400.0 | 2,800.0 | 1.93× faster |
| square | 3 elements | 396.5 | 205.5 | 1.93× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 2,900.0 | 1.93× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,900.0 | 1,500.0 | 1.93× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,800.0 | 3,000.0 | 1.93× faster |
| array equiv | 1,024 elements | 2,451.5 | 1,266.5 | 1.94× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 910.0 | 470.0 | 1.94× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 910.0 | 470.0 | 1.94× faster |
| nvarray | 1,024 elements | 335.5 | 172.8 | 1.94× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 6,800.0 | 3,500.0 | 1.94× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 10,500.0 | 5,400.0 | 1.94× faster |
| diagonal | 1 × 3 | 682.0 | 350.5 | 1.95× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 3,700.0 | 1.95× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 1,900.0 | 1.95× faster |
| fmin | 3 elements | 466.0 | 239.0 | 1.95× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,900.0 | 2,000.0 | 1.95× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,400.0 | 3,250.0 | 1.97× faster |
| integer mod | 3 elements, int64 | 494.7 | 251.2 | 1.97× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,800.0 | 3,450.0 | 1.97× faster |
| isscalar | 1,024 elements | 626.0 | 317.5 | 1.97× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,950.0 | 2,000.0 | 1.97× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,950.0 | 2,000.0 | 1.97× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 27,100.0 | 13,700.0 | 1.98× faster |
| rad2deg | 3 elements | 391.4 | 197.5 | 1.98× faster |
| bitwise xor | 1,024 elements | 1,095.5 | 552.3 | 1.98× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,480.0 | 1,250.0 | 1.98× faster |
| concatenate | 3 elements | 796.5 | 401.0 | 1.99× faster |
| 3D vector subtraction | pre-existing rows | 490.4 | 246.7 | 1.99× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,800.0 | 900.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 650.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 900.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 900.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,000.0 | 2,000.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,200.0 | 2,600.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 300.0 | 2.00× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 960.0 | 480.0 | 2.00× faster |
| var | 3 elements | 9,711.0 | 4,842.5 | 2.01× faster |
| sinh | 3 elements | 436.5 | 216.5 | 2.02× faster |
| empty | 1,024 elements | 241.1 | 119.2 | 2.02× faster |
| 2D vector addition | pre-existing rows | 474.3 | 234.3 | 2.02× faster |
| remainder | 1,024 elements | 15,104.0 | 7,459.6 | 2.02× faster |
| log1p | 3 elements | 404.5 | 199.5 | 2.03× faster |
| 3D vector addition | pre-existing rows | 481.0 | 237.1 | 2.03× faster |
| Output reuse: minimum | 8 × 3, float64 | 690.0 | 340.0 | 2.03× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,600.0 | 5,200.0 | 2.04× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,600.0 | 5,200.0 | 2.04× faster |
| expm1 | 3 elements | 420.0 | 206.0 | 2.04× faster |
| arctan | 3 elements | 392.5 | 192.5 | 2.04× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 490.0 | 240.0 | 2.04× faster |
| Output reuse: sign | 8 × 3, float64 | 490.0 | 240.0 | 2.04× faster |
| 3D vector component-wise multiplication | pre-existing rows | 486.4 | 237.9 | 2.04× faster |
| Output reuse: fabs | 8 × 3, float64 | 430.0 | 210.0 | 2.05× faster |
| 2D vector component-wise multiplication | pre-existing rows | 482.1 | 235.0 | 2.05× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,900.0 | 2.05× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,900.0 | 2.05× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,900.0 | 1,900.0 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 3,500.0 | 2.06× faster |
| integer multiply | 1,024 elements, int64 | 1,044.7 | 507.3 | 2.06× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,800.0 | 3,300.0 | 2.06× faster |
| left shift | 1,024 elements | 1,628.1 | 790.1 | 2.06× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| fromiter | 3 elements | 717.0 | 346.5 | 2.07× faster |
| log2 | 3 elements | 427.0 | 206.0 | 2.07× faster |
| Output reuse: remainder | 512 × 3, float64 | 24,875.0 | 12,000.0 | 2.07× faster |
| arcsin | 3 elements | 422.0 | 203.5 | 2.07× faster |
| mod | 1,024 elements | 15,110.5 | 7,278.9 | 2.08× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,650.0 | 3,200.0 | 2.08× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,300.0 | 3,500.0 | 2.09× faster |
| normalize | 1,024 elements | 3,621.3 | 1,735.5 | 2.09× faster |
| Array protocol: pickle | 3 int64 elements | 5,970.3 | 2,858.4 | 2.09× faster |
| Output reuse: maximum | 8 × 3, float64 | 690.0 | 330.0 | 2.09× faster |
| logical xor | 3 elements | 505.4 | 241.5 | 2.09× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,600.0 | 3,150.0 | 2.10× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 4,350.0 | 2,075.0 | 2.10× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,550.0 | 3,600.0 | 2.10× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,280.0 | 610.0 | 2.10× faster |
| Output reuse: concatenate | 512 × 3, float64 | 6,100.0 | 2,905.0 | 2.10× faster |
| rint | 3 elements | 407.0 | 193.5 | 2.10× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 6,100.0 | 2,900.0 | 2.10× faster |
| Output reuse: abs | 512 × 3, float64 | 1,010.0 | 480.0 | 2.10× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 1,900.0 | 2.11× faster |
| Output reuse: take | 8 × 3, float64 | 2,190.0 | 1,040.0 | 2.11× faster |
| exp | 3 elements | 423.0 | 200.5 | 2.11× faster |
| bitwise and | 1,024 elements | 1,143.0 | 541.7 | 2.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,900.0 | 900.0 | 2.11× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,600.0 | 3,600.0 | 2.11× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 900.0 | 2.11× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 900.0 | 2.11× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,800.0 | 1,800.0 | 2.11× faster |
| Output reuse: ptp | 512 × 3, float64 | 33,995.0 | 16,085.0 | 2.11× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| degrees | 3 elements | 395.6 | 186.8 | 2.12× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,300.0 | 9,100.0 | 2.12× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,700.0 | 800.0 | 2.12× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,700.0 | 800.0 | 2.12× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,750.0 | 2,700.0 | 2.13× faster |
| log10 | 3 elements | 428.5 | 201.0 | 2.13× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 750.0 | 2.13× faster |
| log | 3 elements | 399.0 | 187.0 | 2.13× faster |
| Array method: copy | 3 elements | 274.9 | 128.6 | 2.14× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,500.0 | 700.0 | 2.14× faster |
| radians | 3 elements | 455.2 | 212.2 | 2.15× faster |
| Output reuse: negative | 512 × 3, float64 | 1,030.0 | 480.0 | 2.15× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 2,050.0 | 2.15× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,400.0 | 2,050.0 | 2.15× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,010.0 | 470.0 | 2.15× faster |
| deg2rad | 3 elements | 395.2 | 183.9 | 2.15× faster |
| integer floor divide | 3 elements, int64 | 448.0 | 208.0 | 2.15× faster |
| fmin.different | 3 elements | 427.0 | 197.5 | 2.16× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,500.0 | 3,000.0 | 2.17× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,300.0 | 600.0 | 2.17× faster |
| less equal | 3 elements | 440.3 | 202.9 | 2.17× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,390.0 | 640.0 | 2.17× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,300.0 | 2,900.0 | 2.17× faster |
| 2D vector subtraction | pre-existing rows | 516.4 | 237.1 | 2.18× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,600.0 | 2.19× faster |
| atleast 2d | 3 elements | 618.5 | 282.5 | 2.19× faster |
| Output reuse: abs | 8 × 3, float64 | 460.0 | 210.0 | 2.19× faster |
| square | 1,024 elements | 747.0 | 341.0 | 2.19× faster |
| atleast 2d | 1,024 elements | 613.5 | 280.0 | 2.19× faster |
| prod | 1,024 elements | 2,600.5 | 1,186.0 | 2.19× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,900.0 | 8,600.0 | 2.20× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,250.0 | 8,300.0 | 2.20× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,400.0 | 2,000.0 | 2.20× faster |
| array | 3 elements | 403.8 | 183.4 | 2.20× faster |
| Array method: flatten | 3 elements | 285.8 | 129.2 | 2.21× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,550.0 | 700.0 | 2.21× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,550.0 | 700.0 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,300.0 | 8,700.0 | 2.22× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| where(condition): 2d | 512 × 2 | 6,360.0 | 2,855.0 | 2.23× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,253.0 | 560.7 | 2.23× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,700.0 | 2.24× faster |
| where(condition): 1d | 512 elements | 1,990.0 | 890.0 | 2.24× faster |
| integer remainder | 3 elements, int64 | 485.0 | 216.9 | 2.24× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,600.0 | 2,500.0 | 2.24× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,500.0 | 2,900.0 | 2.24× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 650.0 | 290.0 | 2.24× faster |
| matmul | 1,024 elements | 1,086.5 | 484.2 | 2.24× faster |
| operator.left shift | 1,024 elements | 1,710.1 | 761.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,350.0 | 600.0 | 2.25× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,800.0 | 800.0 | 2.25× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,600.0 | 1,600.0 | 2.25× faster |
| isneginf | 1,024 elements | 2,423.5 | 1,076.5 | 2.25× faster |
| integer less | 3 elements, int64 | 428.2 | 189.4 | 2.26× faster |
| Output reuse: invert | 8 × 3, int64 | 475.0 | 210.0 | 2.26× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,900.0 | 2.26× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,900.0 | 2.26× faster |
| Output reuse: hypot | 8 × 3, float64 | 770.0 | 340.0 | 2.26× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 1,500.0 | 2.27× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 27,500.0 | 12,050.0 | 2.28× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 26,950.0 | 11,800.0 | 2.28× faster |
| integer equal | 3 elements, int64 | 455.3 | 199.3 | 2.28× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,400.0 | 2,800.0 | 2.29× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 350.0 | 2.29× faster |
| operator.xor | 1,024 elements | 1,222.9 | 533.8 | 2.29× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,700.0 | 2.29× faster |
| cumprod | 1,024 elements | 5,005.5 | 2,180.6 | 2.30× faster |
| integer power | 1,024 elements, int64 | 2,367.3 | 1,030.9 | 2.30× faster |
| integer power | 3 elements, int64 | 449.9 | 195.5 | 2.30× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,220.0 | 530.0 | 2.30× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 27,400.0 | 11,900.0 | 2.30× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 26,950.0 | 11,700.0 | 2.30× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,290.0 | 560.0 | 2.30× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 650.0 | 2.31× faster |
| integer greater | 3 elements, int64 | 427.5 | 185.2 | 2.31× faster |
| integer greater equal | 3 elements, int64 | 427.8 | 184.9 | 2.31× faster |
| right shift | 3 elements | 426.0 | 184.1 | 2.31× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 26,500.0 | 11,450.0 | 2.31× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,900.0 | 2.32× faster |
| integer less equal | 3 elements, int64 | 426.3 | 183.9 | 2.32× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,700.0 | 11,500.0 | 2.32× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 30,445.0 | 13,110.0 | 2.32× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,600.0 | 1,550.0 | 2.32× faster |
| integer pow | 3 elements, int64 | 420.9 | 181.2 | 2.32× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,600.0 | 2,400.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| Arguments: astype dtype | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| integer not equal | 3 elements, int64 | 431.5 | 184.7 | 2.34× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 26,300.0 | 11,200.0 | 2.35× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,650.0 | 700.0 | 2.36× faster |
| Output reuse: left shift | 8 × 3, int64 | 920.0 | 390.0 | 2.36× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,300.0 | 550.0 | 2.36× faster |
| logical or | 3 elements | 479.3 | 202.7 | 2.36× faster |
| integer add | 3 elements, int64 | 426.7 | 180.1 | 2.37× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,350.0 | 3,100.0 | 2.37× faster |
| dot | 1,024 elements | 952.8 | 400.6 | 2.38× faster |
| left shift | 3 elements | 425.7 | 178.6 | 2.38× faster |
| Output reuse: right shift | 8 × 3, int64 | 930.0 | 390.0 | 2.38× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 11,700.0 | 4,900.0 | 2.39× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,800.0 | 2.39× faster |
| Output reuse: cos | 512 × 3, float64 | 10,945.0 | 4,580.0 | 2.39× faster |
| isinf | 3 elements | 400.5 | 167.5 | 2.39× faster |
| Output reuse: add | 8 × 3, float64 | 670.0 | 280.0 | 2.39× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,200.0 | 3,000.0 | 2.40× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,400.0 | 1,000.0 | 2.40× faster |
| in-place floor divide | 3 elements | 1,200.0 | 500.0 | 2.40× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,920.0 | 800.0 | 2.40× faster |
| 3D vector component-wise division | pre-existing rows | 479.6 | 199.8 | 2.40× faster |
| signbit | 3 elements | 386.5 | 160.5 | 2.41× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,060.0 | 440.0 | 2.41× faster |
| isnan | 3 elements | 443.0 | 183.5 | 2.41× faster |
| Output reuse: add | 512 × 3, float64 | 1,280.0 | 530.0 | 2.42× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,280.0 | 530.0 | 2.42× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,236.5 | 511.8 | 2.42× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,800.0 | 2,400.0 | 2.42× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,450.0 | 600.0 | 2.42× faster |
| bitwise xor | 3 elements | 427.1 | 176.7 | 2.42× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,500.0 | 3,100.0 | 2.42× faster |
| not equal | 3 elements | 443.9 | 183.4 | 2.42× faster |
| integer multiply | 3 elements, int64 | 417.0 | 172.2 | 2.42× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,720.0 | 710.0 | 2.42× faster |
| maximum | 3 elements | 472.1 | 194.8 | 2.42× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 700.0 | 2.43× faster |
| Output reuse: divide | 8 × 3, float64 | 680.0 | 280.0 | 2.43× faster |
| minimum | 3 elements | 473.5 | 194.6 | 2.43× faster |
| nanmin | 1,024 elements, finite/NaN | 3,408.0 | 1,400.0 | 2.43× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,600.0 | 2.44× faster |
| Array method: astype | 3 elements | 373.9 | 153.2 | 2.44× faster |
| bitwise and | 3 elements | 433.7 | 177.7 | 2.44× faster |
| column stack | 1,024 elements | 3,576.0 | 1,465.0 | 2.44× faster |
| arctan2 | 3 elements | 489.6 | 200.5 | 2.44× faster |
| less | 3 elements | 449.4 | 183.8 | 2.45× faster |
| equal | 3 elements | 451.3 | 184.3 | 2.45× faster |
| greater | 3 elements | 452.0 | 184.5 | 2.45× faster |
| greater equal | 3 elements | 449.2 | 183.0 | 2.45× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 650.0 | 2.46× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 650.0 | 2.46× faster |
| Array method: astype | 1,024 elements | 1,085.4 | 440.4 | 2.46× faster |
| operator.matmul | 1,024 elements | 1,022.0 | 414.5 | 2.47× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,700.0 | 1,500.0 | 2.47× faster |
| integer operator.power | 1,024 elements, int64 | 2,342.3 | 948.3 | 2.47× faster |
| Arguments: tobytes order | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| 2D vector component-wise division | pre-existing rows | 481.5 | 194.5 | 2.48× faster |
| nanmax | 1,024 elements, finite/NaN | 3,463.5 | 1,399.0 | 2.48× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,200.0 | 2,100.0 | 2.48× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,715.0 | 1,500.0 | 2.48× faster |
| logical and | 3 elements | 459.2 | 185.3 | 2.48× faster |
| squeeze | 1 × 16 × 64 | 367.0 | 148.0 | 2.48× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,200.0 | 2,500.0 | 2.48× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 6,200.0 | 2,500.0 | 2.48× faster |
| concatenate | 1,024 elements | 1,528.0 | 616.0 | 2.48× faster |
| Output reuse: subtract | 8 × 3, float64 | 670.0 | 270.0 | 2.48× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,750.0 | 700.0 | 2.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| Arguments: bincount weights | 8 elements | 700.0 | 280.0 | 2.50× faster |
| hypot | 3 elements | 433.5 | 173.1 | 2.50× faster |
| Array method: copy | 1,024 elements | 504.4 | 201.3 | 2.51× faster |
| ceil | 3 elements | 400.2 | 159.7 | 2.51× faster |
| integer subtract | 3 elements, int64 | 449.2 | 178.8 | 2.51× faster |
| sin | 3 elements | 399.3 | 158.9 | 2.51× faster |
| Output reuse: multiply | 8 × 3, float64 | 680.0 | 270.0 | 2.52× faster |
| integer negative | 1,024 elements, int64 | 708.9 | 281.2 | 2.52× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,300.0 | 2,100.0 | 2.52× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,300.0 | 2,100.0 | 2.52× faster |
| floor | 3 elements | 400.9 | 158.8 | 2.52× faster |
| Arguments: interp period | 512 elements | 21,660.0 | 8,555.0 | 2.53× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 1,500.0 | 2.53× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,500.0 | 2.53× faster |
| round.decimals | 3 elements | 2,888.0 | 1,140.0 | 2.53× faster |
| bitwise or | 3 elements | 447.6 | 176.5 | 2.54× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,100.0 | 2,000.0 | 2.55× faster |
| Output reuse: fmax | 8 × 3, float64 | 690.0 | 270.0 | 2.56× faster |
| operator.divmod | 3 elements | 1,119.6 | 437.6 | 2.56× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,400.0 | 2,100.0 | 2.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 700.0 | 2.57× faster |
| Arguments: searchsorted right | 512 elements | 1,210.0 | 470.0 | 2.57× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,550.0 | 600.0 | 2.58× faster |
| copy | 3 elements | 548.5 | 212.0 | 2.59× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,700.0 | 2.59× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,700.0 | 2.59× faster |
| bincount | 3 elements | 506.5 | 195.5 | 2.59× faster |
| around.decimals | 3 elements | 2,886.5 | 1,111.5 | 2.60× faster |
| integer divmod | 3 elements, int64 | 1,175.4 | 452.0 | 2.60× faster |
| unravel index | 3 elements | 838.0 | 322.0 | 2.60× faster |
| squared length | 1,024 elements | 926.4 | 355.6 | 2.61× faster |
| shape | 1,024 elements | 222.0 | 85.0 | 2.61× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 650.0 | 2.62× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 650.0 | 2.62× faster |
| operator.floordiv | 3 elements | 484.4 | 185.0 | 2.62× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,050.0 | 400.0 | 2.62× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,100.0 | 2,700.0 | 2.63× faster |
| Output reuse: copysign | 8 × 3, float64 | 710.0 | 270.0 | 2.63× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,950.0 | 1,500.0 | 2.63× faster |
| Output reuse: concatenate | 8 × 3, float64 | 1,190.0 | 450.0 | 2.64× faster |
| Output reuse: fmin | 8 × 3, float64 | 715.0 | 270.0 | 2.65× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,900.0 | 2,600.0 | 2.65× faster |
| integer operator.remainder | 3 elements, int64 | 492.2 | 184.6 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,800.0 | 1,800.0 | 2.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,800.0 | 1,800.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,500.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,600.0 | 2,100.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| arange | 3 elements | 470.7 | 176.4 | 2.67× faster |
| Array method: flatten | 1,024 elements | 526.3 | 197.0 | 2.67× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 435.0 | 162.5 | 2.68× faster |
| integer pow | 1,024 elements, int64 | 2,755.7 | 1,028.5 | 2.68× faster |
| result type | 3 elements | 217.6 | 81.2 | 2.68× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 12,100.0 | 4,500.0 | 2.69× faster |
| nonzero | 3 elements | 578.5 | 215.0 | 2.69× faster |
| Output reuse: round | 8 × 3, float64 | 1,240.0 | 460.0 | 2.70× faster |
| shape | 3 elements | 224.0 | 83.0 | 2.70× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,400.0 | 2,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,000.0 | 1,850.0 | 2.70× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 1,000.0 | 370.0 | 2.70× faster |
| Array protocol: reversed | 1,024 int64 elements | 32,330.0 | 11,918.0 | 2.71× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 700.0 | 2.71× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| transpose | 1 × 3 | 421.0 | 155.0 | 2.72× faster |
| result type | 1,024 elements | 217.6 | 80.1 | 2.72× faster |
| arccos | 3 elements | 404.6 | 148.8 | 2.72× faster |
| integer operator.bitwise and | 3 elements, int64 | 484.7 | 178.0 | 2.72× faster |
| operator.left shift | 3 elements | 459.4 | 168.6 | 2.72× faster |
| count nonzero | 3 elements | 302.5 | 111.0 | 2.73× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,200.0 | 1,900.0 | 2.74× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,600.0 | 2.75× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,600.0 | 2.75× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,650.0 | 600.0 | 2.75× faster |
| in-place mod | 3 elements | 1,100.0 | 400.0 | 2.75× faster |
| invert | 3 elements | 388.6 | 141.0 | 2.76× faster |
| integer operator.less equal | 3 elements, int64 | 485.3 | 176.0 | 2.76× faster |
| bitwise not | 3 elements | 389.9 | 141.3 | 2.76× faster |
| integer negative | 3 elements, int64 | 399.2 | 144.5 | 2.76× faster |
| integer positive | 3 elements, int64 | 395.4 | 143.1 | 2.76× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,600.0 | 4,550.0 | 2.77× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 650.0 | 2.77× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 650.0 | 2.77× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 650.0 | 2.77× faster |
| positive | 3 elements | 399.6 | 144.3 | 2.77× faster |
| squared distance | 1,024 elements | 2,201.6 | 794.3 | 2.77× faster |
| reshape | 1,024 elements | 703.0 | 253.5 | 2.77× faster |
| sign | 3 elements | 425.5 | 152.9 | 2.78× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,570.0 | 920.0 | 2.79× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,090.0 | 390.0 | 2.79× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,920.0 | 1,760.0 | 2.80× faster |
| operator.right shift | 3 elements | 465.8 | 166.5 | 2.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,400.0 | 500.0 | 2.80× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,500.0 | 2.80× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,400.0 | 500.0 | 2.80× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,400.0 | 500.0 | 2.80× faster |
| in-place power | 1,024 elements | 1,400.0 | 500.0 | 2.80× faster |
| cos | 3 elements | 391.3 | 139.6 | 2.80× faster |
| integer operator.negative | 1,024 elements, int64 | 745.5 | 265.8 | 2.80× faster |
| bitwise invert | 3 elements | 396.1 | 141.2 | 2.81× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,050.0 | 1,800.0 | 2.81× faster |
| transpose | 16 × 64 | 428.0 | 152.5 | 2.81× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 1,100.0 | 2.82× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 650.0 | 230.0 | 2.83× faster |
| integer operator.equal | 3 elements, int64 | 479.9 | 169.8 | 2.83× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,430.8 | 505.6 | 2.83× faster |
| integer operator.not equal | 3 elements, int64 | 479.8 | 169.5 | 2.83× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 600.0 | 2.83× faster |
| integer operator.greater equal | 3 elements, int64 | 480.6 | 169.6 | 2.83× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 1,900.0 | 2.84× faster |
| linspace: dtype=int64 | 512 samples | 8,735.0 | 3,065.0 | 2.85× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 12,000.0 | 4,200.0 | 2.86× faster |
| Array protocol: iter | 1,024 int64 elements | 32,517.0 | 11,369.0 | 2.86× faster |
| integer operator.less | 3 elements, int64 | 478.5 | 167.2 | 2.86× faster |
| inner | 1,024 elements | 1,113.0 | 388.5 | 2.86× faster |
| integer maximum | 3 elements, int64 | 437.2 | 152.5 | 2.87× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,600.0 | 2.88× faster |
| integer operator.power | 3 elements, int64 | 484.5 | 168.3 | 2.88× faster |
| isfinite | 3 elements | 531.5 | 183.5 | 2.90× faster |
| operator.xor | 3 elements | 488.0 | 168.1 | 2.90× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,100.0 | 2,100.0 | 2.90× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,100.0 | 2,100.0 | 2.90× faster |
| tan | 3 elements | 425.0 | 146.3 | 2.90× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,200.0 | 1,100.0 | 2.91× faster |
| integer operator.bitwise or | 3 elements, int64 | 494.3 | 169.9 | 2.91× faster |
| interp.unordered | 1,024 elements | 37,780.5 | 12,973.5 | 2.91× faster |
| 2D vector absolute value | pre-existing rows | 408.3 | 140.2 | 2.91× faster |
| integer minimum | 3 elements, int64 | 433.7 | 148.8 | 2.91× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,750.0 | 600.0 | 2.92× faster |
| Output reuse: equal | 8 × 3, float64 | 700.0 | 240.0 | 2.92× faster |
| Output reuse: not equal | 8 × 3, float64 | 700.0 | 240.0 | 2.92× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,375.0 | 470.0 | 2.93× faster |
| logical not | 3 elements | 403.2 | 137.5 | 2.93× faster |
| integer operator.greater | 3 elements, int64 | 487.2 | 166.0 | 2.93× faster |
| integer abs | 3 elements, int64 | 405.4 | 138.1 | 2.94× faster |
| Output reuse: greater equal | 8 × 3, float64 | 690.0 | 235.0 | 2.94× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 1,600.0 | 2.94× faster |
| integer operator.add | 3 elements, int64 | 468.2 | 159.2 | 2.94× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,000.0 | 1,700.0 | 2.94× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,000.0 | 1,700.0 | 2.94× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 5,000.0 | 1,700.0 | 2.94× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,300.0 | 1,800.0 | 2.94× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,300.0 | 1,800.0 | 2.94× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 1,800.0 | 2.94× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,200.0 | 2,100.0 | 2.95× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,340.0 | 790.0 | 2.96× faster |
| integer absolute | 3 elements, int64 | 410.9 | 138.5 | 2.97× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,750.0 | 1,600.0 | 2.97× faster |
| arcsinh | 3 elements | 817.0 | 275.0 | 2.97× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,350.0 | 1,800.0 | 2.97× faster |
| empty like | 1,024 elements | 507.5 | 170.0 | 2.99× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,200.0 | 400.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| in-place power | 3 elements | 600.0 | 200.0 | 3.00× faster |
| Output reuse: less | 8 × 3, float64 | 725.0 | 240.0 | 3.02× faster |
| array equal | 3 elements | 1,422.5 | 470.5 | 3.02× faster |
| integer operator.multiply | 3 elements, int64 | 480.8 | 159.0 | 3.02× faster |
| variable-count repeat | 512 elements, int64, reversed | 16,050.0 | 5,300.0 | 3.03× faster |
| Output reuse: amin | 512 × 3, float64 | 17,205.0 | 5,660.0 | 3.04× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,400.0 | 2,100.0 | 3.05× faster |
| Arguments: diff order axis | 512 × 3, float64 | 10,140.0 | 3,325.0 | 3.05× faster |
| abs | 3 elements | 404.4 | 132.6 | 3.05× faster |
| sqrt | 3 elements | 392.0 | 128.5 | 3.05× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 1,700.0 | 3.06× faster |
| linspace: dtype=float64 | 512 samples | 7,040.0 | 2,300.0 | 3.06× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 735.0 | 240.0 | 3.06× faster |
| Array protocol: contains | 1,024 int64 elements | 2,419.7 | 788.1 | 3.07× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,200.0 | 4,950.0 | 3.07× faster |
| reshape | 3 elements | 728.0 | 237.0 | 3.07× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,770.0 | 575.0 | 3.08× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 740.0 | 240.0 | 3.08× faster |
| Output reuse: less equal | 8 × 3, float64 | 710.0 | 230.0 | 3.09× faster |
| Output reuse: greater | 8 × 3, float64 | 710.0 | 230.0 | 3.09× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 550.0 | 3.09× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,320.0 | 750.0 | 3.09× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,500.0 | 2,100.0 | 3.10× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 12,700.0 | 4,100.0 | 3.10× faster |
| where | 1,024 elements | 2,295.9 | 740.1 | 3.10× faster |
| negative | 3 elements | 406.9 | 131.1 | 3.10× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 949.2 | 304.8 | 3.11× faster |
| absolute | 3 elements | 406.2 | 130.3 | 3.12× faster |
| integer operator.subtract | 3 elements, int64 | 502.5 | 160.9 | 3.12× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 1,600.0 | 3.12× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,000.0 | 1,600.0 | 3.12× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,600.0 | 3.12× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,950.0 | 5,100.0 | 3.13× faster |
| copy | 1,024 elements | 870.5 | 278.0 | 3.13× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 1,500.0 | 3.13× faster |
| integer subtract | 1,024 elements, int64 | 1,149.2 | 364.6 | 3.15× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,100.0 | 1,300.0 | 3.15× faster |
| Output reuse: clip | 8 × 3, float64 | 2,430.0 | 770.0 | 3.16× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 3,130.0 | 990.0 | 3.16× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,400.0 | 1,700.0 | 3.18× faster |
| Array method: prod | 3 elements | 755.0 | 237.5 | 3.18× faster |
| random.rand | 3 elements | 671.5 | 211.0 | 3.18× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 1,600.0 | 3.19× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 12,750.0 | 4,000.0 | 3.19× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,500.0 | 3.20× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,800.0 | 1,500.0 | 3.20× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| in-place bitwise and | 1,024 elements | 1,600.0 | 500.0 | 3.20× faster |
| in-place bitwise or | 1,024 elements | 1,600.0 | 500.0 | 3.20× faster |
| in-place bitwise xor | 1,024 elements | 1,600.0 | 500.0 | 3.20× faster |
| Arguments: index range | 8 × 3, float64 | 2,400.0 | 750.0 | 3.20× faster |
| Output reuse: amax | 512 × 3, float64 | 18,990.0 | 5,920.0 | 3.21× faster |
| array equiv | 3 elements | 1,870.0 | 582.5 | 3.21× faster |
| 3D vector absolute value | pre-existing rows | 408.9 | 127.3 | 3.21× faster |
| take | 1,024 elements | 4,455.0 | 1,384.0 | 3.22× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,300.0 | 4,750.0 | 3.22× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,450.0 | 2,000.0 | 3.23× faster |
| Arguments: take clip | 512 × 3, float64 | 6,570.0 | 2,035.0 | 3.23× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,850.0 | 1,500.0 | 3.23× faster |
| bool | scalar 1,024 | 275.0 | 85.0 | 3.24× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,165.0 | 360.0 | 3.24× faster |
| integer add | 1,024 elements, int64 | 1,203.9 | 371.8 | 3.24× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,950.0 | 600.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| bool | scalar 3 | 273.0 | 84.0 | 3.25× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,310.0 | 710.0 | 3.25× faster |
| integer operator.negative | 3 elements, int64 | 426.5 | 130.9 | 3.26× faster |
| frombuffer.offset | 3 elements | 601.0 | 184.0 | 3.27× faster |
| integer operator.invert | 3 elements, int64 | 420.4 | 128.6 | 3.27× faster |
| frombuffer.offset | 1,024 elements | 597.0 | 182.5 | 3.27× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,100.0 | 4,000.0 | 3.27× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,180.0 | 360.0 | 3.28× faster |
| integer operator.positive | 3 elements, int64 | 424.5 | 129.4 | 3.28× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,450.0 | 4,400.0 | 3.28× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 4,600.0 | 1,400.0 | 3.29× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,600.0 | 1,400.0 | 3.29× faster |
| Array method: all | 1,024 elements | 2,499.1 | 757.4 | 3.30× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 13,200.0 | 4,000.0 | 3.30× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,850.0 | 4,500.0 | 3.30× faster |
| indices | 32 × 32 | 4,141.5 | 1,250.5 | 3.31× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 1,600.0 | 3.31× faster |
| sort | 3 elements, non-monotonic | 992.5 | 299.5 | 3.31× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,300.0 | 1,900.0 | 3.32× faster |
| Output reuse: ptp | 8 × 3, float64 | 4,230.0 | 1,270.0 | 3.33× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 300.0 | 3.33× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,000.0 | 300.0 | 3.33× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,000.0 | 300.0 | 3.33× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,835.0 | 550.0 | 3.34× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,050.0 | 4,200.0 | 3.35× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,400.0 | 3.36× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,460.0 | 730.0 | 3.37× faster |
| unique: return counts | 512 elements | 14,420.0 | 4,270.0 | 3.38× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,950.0 | 2,350.0 | 3.38× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,100.0 | 1,800.0 | 3.39× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 1,650.0 | 3.39× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,700.0 | 500.0 | 3.40× faster |
| trace | 32 × 32 | 1,208.5 | 354.5 | 3.41× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,300.0 | 3,900.0 | 3.41× faster |
| 2D vector unary plus | pre-existing rows | 432.8 | 126.9 | 3.41× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,850.0 | 2,300.0 | 3.41× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 1,400.0 | 3.43× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,545.0 | 740.0 | 3.44× faster |
| Array method: sum | 1,024 elements | 978.3 | 284.4 | 3.44× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,250.0 | 360.0 | 3.47× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,600.0 | 1,900.0 | 3.47× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,700.0 | 3,650.0 | 3.48× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,840.0 | 1,965.0 | 3.48× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,750.0 | 3,950.0 | 3.48× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 15,350.0 | 4,400.0 | 3.49× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,229.7 | 352.2 | 3.49× faster |
| integer operator.absolute | 3 elements, int64 | 434.2 | 124.2 | 3.50× faster |
| isclose | 1,024 elements | 19,822.0 | 5,664.5 | 3.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 1,600.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,750.0 | 500.0 | 3.50× faster |
| column stack | 3 elements | 2,322.5 | 663.0 | 3.50× faster |
| linspace: retstep=True | 512 samples | 6,275.0 | 1,790.0 | 3.51× faster |
| linspace: dtype=bool | 512 samples | 8,035.0 | 2,290.0 | 3.51× faster |
| isposinf | 1,024 elements | 3,019.5 | 859.0 | 3.52× faster |
| Output reuse: positive | 512 × 3, float64 | 1,160.0 | 330.0 | 3.52× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,750.0 | 3,900.0 | 3.53× faster |
| Array method: min | 3 elements | 682.8 | 193.6 | 3.53× faster |
| Array method: max | 3 elements | 698.8 | 198.1 | 3.53× faster |
| 3D vector unary plus | pre-existing rows | 451.7 | 127.7 | 3.54× faster |
| vstack | 3 elements | 2,442.5 | 690.0 | 3.54× faster |
| fliplr | 1,024 elements | 423.5 | 119.5 | 3.54× faster |
| count nonzero | 1,024 elements | 1,031.0 | 290.5 | 3.55× faster |
| Arguments: index range | 512 × 3, float64 | 30,240.0 | 8,505.0 | 3.56× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,545.0 | 1,840.0 | 3.56× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,500.0 | 3,500.0 | 3.57× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,500.0 | 3,500.0 | 3.57× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,500.0 | 700.0 | 3.57× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,950.0 | 3,900.0 | 3.58× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,800.0 | 1,900.0 | 3.58× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,800.0 | 1,900.0 | 3.58× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,400.0 | 4,300.0 | 3.58× faster |
| fliplr | 3 elements | 425.5 | 118.5 | 3.59× faster |
| integer operator.add | 1,024 elements, int64 | 1,239.9 | 344.7 | 3.60× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 750.0 | 3.60× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,500.0 | 3.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| moveaxis | 1 × 3 | 2,495.0 | 692.5 | 3.60× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,500.0 | 4,300.0 | 3.60× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,490.0 | 690.0 | 3.61× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,200.0 | 4,200.0 | 3.62× faster |
| diag | 3 elements | 1,272.0 | 351.0 | 3.62× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| eye | 32 × 32 | 1,709.5 | 471.5 | 3.63× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 1,020.6 | 280.7 | 3.64× faster |
| outer | 1,024 elements | 16,446.5 | 4,518.5 | 3.64× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,500.0 | 3,700.0 | 3.65× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,850.0 | 780.0 | 3.65× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,900.0 | 3,800.0 | 3.66× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 1,013.9 | 276.9 | 3.66× faster |
| diag | 32 elements | 1,698.5 | 463.5 | 3.66× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,100.0 | 300.0 | 3.67× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,450.0 | 4,200.0 | 3.68× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,000.0 | 1,900.0 | 3.68× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,650.0 | 3,700.0 | 3.69× faster |
| Output reuse: cumsum | 512 × 3, float64 | 7,895.0 | 2,140.0 | 3.69× faster |
| 2D vector addition | indexed row, tuple as right operand | 1,016.7 | 275.5 | 3.69× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,850.0 | 500.0 | 3.70× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,053.4 | 284.6 | 3.70× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,600.0 | 700.0 | 3.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,600.0 | 700.0 | 3.71× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,600.0 | 700.0 | 3.71× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,680.0 | 450.0 | 3.73× faster |
| flatnonzero | 3 elements | 1,094.0 | 292.5 | 3.74× faster |
| distance | 1,024 elements | 3,665.7 | 977.9 | 3.75× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| cumsum | 1,024 elements | 4,404.5 | 1,174.5 | 3.75× faster |
| divmod | 3 elements | 1,161.6 | 309.4 | 3.75× faster |
| trace | 1 × 3 | 1,221.5 | 325.0 | 3.76× faster |
| argmax | 3 elements | 1,005.5 | 267.5 | 3.76× faster |
| Array protocol: iter | 3 int64 elements | 620.8 | 164.3 | 3.78× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 1,014.4 | 268.4 | 3.78× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,400.0 | 3.79× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,400.0 | 3.79× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,560.0 | 940.0 | 3.79× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,800.0 | 3,900.0 | 3.79× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 398.5 | 105.0 | 3.80× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 1,016.3 | 267.5 | 3.80× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,900.0 | 500.0 | 3.80× faster |
| unique: return index | 512 elements | 16,430.0 | 4,320.0 | 3.80× faster |
| intp | scalar 1,024 | 319.5 | 84.0 | 3.80× faster |
| linspace: endpoint=False | 512 samples | 5,480.0 | 1,440.0 | 3.81× faster |
| allclose | 1,024 elements | 21,729.0 | 5,707.0 | 3.81× faster |
| Output reuse: degrees | 512 × 3, float64 | 3,050.0 | 800.0 | 3.81× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,065.2 | 279.3 | 3.81× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,500.0 | 3,800.0 | 3.82× faster |
| moveaxis | 16 × 64 | 2,444.5 | 640.5 | 3.82× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,067.1 | 279.4 | 3.82× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,900.0 | 3,900.0 | 3.82× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,905.0 | 760.0 | 3.82× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 900.0 | 235.0 | 3.83× faster |
| intp | scalar 3 | 320.0 | 83.5 | 3.83× faster |
| vstack | 1,024 elements | 3,612.5 | 941.5 | 3.84× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,360.0 | 3,480.0 | 3.84× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,077.1 | 280.5 | 3.84× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,610.0 | 940.0 | 3.84× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 1,038.6 | 270.0 | 3.85× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,275.0 | 1,110.0 | 3.85× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,400.0 | 3.86× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 11,010.0 | 2,850.0 | 3.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,600.0 | 1,700.0 | 3.88× faster |
| Output reuse: sum | 512 × 3, float64 | 8,115.0 | 2,090.0 | 3.88× faster |
| int64 | scalar 3 | 320.0 | 82.0 | 3.90× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,059.6 | 271.3 | 3.91× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,070.4 | 274.0 | 3.91× faster |
| int64 | scalar 1,024 | 318.0 | 81.0 | 3.93× faster |
| 2D vector negation | pre-existing rows | 450.0 | 114.5 | 3.93× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,048.2 | 266.7 | 3.93× faster |
| 3D vector negation | pre-existing rows | 453.1 | 115.2 | 3.93× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,400.0 | 3,400.0 | 3.94× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,850.0 | 3,750.0 | 3.96× faster |
| ix  | 1,024 elements | 2,254.7 | 569.1 | 3.96× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 8,285.0 | 2,090.0 | 3.96× faster |
| diff | 3 elements | 2,194.5 | 553.0 | 3.97× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,350.0 | 1,600.0 | 3.97× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,100.0 | 3,300.0 | 3.97× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,350.0 | 340.0 | 3.97× faster |
| stack | 1,024 elements | 3,295.5 | 829.5 | 3.97× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,465.0 | 1,120.0 | 3.99× faster |
| Output reuse: cumprod | 512 × 3, float64 | 9,515.0 | 2,380.0 | 4.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 650.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,200.0 | 3,050.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,000.0 | 250.0 | 4.00× faster |
| Output reuse: take | 512 × 3, float64 | 6,880.0 | 1,710.0 | 4.02× faster |
| identity | 2 × 2 | 1,630.5 | 404.5 | 4.03× faster |
| eye | 2 × 2 | 1,468.0 | 364.0 | 4.03× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,650.0 | 1,400.0 | 4.04× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 1,111.2 | 273.5 | 4.06× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,445.0 | 1,830.0 | 4.07× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,850.0 | 700.0 | 4.07× faster |
| Arguments: searchsorted right | 8 elements | 1,170.0 | 285.0 | 4.11× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,645.0 | 1,130.0 | 4.11× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,440.0 | 350.0 | 4.11× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,000.0 | 1,700.0 | 4.12× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,325.0 | 1,050.0 | 4.12× faster |
| 2D vector addition | indexed row, tuple as left operand | 1,115.3 | 270.6 | 4.12× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,860.0 | 450.0 | 4.13× faster |
| positive | 1,024 elements | 875.4 | 211.4 | 4.14× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,250.0 | 300.0 | 4.17× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,450.0 | 1,300.0 | 4.19× faster |
| cross | 1,024 × 3 | 28,510.0 | 6,796.1 | 4.20× faster |
| Array method: any | 3 elements | 1,522.0 | 359.0 | 4.24× faster |
| rollaxis | 1 × 3 | 772.0 | 182.0 | 4.24× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,156.8 | 272.7 | 4.24× faster |
| broadcast arrays | 1,024 elements | 1,433.5 | 337.5 | 4.25× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 4,015.0 | 945.0 | 4.25× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,800.0 | 1,600.0 | 4.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,550.0 | 600.0 | 4.25× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| inner | 3 elements | 974.5 | 229.0 | 4.26× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,090.0 | 490.0 | 4.27× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,400.0 | 1,500.0 | 4.27× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,400.0 | 1,500.0 | 4.27× faster |
| Output reuse: prod | 512 × 3, float64 | 7,210.0 | 1,685.0 | 4.28× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 25,900.0 | 6,050.0 | 4.28× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| broadcast arrays | 3 elements | 1,432.5 | 334.0 | 4.29× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,890.0 | 440.0 | 4.30× faster |
| rad2deg | 1,024 elements | 2,138.3 | 497.2 | 4.30× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 650.0 | 4.31× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,500.0 | 1,500.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,600.0 | 600.0 | 4.33× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,600.0 | 600.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,600.0 | 2,900.0 | 4.34× faster |
| diff | 1,024 elements | 3,086.5 | 709.0 | 4.35× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 797.1 | 182.8 | 4.36× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 23,550.0 | 5,400.0 | 4.36× faster |
| 2D vector subtraction | existing row, tuple as left operand | 803.5 | 184.1 | 4.36× faster |
| rollaxis | 16 × 64 | 804.0 | 184.0 | 4.37× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,965.0 | 2,280.0 | 4.37× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,000.0 | 1,600.0 | 4.38× faster |
| take | 3 elements | 1,062.0 | 242.5 | 4.38× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,930.0 | 440.0 | 4.39× faster |
| 2D vector subtraction | existing row, tuple as right operand | 812.0 | 185.0 | 4.39× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 798.9 | 181.9 | 4.39× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,600.0 | 1,500.0 | 4.40× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,540.0 | 350.0 | 4.40× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 792.5 | 179.7 | 4.41× faster |
| determinant | 32 × 32 | 11,136.0 | 2,523.4 | 4.41× faster |
| 2D vector addition | existing row, tuple as right operand | 799.9 | 181.2 | 4.41× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,650.0 | 600.0 | 4.42× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,650.0 | 600.0 | 4.42× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 1,200.0 | 4.42× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 1,200.0 | 4.42× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| identity | 32 × 32 | 2,272.0 | 512.5 | 4.43× faster |
| 3D vector subtraction | existing row, tuple as right operand | 836.9 | 188.1 | 4.45× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 650.0 | 4.46× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,700.0 | 1,500.0 | 4.47× faster |
| integer positive | 1,024 elements, int64 | 940.6 | 210.5 | 4.47× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,825.0 | 630.0 | 4.48× faster |
| 3D vector subtraction | existing row, tuple as left operand | 842.6 | 187.8 | 4.49× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,750.0 | 2,170.0 | 4.49× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,150.0 | 700.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 1,200.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| Arguments: prod dtype | 512 × 3, float64 | 8,070.0 | 1,790.0 | 4.51× faster |
| degrees | 1,024 elements | 2,133.8 | 471.1 | 4.53× faster |
| 3D vector addition | existing row, tuple as left operand | 836.5 | 184.3 | 4.54× faster |
| 3D vector addition | existing row, tuple as right operand | 837.4 | 184.4 | 4.54× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 837.1 | 184.1 | 4.55× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 843.5 | 185.5 | 4.55× faster |
| ravel multi index | 3 elements | 1,168.5 | 256.0 | 4.56× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,200.0 | 700.0 | 4.57× faster |
| expand dims | 3 elements | 1,477.5 | 322.5 | 4.58× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,500.0 | 1,200.0 | 4.58× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 852.6 | 185.8 | 4.59× faster |
| 2D vector addition | existing row, tuple as left operand | 814.9 | 177.1 | 4.60× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 789.2 | 171.4 | 4.60× faster |
| expand dims | 1,024 elements | 1,484.5 | 321.5 | 4.62× faster |
| integer true divide | 3 elements, int64 | 1,067.9 | 230.4 | 4.63× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,500.0 | 1,400.0 | 4.64× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 26,500.0 | 5,700.0 | 4.65× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,260.0 | 700.0 | 4.66× faster |
| linalg.det | 32 × 32 | 10,967.5 | 2,354.0 | 4.66× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,470.0 | 530.0 | 4.66× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,600.0 | 1,200.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 23,800.0 | 5,100.0 | 4.67× faster |
| Arguments: var correction | 512 × 3, float64 | 29,570.0 | 6,335.0 | 4.67× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,480.0 | 530.0 | 4.68× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,770.0 | 1,660.0 | 4.68× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,190.0 | 680.0 | 4.69× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 10,645.0 | 2,260.0 | 4.71× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 828.2 | 175.3 | 4.72× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 1,100.0 | 4.73× faster |
| ix  | 3 elements | 2,399.3 | 505.3 | 4.75× faster |
| Arguments: unique equal nan | 512 elements | 14,715.0 | 3,095.0 | 4.75× faster |
| meshgrid | two 32-element vectors | 14,022.5 | 2,937.5 | 4.77× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,930.0 | 6,440.0 | 4.80× faster |
| vecdot | 3 elements | 830.5 | 172.5 | 4.81× faster |
| flatnonzero | 1,024 elements | 4,996.0 | 1,037.5 | 4.82× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| Arguments: std dtype | 512 × 3, float64 | 31,665.0 | 6,540.0 | 4.84× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,300.0 | 1,300.0 | 4.85× faster |
| Output reuse: var | 512 × 3, float64 | 41,125.0 | 8,470.0 | 4.86× faster |
| full | 3 elements | 915.5 | 188.5 | 4.86× faster |
| interp.unordered | 3 elements | 954.0 | 195.0 | 4.89× faster |
| broadcast shapes | 3 elements | 1,365.5 | 279.0 | 4.89× faster |
| full like | 3 elements | 1,208.5 | 246.5 | 4.90× faster |
| all | 1,024 elements | 3,517.9 | 716.4 | 4.91× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,490.0 | 710.0 | 4.92× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,950.0 | 6,090.0 | 4.92× faster |
| integer divide | 3 elements, int64 | 1,091.8 | 221.8 | 4.92× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,715.0 | 6,030.0 | 4.93× faster |
| integer operator.positive | 1,024 elements, int64 | 975.0 | 197.4 | 4.94× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 8,620.0 | 1,740.0 | 4.95× faster |
| nonzero | 1,024 elements | 4,640.0 | 936.0 | 4.96× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,000.0 | 1,200.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,500.0 | 700.0 | 5.00× faster |
| interp | 3 elements | 1,032.0 | 206.0 | 5.01× faster |
| sum function: out | 8 × 4 × 3, float64 | 3,280.0 | 650.0 | 5.05× faster |
| full like | 1,024 elements | 1,501.0 | 297.0 | 5.05× faster |
| stack | 3 elements | 2,530.9 | 500.7 | 5.05× faster |
| Output reuse: radians | 512 × 3, float64 | 3,040.0 | 600.0 | 5.07× faster |
| matmul | 3 elements | 957.5 | 188.8 | 5.07× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,350.0 | 660.0 | 5.08× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,600.0 | 1,300.0 | 5.08× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,050.0 | 600.0 | 5.08× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 550.0 | 5.09× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,600.0 | 510.0 | 5.10× faster |
| where | 3 elements | 991.4 | 194.3 | 5.10× faster |
| broadcast shapes | 1,024 elements | 1,432.0 | 280.5 | 5.11× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,760.0 | 540.0 | 5.11× faster |
| Output reuse: std | 512 × 3, float64 | 33,630.0 | 6,540.0 | 5.14× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,700.0 | 1,300.0 | 5.15× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 3,100.0 | 600.0 | 5.17× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,550.0 | 300.0 | 5.17× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,240.0 | 240.0 | 5.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 1,000.0 | 5.20× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,600.0 | 500.0 | 5.20× faster |
| zeros like: dtype=bool | 8 elements | 1,250.0 | 240.0 | 5.21× faster |
| Array protocol: repr | 1,024 int64 elements | 32,534.5 | 6,237.8 | 5.22× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,470.0 | 665.0 | 5.22× faster |
| broadcast to | 3 elements | 2,396.5 | 458.0 | 5.23× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 1,050.0 | 5.24× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,460.0 | 660.0 | 5.24× faster |
| repeat | 1,024 elements | 6,782.0 | 1,290.5 | 5.26× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,600.0 | 1,250.0 | 5.28× faster |
| std | 1,024 elements | 12,669.0 | 2,397.0 | 5.29× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 1,000.0 | 5.30× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,400.0 | 1,200.0 | 5.33× faster |
| broadcast to | 1,024 elements | 2,462.5 | 458.5 | 5.37× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| integer operator.true divide | 3 elements, int64 | 1,066.3 | 196.7 | 5.42× faster |
| Arguments: array split axis | 512 × 3, float64 | 6,745.0 | 1,240.0 | 5.44× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 550.0 | 5.45× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,550.0 | 1,200.0 | 5.46× faster |
| hstack | 1,024 elements | 2,740.1 | 502.0 | 5.46× faster |
| integer operator.matmul | 3 elements, int64 | 945.4 | 172.8 | 5.47× faster |
| fabs | 1,024 elements | 2,534.5 | 461.0 | 5.50× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,600.0 | 1,200.0 | 5.50× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,300.0 | 600.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,100.0 | 200.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise or | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise xor | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place left shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place right shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 73,905.0 | 13,410.0 | 5.51× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,350.0 | 1,150.0 | 5.52× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 70,025.0 | 12,640.0 | 5.54× faster |
| 2D vector cross product | pre-existing rows | 506.6 | 91.4 | 5.54× faster |
| Array method: mean | 1,024 elements | 2,762.5 | 497.0 | 5.56× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,900.0 | 700.0 | 5.57× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,700.0 | 1,200.0 | 5.58× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,700.0 | 1,200.0 | 5.58× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 80,405.0 | 14,340.0 | 5.61× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,325.0 | 770.0 | 5.62× faster |
| Output reuse: nanmin | 512 × 3, float64 | 21,330.0 | 3,780.0 | 5.64× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,460.0 | 790.0 | 5.65× faster |
| full | 1,024 elements | 1,364.5 | 241.5 | 5.65× faster |
| Arguments: std correction | 512 × 3, float64 | 30,810.0 | 5,440.0 | 5.66× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,800.0 | 1,200.0 | 5.67× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,530.0 | 270.0 | 5.67× faster |
| argmin | 3 elements | 1,070.0 | 187.5 | 5.71× faster |
| repeat | 3 elements | 1,080.0 | 189.0 | 5.71× faster |
| searchsorted | 3 elements | 1,095.0 | 191.5 | 5.72× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,800.0 | 1,000.0 | 5.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| argsort | 3 elements, non-monotonic | 1,243.0 | 212.5 | 5.85× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,630.0 | 620.0 | 5.85× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 4,100.0 | 700.0 | 5.86× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,900.0 | 1,000.0 | 5.90× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,100.0 | 1,200.0 | 5.92× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,155.0 | 530.0 | 5.95× faster |
| Array method: sum | 3 elements | 665.8 | 111.3 | 5.98× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,160.0 | 695.0 | 5.99× faster |
| nansum | 1,024 elements, finite/NaN | 10,657.5 | 1,777.5 | 6.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| in-place bitwise and | 3 elements | 1,200.0 | 200.0 | 6.00× faster |
| Output reuse: nansum | 512 × 3, float64 | 14,040.0 | 2,340.0 | 6.00× faster |
| Arguments: array split axis | 8 × 3, float64 | 6,425.0 | 1,070.0 | 6.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,250.0 | 1,200.0 | 6.04× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,650.0 | 1,100.0 | 6.05× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,700.0 | 1,100.0 | 6.09× faster |
| sum | 1,024 elements | 1,796.2 | 293.0 | 6.13× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 25,381.5 | 4,132.0 | 6.14× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 75,685.0 | 12,290.0 | 6.16× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,859.0 | 3,370.0 | 6.19× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,600.0 | 1,060.0 | 6.23× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,870.0 | 300.0 | 6.23× faster |
| deg2rad | 1,024 elements | 2,113.5 | 337.1 | 6.27× faster |
| Output reuse: isposinf | 512 × 3, float64 | 3,400.0 | 540.0 | 6.30× faster |
| meshgrid | two 3-element vectors | 12,447.0 | 1,970.5 | 6.32× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,485.0 | 710.0 | 6.32× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,000.0 | 1,100.0 | 6.36× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,000.0 | 1,100.0 | 6.36× faster |
| array split | 1,024 elements | 7,223.5 | 1,134.0 | 6.37× faster |
| zeros like: dtype=bool | 512 elements | 1,340.0 | 210.0 | 6.38× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,385.0 | 1,000.0 | 6.38× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,920.0 | 300.0 | 6.40× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 10,600.0 | 1,650.0 | 6.42× faster |
| around | 3 elements | 1,225.5 | 190.5 | 6.43× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,220.0 | 500.0 | 6.44× faster |
| split | 3 elements | 6,934.5 | 1,067.5 | 6.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| Array method: all | 3 elements | 1,290.7 | 197.4 | 6.54× faster |
| zeros like: dtype=float | 8 elements | 1,250.0 | 190.0 | 6.58× faster |
| array | 1,024 elements | 39,182.0 | 5,927.5 | 6.61× faster |
| zeros like: dtype=int | 8 elements | 1,270.0 | 190.0 | 6.68× faster |
| argwhere | 1,024 elements | 7,647.4 | 1,137.7 | 6.72× faster |
| zeros like: dtype=float | 512 elements | 1,480.0 | 220.0 | 6.73× faster |
| Array method: mean | 3 elements | 2,210.5 | 327.5 | 6.75× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,700.0 | 400.0 | 6.75× faster |
| radians | 1,024 elements | 2,645.2 | 390.3 | 6.78× faster |
| Output reuse: mean | 512 × 3, float64 | 13,520.0 | 1,970.0 | 6.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,750.0 | 400.0 | 6.88× faster |
| operator.matmul | 3 elements | 925.0 | 134.5 | 6.88× faster |
| Output reuse: amin | 8 × 3, float64 | 2,545.0 | 370.0 | 6.88× faster |
| array split | 3 elements | 6,441.5 | 936.0 | 6.88× faster |
| Arguments: unique options | 512 elements | 35,355.0 | 5,125.0 | 6.90× faster |
| Output reuse: amax | 8 × 3, float64 | 2,555.0 | 370.0 | 6.91× faster |
| Output reuse: stack | 8 × 3, float64 | 5,540.0 | 800.0 | 6.92× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,640.0 | 380.0 | 6.95× faster |
| split | 1,024 elements | 8,280.0 | 1,191.0 | 6.95× faster |
| ones | 1,024 elements | 1,295.4 | 186.3 | 6.95× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 24,400.0 | 3,500.0 | 6.97× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| ravel multi index | 1,024 elements | 6,196.0 | 884.5 | 7.01× faster |
| zeros like: dtype=int | 512 elements | 1,480.0 | 210.0 | 7.05× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,955.0 | 700.0 | 7.08× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,910.0 | 690.0 | 7.12× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,300.0 | 600.0 | 7.17× faster |
| Array method: any | 1,024 elements | 2,531.0 | 351.5 | 7.20× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,480.0 | 480.0 | 7.25× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,190.0 | 300.0 | 7.30× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 5,050.0 | 690.0 | 7.32× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,165.0 | 8,210.0 | 7.33× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,130.0 | 700.0 | 7.33× faster |
| prod | 3 elements | 1,396.5 | 190.5 | 7.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,400.0 | 600.0 | 7.33× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,190.0 | 8,180.0 | 7.36× faster |
| unique: return index, return counts, return inverse | 512 elements | 33,970.0 | 4,615.0 | 7.36× faster |
| unique with inverse indices | 512 elements, int64, reversed | 27,300.0 | 3,700.0 | 7.38× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 323,605.0 | 43,810.0 | 7.39× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,630.0 | 220.0 | 7.41× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,930.0 | 260.0 | 7.42× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 8,240.0 | 1,110.0 | 7.42× faster |
| Output reuse: prod | 8 × 3, float64 | 2,230.0 | 300.0 | 7.43× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,715.0 | 230.0 | 7.46× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| ones like | 1,024 elements | 1,769.5 | 233.5 | 7.58× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 59,825.0 | 7,890.0 | 7.58× faster |
| mean method: out | 512 × 4 × 3, float64 | 59,560.0 | 7,840.0 | 7.60× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 60,485.0 | 7,900.0 | 7.66× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 65,720.0 | 8,540.0 | 7.70× faster |
| ones like | 3 elements | 1,461.5 | 189.0 | 7.73× faster |
| zeros like | 1,024 elements | 1,461.6 | 188.2 | 7.77× faster |
| Output reuse: nanmax | 512 × 3, float64 | 27,800.0 | 3,540.0 | 7.85× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,205.0 | 280.0 | 7.88× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,820.0 | 480.0 | 7.96× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 59,935.0 | 7,520.0 | 7.97× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,960.0 | 7,500.0 | 7.99× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,200.0 | 1,900.0 | 8.00× faster |
| mean function: out | 512 × 4 × 3, float64 | 60,975.0 | 7,600.0 | 8.02× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,900.0 | 610.0 | 8.03× faster |
| isneginf | 3 elements | 1,329.0 | 165.0 | 8.05× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,210.0 | 7,470.0 | 8.06× faster |
| Output reuse: sum | 8 × 3, float64 | 2,500.0 | 310.0 | 8.06× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 60,435.0 | 7,420.0 | 8.14× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 350.0 | 8.29× faster |
| ones | 3 elements | 1,020.2 | 122.8 | 8.31× faster |
| round | 3 elements | 1,231.3 | 148.0 | 8.32× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| cumsum | 3 elements | 1,634.0 | 195.0 | 8.38× faster |
| random.uniform | 3 elements | 2,073.0 | 247.0 | 8.39× faster |
| Arguments: interp period | 8 elements | 11,665.0 | 1,380.0 | 8.45× faster |
| sum method: out | 512 × 4 × 3, float64 | 59,395.0 | 7,010.0 | 8.47× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,215.0 | 7,070.0 | 8.52× faster |
| indices | 2 × 2 | 2,874.0 | 332.5 | 8.64× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 14,800.0 | 1,700.0 | 8.71× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,660.0 | 190.0 | 8.74× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,770.0 | 660.0 | 8.74× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 61,690.0 | 7,020.0 | 8.79× faster |
| sum function: out | 512 × 4 × 3, float64 | 61,340.0 | 6,940.0 | 8.84× faster |
| Output reuse: all | 8 × 3, float64 | 2,500.0 | 280.0 | 8.93× faster |
| Output reuse: any | 8 × 3, float64 | 2,500.0 | 280.0 | 8.93× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 61,955.0 | 6,930.0 | 8.94× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,700.0 | 190.0 | 8.95× faster |
| zeros like | 3 elements | 1,149.4 | 126.7 | 9.07× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,475.0 | 600.0 | 9.12× faster |
| linspace | 1,024 elements | 6,602.9 | 723.5 | 9.13× faster |
| mean | 1,024 elements | 3,560.5 | 389.5 | 9.14× faster |
| clip | 3 elements | 2,214.2 | 241.8 | 9.16× faster |
| outer | 3 elements | 2,218.5 | 241.5 | 9.19× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,600.0 | 500.0 | 9.20× faster |
| unique: return index | 8 elements | 5,830.0 | 630.0 | 9.25× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 300.0 | 9.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 300.0 | 9.33× faster |
| Output reuse: isposinf | 8 × 3, float64 | 2,055.0 | 220.0 | 9.34× faster |
| linspace: dtype=int64 | 8 samples | 7,015.0 | 750.0 | 9.35× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,745.0 | 610.0 | 9.42× faster |
| any | 3 elements | 2,273.0 | 238.0 | 9.55× faster |
| ptp | 3 elements | 2,484.0 | 259.5 | 9.57× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 6,450.0 | 670.0 | 9.63× faster |
| tile | 1,024 elements | 3,462.0 | 358.0 | 9.67× faster |
| hstack | 3 elements | 1,845.2 | 190.4 | 9.69× faster |
| amax | 3 elements | 1,345.1 | 137.9 | 9.75× faster |
| amin | 3 elements | 1,351.5 | 137.7 | 9.81× faster |
| linspace: dtype=float64 | 8 samples | 6,075.0 | 600.0 | 10.12× faster |
| interp.periodic | 3 elements | 11,040.0 | 1,089.5 | 10.13× faster |
| diagflat | 32 elements | 5,199.5 | 508.5 | 10.23× faster |
| diagflat | 3 elements | 4,582.0 | 446.5 | 10.26× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 21,335.0 | 2,065.0 | 10.33× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,705.0 | 1,985.0 | 10.43× faster |
| sum | 3 elements | 1,369.0 | 130.4 | 10.50× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,900.0 | 1,600.0 | 10.56× faster |
| dot | 3 elements | 948.8 | 89.6 | 10.59× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 25,500.0 | 2,400.0 | 10.62× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 21,095.0 | 1,980.0 | 10.65× faster |
| 3D vector dot product | pre-existing rows | 949.2 | 88.6 | 10.71× faster |
| unique: axis=0, return counts | 512 × 2 | 236,190.0 | 22,005.0 | 10.73× faster |
| 2D vector dot product | pre-existing rows | 957.5 | 87.7 | 10.92× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,200.0 | 200.0 | 11.00× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,750.0 | 1,600.0 | 11.09× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,665.0 | 240.0 | 11.10× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,900.0 | 350.0 | 11.14× faster |
| cumprod | 3 elements | 1,539.0 | 137.8 | 11.17× faster |
| isposinf | 3 elements | 1,827.5 | 161.5 | 11.32× faster |
| unique: axis=0, return index | 512 × 2 | 244,710.0 | 21,520.0 | 11.37× faster |
| unique with inverse indices | 512 elements, float64, reversed | 27,550.0 | 2,400.0 | 11.48× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,530.0 | 390.0 | 11.62× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,530.0 | 390.0 | 11.62× faster |
| linspace: dtype=bool | 8 samples | 6,665.0 | 570.0 | 11.69× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,870.0 | 330.0 | 11.73× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 270,225.0 | 22,905.0 | 11.80× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,905.0 | 330.0 | 11.83× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 18,105.0 | 1,500.0 | 12.07× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 17,050.0 | 1,400.0 | 12.18× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,690.0 | 220.0 | 12.23× faster |
| squared length | 3 elements | 884.3 | 72.2 | 12.25× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,700.0 | 1,100.0 | 12.45× faster |
| nansum | 3 elements, finite/NaN | 4,430.0 | 355.0 | 12.48× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 17,700.0 | 1,400.0 | 12.64× faster |
| 3D vector squared length | pre-existing rows | 950.1 | 75.1 | 12.65× faster |
| 2D vector squared length | pre-existing rows | 942.0 | 74.2 | 12.70× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,100.0 | 1,100.0 | 12.82× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,150.0 | 1,100.0 | 12.86× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,200.0 | 1,100.0 | 12.91× faster |
| mean | 3 elements | 2,872.0 | 218.5 | 13.14× faster |
| linspace: endpoint=False | 8 samples | 5,065.0 | 380.0 | 13.33× faster |
| linspace: retstep=True | 8 samples | 5,610.0 | 420.0 | 13.36× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,450.0 | 400.0 | 13.62× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,050.0 | 1,100.0 | 13.68× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,600.0 | 1,100.0 | 14.18× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 15,700.0 | 1,100.0 | 14.27× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,700.0 | 1,100.0 | 14.27× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,870.0 | 270.0 | 14.33× faster |
| all | 3 elements | 2,100.9 | 144.3 | 14.56× faster |
| unravel index | 1,024 elements | 15,754.5 | 1,077.0 | 14.63× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,900.0 | 400.0 | 14.75× faster |
| tile | 3 elements | 2,906.5 | 187.5 | 15.50× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,950.0 | 190.0 | 15.53× faster |
| 3D vector squared distance | pre-existing rows | 1,639.2 | 103.8 | 15.79× faster |
| squared distance | 3 elements | 1,443.0 | 91.1 | 15.84× faster |
| 2D vector distance | pre-existing rows | 2,275.3 | 142.7 | 15.94× faster |
| any | 1,024 elements | 3,858.0 | 239.5 | 16.11× faster |
| distance | 3 elements | 2,545.3 | 157.7 | 16.14× faster |
| 3D vector distance | pre-existing rows | 2,289.2 | 140.0 | 16.35× faster |
| Output reuse: mean | 8 × 3, float64 | 5,070.0 | 310.0 | 16.35× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,200.0 | 800.0 | 16.50× faster |
| linalg.det | 3 × 3 | 2,939.1 | 178.0 | 16.51× faster |
| Output reuse: all | 512 × 3, float64 | 16,915.0 | 1,010.0 | 16.75× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,400.0 | 800.0 | 16.75× faster |
| roll | 1,024 elements | 9,617.5 | 571.5 | 16.83× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,600.0 | 800.0 | 17.00× faster |
| determinant | 3 × 3 | 3,084.5 | 181.3 | 17.01× faster |
| argwhere | 3 elements | 2,598.4 | 152.1 | 17.08× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,000.0 | 800.0 | 17.50× faster |
| linspace: array endpoints, axis=1 | 8 samples | 17,005.0 | 970.0 | 17.53× faster |
| 2D vector squared distance | pre-existing rows | 1,628.7 | 92.3 | 17.65× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,750.0 | 210.0 | 17.86× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,550.0 | 800.0 | 18.19× faster |
| random.randint | 3 elements | 5,268.0 | 287.0 | 18.36× faster |
| Output reuse: var | 8 × 3, float64 | 12,950.0 | 700.0 | 18.50× faster |
| linalg.norm | 3 elements | 1,829.4 | 98.0 | 18.67× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,950.0 | 800.0 | 18.69× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,000.0 | 800.0 | 18.75× faster |
| Output reuse: std | 8 × 3, float64 | 13,505.0 | 710.0 | 19.02× faster |
| 2D vector length (norm) | pre-existing rows | 1,842.6 | 95.7 | 19.25× faster |
| nanmax | 3 elements, finite/NaN | 2,929.5 | 151.5 | 19.34× faster |
| 3D vector length (norm) | pre-existing rows | 1,925.7 | 97.8 | 19.69× faster |
| nanmin | 3 elements, finite/NaN | 3,013.5 | 153.0 | 19.70× faster |
| roll | 3 elements | 8,645.0 | 432.5 | 19.99× faster |
| unique: return counts | 8 elements | 10,735.0 | 530.0 | 20.25× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,300.0 | 600.0 | 20.50× faster |
| Output reuse: logical or | 512 × 3, float64 | 5,220.0 | 250.0 | 20.88× faster |
| normalize | 3 elements | 2,713.5 | 129.5 | 20.95× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,750.0 | 700.0 | 21.07× faster |
| Output reuse: nansum | 8 × 3, float64 | 6,785.0 | 320.0 | 21.20× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,850.0 | 600.0 | 21.42× faster |
| 3D vector normalization | pre-existing rows | 2,799.3 | 126.7 | 22.09× faster |
| unique with inverse indices | 8 elements, int64, reversed | 13,400.0 | 600.0 | 22.33× faster |
| Output reuse: any | 512 × 3, float64 | 11,900.0 | 520.0 | 22.88× faster |
| unique: return index, return counts, return inverse | 8 elements | 20,065.0 | 870.0 | 23.06× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,525.0 | 490.0 | 23.52× faster |
| Arguments: unique equal nan | 8 elements | 10,725.0 | 450.0 | 23.83× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,400.0 | 600.0 | 24.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,000.0 | 500.0 | 24.00× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,450.0 | 600.0 | 24.08× faster |
| Arguments: unique options | 8 elements | 20,000.0 | 810.0 | 24.69× faster |
| linspace | 3 elements | 6,071.3 | 243.8 | 24.90× faster |
| Array protocol: contains | 3 int64 elements | 1,800.3 | 71.5 | 25.18× faster |
| Arguments: var dtype | 8 × 3, float64 | 11,425.0 | 450.0 | 25.39× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,850.0 | 500.0 | 25.70× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,950.0 | 500.0 | 25.90× faster |
| Arguments: var correction | 8 × 3, float64 | 11,290.0 | 430.0 | 26.26× faster |
| Arguments: std ddof | 8 × 3, float64 | 12,095.0 | 450.0 | 26.88× faster |
| 2D vector normalization | pre-existing rows | 3,452.9 | 124.8 | 27.67× faster |
| unique | 3 elements | 7,900.0 | 272.6 | 28.98× faster |
| Arguments: std dtype | 8 × 3, float64 | 12,090.0 | 410.0 | 29.49× faster |
| Arguments: std correction | 8 × 3, float64 | 11,830.0 | 400.0 | 29.57× faster |
| isclose | 3 elements | 15,305.5 | 433.5 | 35.31× faster |
| std | 3 elements | 10,630.5 | 277.5 | 38.31× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 46,130.0 | 970.0 | 47.56× faster |
| unique: axis=0, return index | 8 × 2 | 35,050.0 | 640.0 | 54.77× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 52,210.0 | 890.0 | 58.66× faster |
| unique: axis=0, return counts | 8 × 2 | 41,060.0 | 650.0 | 63.17× faster |
| allclose | 3 elements | 17,051.0 | 252.5 | 67.53× faster |
| cross | 3 elements | 19,832.0 | 146.8 | 135.10× faster |
| 3D vector cross product | pre-existing rows | 20,706.5 | 146.6 | 141.24× faster |
| Array protocol: repr | 3 int64 elements | 22,100.0 | 105.6 | 209.28× faster |
| coplanar | 4 points | 23,799.5 | 71.0 | 335.20× faster |
| coplanar | 1,024 points | 1,645,384.0 | 2,121.0 | 775.76× faster |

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
