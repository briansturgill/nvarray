# nvarray common-path full benchmark (amd64, windows)

**2026-12-15 17:57 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1875/1997**
Median nvarray vs NumPy: **2.53× faster** · Average nvarray vs NumPy: **4.48× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| argmin **NumPy wins** | 1,024 elements | 1,237.0 | 5,057.0 | 4.09× slower |
| Output reuse: ceil **NumPy wins** | 512 × 3, float64 | 820.0 | 3,070.0 | 3.74× slower |
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 810.0 | 2,780.0 | 3.43× slower |
| Output reuse: floor **NumPy wins** | 512 × 3, float64 | 840.0 | 2,710.0 | 3.23× slower |
| argmax **NumPy wins** | 1,024 elements | 1,274.0 | 4,055.5 | 3.18× slower |
| maximum **NumPy wins** | 1,024 elements | 828.9 | 2,463.9 | 2.97× slower |
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 860.0 | 2,525.0 | 2.94× slower |
| minimum **NumPy wins** | 1,024 elements | 828.9 | 2,412.1 | 2.91× slower |
| floor **NumPy wins** | 1,024 elements | 726.0 | 2,082.5 | 2.87× slower |
| ceil **NumPy wins** | 1,024 elements | 736.4 | 1,888.7 | 2.56× slower |
| fmin.different **NumPy wins** | 1,024 elements | 847.5 | 2,004.0 | 2.36× slower |
| fmax **NumPy wins** | 1,024 elements | 867.0 | 2,049.5 | 2.36× slower |
| fmin **NumPy wins** | 1,024 elements | 864.0 | 2,041.5 | 2.36× slower |
| rint **NumPy wins** | 1,024 elements | 791.5 | 1,865.0 | 2.36× slower |
| trunc **NumPy wins** | 1,024 elements | 809.0 | 1,755.0 | 2.17× slower |
| 2D function addition with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 2,300.0 | 4,700.0 | 2.04× slower |
| Output reuse: round **NumPy wins** | 512 × 3, float64 | 1,630.0 | 3,230.0 | 1.98× slower |
| 2D var reduction **NumPy wins** | 48 × 64, int64, contiguous, axis 0, keepdims=False | 20,500.0 | 39,350.0 | 1.92× slower |
| 2D operator addition with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 2,400.0 | 4,350.0 | 1.81× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 730.0 | 1,290.0 | 1.77× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 1,420.0 | 2,400.0 | 1.69× slower |
| Output reuse: isnan **NumPy wins** | 512 × 3, float64 | 690.0 | 1,160.0 | 1.68× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 1,460.0 | 2,450.0 | 1.68× slower |
| 2D function less-than with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 2,400.0 | 3,800.0 | 1.58× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 2,954.6 | 4,372.8 | 1.48× slower |
| Output reuse: sqrt **NumPy wins** | 512 × 3, float64 | 1,655.0 | 2,420.0 | 1.46× slower |
| 2D operator less-than with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 2,400.0 | 3,500.0 | 1.46× slower |
| Array method: min **NumPy wins** | 1,024 elements | 932.4 | 1,336.7 | 1.43× slower |
| logical xor **NumPy wins** | 1,024 elements | 2,180.0 | 3,104.6 | 1.42× slower |
| Output reuse: isfinite **NumPy wins** | 512 × 3, float64 | 740.0 | 1,040.0 | 1.41× slower |
| Array method: max **NumPy wins** | 1,024 elements | 957.4 | 1,339.1 | 1.40× slower |
| Output reuse: maximum **NumPy wins** | 512 × 3, float64 | 1,480.0 | 2,050.0 | 1.39× slower |
| Output reuse: signbit **NumPy wins** | 512 × 3, float64 | 660.0 | 910.0 | 1.38× slower |
| Output reuse: fmax **NumPy wins** | 512 × 3, float64 | 1,500.0 | 2,050.0 | 1.37× slower |
| Output reuse: clip **NumPy wins** | 512 × 3, float64 | 2,810.0 | 3,830.0 | 1.36× slower |
| searchsorted **NumPy wins** | 1,024 elements | 15,584.0 | 21,186.0 | 1.36× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 3,292.9 | 4,417.2 | 1.34× slower |
| Output reuse: minimum **NumPy wins** | 512 × 3, float64 | 1,450.0 | 1,920.0 | 1.32× slower |
| Output reuse: fmin **NumPy wins** | 512 × 3, float64 | 1,470.0 | 1,920.0 | 1.31× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,330.0 | 1,710.0 | 1.29× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,350.0 | 6,750.0 | 1.26× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,400.0 | 6,800.0 | 1.26× slower |
| Arguments: round decimals **NumPy wins** | 512 × 3, float64 | 4,200.0 | 5,210.0 | 1.24× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 23,900.0 | 29,600.0 | 1.24× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,400.0 | 5,400.0 | 1.23× slower |
| equal **NumPy wins** | 1,024 elements | 724.2 | 888.1 | 1.23× slower |
| sqrt **NumPy wins** | 1,024 elements | 1,187.6 | 1,453.3 | 1.22× slower |
| logical or **NumPy wins** | 1,024 elements | 1,569.6 | 1,915.7 | 1.22× slower |
| not equal **NumPy wins** | 1,024 elements | 719.4 | 876.7 | 1.22× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 24,300.0 | 29,600.0 | 1.22× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,700.0 | 6,900.0 | 1.21× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,300.0 | 5,200.0 | 1.21× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 24,600.0 | 29,700.0 | 1.21× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 24,650.0 | 29,600.0 | 1.20× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,600.0 | 6,700.0 | 1.20× slower |
| in-place mod **NumPy wins** | 1,024 elements | 9,100.0 | 10,750.0 | 1.18× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,600.0 | 5,400.0 | 1.17× slower |
| Output reuse: sign **NumPy wins** | 512 × 3, float64 | 1,520.0 | 1,780.0 | 1.17× slower |
| around **NumPy wins** | 1,024 elements | 1,605.0 | 1,849.5 | 1.15× slower |
| integer operator.remainder **NumPy wins** | 1,024 elements, int64 | 9,025.0 | 10,385.5 | 1.15× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,700.0 | 5,300.0 | 1.13× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 4,000.0 | 4,500.0 | 1.12× slower |
| integer mod **NumPy wins** | 1,024 elements, int64 | 8,059.5 | 9,040.4 | 1.12× slower |
| integer remainder **NumPy wins** | 1,024 elements, int64 | 8,269.1 | 9,246.8 | 1.12× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 23,700.0 | 26,300.0 | 1.11× slower |
| round **NumPy wins** | 1,024 elements | 1,578.5 | 1,747.2 | 1.11× slower |
| Arguments: add casting unsafe **NumPy wins** | 512 × 3, float64 | 2,860.0 | 3,130.0 | 1.09× slower |
| Output reuse: exp **NumPy wins** | 512 × 3, float64 | 7,475.0 | 8,180.0 | 1.09× slower |
| divide **NumPy wins** | 1,024 elements | 1,039.6 | 1,132.8 | 1.09× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 24,300.0 | 26,400.0 | 1.09× slower |
| Output reuse: arcsin **NumPy wins** | 512 × 3, float64 | 9,915.0 | 10,650.0 | 1.07× slower |
| Output reuse: equal **NumPy wins** | 512 × 3, float64 | 930.0 | 995.0 | 1.07× slower |
| true divide **NumPy wins** | 1,024 elements | 1,043.1 | 1,114.8 | 1.07× slower |
| Output reuse: tan **NumPy wins** | 512 × 3, float64 | 6,420.0 | 6,850.0 | 1.07× slower |
| isnan **NumPy wins** | 1,024 elements | 1,091.0 | 1,159.0 | 1.06× slower |
| Output reuse: cos **NumPy wins** | 512 × 3, float64 | 4,805.0 | 5,100.0 | 1.06× slower |
| 2D exp finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 15,300.0 | 16,200.0 | 1.06× slower |
| logical and **NumPy wins** | 1,024 elements | 1,688.0 | 1,781.2 | 1.06× slower |
| Arguments: clip bounds **NumPy wins** | 512 × 3, float64 | 3,100.0 | 3,270.0 | 1.05× slower |
| 2D mean reduction **NumPy wins** | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,200.0 | 9,700.0 | 1.05× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,800.0 | 4,000.0 | 1.05× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,900.0 | 4,100.0 | 1.05× slower |
| Output reuse: log10 **NumPy wins** | 512 × 3, float64 | 8,460.0 | 8,880.0 | 1.05× slower |
| sqrt out **NumPy wins** | 512 elements | 810.0 | 850.0 | 1.05× slower |
| 2D axis 1 sum **NumPy wins** | 48 × 64 source, float64, reversed | 4,100.0 | 4,300.0 | 1.05× slower |
| Array method: tobytes **NumPy wins** | 1,024 elements | 237.8 | 249.4 | 1.05× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 24,750.0 | 25,950.0 | 1.05× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 19,600.0 | 20,550.0 | 1.05× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,400.0 | 6,700.0 | 1.05× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 3,650.0 | 1.04× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 24,800.0 | 25,850.0 | 1.04× slower |
| 2D cos finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 9,800.0 | 10,200.0 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 96.0 | 99.5 | 1.04× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 13,800.0 | 14,300.0 | 1.04× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 59,100.0 | 61,200.0 | 1.04× slower |
| arcsin **NumPy wins** | 1,024 elements | 7,291.0 | 7,545.5 | 1.03× slower |
| Output reuse: arccos **NumPy wins** | 512 × 3, float64 | 9,465.0 | 9,790.0 | 1.03× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, reversed | 59,400.0 | 61,300.0 | 1.03× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,250.0 | 5,400.0 | 1.03× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, reversed | 19,850.0 | 20,400.0 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 95.5 | 98.0 | 1.03× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,000.0 | 4,100.0 | 1.02× slower |
| Output reuse: arcsinh **NumPy wins** | 512 × 3, float64 | 27,825.0 | 28,505.0 | 1.02× slower |
| random.rand **NumPy wins** | 1,024 elements | 7,380.5 | 7,549.5 | 1.02× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 21,805.0 | 22,300.0 | 1.02× slower |
| Output reuse: log2 **NumPy wins** | 512 × 3, float64 | 13,330.0 | 13,630.0 | 1.02× slower |
| asarray **NumPy wins** | 3 elements | 97.0 | 99.0 | 1.02× slower |
| asarray **NumPy wins** | 1,024 elements | 97.5 | 99.5 | 1.02× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,200.0 | 5,300.0 | 1.02× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,400.0 | 5,500.0 | 1.02× slower |
| sin out **NumPy wins** | 512 elements | 2,870.0 | 2,920.0 | 1.02× slower |
| 2D mean reduction **NumPy wins** | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,500.0 | 9,650.0 | 1.02× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,500.0 | 6,600.0 | 1.02× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.0 | 6,700.0 | 1.02× slower |
| 2D cos finite-domain **NumPy wins** | 48 × 64, float64, reversed | 10,650.0 | 10,800.0 | 1.01× slower |
| 2D exp finite-domain **NumPy wins** | 48 × 64, float64, reversed | 16,000.0 | 16,200.0 | 1.01× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 54.3 | 54.8 | 1.01× slower |
| sum method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 76,020.0 | 76,710.0 | 1.01× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, reversed | 20,400.0 | 20,500.0 | 1.00× slower |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.0 | 6,600.0 | same speed |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 16,900.0 | 16,900.0 | same speed |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 150.0 | same speed |
| Output reuse: logical xor | 512 × 3, float64 | 3,160.0 | 3,130.0 | 1.01× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 26,300.0 | 26,000.0 | 1.01× faster |
| Output reuse: expm1 | 512 × 3, float64 | 9,350.0 | 9,235.0 | 1.01× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 27,950.0 | 27,600.0 | 1.01× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,110.0 | 8,005.0 | 1.01× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,500.0 | 1,480.0 | 1.01× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 76,650.0 | 75,595.0 | 1.01× faster |
| round.decimals | 1,024 elements | 3,986.5 | 3,927.0 | 1.02× faster |
| Output reuse: sinh | 512 × 3, float64 | 12,780.0 | 12,570.0 | 1.02× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,500.0 | 5,400.0 | 1.02× faster |
| Array protocol: len | 1,024 int64 elements | 54.0 | 53.0 | 1.02× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 4,800.0 | 1.02× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,000.0 | 18,600.0 | 1.02× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 28,300.0 | 27,700.0 | 1.02× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,400.0 | 9,200.0 | 1.02× faster |
| arcsinh | 1,024 elements | 20,380.5 | 19,935.0 | 1.02× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,100.0 | 8,900.0 | 1.02× faster |
| less | 1,024 elements | 818.6 | 800.6 | 1.02× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,580.0 | 3,500.0 | 1.02× faster |
| Array method: tobytes | 3 elements | 101.1 | 98.8 | 1.02× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,900.0 | 3,800.0 | 1.03× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 17,350.0 | 16,900.0 | 1.03× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,700.0 | 3,600.0 | 1.03× faster |
| around.decimals | 1,024 elements | 3,972.0 | 3,860.0 | 1.03× faster |
| exp | 1,024 elements | 5,962.5 | 5,790.5 | 1.03× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 19,050.0 | 18,500.0 | 1.03× faster |
| Output reuse: log | 512 × 3, float64 | 7,985.0 | 7,730.0 | 1.03× faster |
| arctan | 1,024 elements | 6,350.5 | 6,147.5 | 1.03× faster |
| log2 | 1,024 elements | 10,182.5 | 9,829.0 | 1.04× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 22,300.0 | 21,500.0 | 1.04× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 16,600.0 | 16,000.0 | 1.04× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 17,600.0 | 16,950.0 | 1.04× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 13,000.0 | 12,500.0 | 1.04× faster |
| floor divide | 1,024 elements | 15,716.0 | 15,092.0 | 1.04× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,750.0 | 1,680.0 | 1.04× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 27,100.0 | 26,000.0 | 1.04× faster |
| Output reuse: power | 512 × 3, float64 | 27,590.0 | 26,470.0 | 1.04× faster |
| log10 | 1,024 elements | 6,490.5 | 6,222.0 | 1.04× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 20,230.0 | 19,370.0 | 1.04× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,300.0 | 2,200.0 | 1.05× faster |
| sinh | 1,024 elements | 9,019.5 | 8,618.0 | 1.05× faster |
| pow | 1,024 elements | 18,323.0 | 17,484.0 | 1.05× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 10,600.0 | 10,100.0 | 1.05× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 16,800.0 | 16,000.0 | 1.05× faster |
| power | 1,024 elements | 18,386.0 | 17,482.5 | 1.05× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 17,800.0 | 16,900.0 | 1.05× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 3,700.0 | 1.05× faster |
| log1p | 1,024 elements | 8,110.0 | 7,692.0 | 1.05× faster |
| Output reuse: sin | 512 × 3, float64 | 4,930.0 | 4,675.0 | 1.05× faster |
| expm1 | 1,024 elements | 6,815.5 | 6,443.0 | 1.06× faster |
| arctan2 | 1,024 elements | 14,050.0 | 13,264.0 | 1.06× faster |
| Output reuse: floor divide | 512 × 3, float64 | 24,145.0 | 22,710.0 | 1.06× faster |
| Output reuse: less | 512 × 3, float64 | 950.0 | 890.0 | 1.07× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 19,900.0 | 18,600.0 | 1.07× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| integer negative | 1,024 elements, int64 | 725.1 | 676.3 | 1.07× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 7,400.0 | 6,900.0 | 1.07× faster |
| arccos | 1,024 elements | 6,676.7 | 6,210.2 | 1.08× faster |
| Output reuse: not equal | 512 × 3, float64 | 940.0 | 870.0 | 1.08× faster |
| logical not | 1,024 elements | 1,222.9 | 1,129.9 | 1.08× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 83,150.0 | 76,645.0 | 1.08× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,525.0 | 17,070.0 | 1.09× faster |
| log | 1,024 elements | 6,224.0 | 5,724.5 | 1.09× faster |
| Array method: tolist | 3 elements | 138.2 | 127.0 | 1.09× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 83,425.0 | 76,565.0 | 1.09× faster |
| greater | 1,024 elements | 769.7 | 705.0 | 1.09× faster |
| Output reuse: greater | 512 × 3, float64 | 950.0 | 870.0 | 1.09× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 23,500.0 | 21,500.0 | 1.09× faster |
| tan | 1,024 elements | 6,384.8 | 5,836.9 | 1.09× faster |
| ptp | 1,024 elements | 3,067.5 | 2,796.0 | 1.10× faster |
| cos | 1,024 elements | 4,324.7 | 3,931.8 | 1.10× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 23,400.0 | 21,250.0 | 1.10× faster |
| integer equal | 1,024 elements, int64 | 742.6 | 674.2 | 1.10× faster |
| hypot | 1,024 elements | 5,747.1 | 5,204.9 | 1.10× faster |
| Output reuse: log1p | 512 × 3, float64 | 11,385.0 | 10,300.0 | 1.11× faster |
| divmod | 1,024 elements | 14,787.0 | 13,359.0 | 1.11× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 23,700.0 | 21,400.0 | 1.11× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 7,500.0 | 6,750.0 | 1.11× faster |
| Output reuse: hypot | 512 × 3, float64 | 7,535.0 | 6,760.0 | 1.11× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 23,800.0 | 21,300.0 | 1.12× faster |
| Array protocol: reversed | 3 int64 elements | 340.0 | 303.6 | 1.12× faster |
| operator.divmod | 1,024 elements | 9,405.6 | 8,383.7 | 1.12× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 23,900.0 | 21,300.0 | 1.12× faster |
| bincount | 1,024 elements | 1,576.0 | 1,403.0 | 1.12× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| greater equal | 1,024 elements | 721.0 | 637.3 | 1.13× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 1,500.0 | 1.13× faster |
| interp | 1,024 elements | 8,316.5 | 7,329.5 | 1.13× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 89,637.5 | 78,726.5 | 1.14× faster |
| integer divmod | 1,024 elements, int64 | 9,316.7 | 8,173.6 | 1.14× faster |
| integer greater equal | 1,024 elements, int64 | 805.9 | 706.4 | 1.14× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| Arguments: array copy | 512 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| Arguments: asarray copy | 512 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| integer operator.negative | 1,024 elements, int64 | 720.8 | 629.3 | 1.15× faster |
| sin | 1,024 elements | 4,351.1 | 3,797.6 | 1.15× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 76,835.0 | 66,817.0 | 1.15× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 24,200.0 | 20,900.0 | 1.16× faster |
| vecdot | 1,024 elements | 929.5 | 802.5 | 1.16× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 3,700.0 | 1.16× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,200.0 | 3,600.0 | 1.17× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,050.0 | 900.0 | 1.17× faster |
| integer not equal | 1,024 elements, int64 | 784.8 | 672.3 | 1.17× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 24,300.0 | 20,800.0 | 1.17× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,800.0 | 10,100.0 | 1.17× faster |
| Output reuse: greater equal | 512 × 3, float64 | 900.0 | 770.0 | 1.17× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 24,300.0 | 20,700.0 | 1.17× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,700.0 | 4,000.0 | 1.18× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 55,534.5 | 47,117.5 | 1.18× faster |
| Array method: tolist | 1,024 elements | 17,323.0 | 14,694.0 | 1.18× faster |
| isinf | 1,024 elements | 1,168.0 | 989.0 | 1.18× faster |
| left shift | 1,024 elements | 1,620.6 | 1,371.5 | 1.18× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 1,100.0 | 1.18× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 1,100.0 | 1.18× faster |
| integer greater | 1,024 elements, int64 | 799.4 | 675.2 | 1.18× faster |
| Output reuse: less equal | 512 × 3, float64 | 940.0 | 790.0 | 1.19× faster |
| integer less equal | 1,024 elements, int64 | 805.7 | 675.6 | 1.19× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 68,902.0 | 57,730.5 | 1.19× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,800.0 | 4,000.0 | 1.20× faster |
| sign | 1,024 elements | 1,563.5 | 1,302.4 | 1.20× faster |
| integer less | 1,024 elements, int64 | 808.8 | 672.9 | 1.20× faster |
| right shift | 1,024 elements | 1,977.8 | 1,644.2 | 1.20× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,700.0 | 3,900.0 | 1.21× faster |
| operator.right shift | 1,024 elements | 2,033.7 | 1,687.4 | 1.21× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,700.0 | 5,500.0 | 1.22× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| isfinite | 1,024 elements | 1,089.0 | 890.0 | 1.22× faster |
| less equal | 1,024 elements | 772.3 | 630.4 | 1.23× faster |
| Array method: transpose | 1,024 elements | 244.0 | 199.0 | 1.23× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,150.0 | 18,000.0 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 25,750.0 | 20,900.0 | 1.23× faster |
| random.uniform | 1,024 elements | 9,425.5 | 7,639.0 | 1.23× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,200.0 | 4,200.0 | 1.24× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,950.0 | 4,800.0 | 1.24× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,300.0 | 7,500.0 | 1.24× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 6,200.0 | 5,000.0 | 1.24× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 24,500.0 | 19,750.0 | 1.24× faster |
| copysign | 1,024 elements | 2,729.0 | 2,197.5 | 1.24× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,850.0 | 5,500.0 | 1.25× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 6,000.0 | 4,800.0 | 1.25× faster |
| Array method: tolist.rows | 3 × 3 float64 | 210.5 | 168.0 | 1.25× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 25,050.0 | 19,950.0 | 1.26× faster |
| integer operator.not equal | 1,024 elements, int64 | 828.5 | 659.1 | 1.26× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,400.0 | 3,500.0 | 1.26× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,300.0 | 4,200.0 | 1.26× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,600.0 | 7,600.0 | 1.26× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 15,455.0 | 12,230.0 | 1.26× faster |
| vector norm: ord=3, axis=0 | 512 elements | 15,510.0 | 12,270.0 | 1.26× faster |
| operator.left shift | 1,024 elements | 1,718.1 | 1,347.2 | 1.28× faster |
| Output reuse: argmin | 512 × 3, float64 | 6,150.0 | 4,815.0 | 1.28× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,530.0 | 5,110.0 | 1.28× faster |
| Array method: transpose | 3 elements | 248.0 | 193.5 | 1.28× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,465.0 | 1,140.0 | 1.29× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 3,500.0 | 1.29× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 24,650.0 | 19,150.0 | 1.29× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,470.0 | 1,140.0 | 1.29× faster |
| clip | 1,024 elements | 2,815.5 | 2,180.1 | 1.29× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 6,200.0 | 4,800.0 | 1.29× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 23,350.0 | 18,000.0 | 1.30× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,800.0 | 7,550.0 | 1.30× faster |
| integer operator.equal | 1,024 elements, int64 | 853.2 | 655.6 | 1.30× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 25,250.0 | 19,400.0 | 1.30× faster |
| Arguments: bincount weights | 512 elements | 1,120.0 | 860.0 | 1.30× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 9,900.0 | 7,600.0 | 1.30× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,300.0 | 3,300.0 | 1.30× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 172.5 | 132.0 | 1.31× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 25,100.0 | 19,200.0 | 1.31× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,300.0 | 7,100.0 | 1.31× faster |
| amax | 1,024 elements | 1,688.7 | 1,287.5 | 1.31× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 32,035.0 | 24,325.0 | 1.32× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,900.0 | 2,200.0 | 1.32× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 9,500.0 | 7,200.0 | 1.32× faster |
| integer operator.less | 1,024 elements, int64 | 863.8 | 654.3 | 1.32× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,800.0 | 2,100.0 | 1.33× faster |
| amin | 1,024 elements | 1,700.3 | 1,273.7 | 1.33× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,200.0 | 7,600.0 | 1.34× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,700.0 | 3,500.0 | 1.34× faster |
| Output reuse: invert | 512 × 3, int64 | 1,210.0 | 900.0 | 1.34× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,900.0 | 2,900.0 | 1.34× faster |
| integer operator.greater | 1,024 elements, int64 | 899.5 | 655.4 | 1.37× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| in-place floor divide | 1,024 elements | 2,200.0 | 1,600.0 | 1.38× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,650.0 | 7,000.0 | 1.38× faster |
| integer operator.greater equal | 1,024 elements, int64 | 904.4 | 655.9 | 1.38× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,700.0 | 3,400.0 | 1.38× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,700.0 | 3,400.0 | 1.38× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,500.0 | 4,700.0 | 1.38× faster |
| integer operator.less equal | 1,024 elements, int64 | 907.5 | 655.0 | 1.39× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,000.0 | 3,600.0 | 1.39× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,000.0 | 3,600.0 | 1.39× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 20,000.0 | 14,400.0 | 1.39× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,600.0 | 3,300.0 | 1.39× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,270.0 | 910.0 | 1.40× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,700.0 | 4,800.0 | 1.40× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,100.0 | 3,650.0 | 1.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,100.0 | 1,500.0 | 1.40× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 910.0 | 650.0 | 1.40× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,220.0 | 870.0 | 1.40× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 4,000.0 | 2,850.0 | 1.40× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,400.0 | 4,560.0 | 1.40× faster |
| linspace: array endpoints, axis=1 | 512 samples | 26,585.0 | 18,920.0 | 1.41× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,200.0 | 3,700.0 | 1.41× faster |
| Array method: reshape | 1,024 elements | 219.2 | 155.9 | 1.41× faster |
| float64 | scalar 3 | 131.5 | 93.5 | 1.41× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,935.0 | 4,210.0 | 1.41× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,800.0 | 3,400.0 | 1.41× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 4,100.0 | 2,900.0 | 1.41× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,780.0 | 4,790.0 | 1.42× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 20,400.0 | 14,400.0 | 1.42× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,440.0 | 1,015.0 | 1.42× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 5,250.0 | 3,700.0 | 1.42× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,620.0 | 1,140.0 | 1.42× faster |
| float64 | scalar 1,024 | 135.5 | 95.0 | 1.43× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 550.0 | 385.0 | 1.43× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,300.0 | 3,700.0 | 1.43× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,600.0 | 13,650.0 | 1.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,300.0 | 1,600.0 | 1.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,300.0 | 1,600.0 | 1.44× faster |
| iterable | 1,024 elements | 133.0 | 92.5 | 1.44× faster |
| count nonzero | 1,024 elements | 1,075.5 | 746.5 | 1.44× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 22,150.0 | 15,300.0 | 1.45× faster |
| iterable | 3 elements | 134.0 | 92.5 | 1.45× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,300.0 | 3,650.0 | 1.45× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,485.0 | 1,710.0 | 1.45× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 21,800.0 | 14,900.0 | 1.46× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 49,800.0 | 33,850.0 | 1.47× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,500.0 | 4,400.0 | 1.48× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,940.0 | 1,990.0 | 1.48× faster |
| frombuffer.writable | 1,024 elements | 248.0 | 167.5 | 1.48× faster |
| Arguments: fromiter count | 8 Python integers | 770.0 | 520.0 | 1.48× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,680.0 | 3,160.0 | 1.48× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,600.0 | 3,100.0 | 1.48× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 7,150.0 | 4,800.0 | 1.49× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 22,800.0 | 15,300.0 | 1.49× faster |
| signbit | 1,024 elements | 1,101.0 | 738.0 | 1.49× faster |
| integer minimum | 1,024 elements, int64 | 854.3 | 570.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,900.0 | 2,600.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 4,500.0 | 3,000.0 | 1.50× faster |
| random.seed | seed value | 1,396.0 | 926.5 | 1.51× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,800.0 | 4,500.0 | 1.51× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,700.0 | 3,100.0 | 1.52× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 3,100.0 | 1.52× faster |
| integer floor divide | 1,024 elements, int64 | 8,669.7 | 5,710.2 | 1.52× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 3,550.0 | 1.52× faster |
| fromiter | 1,024 elements | 18,190.0 | 11,923.0 | 1.53× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,950.0 | 1,930.0 | 1.53× faster |
| pow | 3 elements | 494.4 | 323.1 | 1.53× faster |
| Arguments: fromiter count | 512 Python integers | 9,095.0 | 5,940.0 | 1.53× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 3,200.0 | 1.53× faster |
| operator.floordiv | 1,024 elements | 9,215.5 | 6,012.9 | 1.53× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,600.0 | 3,000.0 | 1.53× faster |
| integer maximum | 1,024 elements, int64 | 827.9 | 538.0 | 1.54× faster |
| Output reuse: divide | 512 × 3, float64 | 1,470.0 | 950.0 | 1.55× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 3,100.0 | 1.55× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,350.0 | 870.0 | 1.55× faster |
| power | 3 elements | 495.8 | 319.0 | 1.55× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 7,000.0 | 4,500.0 | 1.56× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 22,600.0 | 14,500.0 | 1.56× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,400.0 | 4,100.0 | 1.56× faster |
| Output reuse: sinh | 8 × 3, float64 | 640.0 | 410.0 | 1.56× faster |
| Array method: prod | 1,024 elements | 1,844.5 | 1,179.5 | 1.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 6,100.0 | 3,900.0 | 1.56× faster |
| Output reuse: arcsin | 8 × 3, float64 | 610.0 | 390.0 | 1.56× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 5,650.0 | 3,600.0 | 1.57× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,400.0 | 2,800.0 | 1.57× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,770.0 | 1,120.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,900.0 | 3,100.0 | 1.58× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 25,300.0 | 16,000.0 | 1.58× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,700.0 | 3,600.0 | 1.58× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 4,300.0 | 2,700.0 | 1.59× faster |
| Arguments: transpose axes | 8 × 3, float64 | 510.0 | 320.0 | 1.59× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 452.0 | 283.2 | 1.60× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 4,000.0 | 2,500.0 | 1.60× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 28,200.0 | 17,600.0 | 1.60× faster |
| Array method: reshape | 3 elements | 219.4 | 136.8 | 1.60× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,850.0 | 2,400.0 | 1.60× faster |
| Arguments: argsort descending | 512 × 3, float64 | 11,940.0 | 7,440.0 | 1.60× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,500.0 | 2,800.0 | 1.61× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,500.0 | 2,800.0 | 1.61× faster |
| bitwise xor | 1,024 elements | 1,103.6 | 686.2 | 1.61× faster |
| Output reuse: log2 | 8 × 3, float64 | 660.0 | 410.0 | 1.61× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,610.0 | 1,620.0 | 1.61× faster |
| bitwise not | 1,024 elements | 1,038.0 | 643.2 | 1.61× faster |
| square | 1,024 elements | 849.5 | 526.0 | 1.62× faster |
| frombuffer.writable | 3 elements | 248.0 | 153.5 | 1.62× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 24,400.0 | 15,100.0 | 1.62× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 24,600.0 | 15,200.0 | 1.62× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 2,900.0 | 1.62× faster |
| atleast 1d | 1,024 elements | 316.5 | 195.0 | 1.62× faster |
| atleast 1d | 3 elements | 316.0 | 194.5 | 1.62× faster |
| invert | 1,024 elements | 1,045.1 | 642.3 | 1.63× faster |
| Output reuse: square | 512 × 3, float64 | 830.0 | 510.0 | 1.63× faster |
| bitwise invert | 1,024 elements | 1,043.9 | 641.1 | 1.63× faster |
| add | 3 elements | 430.7 | 264.5 | 1.63× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,700.0 | 3,500.0 | 1.63× faster |
| Output reuse: log10 | 8 × 3, float64 | 570.0 | 350.0 | 1.63× faster |
| Array method: ravel | 1,024 elements | 153.0 | 93.8 | 1.63× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 28,550.0 | 17,500.0 | 1.63× faster |
| Output reuse: log1p | 8 × 3, float64 | 620.0 | 380.0 | 1.63× faster |
| Array method: ravel | 3 elements | 153.1 | 93.7 | 1.63× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,800.0 | 1,100.0 | 1.64× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,260.0 | 770.0 | 1.64× faster |
| Output reuse: expm1 | 8 × 3, float64 | 590.0 | 360.0 | 1.64× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 25,000.0 | 15,250.0 | 1.64× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 28,700.0 | 17,500.0 | 1.64× faster |
| multiply | 3 elements | 427.4 | 260.5 | 1.64× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,675.0 | 1,020.0 | 1.64× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 29,100.0 | 17,700.0 | 1.64× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,100.0 | 3,100.0 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 3,100.0 | 1.65× faster |
| subtract | 3 elements | 427.2 | 259.6 | 1.65× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,950.0 | 2,400.0 | 1.65× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,600.0 | 3,400.0 | 1.65× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,950.0 | 3,000.0 | 1.65× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 3,150.0 | 1.65× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,300.0 | 2,600.0 | 1.65× faster |
| remainder | 3 elements | 470.8 | 284.2 | 1.66× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 21,050.0 | 12,700.0 | 1.66× faster |
| bitwise and | 1,024 elements | 1,146.4 | 688.7 | 1.66× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,000.0 | 3,000.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 300.0 | 1.67× faster |
| in-place left shift | 1,024 elements | 1,500.0 | 900.0 | 1.67× faster |
| Output reuse: copysign | 512 × 3, float64 | 4,020.0 | 2,410.0 | 1.67× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 29,200.0 | 17,500.0 | 1.67× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 24,450.0 | 14,650.0 | 1.67× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 21,200.0 | 12,700.0 | 1.67× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,300.0 | 12,150.0 | 1.67× faster |
| arange | 1,024 elements | 833.1 | 498.4 | 1.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 6,200.0 | 3,700.0 | 1.68× faster |
| Output reuse: log | 8 × 3, float64 | 570.0 | 340.0 | 1.68× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,231.9 | 2,524.0 | 1.68× faster |
| flip | 1,024 elements | 488.0 | 291.0 | 1.68× faster |
| flip | 3 elements | 490.5 | 292.0 | 1.68× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,550.0 | 3,300.0 | 1.68× faster |
| Output reuse: exp | 8 × 3, float64 | 555.0 | 330.0 | 1.68× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 24,750.0 | 14,700.0 | 1.68× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,550.0 | 2,700.0 | 1.69× faster |
| Output reuse: negative | 512 × 3, float64 | 750.0 | 445.0 | 1.69× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,100.0 | 4,800.0 | 1.69× faster |
| frombuffer | 1,024 elements | 251.5 | 149.0 | 1.69× faster |
| frombuffer | 3 elements | 247.5 | 146.5 | 1.69× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 2,900.0 | 1.69× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 2,600.0 | 1.69× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,800.0 | 4,600.0 | 1.70× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,900.0 | 2,300.0 | 1.70× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 25,100.0 | 14,800.0 | 1.70× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,400.0 | 12,600.0 | 1.70× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 29,900.0 | 17,600.0 | 1.70× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 21,250.0 | 12,500.0 | 1.70× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,000.0 | 1.70× faster |
| mod | 3 elements | 482.9 | 283.9 | 1.70× faster |
| Output reuse: logical not | 8 × 3, float64 | 460.0 | 270.0 | 1.70× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,800.0 | 3,400.0 | 1.71× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,153.8 | 674.5 | 1.71× faster |
| fromiter | 3 elements | 625.5 | 363.5 | 1.72× faster |
| diagonal | 1 × 3 | 707.5 | 411.0 | 1.72× faster |
| negative | 1,024 elements | 680.0 | 393.9 | 1.73× faster |
| linalg.norm | 1,024 elements | 1,505.4 | 872.0 | 1.73× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 1,100.0 | 1.73× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,900.0 | 1,100.0 | 1.73× faster |
| Array protocol: pickle | 1,024 int64 elements | 7,047.2 | 4,075.0 | 1.73× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,400.0 | 3,700.0 | 1.73× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 24,200.0 | 13,900.0 | 1.74× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 3,100.0 | 1.74× faster |
| diagonal | 32 × 32 | 716.0 | 410.0 | 1.75× faster |
| integer operator.invert | 1,024 elements, int64 | 1,099.8 | 628.5 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,550.0 | 2,600.0 | 1.75× faster |
| var | 1,024 elements | 11,017.0 | 6,290.0 | 1.75× faster |
| integer absolute | 1,024 elements, int64 | 1,053.4 | 601.3 | 1.75× faster |
| nvarray | 3 elements | 193.5 | 110.3 | 1.75× faster |
| vector norm: ord=2, axis=0 | 512 elements | 3,295.0 | 1,870.0 | 1.76× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,350.0 | 1,900.0 | 1.76× faster |
| unique | 1,024 elements | 13,944.5 | 7,903.9 | 1.76× faster |
| Arguments: take clip | 8 × 3, float64 | 1,200.0 | 680.0 | 1.76× faster |
| Output reuse: arctan | 8 × 3, float64 | 600.0 | 340.0 | 1.76× faster |
| Output reuse: stack | 512 × 3, float64 | 7,500.0 | 4,250.0 | 1.76× faster |
| Arguments: transpose axes | 512 × 3, float64 | 530.0 | 300.0 | 1.77× faster |
| random.randint | 1,024 elements | 12,492.0 | 7,049.0 | 1.77× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,900.0 | 2,200.0 | 1.77× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,500.0 | 3,100.0 | 1.77× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,150.0 | 2,900.0 | 1.78× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| where(condition): 1d | 8 elements | 480.0 | 270.0 | 1.78× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 4,100.0 | 2,300.0 | 1.78× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 590.0 | 330.0 | 1.79× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,900.0 | 1.79× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 1,900.0 | 1.79× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 9,850.0 | 5,500.0 | 1.79× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,200.0 | 670.0 | 1.79× faster |
| Arguments: empty like shape | 8 × 3, float64 | 430.0 | 240.0 | 1.79× faster |
| integer true divide | 1,024 elements, int64 | 2,614.9 | 1,458.9 | 1.79× faster |
| Output reuse: arccos | 8 × 3, float64 | 610.0 | 340.0 | 1.79× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,750.0 | 3,200.0 | 1.80× faster |
| integer divide | 1,024 elements, int64 | 2,640.3 | 1,467.6 | 1.80× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 900.0 | 500.0 | 1.80× faster |
| Output reuse: square | 8 × 3, float64 | 450.0 | 250.0 | 1.80× faster |
| array equal | 1,024 elements | 2,308.5 | 1,282.0 | 1.80× faster |
| empty | 3 elements | 189.3 | 105.1 | 1.80× faster |
| Array protocol: unpickle | 3 int64 elements | 3,711.3 | 2,055.6 | 1.81× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 29,260.0 | 16,205.0 | 1.81× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,385.0 | 1,320.0 | 1.81× faster |
| Output reuse: degrees | 8 × 3, float64 | 470.0 | 260.0 | 1.81× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,800.0 | 2,100.0 | 1.81× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,800.0 | 2,100.0 | 1.81× faster |
| floor divide | 3 elements | 476.6 | 263.3 | 1.81× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,050.0 | 5,550.0 | 1.81× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,900.0 | 1,600.0 | 1.81× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 7,250.0 | 4,000.0 | 1.81× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,900.0 | 3,250.0 | 1.82× faster |
| Output reuse: power | 8 × 3, float64 | 1,180.0 | 650.0 | 1.82× faster |
| copysign | 3 elements | 450.5 | 248.0 | 1.82× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 2,000.0 | 1,100.0 | 1.82× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,000.0 | 1,100.0 | 1.82× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 800.0 | 440.0 | 1.82× faster |
| Arguments: empty like shape | 512 × 3, float64 | 510.0 | 280.0 | 1.82× faster |
| Output reuse: abs | 512 × 3, float64 | 820.0 | 450.0 | 1.82× faster |
| squeeze | 1 × 3 | 385.5 | 211.5 | 1.82× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 6,750.0 | 3,700.0 | 1.82× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,200.0 | 2,300.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 6,400.0 | 3,500.0 | 1.83× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 30,005.0 | 16,390.0 | 1.83× faster |
| multiply | 1,024 elements | 806.5 | 440.3 | 1.83× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,850.0 | 2,100.0 | 1.83× faster |
| integer abs | 1,024 elements, int64 | 1,081.6 | 589.0 | 1.84× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 10,100.0 | 5,500.0 | 1.84× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 2,500.0 | 1.84× faster |
| interp.periodic | 1,024 elements | 51,278.0 | 27,837.5 | 1.84× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,900.0 | 1.84× faster |
| zeros | 3 elements | 197.7 | 107.3 | 1.84× faster |
| normalize | 1,024 elements | 3,065.3 | 1,663.1 | 1.84× faster |
| trunc | 3 elements | 437.0 | 237.0 | 1.84× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,100.0 | 3,300.0 | 1.85× faster |
| add | 1,024 elements | 811.6 | 439.0 | 1.85× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 2,000.0 | 1.85× faster |
| divide | 3 elements | 417.4 | 225.4 | 1.85× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 760.0 | 410.0 | 1.85× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,200.0 | 5,500.0 | 1.85× faster |
| subtract | 1,024 elements | 796.7 | 429.5 | 1.85× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,900.0 | 2,100.0 | 1.86× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 6,500.0 | 3,500.0 | 1.86× faster |
| in-place power | 1,024 elements | 1,300.0 | 700.0 | 1.86× faster |
| square | 3 elements | 451.5 | 243.0 | 1.86× faster |
| ndim | 1,024 elements | 219.5 | 118.0 | 1.86× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,400.0 | 2,900.0 | 1.86× faster |
| true divide | 3 elements | 417.2 | 223.8 | 1.86× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,800.0 | 1,500.0 | 1.87× faster |
| Output reuse: tan | 8 × 3, float64 | 560.0 | 300.0 | 1.87× faster |
| Output reuse: isposinf | 512 × 3, float64 | 3,120.0 | 1,670.0 | 1.87× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,800.0 | 3,100.0 | 1.87× faster |
| ndim | 3 elements | 219.0 | 117.0 | 1.87× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| Output reuse: trunc | 8 × 3, float64 | 450.0 | 240.0 | 1.88× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,600.0 | 2,450.0 | 1.88× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 810.0 | 430.0 | 1.88× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 490.0 | 260.0 | 1.88× faster |
| Arguments: sort descending | 512 × 3, float64 | 13,150.0 | 6,970.0 | 1.89× faster |
| abs | 1,024 elements | 736.1 | 389.8 | 1.89× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 900.0 | 1.89× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,700.0 | 900.0 | 1.89× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,119.5 | 590.5 | 1.90× faster |
| fmax | 3 elements | 490.5 | 258.5 | 1.90× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| where(condition): 2d | 8 × 2 | 800.0 | 420.0 | 1.90× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 3,050.0 | 1,600.0 | 1.91× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,100.0 | 1,100.0 | 1.91× faster |
| sin out | 8 elements | 420.0 | 220.0 | 1.91× faster |
| bitwise or | 1,024 elements | 1,068.9 | 558.7 | 1.91× faster |
| absolute | 1,024 elements | 756.5 | 394.6 | 1.92× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 7,100.0 | 3,700.0 | 1.92× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,800.0 | 2,500.0 | 1.92× faster |
| fmin | 3 elements | 488.5 | 254.0 | 1.92× faster |
| empty like | 3 elements | 348.5 | 181.0 | 1.93× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 5,200.0 | 2,700.0 | 1.93× faster |
| Output reuse: cos | 8 × 3, float64 | 520.0 | 270.0 | 1.93× faster |
| integer pow | 1,024 elements, int64 | 2,182.8 | 1,131.0 | 1.93× faster |
| isscalar | 3 elements | 626.5 | 324.0 | 1.93× faster |
| integer power | 1,024 elements, int64 | 2,188.4 | 1,131.7 | 1.93× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 6,200.0 | 3,200.0 | 1.94× faster |
| Output reuse: remainder | 512 × 3, float64 | 23,610.0 | 12,165.0 | 1.94× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,750.0 | 900.0 | 1.94× faster |
| operator.xor | 1,024 elements | 1,377.8 | 708.5 | 1.94× faster |
| remainder | 1,024 elements | 15,054.0 | 7,740.5 | 1.94× faster |
| size | 1,024 elements | 266.5 | 137.0 | 1.95× faster |
| Output reuse: take | 8 × 3, float64 | 1,790.0 | 920.0 | 1.95× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,650.0 | 2,900.0 | 1.95× faster |
| arcsinh | 3 elements | 498.0 | 255.5 | 1.95× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,950.0 | 1,000.0 | 1.95× faster |
| concatenate | 3 elements | 822.0 | 421.0 | 1.95× faster |
| zeros | 1,024 elements | 371.0 | 189.9 | 1.95× faster |
| Output reuse: floor | 8 × 3, float64 | 450.0 | 230.0 | 1.96× faster |
| Output reuse: ceil | 8 × 3, float64 | 450.0 | 230.0 | 1.96× faster |
| Output reuse: radians | 8 × 3, float64 | 470.0 | 240.0 | 1.96× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,800.0 | 2,450.0 | 1.96× faster |
| size | 3 elements | 268.5 | 137.0 | 1.96× faster |
| mod | 1,024 elements | 15,183.5 | 7,736.1 | 1.96× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,750.0 | 1,400.0 | 1.96× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,700.0 | 2,900.0 | 1.97× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,140.0 | 580.0 | 1.97× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 29,540.0 | 15,010.0 | 1.97× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,950.0 | 2,000.0 | 1.97× faster |
| var | 3 elements | 9,330.0 | 4,697.5 | 1.99× faster |
| isscalar | 1,024 elements | 645.5 | 324.0 | 1.99× faster |
| expm1 | 3 elements | 460.0 | 230.5 | 2.00× faster |
| integer multiply | 1,024 elements, int64 | 1,055.5 | 528.8 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,800.0 | 900.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,800.0 | 900.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,400.0 | 2,200.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,200.0 | 3,600.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,600.0 | 3,300.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 750.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 900.0 | 450.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| in-place mod | 3 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place right shift | 1,024 elements | 2,000.0 | 1,000.0 | 2.00× faster |
| Output reuse: sin | 8 × 3, float64 | 520.0 | 260.0 | 2.00× faster |
| Output reuse: rint | 8 × 3, float64 | 440.0 | 220.0 | 2.00× faster |
| Output reuse: sign | 8 × 3, float64 | 460.0 | 230.0 | 2.00× faster |
| array | 3 elements | 380.2 | 189.9 | 2.00× faster |
| 3D vector addition | pre-existing rows | 483.3 | 241.1 | 2.00× faster |
| 3D vector component-wise multiplication | pre-existing rows | 488.4 | 242.9 | 2.01× faster |
| integer operator.true divide | 1,024 elements, int64 | 3,327.3 | 1,651.7 | 2.01× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,360.0 | 675.0 | 2.01× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 34,805.0 | 17,260.0 | 2.02× faster |
| sinh | 3 elements | 444.0 | 220.0 | 2.02× faster |
| nvarray | 1,024 elements | 338.8 | 167.4 | 2.02× faster |
| 2D vector addition | pre-existing rows | 480.6 | 237.4 | 2.02× faster |
| 3D vector subtraction | pre-existing rows | 494.8 | 244.3 | 2.03× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 7,100.0 | 3,500.0 | 2.03× faster |
| fmin.different | 3 elements | 421.0 | 207.5 | 2.03× faster |
| arctan | 3 elements | 434.5 | 214.0 | 2.03× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,500.0 | 3,200.0 | 2.03× faster |
| Arguments: bincount weights | 8 elements | 590.0 | 290.0 | 2.03× faster |
| atleast 2d | 3 elements | 585.5 | 287.5 | 2.04× faster |
| 2D vector subtraction | pre-existing rows | 490.5 | 240.6 | 2.04× faster |
| atleast 2d | 1,024 elements | 586.5 | 287.5 | 2.04× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,750.0 | 3,300.0 | 2.05× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,320.0 | 2,600.0 | 2.05× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 4,300.0 | 2,100.0 | 2.05× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 4,300.0 | 2,100.0 | 2.05× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,100.0 | 2,000.0 | 2.05× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 4,100.0 | 2,000.0 | 2.05× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,100.0 | 2,000.0 | 2.05× faster |
| log2 | 3 elements | 471.5 | 229.5 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,400.0 | 3,600.0 | 2.06× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,400.0 | 3,600.0 | 2.06× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,000.0 | 3,400.0 | 2.06× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,700.0 | 2.06× faster |
| integer operator.power | 1,024 elements, int64 | 2,314.6 | 1,123.8 | 2.06× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,800.0 | 3,300.0 | 2.06× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,730.0 | 2,780.0 | 2.06× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 20,000.0 | 9,700.0 | 2.06× faster |
| arcsin | 3 elements | 464.0 | 225.0 | 2.06× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,600.0 | 2.06× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,650.0 | 800.0 | 2.06× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,750.0 | 2,300.0 | 2.07× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,935.0 | 1,900.0 | 2.07× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,450.0 | 700.0 | 2.07× faster |
| exp | 3 elements | 464.0 | 224.0 | 2.07× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,050.0 | 3,400.0 | 2.07× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 4,150.0 | 2,000.0 | 2.08× faster |
| Output reuse: add | 512 × 3, float64 | 1,080.0 | 520.0 | 2.08× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 520.0 | 250.0 | 2.08× faster |
| empty | 1,024 elements | 238.9 | 114.8 | 2.08× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,700.0 | 3,700.0 | 2.08× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,152.0 | 551.3 | 2.09× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 2,200.0 | 2.09× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,700.0 | 3,200.0 | 2.09× faster |
| Array method: copy | 3 elements | 278.5 | 133.0 | 2.09× faster |
| Array protocol: pickle | 3 int64 elements | 5,884.4 | 2,809.2 | 2.09× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,200.0 | 2,000.0 | 2.10× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 6,300.0 | 3,000.0 | 2.10× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,050.0 | 500.0 | 2.10× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 4,000.0 | 1,900.0 | 2.11× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,600.0 | 760.0 | 2.11× faster |
| log | 3 elements | 460.0 | 218.5 | 2.11× faster |
| bincount | 3 elements | 436.0 | 207.0 | 2.11× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 20,450.0 | 9,700.0 | 2.11× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 900.0 | 2.11× faster |
| Output reuse: left shift | 8 × 3, int64 | 760.0 | 360.0 | 2.11× faster |
| logical xor | 3 elements | 434.3 | 205.4 | 2.11× faster |
| 2D vector component-wise multiplication | pre-existing rows | 503.2 | 237.8 | 2.12× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,700.0 | 2.12× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1,040.0 | 490.0 | 2.12× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| degrees | 3 elements | 406.0 | 190.7 | 2.13× faster |
| squeeze | 1 × 16 × 64 | 386.5 | 181.5 | 2.13× faster |
| radians | 3 elements | 388.7 | 182.5 | 2.13× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 750.0 | 2.13× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,050.0 | 3,300.0 | 2.14× faster |
| less | 3 elements | 455.0 | 212.9 | 2.14× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 28,500.0 | 13,300.0 | 2.14× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,500.0 | 700.0 | 2.14× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,500.0 | 700.0 | 2.14× faster |
| in-place bitwise and | 1,024 elements | 1,500.0 | 700.0 | 2.14× faster |
| in-place bitwise xor | 1,024 elements | 1,500.0 | 700.0 | 2.14× faster |
| log10 | 3 elements | 463.0 | 215.5 | 2.15× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 650.0 | 2.15× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,400.0 | 650.0 | 2.15× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 20,700.0 | 9,600.0 | 2.16× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,900.0 | 3,200.0 | 2.16× faster |
| Arguments: stack dtype | 512 × 3, float64 | 4,960.0 | 2,300.0 | 2.16× faster |
| prod | 1,024 elements | 2,696.5 | 1,245.5 | 2.16× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,500.0 | 3,000.0 | 2.17× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 20,600.0 | 9,500.0 | 2.17× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 28,850.0 | 13,300.0 | 2.17× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 28,750.0 | 13,250.0 | 2.17× faster |
| Array method: flatten | 3 elements | 283.5 | 130.6 | 2.17× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,070.0 | 490.0 | 2.18× faster |
| integer floor divide | 3 elements, int64 | 451.3 | 206.4 | 2.19× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,500.0 | 1,600.0 | 2.19× faster |
| array equiv | 1,024 elements | 3,100.5 | 1,416.5 | 2.19× faster |
| rad2deg | 3 elements | 417.5 | 190.6 | 2.19× faster |
| integer remainder | 3 elements, int64 | 447.7 | 203.6 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,650.0 | 750.0 | 2.20× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 2,000.0 | 2.20× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 2,000.0 | 2.20× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 2,000.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| rint | 3 elements | 443.0 | 201.0 | 2.20× faster |
| sqrt out | 8 elements | 420.0 | 190.0 | 2.21× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,550.0 | 700.0 | 2.21× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 28,700.0 | 12,950.0 | 2.22× faster |
| deg2rad | 3 elements | 404.3 | 182.4 | 2.22× faster |
| logical or | 3 elements | 450.0 | 201.5 | 2.23× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,700.0 | 2.24× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,120.0 | 500.0 | 2.24× faster |
| integer mod | 3 elements, int64 | 456.2 | 203.5 | 2.24× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 2,000.0 | 2.25× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| Output reuse: sqrt | 8 × 3, float64 | 450.0 | 200.0 | 2.25× faster |
| Output reuse: signbit | 8 × 3, float64 | 450.0 | 200.0 | 2.25× faster |
| Output reuse: right shift | 8 × 3, int64 | 810.0 | 360.0 | 2.25× faster |
| where(condition): 1d | 512 elements | 2,230.0 | 990.0 | 2.25× faster |
| isinf | 3 elements | 651.5 | 289.0 | 2.25× faster |
| cumprod | 1,024 elements | 6,525.9 | 2,889.5 | 2.26× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,100.0 | 2,700.0 | 2.26× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 6,100.0 | 2,700.0 | 2.26× faster |
| dot | 1,024 elements | 828.5 | 366.6 | 2.26× faster |
| Output reuse: invert | 8 × 3, int64 | 430.0 | 190.0 | 2.26× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 3,850.0 | 1,700.0 | 2.26× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 1,500.0 | 2.27× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 750.0 | 2.27× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 29,250.0 | 12,900.0 | 2.27× faster |
| arctan2 | 3 elements | 466.2 | 205.4 | 2.27× faster |
| right shift | 3 elements | 426.5 | 187.5 | 2.27× faster |
| split | 3 elements | 6,065.5 | 2,665.5 | 2.28× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,800.0 | 2,100.0 | 2.29× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,750.0 | 2.29× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 27,350.0 | 11,950.0 | 2.29× faster |
| matmul | 1,024 elements | 1,101.1 | 480.6 | 2.29× faster |
| Array method: astype | 1,024 elements | 1,071.4 | 467.6 | 2.29× faster |
| bitwise and | 3 elements | 424.1 | 184.9 | 2.29× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,900.0 | 1,700.0 | 2.29× faster |
| log1p | 3 elements | 518.5 | 226.0 | 2.29× faster |
| Output reuse: round | 8 × 3, float64 | 1,080.0 | 470.0 | 2.30× faster |
| integer not equal | 3 elements, int64 | 428.0 | 186.1 | 2.30× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,150.0 | 500.0 | 2.30× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 2,000.0 | 2.30× faster |
| Output reuse: negative | 8 × 3, float64 | 460.0 | 200.0 | 2.30× faster |
| Output reuse: isinf | 8 × 3, float64 | 460.0 | 200.0 | 2.30× faster |
| signbit | 3 elements | 470.0 | 203.5 | 2.31× faster |
| integer equal | 3 elements, int64 | 425.5 | 184.2 | 2.31× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,710.0 | 740.0 | 2.31× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,850.0 | 800.0 | 2.31× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 5,100.0 | 2,200.0 | 2.32× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 30,150.0 | 13,000.0 | 2.32× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,800.0 | 2,500.0 | 2.32× faster |
| left shift | 3 elements | 445.9 | 191.8 | 2.32× faster |
| greater | 3 elements | 473.7 | 203.5 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| Arguments: astype dtype | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| not equal | 3 elements | 447.6 | 191.7 | 2.33× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 5,500.0 | 2,350.0 | 2.34× faster |
| column stack | 1,024 elements | 3,626.5 | 1,543.0 | 2.35× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,700.0 | 2.35× faster |
| integer less | 3 elements, int64 | 434.3 | 184.5 | 2.35× faster |
| integer pow | 3 elements, int64 | 432.1 | 183.4 | 2.36× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,650.0 | 700.0 | 2.36× faster |
| isfinite | 3 elements | 457.5 | 194.0 | 2.36× faster |
| integer greater equal | 3 elements, int64 | 435.6 | 184.7 | 2.36× faster |
| isneginf | 1,024 elements | 3,054.5 | 1,294.5 | 2.36× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,900.0 | 2,500.0 | 2.36× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 550.0 | 2.36× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,600.0 | 1,100.0 | 2.36× faster |
| bitwise xor | 3 elements | 436.8 | 184.5 | 2.37× faster |
| Output reuse: positive | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| equal | 3 elements | 448.6 | 189.4 | 2.37× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,900.0 | 800.0 | 2.38× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,900.0 | 800.0 | 2.38× faster |
| Output reuse: concatenate | 8 × 3, float64 | 950.0 | 400.0 | 2.38× faster |
| integer power | 3 elements, int64 | 435.6 | 183.3 | 2.38× faster |
| concatenate | 1,024 elements | 1,560.0 | 655.5 | 2.38× faster |
| integer greater | 3 elements, int64 | 437.0 | 183.5 | 2.38× faster |
| isnan | 3 elements | 460.0 | 193.0 | 2.38× faster |
| array split | 1,024 elements | 6,819.5 | 2,856.0 | 2.39× faster |
| integer less equal | 3 elements, int64 | 439.5 | 184.0 | 2.39× faster |
| operator.matmul | 1,024 elements | 1,013.5 | 422.5 | 2.40× faster |
| maximum | 3 elements | 443.7 | 184.9 | 2.40× faster |
| Output reuse: minimum | 8 × 3, float64 | 720.0 | 300.0 | 2.40× faster |
| bitwise or | 3 elements | 440.6 | 183.2 | 2.41× faster |
| minimum | 3 elements | 443.2 | 184.1 | 2.41× faster |
| Array method: astype | 3 elements | 380.7 | 158.0 | 2.41× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,750.0 | 2,800.0 | 2.41× faster |
| split | 1,024 elements | 7,058.0 | 2,924.5 | 2.41× faster |
| arange | 3 elements | 447.6 | 184.9 | 2.42× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,600.0 | 1,900.0 | 2.42× faster |
| Output reuse: abs | 8 × 3, float64 | 460.0 | 190.0 | 2.42× faster |
| Output reuse: isnan | 8 × 3, float64 | 460.0 | 190.0 | 2.42× faster |
| 3D vector component-wise division | pre-existing rows | 496.0 | 204.8 | 2.42× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 700.0 | 2.43× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| integer add | 3 elements, int64 | 428.7 | 176.1 | 2.43× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 6,100.0 | 2,500.0 | 2.44× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,517.0 | 621.2 | 2.44× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,100.0 | 450.0 | 2.44× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,600.0 | 2,700.0 | 2.44× faster |
| in-place floor divide | 3 elements | 1,100.0 | 450.0 | 2.44× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 4,650.0 | 1,900.0 | 2.45× faster |
| 2D vector component-wise division | pre-existing rows | 489.5 | 200.0 | 2.45× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 980.0 | 400.0 | 2.45× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 11,800.0 | 4,800.0 | 2.46× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 1,300.0 | 2.46× faster |
| in-place bitwise or | 1,024 elements | 1,600.0 | 650.0 | 2.46× faster |
| logical and | 3 elements | 460.7 | 186.5 | 2.47× faster |
| Arguments: tobytes order | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| squared distance | 1,024 elements | 1,951.7 | 788.3 | 2.48× faster |
| fabs | 3 elements | 592.0 | 239.0 | 2.48× faster |
| ceil | 3 elements | 399.6 | 161.3 | 2.48× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,200.0 | 2,500.0 | 2.48× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 620.0 | 250.0 | 2.48× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,700.0 | 2,700.0 | 2.48× faster |
| integer subtract | 3 elements, int64 | 429.6 | 173.0 | 2.48× faster |
| integer multiply | 3 elements, int64 | 435.3 | 174.4 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,500.0 | 2,600.0 | 2.50× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 500.0 | 200.0 | 2.50× faster |
| in-place power | 3 elements | 500.0 | 200.0 | 2.50× faster |
| Output reuse: maximum | 8 × 3, float64 | 750.0 | 300.0 | 2.50× faster |
| floor | 3 elements | 399.6 | 159.3 | 2.51× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 4,215.0 | 1,680.0 | 2.51× faster |
| hypot | 3 elements | 461.1 | 183.1 | 2.52× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,300.0 | 2,500.0 | 2.52× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,800.0 | 2,300.0 | 2.52× faster |
| Output reuse: isfinite | 8 × 3, float64 | 480.0 | 190.0 | 2.53× faster |
| Output reuse: fabs | 8 × 3, float64 | 480.0 | 190.0 | 2.53× faster |
| Output reuse: ptp | 512 × 3, float64 | 31,865.0 | 12,610.0 | 2.53× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 1,700.0 | 2.53× faster |
| round.decimals | 3 elements | 2,583.0 | 1,021.0 | 2.53× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 34,450.0 | 13,600.0 | 2.53× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,900.0 | 750.0 | 2.53× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,900.0 | 750.0 | 2.53× faster |
| greater equal | 3 elements | 467.1 | 183.9 | 2.54× faster |
| copy | 3 elements | 562.0 | 221.0 | 2.54× faster |
| inner | 1,024 elements | 1,046.5 | 411.5 | 2.54× faster |
| transpose | 16 × 64 | 426.0 | 167.5 | 2.54× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,850.0 | 2,300.0 | 2.54× faster |
| result type | 1,024 elements | 221.7 | 87.1 | 2.55× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,400.0 | 550.0 | 2.55× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,120.0 | 440.0 | 2.55× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 412.0 | 161.5 | 2.55× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 8,300.0 | 3,250.0 | 2.55× faster |
| transpose | 1 × 3 | 423.5 | 165.5 | 2.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 6,400.0 | 2,500.0 | 2.56× faster |
| integer divmod | 3 elements, int64 | 1,082.3 | 422.6 | 2.56× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 8,200.0 | 3,200.0 | 2.56× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,435.0 | 560.0 | 2.56× faster |
| less equal | 3 elements | 527.6 | 205.6 | 2.57× faster |
| around.decimals | 3 elements | 2,591.0 | 1,009.5 | 2.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 700.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 700.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,800.0 | 700.0 | 2.57× faster |
| linspace: dtype=int64 | 512 samples | 8,315.0 | 3,230.0 | 2.57× faster |
| linspace: dtype=float64 | 512 samples | 6,540.0 | 2,540.0 | 2.57× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,150.0 | 2,000.0 | 2.58× faster |
| nanmin | 1,024 elements, finite/NaN | 3,304.0 | 1,281.5 | 2.58× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,900.0 | 1,900.0 | 2.58× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,900.0 | 1,900.0 | 2.58× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,550.0 | 600.0 | 2.58× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,700.0 | 2.59× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 5,135.0 | 1,980.0 | 2.59× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,090.0 | 420.0 | 2.60× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 6,500.0 | 2,500.0 | 2.60× faster |
| integer operator.remainder | 3 elements, int64 | 525.8 | 202.1 | 2.60× faster |
| nanmax | 1,024 elements, finite/NaN | 3,312.0 | 1,272.5 | 2.60× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 650.0 | 2.62× faster |
| squared length | 1,024 elements | 996.5 | 380.6 | 2.62× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,600.0 | 2.62× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 2,100.0 | 800.0 | 2.62× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 8,400.0 | 3,200.0 | 2.62× faster |
| Array method: copy | 1,024 elements | 524.6 | 199.7 | 2.63× faster |
| array split | 3 elements | 5,918.5 | 2,251.5 | 2.63× faster |
| Output reuse: amax | 512 × 3, float64 | 16,065.0 | 6,070.0 | 2.65× faster |
| Array method: flatten | 1,024 elements | 540.2 | 204.1 | 2.65× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,100.0 | 2,300.0 | 2.65× faster |
| integer negative | 3 elements, int64 | 425.6 | 160.2 | 2.66× faster |
| Arguments: searchsorted right | 512 elements | 1,130.0 | 425.0 | 2.66× faster |
| Arguments: interp period | 512 elements | 21,675.0 | 8,135.0 | 2.66× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,800.0 | 1,800.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,600.0 | 2,100.0 | 2.67× faster |
| operator.divmod | 3 elements | 1,216.8 | 456.2 | 2.67× faster |
| nonzero | 1,024 elements | 4,711.0 | 1,765.0 | 2.67× faster |
| where(condition): 2d | 512 × 2 | 7,375.0 | 2,760.0 | 2.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 6,150.0 | 2,300.0 | 2.67× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,350.0 | 2,000.0 | 2.68× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,550.0 | 1,700.0 | 2.68× faster |
| operator.floordiv | 3 elements | 594.2 | 221.5 | 2.68× faster |
| shape | 3 elements | 249.5 | 92.5 | 2.70× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 2,000.0 | 2.70× faster |
| unravel index | 3 elements | 890.0 | 329.5 | 2.70× faster |
| bitwise invert | 3 elements | 390.8 | 144.6 | 2.70× faster |
| result type | 3 elements | 221.8 | 81.9 | 2.71× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,140.0 | 790.0 | 2.71× faster |
| Output reuse: amin | 512 × 3, float64 | 16,060.0 | 5,920.0 | 2.71× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,900.0 | 700.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,900.0 | 700.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,900.0 | 700.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,900.0 | 700.0 | 2.71× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,900.0 | 700.0 | 2.71× faster |
| count nonzero | 3 elements | 317.0 | 116.5 | 2.72× faster |
| cos | 3 elements | 392.4 | 144.1 | 2.72× faster |
| invert | 3 elements | 391.6 | 143.7 | 2.73× faster |
| sin | 3 elements | 397.2 | 145.7 | 2.73× faster |
| arccos | 3 elements | 418.8 | 153.6 | 2.73× faster |
| shape | 1,024 elements | 252.5 | 92.5 | 2.73× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 710.0 | 260.0 | 2.73× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,200.0 | 1,900.0 | 2.74× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 12,050.0 | 4,400.0 | 2.74× faster |
| bitwise not | 3 elements | 391.3 | 142.6 | 2.74× faster |
| nonzero | 3 elements | 623.5 | 227.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 4,400.0 | 1,600.0 | 2.75× faster |
| integer positive | 3 elements, int64 | 416.3 | 151.2 | 2.75× faster |
| integer maximum | 3 elements, int64 | 460.9 | 166.8 | 2.76× faster |
| Array protocol: reversed | 1,024 int64 elements | 32,760.0 | 11,855.0 | 2.76× faster |
| flatnonzero | 1,024 elements | 5,096.0 | 1,844.0 | 2.76× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,400.0 | 1,950.0 | 2.77× faster |
| positive | 3 elements | 395.1 | 142.3 | 2.78× faster |
| tan | 3 elements | 405.0 | 145.7 | 2.78× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 1,000.9 | 359.9 | 2.78× faster |
| operator.right shift | 3 elements | 481.4 | 172.6 | 2.79× faster |
| reshape | 1,024 elements | 743.5 | 266.5 | 2.79× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,750.0 | 4,200.0 | 2.80× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 4,200.0 | 1,500.0 | 2.80× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 5,600.0 | 2,000.0 | 2.80× faster |
| Output reuse: hypot | 8 × 3, float64 | 840.0 | 300.0 | 2.80× faster |
| logical not | 3 elements | 398.7 | 142.0 | 2.81× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,740.0 | 970.0 | 2.82× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| integer operator.not equal | 3 elements, int64 | 477.9 | 168.5 | 2.84× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,550.0 | 1,250.0 | 2.84× faster |
| Output reuse: copysign | 8 × 3, float64 | 710.0 | 250.0 | 2.84× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 1,900.0 | 2.84× faster |
| integer abs | 3 elements, int64 | 415.2 | 145.7 | 2.85× faster |
| integer operator.equal | 3 elements, int64 | 478.6 | 167.7 | 2.85× faster |
| Array protocol: iter | 1,024 int64 elements | 33,189.0 | 11,628.0 | 2.85× faster |
| integer operator.less | 3 elements, int64 | 485.0 | 169.9 | 2.85× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 2,000.0 | 700.0 | 2.86× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 2,000.0 | 700.0 | 2.86× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 2,000.0 | 700.0 | 2.86× faster |
| operator.xor | 3 elements | 512.2 | 179.1 | 2.86× faster |
| sign | 3 elements | 408.5 | 142.6 | 2.86× faster |
| Output reuse: clip | 8 × 3, float64 | 2,110.0 | 735.0 | 2.87× faster |
| Output reuse: fmin | 8 × 3, float64 | 690.0 | 240.0 | 2.88× faster |
| integer absolute | 3 elements, int64 | 395.1 | 137.4 | 2.88× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 720.0 | 250.0 | 2.88× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 1,700.0 | 2.88× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 1,700.0 | 2.88× faster |
| Array protocol: contains | 1,024 int64 elements | 2,322.0 | 804.9 | 2.88× faster |
| integer operator.bitwise or | 3 elements, int64 | 490.8 | 169.7 | 2.89× faster |
| integer operator.less equal | 3 elements, int64 | 492.1 | 170.0 | 2.89× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,444.7 | 497.9 | 2.90× faster |
| integer operator.bitwise and | 3 elements, int64 | 490.8 | 169.1 | 2.90× faster |
| integer minimum | 3 elements, int64 | 463.8 | 159.7 | 2.90× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 12,200.0 | 4,200.0 | 2.90× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,700.0 | 2,300.0 | 2.91× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,535.0 | 870.0 | 2.91× faster |
| integer operator.greater equal | 3 elements, int64 | 490.2 | 167.9 | 2.92× faster |
| Output reuse: add | 8 × 3, float64 | 730.0 | 250.0 | 2.92× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,140.0 | 390.0 | 2.92× faster |
| integer operator.greater | 3 elements, int64 | 492.2 | 168.1 | 2.93× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 4,400.0 | 1,500.0 | 2.93× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,000.0 | 1,700.0 | 2.94× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,500.0 | 2,200.0 | 2.95× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,300.0 | 4,500.0 | 2.96× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 7,100.0 | 2,400.0 | 2.96× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 8,150.0 | 2,750.0 | 2.96× faster |
| integer add | 1,024 elements, int64 | 1,094.2 | 369.0 | 2.97× faster |
| Arguments: index range | 512 × 3, float64 | 30,260.0 | 10,190.0 | 2.97× faster |
| empty like | 1,024 elements | 520.0 | 175.0 | 2.97× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 15,200.0 | 5,100.0 | 2.98× faster |
| integer operator.add | 3 elements, int64 | 480.6 | 161.0 | 2.99× faster |
| integer operator.subtract | 3 elements, int64 | 487.8 | 163.3 | 2.99× faster |
| absolute | 3 elements | 402.8 | 134.7 | 2.99× faster |
| abs | 3 elements | 401.9 | 134.2 | 2.99× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 4,500.0 | 1,500.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,800.0 | 600.0 | 3.00× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 3,060.0 | 1,020.0 | 3.00× faster |
| Output reuse: subtract | 8 × 3, float64 | 720.0 | 240.0 | 3.00× faster |
| Output reuse: multiply | 8 × 3, float64 | 720.0 | 240.0 | 3.00× faster |
| Output reuse: divide | 8 × 3, float64 | 720.0 | 240.0 | 3.00× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,670.0 | 1,220.0 | 3.01× faster |
| variable-count repeat | 512 elements, int64, reversed | 16,850.0 | 5,600.0 | 3.01× faster |
| interp.unordered | 1,024 elements | 42,596.0 | 14,150.0 | 3.01× faster |
| linspace: dtype=bool | 512 samples | 8,050.0 | 2,660.0 | 3.03× faster |
| 2D vector absolute value | pre-existing rows | 413.8 | 136.7 | 3.03× faster |
| operator.left shift | 3 elements | 510.5 | 168.5 | 3.03× faster |
| indices | 32 × 32 | 4,007.5 | 1,321.5 | 3.03× faster |
| integer operator.power | 3 elements, int64 | 504.2 | 166.2 | 3.03× faster |
| integer operator.multiply | 3 elements, int64 | 490.3 | 161.3 | 3.04× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,600.0 | 4,800.0 | 3.04× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 7,000.0 | 2,300.0 | 3.04× faster |
| integer subtract | 1,024 elements, int64 | 1,116.5 | 366.3 | 3.05× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,700.0 | 5,150.0 | 3.05× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,410.0 | 790.0 | 3.05× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.0 | 1,800.0 | 3.06× faster |
| array equiv | 3 elements | 2,165.0 | 708.0 | 3.06× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 1,700.0 | 3.06× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,200.0 | 1,700.0 | 3.06× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,200.0 | 1,700.0 | 3.06× faster |
| 3D vector absolute value | pre-existing rows | 417.4 | 136.4 | 3.06× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,550.0 | 4,100.0 | 3.06× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,900.0 | 1,600.0 | 3.06× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 1,600.0 | 3.06× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 1,600.0 | 3.06× faster |
| variable-count repeat | 512 elements, float64, reversed | 16,400.0 | 5,350.0 | 3.07× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 869.8 | 282.8 | 3.08× faster |
| negative | 3 elements | 408.0 | 132.3 | 3.08× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,535.0 | 1,470.0 | 3.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 14,500.0 | 4,700.0 | 3.09× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,250.0 | 1,700.0 | 3.09× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 13,300.0 | 4,300.0 | 3.09× faster |
| reshape | 3 elements | 776.5 | 250.5 | 3.10× faster |
| isposinf | 1,024 elements | 5,142.5 | 1,658.0 | 3.10× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,070.0 | 665.0 | 3.11× faster |
| unique: return counts | 512 elements | 13,790.0 | 4,415.0 | 3.12× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 15,000.0 | 4,800.0 | 3.12× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,000.0 | 1,600.0 | 3.12× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,600.0 | 3.12× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,235.0 | 395.0 | 3.13× faster |
| Output reuse: positive | 512 × 3, float64 | 970.0 | 310.0 | 3.13× faster |
| sqrt | 3 elements | 394.0 | 125.7 | 3.13× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,050.0 | 4,800.0 | 3.14× faster |
| Output reuse: greater equal | 8 × 3, float64 | 660.0 | 210.0 | 3.14× faster |
| copy | 1,024 elements | 918.0 | 291.5 | 3.15× faster |
| linspace: retstep=True | 512 samples | 5,895.0 | 1,870.0 | 3.15× faster |
| Array method: all | 1,024 elements | 2,497.5 | 792.2 | 3.15× faster |
| fliplr | 1,024 elements | 418.0 | 132.5 | 3.15× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,010.0 | 320.0 | 3.16× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 13,600.0 | 4,300.0 | 3.16× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| bool | scalar 1,024 | 277.5 | 87.5 | 3.17× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,700.0 | 4,000.0 | 3.17× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,950.0 | 2,500.0 | 3.18× faster |
| frombuffer.offset | 3 elements | 574.0 | 180.5 | 3.18× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,750.0 | 550.0 | 3.18× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,100.0 | 1,600.0 | 3.19× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,100.0 | 1,600.0 | 3.19× faster |
| Output reuse: not equal | 8 × 3, float64 | 670.0 | 210.0 | 3.19× faster |
| broadcast arrays | 3 elements | 1,249.5 | 390.5 | 3.20× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,600.0 | 500.0 | 3.20× faster |
| take | 1,024 elements | 4,549.5 | 1,421.0 | 3.20× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,740.0 | 3,040.0 | 3.20× faster |
| Output reuse: cumprod | 512 × 3, float64 | 7,370.0 | 2,300.0 | 3.20× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,450.0 | 4,500.0 | 3.21× faster |
| bool | scalar 3 | 278.0 | 86.5 | 3.21× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,800.0 | 560.0 | 3.21× faster |
| diag | 3 elements | 1,156.0 | 359.5 | 3.22× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,670.0 | 830.0 | 3.22× faster |
| array equal | 3 elements | 1,723.0 | 535.5 | 3.22× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,035.0 | 320.0 | 3.23× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,460.0 | 760.0 | 3.24× faster |
| integer operator.invert | 3 elements, int64 | 421.3 | 129.7 | 3.25× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,300.0 | 400.0 | 3.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,950.0 | 600.0 | 3.25× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,000.0 | 4,300.0 | 3.26× faster |
| Output reuse: fmax | 8 × 3, float64 | 750.0 | 230.0 | 3.26× faster |
| Array method: prod | 3 elements | 725.5 | 222.0 | 3.27× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,550.0 | 2,000.0 | 3.27× faster |
| sort | 3 elements, non-monotonic | 966.5 | 295.0 | 3.28× faster |
| Output reuse: equal | 8 × 3, float64 | 690.0 | 210.0 | 3.29× faster |
| 3D vector unary plus | pre-existing rows | 438.1 | 133.2 | 3.29× faster |
| linspace: endpoint=False | 512 samples | 5,070.0 | 1,540.0 | 3.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,600.0 | 1,700.0 | 3.29× faster |
| integer operator.negative | 3 elements, int64 | 434.1 | 131.7 | 3.30× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,600.0 | 2,000.0 | 3.30× faster |
| Output reuse: less equal | 8 × 3, float64 | 660.0 | 200.0 | 3.30× faster |
| fliplr | 3 elements | 422.5 | 128.0 | 3.30× faster |
| frombuffer.offset | 1,024 elements | 579.0 | 175.0 | 3.31× faster |
| column stack | 3 elements | 2,322.0 | 700.5 | 3.31× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,720.0 | 820.0 | 3.32× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,600.0 | 4,700.0 | 3.32× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,260.0 | 680.0 | 3.32× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,650.0 | 2,000.0 | 3.33× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 13,300.0 | 4,000.0 | 3.33× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,650.0 | 2,000.0 | 3.33× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,000.0 | 1,500.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| Output reuse: less | 8 × 3, float64 | 700.0 | 210.0 | 3.33× faster |
| where | 1,024 elements | 2,456.9 | 734.9 | 3.34× faster |
| Arguments: searchsorted right | 8 elements | 1,070.0 | 320.0 | 3.34× faster |
| Arguments: index range | 8 × 3, float64 | 2,310.0 | 690.0 | 3.35× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 1,700.0 | 3.35× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 963.8 | 287.4 | 3.35× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,745.0 | 2,010.0 | 3.36× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 16,150.0 | 4,800.0 | 3.36× faster |
| integer operator.positive | 3 elements, int64 | 444.2 | 131.2 | 3.39× faster |
| moveaxis | 16 × 64 | 2,493.0 | 736.0 | 3.39× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,031.4 | 304.4 | 3.39× faster |
| random.rand | 3 elements | 680.0 | 200.5 | 3.39× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,100.0 | 1,500.0 | 3.40× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 5,100.0 | 1,500.0 | 3.40× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 5,100.0 | 1,500.0 | 3.40× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| Output reuse: greater | 8 × 3, float64 | 680.0 | 200.0 | 3.40× faster |
| eye | 32 × 32 | 1,758.5 | 517.0 | 3.40× faster |
| broadcast arrays | 1,024 elements | 1,352.5 | 397.5 | 3.40× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 1,700.0 | 3.41× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,500.0 | 3,950.0 | 3.42× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,500.0 | 1,900.0 | 3.42× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,400.0 | 4,200.0 | 3.43× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 720.0 | 210.0 | 3.43× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,700.0 | 3,700.0 | 3.43× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.0 | 1,600.0 | 3.44× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,750.0 | 800.0 | 3.44× faster |
| vstack | 1,024 elements | 3,548.5 | 1,030.5 | 3.44× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,700.0 | 4,550.0 | 3.45× faster |
| divmod | 3 elements | 1,176.0 | 340.8 | 3.45× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 14,730.0 | 4,265.0 | 3.45× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,900.0 | 550.0 | 3.45× faster |
| 2D vector unary plus | pre-existing rows | 457.5 | 132.0 | 3.47× faster |
| integer operator.add | 1,024 elements, int64 | 1,234.2 | 356.0 | 3.47× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 969.6 | 279.2 | 3.47× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,950.0 | 4,300.0 | 3.48× faster |
| isclose | 1,024 elements | 20,813.0 | 5,958.0 | 3.49× faster |
| Array method: min | 3 elements | 709.9 | 203.0 | 3.50× faster |
| Output reuse: sum | 512 × 3, float64 | 7,170.0 | 2,050.0 | 3.50× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,800.0 | 800.0 | 3.50× faster |
| diag | 32 elements | 1,588.5 | 453.5 | 3.50× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,300.0 | 3,500.0 | 3.51× faster |
| trace | 32 × 32 | 1,348.0 | 383.5 | 3.51× faster |
| Array method: sum | 1,024 elements | 988.0 | 280.5 | 3.52× faster |
| integer operator.absolute | 3 elements, int64 | 430.2 | 122.1 | 3.52× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 5,300.0 | 1,500.0 | 3.53× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,730.0 | 1,055.0 | 3.54× faster |
| Array method: max | 3 elements | 722.6 | 204.2 | 3.54× faster |
| diff | 3 elements | 1,934.0 | 546.5 | 3.54× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 1,024.0 | 289.3 | 3.54× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,299.0 | 366.9 | 3.54× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,100.0 | 2,000.0 | 3.55× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 371.5 | 104.5 | 3.56× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,440.0 | 405.0 | 3.56× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,850.0 | 800.0 | 3.56× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 1,600.0 | 3.56× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 1,600.0 | 3.56× faster |
| distance | 1,024 elements | 2,850.9 | 797.5 | 3.57× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 1,011.9 | 281.9 | 3.59× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,045.3 | 291.0 | 3.59× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 750.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,800.0 | 500.0 | 3.60× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,350.0 | 3,700.0 | 3.61× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 989.3 | 273.5 | 3.62× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,900.0 | 800.0 | 3.62× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 774.4 | 213.6 | 3.63× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,300.0 | 2,000.0 | 3.65× faster |
| unique: return index | 512 elements | 15,695.0 | 4,300.0 | 3.65× faster |
| vstack | 3 elements | 2,533.5 | 693.5 | 3.65× faster |
| int64 | scalar 1,024 | 316.5 | 86.5 | 3.66× faster |
| Output reuse: cumsum | 512 × 3, float64 | 7,580.0 | 2,070.0 | 3.66× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.0 | 1,800.0 | 3.67× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,200.0 | 3,600.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,685.0 | 730.0 | 3.68× faster |
| flatnonzero | 3 elements | 1,139.0 | 309.5 | 3.68× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,320.0 | 630.0 | 3.68× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,054.0 | 286.1 | 3.68× faster |
| moveaxis | 1 × 3 | 2,494.5 | 676.5 | 3.69× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,060.0 | 287.0 | 3.69× faster |
| 2D vector addition | indexed row, tuple as right operand | 989.3 | 267.7 | 3.70× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,900.0 | 4,300.0 | 3.70× faster |
| 2D vector negation | pre-existing rows | 449.9 | 121.3 | 3.71× faster |
| 3D vector negation | pre-existing rows | 451.6 | 121.6 | 3.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,600.0 | 700.0 | 3.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,600.0 | 700.0 | 3.71× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 14,500.0 | 3,900.0 | 3.72× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,950.0 | 1,600.0 | 3.72× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 1,009.7 | 270.5 | 3.73× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 750.0 | 3.73× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 1,500.0 | 3.73× faster |
| intp | scalar 3 | 319.5 | 85.5 | 3.74× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,076.2 | 287.7 | 3.74× faster |
| 2D vector addition | existing row, tuple as right operand | 775.1 | 206.8 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,050.8 | 280.0 | 3.75× faster |
| intp | scalar 1,024 | 319.5 | 85.0 | 3.76× faster |
| 2D vector addition | indexed row, tuple as left operand | 1,026.9 | 273.1 | 3.76× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 16,200.0 | 4,300.0 | 3.77× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,325.0 | 3,535.0 | 3.77× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,800.0 | 1,800.0 | 3.78× faster |
| Array protocol: iter | 3 int64 elements | 620.7 | 164.1 | 3.78× faster |
| Output reuse: stack | 8 × 3, float64 | 2,670.0 | 705.0 | 3.79× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,900.0 | 500.0 | 3.80× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,900.0 | 500.0 | 3.80× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,900.0 | 500.0 | 3.80× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,008.9 | 264.7 | 3.81× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,050.0 | 800.0 | 3.81× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 833.8 | 218.4 | 3.82× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 16,050.0 | 4,200.0 | 3.82× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,860.0 | 1,010.0 | 3.82× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,500.0 | 1,700.0 | 3.82× faster |
| int64 | scalar 3 | 327.0 | 85.5 | 3.82× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,150.0 | 300.0 | 3.83× faster |
| rollaxis | 1 × 3 | 754.5 | 196.0 | 3.85× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 3,100.0 | 800.0 | 3.88× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,860.0 | 480.0 | 3.88× faster |
| Output reuse: take | 512 × 3, float64 | 6,065.0 | 1,560.0 | 3.89× faster |
| allclose | 1,024 elements | 22,964.0 | 5,880.5 | 3.91× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,250.0 | 1,600.0 | 3.91× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,250.0 | 1,600.0 | 3.91× faster |
| cumsum | 1,024 elements | 4,830.5 | 1,236.0 | 3.91× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 1,300.0 | 3.92× faster |
| positive | 1,024 elements | 832.6 | 212.2 | 3.92× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 1,350.0 | 3.93× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,900.0 | 1,500.0 | 3.93× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 3,150.0 | 800.0 | 3.94× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 832.3 | 210.6 | 3.95× faster |
| take | 3 elements | 1,049.5 | 265.5 | 3.95× faster |
| rollaxis | 16 × 64 | 773.5 | 195.5 | 3.96× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,565.0 | 1,910.0 | 3.96× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,100.0 | 3,050.0 | 3.97× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,350.0 | 1,600.0 | 3.97× faster |
| 3D vector addition | existing row, tuple as right operand | 866.9 | 218.2 | 3.97× faster |
| Arguments: prod dtype | 512 × 3, float64 | 7,470.0 | 1,880.0 | 3.97× faster |
| ravel multi index | 3 elements | 1,063.5 | 267.5 | 3.98× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,870.0 | 470.0 | 3.98× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 5,025.0 | 1,260.0 | 3.99× faster |
| 2D vector subtraction | existing row, tuple as right operand | 778.6 | 194.8 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,000.0 | 1,500.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,200.0 | 1,800.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,800.0 | 700.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,200.0 | 300.0 | 4.00× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 777.0 | 193.9 | 4.01× faster |
| Array method: any | 3 elements | 1,433.5 | 357.5 | 4.01× faster |
| diff | 1,024 elements | 2,872.0 | 715.5 | 4.01× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,815.0 | 450.0 | 4.03× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,370.0 | 835.0 | 4.04× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,250.0 | 800.0 | 4.06× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,100.0 | 1,500.0 | 4.07× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,790.0 | 440.0 | 4.07× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,850.0 | 700.0 | 4.07× faster |
| stack | 1,024 elements | 3,694.6 | 904.9 | 4.08× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 5,285.0 | 1,290.0 | 4.10× faster |
| meshgrid | two 32-element vectors | 13,110.5 | 3,194.0 | 4.10× faster |
| ix  | 1,024 elements | 2,184.1 | 531.6 | 4.11× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,650.0 | 400.0 | 4.12× faster |
| cross | 1,024 × 3 | 26,868.5 | 6,492.9 | 4.14× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,360.0 | 570.0 | 4.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,900.0 | 700.0 | 4.14× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,730.0 | 900.0 | 4.14× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 650.0 | 4.15× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,400.0 | 1,300.0 | 4.15× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 1,300.0 | 4.15× faster |
| 3D vector addition | existing row, tuple as left operand | 816.2 | 196.4 | 4.16× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 815.3 | 195.5 | 4.17× faster |
| 3D vector subtraction | existing row, tuple as right operand | 828.5 | 198.3 | 4.18× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,890.0 | 1,170.0 | 4.18× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,140.0 | 750.0 | 4.19× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,300.0 | 1,500.0 | 4.20× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 8,980.0 | 2,130.0 | 4.22× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,730.0 | 410.0 | 4.22× faster |
| identity | 2 × 2 | 1,790.0 | 424.0 | 4.22× faster |
| identity | 32 × 32 | 2,367.0 | 559.0 | 4.23× faster |
| 2D vector subtraction | existing row, tuple as left operand | 781.3 | 184.5 | 4.23× faster |
| Arguments: take clip | 512 × 3, float64 | 6,310.0 | 1,490.0 | 4.23× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,550.0 | 600.0 | 4.25× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,550.0 | 600.0 | 4.25× faster |
| trace | 1 × 3 | 1,292.0 | 304.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,200.0 | 750.0 | 4.27× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,400.0 | 1,500.0 | 4.27× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,400.0 | 1,500.0 | 4.27× faster |
| 2D vector addition | existing row, tuple as left operand | 780.0 | 182.5 | 4.27× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 29,100.0 | 6,800.0 | 4.28× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,500.0 | 350.0 | 4.29× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 8,710.0 | 2,030.0 | 4.29× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 824.0 | 191.8 | 4.30× faster |
| ix  | 3 elements | 2,205.3 | 512.5 | 4.30× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,800.0 | 3,200.0 | 4.31× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| rad2deg | 1,024 elements | 2,074.1 | 477.5 | 4.34× faster |
| 3D vector subtraction | existing row, tuple as left operand | 859.5 | 197.7 | 4.35× faster |
| full | 3 elements | 869.5 | 200.0 | 4.35× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,100.0 | 1,400.0 | 4.36× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,050.0 | 700.0 | 4.36× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 3,050.0 | 700.0 | 4.36× faster |
| degrees | 1,024 elements | 2,091.0 | 479.4 | 4.36× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,140.0 | 490.0 | 4.37× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,140.0 | 490.0 | 4.37× faster |
| full like | 3 elements | 1,199.5 | 274.5 | 4.37× faster |
| expand dims | 3 elements | 1,528.5 | 348.0 | 4.39× faster |
| Arguments: index memoryview | 512 × 3, float64 | 8,095.0 | 1,840.0 | 4.40× faster |
| expand dims | 1,024 elements | 1,539.5 | 349.5 | 4.40× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 813.0 | 184.3 | 4.41× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 18,100.0 | 4,100.0 | 4.41× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 5,080.0 | 1,150.0 | 4.42× faster |
| integer positive | 1,024 elements, int64 | 982.2 | 222.3 | 4.42× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| broadcast to | 3 elements | 2,177.0 | 489.5 | 4.45× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,340.0 | 300.0 | 4.47× faster |
| broadcast to | 1,024 elements | 2,161.5 | 482.5 | 4.48× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,890.0 | 2,430.0 | 4.48× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,400.0 | 1,200.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,300.0 | 1,400.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,300.0 | 1,400.0 | 4.50× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,620.0 | 1,470.0 | 4.50× faster |
| determinant | 32 × 32 | 10,827.0 | 2,398.1 | 4.51× faster |
| Output reuse: mean | 512 × 3, float64 | 10,375.0 | 2,290.0 | 4.53× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 1,100.0 | 4.55× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,400.0 | 1,400.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 29,100.0 | 6,350.0 | 4.58× faster |
| integer true divide | 3 elements, int64 | 1,001.9 | 218.2 | 4.59× faster |
| integer divide | 3 elements, int64 | 1,011.3 | 218.6 | 4.63× faster |
| broadcast shapes | 1,024 elements | 1,286.5 | 278.0 | 4.63× faster |
| interp.unordered | 3 elements | 1,067.0 | 230.5 | 4.63× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 49,650.0 | 10,700.0 | 4.64× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,440.0 | 310.0 | 4.65× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 882.9 | 189.2 | 4.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,400.0 | 300.0 | 4.67× faster |
| sort | 1,024 elements, non-monotonic, repeated | 21,149.5 | 4,528.0 | 4.67× faster |
| stack | 3 elements | 2,520.1 | 539.0 | 4.68× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 27,600.0 | 5,900.0 | 4.68× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,060.0 | 440.0 | 4.68× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,100.0 | 1,300.0 | 4.69× faster |
| interp | 3 elements | 1,042.0 | 222.0 | 4.69× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,775.0 | 1,650.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| Output reuse: var | 512 × 3, float64 | 28,620.0 | 6,065.0 | 4.72× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 1,100.0 | 4.73× faster |
| all | 1,024 elements | 3,485.3 | 735.7 | 4.74× faster |
| Output reuse: std | 512 × 3, float64 | 29,070.0 | 6,135.0 | 4.74× faster |
| linalg.det | 32 × 32 | 11,327.0 | 2,386.0 | 4.75× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,700.0 | 1,200.0 | 4.75× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,760.0 | 6,045.0 | 4.76× faster |
| vecdot | 3 elements | 818.5 | 172.0 | 4.76× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,200.0 | 1,300.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,200.0 | 1,300.0 | 4.77× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 6,200.0 | 1,300.0 | 4.77× faster |
| repeat | 3 elements | 1,233.0 | 257.5 | 4.79× faster |
| integer operator.positive | 1,024 elements, int64 | 953.1 | 198.6 | 4.80× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,840.0 | 800.0 | 4.80× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,200.0 | 250.0 | 4.80× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 7,795.0 | 1,620.0 | 4.81× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| Arguments: var correction | 512 × 3, float64 | 29,510.0 | 6,080.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 3,400.0 | 700.0 | 4.86× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,900.0 | 800.0 | 4.88× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,725.0 | 760.0 | 4.90× faster |
| broadcast shapes | 3 elements | 1,390.5 | 283.5 | 4.90× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,400.0 | 1,100.0 | 4.91× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,950.0 | 600.0 | 4.92× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,400.0 | 1,300.0 | 4.92× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,400.0 | 1,300.0 | 4.92× faster |
| Arguments: std dtype | 512 × 3, float64 | 30,040.0 | 6,100.0 | 4.92× faster |
| matmul | 3 elements | 941.1 | 191.0 | 4.93× faster |
| full | 1,024 elements | 1,224.5 | 248.5 | 4.93× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,700.0 | 750.0 | 4.93× faster |
| searchsorted | 3 elements | 1,001.0 | 201.0 | 4.98× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,590.0 | 520.0 | 4.98× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,500.0 | 1,300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,500.0 | 300.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| Arguments: unique equal nan | 512 elements | 13,965.0 | 2,790.0 | 5.01× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,485.0 | 5,845.0 | 5.04× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,980.0 | 590.0 | 5.05× faster |
| Output reuse: radians | 512 × 3, float64 | 2,680.0 | 530.0 | 5.06× faster |
| full like | 1,024 elements | 1,642.0 | 324.0 | 5.07× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,660.0 | 720.0 | 5.08× faster |
| Arguments: std correction | 512 × 3, float64 | 30,580.0 | 6,005.0 | 5.09× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,600.0 | 700.0 | 5.14× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,700.0 | 1,300.0 | 5.15× faster |
| Array method: mean | 1,024 elements | 2,672.5 | 518.5 | 5.15× faster |
| integer operator.true divide | 3 elements, int64 | 1,229.9 | 238.1 | 5.17× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,550.0 | 300.0 | 5.17× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 26,700.0 | 5,150.0 | 5.18× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,860.0 | 1,130.0 | 5.19× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,735.0 | 720.0 | 5.19× faster |
| hstack | 1,024 elements | 2,427.8 | 467.0 | 5.20× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| where | 3 elements | 952.7 | 183.1 | 5.20× faster |
| Array protocol: repr | 1,024 int64 elements | 33,405.5 | 6,329.7 | 5.28× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,675.0 | 5,810.0 | 5.28× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,300.0 | 1,000.0 | 5.30× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 9,690.0 | 1,825.0 | 5.31× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,950.0 | 1,300.0 | 5.35× faster |
| argmax | 3 elements | 990.5 | 184.5 | 5.37× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,560.0 | 290.0 | 5.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,050.0 | 1,300.0 | 5.42× faster |
| integer operator.matmul | 3 elements, int64 | 923.8 | 169.8 | 5.44× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 60,470.0 | 11,110.0 | 5.44× faster |
| meshgrid | two 3-element vectors | 11,530.5 | 2,100.5 | 5.49× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,245.0 | 2,230.0 | 5.49× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 4,400.0 | 800.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,100.0 | 200.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise and | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise or | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place left shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place right shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| array | 1,024 elements | 36,703.0 | 6,636.2 | 5.53× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,915.0 | 880.0 | 5.59× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,120.0 | 200.0 | 5.60× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 5,050.0 | 890.0 | 5.67× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,850.0 | 1,200.0 | 5.71× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,650.0 | 810.0 | 5.74× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,605.0 | 800.0 | 5.76× faster |
| argmin | 3 elements | 1,029.5 | 178.0 | 5.78× faster |
| Arguments: array split axis | 512 × 3, float64 | 6,190.0 | 1,070.0 | 5.79× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| std | 1,024 elements | 12,045.5 | 2,069.5 | 5.82× faster |
| zeros like: dtype=bool | 8 elements | 1,405.0 | 240.0 | 5.85× faster |
| 2D vector cross product | pre-existing rows | 499.0 | 84.1 | 5.93× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 75,155.0 | 12,650.0 | 5.94× faster |
| ravel multi index | 1,024 elements | 6,291.0 | 1,054.0 | 5.97× faster |
| Array method: sum | 3 elements | 686.2 | 114.8 | 5.98× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 57,860.0 | 9,665.0 | 5.99× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,600.0 | 1,100.0 | 6.00× faster |
| outer | 1,024 elements | 22,020.5 | 3,648.0 | 6.04× faster |
| eye | 2 × 2 | 2,347.0 | 387.5 | 6.06× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,790.0 | 790.0 | 6.06× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 10,350.0 | 1,700.0 | 6.09× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,920.0 | 970.0 | 6.10× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,375.0 | 550.0 | 6.14× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,800.0 | 1,100.0 | 6.18× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 57,915.0 | 9,355.0 | 6.19× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 76,200.0 | 12,240.0 | 6.23× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 53,755.0 | 8,620.0 | 6.24× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,060.0 | 330.0 | 6.24× faster |
| zeros like: dtype=bool | 512 elements | 1,500.0 | 240.0 | 6.25× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 67,105.0 | 10,710.0 | 6.27× faster |
| around | 3 elements | 1,111.5 | 177.0 | 6.28× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,760.0 | 280.0 | 6.29× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,150.0 | 500.0 | 6.30× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,150.0 | 500.0 | 6.30× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,160.0 | 500.0 | 6.32× faster |
| Output reuse: prod | 512 × 3, float64 | 6,450.0 | 1,020.0 | 6.32× faster |
| Array method: all | 3 elements | 1,333.4 | 210.6 | 6.33× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,715.0 | 9,725.0 | 6.35× faster |
| zeros like: dtype=int | 8 elements | 1,400.0 | 220.0 | 6.36× faster |
| nansum | 1,024 elements, finite/NaN | 12,200.5 | 1,911.5 | 6.38× faster |
| unique: return index, return counts, return inverse | 512 elements | 33,515.0 | 5,235.0 | 6.40× faster |
| zeros like: dtype=float | 8 elements | 1,410.0 | 220.0 | 6.41× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,355.0 | 9,875.0 | 6.42× faster |
| sum | 1,024 elements | 1,883.9 | 293.3 | 6.42× faster |
| deg2rad | 1,024 elements | 2,085.7 | 323.7 | 6.44× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,720.0 | 3,060.0 | 6.44× faster |
| Array method: any | 1,024 elements | 2,369.5 | 367.0 | 6.46× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,660.0 | 1,030.0 | 6.47× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,870.0 | 750.0 | 6.49× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 61,070.0 | 9,390.0 | 6.50× faster |
| radians | 1,024 elements | 2,084.3 | 318.1 | 6.55× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,450.0 | 9,350.0 | 6.57× faster |
| operator.matmul | 3 elements | 904.0 | 137.5 | 6.57× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,505.0 | 380.0 | 6.59× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 25,100.0 | 3,800.0 | 6.61× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,625.0 | 700.0 | 6.61× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 70,320.0 | 10,630.0 | 6.62× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,830.0 | 730.0 | 6.62× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,300.0 | 1,100.0 | 6.64× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 26,385.5 | 3,974.5 | 6.64× faster |
| zeros like: dtype=float | 512 elements | 1,660.0 | 250.0 | 6.64× faster |
| zeros like: dtype=int | 512 elements | 1,675.0 | 250.0 | 6.70× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,810.0 | 270.0 | 6.70× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,770.0 | 710.0 | 6.72× faster |
| ones | 1,024 elements | 1,234.8 | 183.6 | 6.73× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,900.0 | 2,500.0 | 6.76× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,990.0 | 440.0 | 6.80× faster |
| Array method: mean | 3 elements | 2,314.5 | 340.5 | 6.80× faster |
| Output reuse: amin | 8 × 3, float64 | 2,290.0 | 330.0 | 6.94× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 16,700.0 | 2,400.0 | 6.96× faster |
| sum function: out | 512 × 4 × 3, float64 | 57,305.0 | 8,190.0 | 7.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| repeat | 1,024 elements | 8,397.0 | 1,199.5 | 7.00× faster |
| Output reuse: amax | 8 × 3, float64 | 2,300.0 | 325.0 | 7.08× faster |
| argwhere | 1,024 elements | 7,594.7 | 1,071.9 | 7.09× faster |
| Arguments: unique options | 512 elements | 33,975.0 | 4,770.0 | 7.12× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,850.0 | 400.0 | 7.12× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,300.0 | 600.0 | 7.17× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,150.0 | 300.0 | 7.17× faster |
| argsort | 3 elements, non-monotonic | 1,664.0 | 232.0 | 7.17× faster |
| fabs | 1,024 elements | 3,847.0 | 534.5 | 7.20× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,475.0 | 760.0 | 7.20× faster |
| inner | 3 elements | 915.5 | 126.5 | 7.24× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,900.0 | 400.0 | 7.25× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,450.0 | 200.0 | 7.25× faster |
| ones like | 3 elements | 1,408.5 | 194.0 | 7.26× faster |
| Output reuse: nanmax | 512 × 3, float64 | 20,630.0 | 2,840.0 | 7.26× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,820.0 | 250.0 | 7.28× faster |
| unique with inverse indices | 512 elements, int64, reversed | 27,800.0 | 3,800.0 | 7.32× faster |
| prod | 3 elements | 1,453.5 | 198.5 | 7.32× faster |
| isposinf | 3 elements | 2,103.5 | 287.0 | 7.33× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 60,855.0 | 8,290.0 | 7.34× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,005.0 | 8,230.0 | 7.41× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,450.0 | 600.0 | 7.42× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,270.0 | 980.0 | 7.42× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| Arguments: interp period | 8 elements | 11,175.0 | 1,490.0 | 7.50× faster |
| indices | 2 × 2 | 2,552.5 | 338.0 | 7.55× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 61,710.0 | 8,170.0 | 7.55× faster |
| Output reuse: prod | 8 × 3, float64 | 1,965.0 | 260.0 | 7.56× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,370.0 | 440.0 | 7.66× faster |
| mean | 1,024 elements | 3,220.0 | 418.0 | 7.70× faster |
| Output reuse: sum | 8 × 3, float64 | 2,080.0 | 270.0 | 7.70× faster |
| random.uniform | 3 elements | 2,049.0 | 265.5 | 7.72× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| zeros like | 1,024 elements | 1,465.6 | 188.7 | 7.77× faster |
| ones like | 1,024 elements | 1,906.0 | 245.0 | 7.78× faster |
| mean function: out | 512 × 4 × 3, float64 | 62,955.0 | 8,055.0 | 7.82× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 317,185.0 | 40,435.0 | 7.84× faster |
| round | 3 elements | 1,109.7 | 141.0 | 7.87× faster |
| ones | 3 elements | 935.9 | 118.7 | 7.88× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,820.0 | 230.0 | 7.91× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,390.0 | 660.0 | 8.17× faster |
| cumsum | 3 elements | 1,698.0 | 206.0 | 8.24× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,910.0 | 230.0 | 8.30× faster |
| sum method: out | 512 × 4 × 3, float64 | 57,145.0 | 6,835.0 | 8.36× faster |
| isneginf | 3 elements | 1,695.0 | 201.5 | 8.41× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,560.0 | 660.0 | 8.42× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 57,595.0 | 6,730.0 | 8.56× faster |
| hstack | 3 elements | 1,764.0 | 205.5 | 8.58× faster |
| linspace | 1,024 elements | 6,310.2 | 733.3 | 8.61× faster |
| 3D vector dot product | pre-existing rows | 714.2 | 82.9 | 8.62× faster |
| Output reuse: all | 8 × 3, float64 | 2,155.0 | 250.0 | 8.62× faster |
| clip | 3 elements | 2,107.1 | 242.6 | 8.69× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,660.0 | 190.0 | 8.74× faster |
| linspace: dtype=int64 | 8 samples | 6,495.0 | 740.0 | 8.78× faster |
| 2D vector dot product | pre-existing rows | 730.9 | 82.9 | 8.82× faster |
| dot | 3 elements | 732.5 | 83.0 | 8.83× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 58,895.0 | 6,630.0 | 8.88× faster |
| interp.periodic | 3 elements | 11,009.0 | 1,238.5 | 8.89× faster |
| unique: return index | 8 elements | 5,620.0 | 630.0 | 8.92× faster |
| any | 3 elements | 2,277.5 | 253.5 | 8.98× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| diagflat | 3 elements | 4,282.5 | 472.5 | 9.06× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,535.0 | 610.0 | 9.07× faster |
| outer | 3 elements | 2,476.5 | 271.0 | 9.14× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,830.0 | 200.0 | 9.15× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,600.0 | 500.0 | 9.20× faster |
| Output reuse: any | 8 × 3, float64 | 2,210.0 | 240.0 | 9.21× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 19,400.0 | 2,100.0 | 9.24× faster |
| zeros like | 3 elements | 1,166.1 | 126.2 | 9.24× faster |
| diagflat | 32 elements | 4,776.0 | 516.5 | 9.25× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,700.0 | 400.0 | 9.25× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 20,450.0 | 2,200.0 | 9.30× faster |
| tile | 1,024 elements | 3,948.0 | 423.5 | 9.32× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 300.0 | 9.33× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 19,700.0 | 2,100.0 | 9.38× faster |
| ptp | 3 elements | 2,565.5 | 267.0 | 9.61× faster |
| Output reuse: all | 512 × 3, float64 | 9,450.0 | 980.0 | 9.64× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 300.0 | 9.67× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,335.0 | 240.0 | 9.73× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 19,650.0 | 2,000.0 | 9.83× faster |
| linspace: dtype=float64 | 8 samples | 5,760.0 | 585.0 | 9.85× faster |
| cumprod | 3 elements | 1,620.8 | 163.8 | 9.89× faster |
| unique: axis=0, return counts | 512 × 2 | 231,770.0 | 23,150.0 | 10.01× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 23,155.0 | 2,300.0 | 10.07× faster |
| amax | 3 elements | 1,398.1 | 137.5 | 10.17× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 22,400.0 | 2,180.0 | 10.28× faster |
| amin | 3 elements | 1,424.3 | 137.1 | 10.39× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 22,520.0 | 2,160.0 | 10.43× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,275.0 | 215.0 | 10.58× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,690.0 | 440.0 | 10.66× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,715.0 | 440.0 | 10.72× faster |
| unique: axis=0, return index | 512 × 2 | 257,530.0 | 23,760.0 | 10.84× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 19,525.0 | 1,760.0 | 11.09× faster |
| 3D vector squared length | pre-existing rows | 812.6 | 73.2 | 11.10× faster |
| sum | 3 elements | 1,526.1 | 136.7 | 11.16× faster |
| 2D vector squared length | pre-existing rows | 811.7 | 72.5 | 11.20× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 281,215.0 | 24,875.0 | 11.31× faster |
| mean | 3 elements | 2,727.5 | 237.5 | 11.48× faster |
| squared length | 3 elements | 868.1 | 75.2 | 11.54× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 25,400.0 | 2,200.0 | 11.55× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,465.0 | 300.0 | 11.55× faster |
| nansum | 3 elements, finite/NaN | 4,381.5 | 376.5 | 11.64× faster |
| linspace: endpoint=False | 8 samples | 4,220.0 | 360.0 | 11.72× faster |
| linspace: dtype=bool | 8 samples | 6,920.0 | 590.0 | 11.73× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,770.0 | 235.0 | 11.79× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,430.0 | 290.0 | 11.83× faster |
| linspace: retstep=True | 8 samples | 5,000.0 | 420.0 | 11.90× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,500.0 | 1,200.0 | 12.08× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,650.0 | 1,200.0 | 12.21× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,580.0 | 290.0 | 12.34× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,900.0 | 1,200.0 | 12.42× faster |
| unique with inverse indices | 512 elements, float64, reversed | 27,900.0 | 2,200.0 | 12.68× faster |
| roll | 1,024 elements | 9,273.0 | 718.0 | 12.92× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,800.0 | 1,200.0 | 13.17× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,800.0 | 1,200.0 | 13.17× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,500.0 | 1,100.0 | 13.18× faster |
| tile | 3 elements | 2,717.0 | 203.5 | 13.35× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,350.0 | 400.0 | 13.38× faster |
| unravel index | 1,024 elements | 15,404.0 | 1,110.5 | 13.87× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 15,400.0 | 1,100.0 | 14.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,700.0 | 1,100.0 | 14.27× faster |
| 3D vector distance | pre-existing rows | 2,095.6 | 146.6 | 14.29× faster |
| 2D vector distance | pre-existing rows | 2,060.7 | 143.8 | 14.33× faster |
| squared distance | 3 elements | 1,390.2 | 95.7 | 14.53× faster |
| distance | 3 elements | 2,083.1 | 143.2 | 14.55× faster |
| argwhere | 3 elements | 2,387.6 | 161.9 | 14.75× faster |
| 3D vector length (norm) | pre-existing rows | 1,393.5 | 93.8 | 14.86× faster |
| linalg.norm | 3 elements | 1,369.3 | 92.0 | 14.88× faster |
| any | 1,024 elements | 3,786.5 | 253.0 | 14.97× faster |
| 3D vector squared distance | pre-existing rows | 1,353.4 | 89.7 | 15.09× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,300.0 | 350.0 | 15.14× faster |
| 2D vector length (norm) | pre-existing rows | 1,398.0 | 91.9 | 15.21× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,200.0 | 210.0 | 15.24× faster |
| all | 3 elements | 2,152.3 | 140.4 | 15.33× faster |
| random.randint | 3 elements | 4,934.5 | 320.0 | 15.42× faster |
| 2D vector squared distance | pre-existing rows | 1,352.2 | 87.1 | 15.52× faster |
| Output reuse: mean | 8 × 3, float64 | 4,350.0 | 280.0 | 15.54× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,250.0 | 900.0 | 15.83× faster |
| linspace: array endpoints, axis=1 | 8 samples | 15,115.0 | 940.0 | 16.08× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,600.0 | 900.0 | 16.22× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,910.0 | 240.0 | 16.29× faster |
| Output reuse: var | 8 × 3, float64 | 10,620.0 | 650.0 | 16.34× faster |
| determinant | 3 × 3 | 2,943.0 | 180.0 | 16.35× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,900.0 | 900.0 | 16.56× faster |
| linalg.det | 3 × 3 | 2,982.8 | 180.1 | 16.56× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,500.0 | 800.0 | 16.88× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,800.0 | 800.0 | 17.25× faster |
| Output reuse: std | 8 × 3, float64 | 11,305.0 | 650.0 | 17.39× faster |
| normalize | 3 elements | 2,268.1 | 128.0 | 17.72× faster |
| 3D vector normalization | pre-existing rows | 2,327.4 | 127.8 | 18.21× faster |
| nanmin | 3 elements, finite/NaN | 3,022.0 | 163.0 | 18.54× faster |
| 2D vector normalization | pre-existing rows | 2,347.8 | 126.3 | 18.59× faster |
| nanmax | 3 elements, finite/NaN | 2,869.5 | 153.0 | 18.75× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,150.0 | 800.0 | 18.94× faster |
| unique: return counts | 8 elements | 10,050.0 | 530.0 | 18.96× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,480.0 | 280.0 | 19.57× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,610.0 | 235.0 | 19.62× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,700.0 | 800.0 | 19.62× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 15,750.0 | 800.0 | 19.69× faster |
| Output reuse: any | 512 × 3, float64 | 9,605.0 | 485.0 | 19.80× faster |
| roll | 3 elements | 8,600.5 | 427.0 | 20.14× faster |
| linspace | 3 elements | 5,050.5 | 248.2 | 20.35× faster |
| Arguments: unique equal nan | 8 elements | 9,775.0 | 480.0 | 20.36× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,785.0 | 520.0 | 20.74× faster |
| unique: return index, return counts, return inverse | 8 elements | 18,690.0 | 890.0 | 21.00× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,700.0 | 600.0 | 21.17× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 13,100.0 | 600.0 | 21.83× faster |
| Arguments: unique options | 8 elements | 18,600.0 | 850.0 | 21.88× faster |
| unique with inverse indices | 8 elements, int64, reversed | 13,200.0 | 600.0 | 22.00× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 13,200.0 | 600.0 | 22.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 13,250.0 | 600.0 | 22.08× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 13,250.0 | 600.0 | 22.08× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,625.0 | 510.0 | 22.79× faster |
| Array protocol: contains | 3 int64 elements | 1,693.1 | 70.7 | 23.95× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,815.0 | 450.0 | 24.03× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,600.0 | 600.0 | 24.33× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,700.0 | 600.0 | 24.50× faster |
| Arguments: var correction | 8 × 3, float64 | 11,005.0 | 440.0 | 25.01× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,350.0 | 450.0 | 25.22× faster |
| Arguments: std correction | 8 × 3, float64 | 11,535.0 | 410.0 | 28.13× faster |
| unique | 3 elements | 7,600.0 | 267.4 | 28.42× faster |
| std | 3 elements | 9,892.5 | 302.5 | 32.70× faster |
| isclose | 3 elements | 15,801.5 | 452.0 | 34.96× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 43,680.0 | 1,065.0 | 41.01× faster |
| unique: axis=0, return index | 8 × 2 | 36,415.0 | 710.0 | 51.29× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 51,100.0 | 930.0 | 54.95× faster |
| unique: axis=0, return counts | 8 × 2 | 43,405.0 | 720.0 | 60.28× faster |
| allclose | 3 elements | 18,062.5 | 277.5 | 65.09× faster |
| cross | 3 elements | 17,282.0 | 138.1 | 125.14× faster |
| 3D vector cross product | pre-existing rows | 18,360.0 | 138.3 | 132.75× faster |
| Array protocol: repr | 3 int64 elements | 21,764.0 | 104.6 | 208.07× faster |
| coplanar | 4 points | 22,212.0 | 68.0 | 326.65× faster |
| coplanar | 1,024 points | 1,409,733.0 | 2,108.5 | 668.60× faster |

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
