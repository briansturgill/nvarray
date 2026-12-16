# nvarray common-path full benchmark (amd64, windows)

**2026-12-15 18:26 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1894/1997**
Median nvarray vs NumPy: **2.54× faster** · Average nvarray vs NumPy: **4.46× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: floor **NumPy wins** | 512 × 3, float64 | 830.0 | 3,130.0 | 3.77× slower |
| argmin **NumPy wins** | 1,024 elements | 1,386.5 | 4,750.5 | 3.43× slower |
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 870.0 | 2,880.0 | 3.31× slower |
| Output reuse: ceil **NumPy wins** | 512 × 3, float64 | 830.0 | 2,720.0 | 3.28× slower |
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 840.0 | 2,720.0 | 3.24× slower |
| maximum **NumPy wins** | 1,024 elements | 833.0 | 2,384.3 | 2.86× slower |
| minimum **NumPy wins** | 1,024 elements | 910.5 | 2,573.6 | 2.83× slower |
| ceil **NumPy wins** | 1,024 elements | 785.5 | 2,188.8 | 2.79× slower |
| argmax **NumPy wins** | 1,024 elements | 1,270.0 | 3,518.5 | 2.77× slower |
| floor **NumPy wins** | 1,024 elements | 792.9 | 2,185.1 | 2.76× slower |
| trunc **NumPy wins** | 1,024 elements | 762.5 | 1,938.0 | 2.54× slower |
| fmax **NumPy wins** | 1,024 elements | 918.5 | 2,300.5 | 2.50× slower |
| fmin **NumPy wins** | 1,024 elements | 883.0 | 2,210.0 | 2.50× slower |
| fmin.different **NumPy wins** | 1,024 elements | 840.0 | 2,007.5 | 2.39× slower |
| rint **NumPy wins** | 1,024 elements | 777.5 | 1,689.5 | 2.17× slower |
| 2D function addition with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 2,200.0 | 4,200.0 | 1.91× slower |
| Output reuse: isnan **NumPy wins** | 512 × 3, float64 | 690.0 | 1,310.0 | 1.90× slower |
| 2D operator addition with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 2,150.0 | 4,000.0 | 1.86× slower |
| Output reuse: isfinite **NumPy wins** | 512 × 3, float64 | 730.0 | 1,310.0 | 1.79× slower |
| Output reuse: round **NumPy wins** | 512 × 3, float64 | 1,700.0 | 2,890.0 | 1.70× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 2,664.3 | 4,425.3 | 1.66× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 1,450.0 | 2,395.0 | 1.65× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 1,510.0 | 2,390.0 | 1.58× slower |
| 2D function less-than with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 2,200.0 | 3,400.0 | 1.55× slower |
| Array method: min **NumPy wins** | 1,024 elements | 1,005.3 | 1,494.1 | 1.49× slower |
| 2D operator less-than with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 2,300.0 | 3,400.0 | 1.48× slower |
| in-place mod **NumPy wins** | 1,024 elements | 8,100.0 | 11,800.0 | 1.46× slower |
| Output reuse: sqrt **NumPy wins** | 512 × 3, float64 | 1,660.0 | 2,370.0 | 1.43× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 730.0 | 1,040.0 | 1.42× slower |
| Output reuse: fmax **NumPy wins** | 512 × 3, float64 | 1,500.0 | 2,090.0 | 1.39× slower |
| Array method: max **NumPy wins** | 1,024 elements | 979.1 | 1,337.3 | 1.37× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 3,382.9 | 4,603.5 | 1.36× slower |
| logical xor **NumPy wins** | 1,024 elements | 2,074.7 | 2,779.3 | 1.34× slower |
| logical and **NumPy wins** | 1,024 elements | 1,543.7 | 2,064.5 | 1.34× slower |
| Output reuse: maximum **NumPy wins** | 512 × 3, float64 | 1,480.0 | 1,960.0 | 1.32× slower |
| Output reuse: clip **NumPy wins** | 512 × 3, float64 | 2,910.0 | 3,835.0 | 1.32× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,100.0 | 5,400.0 | 1.32× slower |
| Output reuse: minimum **NumPy wins** | 512 × 3, float64 | 1,500.0 | 1,970.0 | 1.31× slower |
| sqrt **NumPy wins** | 1,024 elements | 1,201.8 | 1,572.4 | 1.31× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,200.0 | 6,800.0 | 1.31× slower |
| Output reuse: fmin **NumPy wins** | 512 × 3, float64 | 1,500.0 | 1,960.0 | 1.31× slower |
| Output reuse: signbit **NumPy wins** | 512 × 3, float64 | 660.0 | 860.0 | 1.30× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,300.0 | 5,600.0 | 1.30× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,360.0 | 1,700.0 | 1.25× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,700.0 | 7,100.0 | 1.25× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 21,900.0 | 27,100.0 | 1.24× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 21,700.0 | 26,800.0 | 1.24× slower |
| not equal **NumPy wins** | 1,024 elements | 711.8 | 870.2 | 1.22× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,700.0 | 5,700.0 | 1.21× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,800.0 | 7,000.0 | 1.21× slower |
| equal **NumPy wins** | 1,024 elements | 736.4 | 885.4 | 1.20× slower |
| Arguments: round decimals **NumPy wins** | 512 × 3, float64 | 4,265.0 | 5,110.0 | 1.20× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 22,300.0 | 26,700.0 | 1.20× slower |
| searchsorted **NumPy wins** | 1,024 elements | 15,856.5 | 18,942.0 | 1.19× slower |
| Output reuse: sign **NumPy wins** | 512 × 3, float64 | 1,520.0 | 1,810.0 | 1.19× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 22,600.0 | 26,700.0 | 1.18× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,350.0 | 7,500.0 | 1.18× slower |
| integer mod **NumPy wins** | 1,024 elements, int64 | 7,973.6 | 9,014.0 | 1.13× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,700.0 | 5,300.0 | 1.13× slower |
| integer remainder **NumPy wins** | 1,024 elements, int64 | 8,010.7 | 9,017.0 | 1.13× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 21,900.0 | 24,400.0 | 1.11× slower |
| integer operator.remainder **NumPy wins** | 1,024 elements, int64 | 8,094.4 | 9,004.1 | 1.11× slower |
| true divide **NumPy wins** | 1,024 elements | 1,031.8 | 1,130.0 | 1.10× slower |
| divide **NumPy wins** | 1,024 elements | 1,013.2 | 1,106.1 | 1.09× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 21,850.0 | 23,800.0 | 1.09× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 3,500.0 | 3,800.0 | 1.09× slower |
| 2D mean reduction **NumPy wins** | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,100.0 | 9,800.0 | 1.08× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,200.0 | 6,650.0 | 1.07× slower |
| sqrt out **NumPy wins** | 512 elements | 830.0 | 890.0 | 1.07× slower |
| Arguments: clip bounds **NumPy wins** | 512 × 3, float64 | 3,050.0 | 3,260.0 | 1.07× slower |
| logical or **NumPy wins** | 1,024 elements | 1,528.9 | 1,627.1 | 1.06× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,500.0 | 6,900.0 | 1.06× slower |
| 2D mean reduction **NumPy wins** | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,100.0 | 9,600.0 | 1.05× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,500.0 | 6,850.0 | 1.05× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,900.0 | 4,100.0 | 1.05× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 22,550.0 | 23,700.0 | 1.05× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 55,800.0 | 58,600.0 | 1.05× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,400.0 | 5,650.0 | 1.05× slower |
| Arguments: divmod partial out **NumPy wins** | 512 × 3, float64 | 18,750.0 | 19,495.0 | 1.04× slower |
| Output reuse: right shift **NumPy wins** | 512 × 3, int64 | 1,590.0 | 1,650.0 | 1.04× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 22,800.0 | 23,650.0 | 1.04× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, reversed | 56,600.0 | 58,600.0 | 1.04× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,400.0 | 5,550.0 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 94.0 | 96.5 | 1.03× slower |
| 2D axis 1 sum **NumPy wins** | 48 × 64 source, float64, reversed | 3,800.0 | 3,900.0 | 1.03× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,000.0 | 4,100.0 | 1.02× slower |
| Output reuse: left shift **NumPy wins** | 512 × 3, int64 | 1,370.0 | 1,400.0 | 1.02× slower |
| sin out **NumPy wins** | 512 elements | 2,985.0 | 3,050.0 | 1.02× slower |
| asarray **NumPy wins** | 1,024 elements | 94.5 | 96.5 | 1.02× slower |
| 2D mean reduction **NumPy wins** | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,600.0 | 9,800.0 | 1.02× slower |
| Output reuse: arcsinh **NumPy wins** | 512 × 3, float64 | 28,030.0 | 28,545.0 | 1.02× slower |
| Output reuse: not equal **NumPy wins** | 512 × 3, float64 | 920.0 | 935.0 | 1.02× slower |
| round **NumPy wins** | 1,024 elements | 1,590.5 | 1,616.1 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 94.0 | 95.5 | 1.02× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,400.0 | 7,500.0 | 1.01× slower |
| 2D exp finite-domain **NumPy wins** | 48 × 64, float64, reversed | 15,300.0 | 15,500.0 | 1.01× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,150.0 | 4,200.0 | 1.01× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 18,750.0 | 18,900.0 | 1.01× slower |
| Output reuse: log2 **NumPy wins** | 512 × 3, float64 | 13,320.0 | 13,350.0 | 1.00× slower |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,100.0 | 4,100.0 | same speed |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 16,100.0 | 16,100.0 | same speed |
| asarray | 3 elements | 95.5 | 95.5 | same speed |
| frombuffer.writable | 1,024 elements | 271.0 | 271.0 | same speed |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 74,985.0 | 74,870.0 | 1.00× faster |
| Output reuse: divmod | 512 × 3, float64 | 21,980.0 | 21,935.0 | 1.00× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,960.0 | 9,935.0 | 1.00× faster |
| random.rand | 1,024 elements | 7,209.5 | 7,176.0 | 1.00× faster |
| Array protocol: len | 1,024 int64 elements | 53.9 | 53.6 | 1.01× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,200.0 | 16,100.0 | 1.01× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,700.0 | 5,650.0 | 1.01× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 25,100.0 | 24,800.0 | 1.01× faster |
| Output reuse: log | 512 × 3, float64 | 8,150.0 | 7,995.0 | 1.02× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 21,000.0 | 20,600.0 | 1.02× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 15,700.0 | 15,400.0 | 1.02× faster |
| exp | 1,024 elements | 5,722.0 | 5,610.5 | 1.02× faster |
| Output reuse: log1p | 512 × 3, float64 | 10,835.0 | 10,620.0 | 1.02× faster |
| isnan | 1,024 elements | 869.0 | 851.0 | 1.02× faster |
| around | 1,024 elements | 1,801.0 | 1,763.5 | 1.02× faster |
| arcsin | 1,024 elements | 6,875.5 | 6,731.5 | 1.02× faster |
| Array protocol: len | 3 int64 elements | 54.9 | 53.7 | 1.02× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 27,100.0 | 26,500.0 | 1.02× faster |
| Output reuse: power | 512 × 3, float64 | 27,460.0 | 26,850.0 | 1.02× faster |
| Output reuse: tan | 512 × 3, float64 | 6,580.0 | 6,430.0 | 1.02× faster |
| pow | 1,024 elements | 18,832.0 | 18,373.0 | 1.02× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 19,400.0 | 18,900.0 | 1.03× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 77,090.0 | 75,090.0 | 1.03× faster |
| power | 1,024 elements | 18,885.0 | 18,357.0 | 1.03× faster |
| Output reuse: less | 512 × 3, float64 | 960.0 | 930.0 | 1.03× faster |
| Output reuse: equal | 512 × 3, float64 | 940.0 | 910.0 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 18,200.0 | 17,600.0 | 1.03× faster |
| arcsinh | 1,024 elements | 19,186.5 | 18,540.5 | 1.03× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,530.0 | 3,410.0 | 1.04× faster |
| round.decimals | 1,024 elements | 4,508.5 | 4,346.0 | 1.04× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 26,900.0 | 25,900.0 | 1.04× faster |
| Output reuse: sinh | 512 × 3, float64 | 12,790.0 | 12,305.0 | 1.04× faster |
| log2 | 1,024 elements | 9,286.0 | 8,926.5 | 1.04× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 25,800.0 | 24,800.0 | 1.04× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 17,900.0 | 17,200.0 | 1.04× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,200.0 | 5,950.0 | 1.04× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 16,050.0 | 15,400.0 | 1.04× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,600.0 | 9,200.0 | 1.04× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 16,800.0 | 16,100.0 | 1.04× faster |
| isfinite | 1,024 elements | 960.5 | 920.0 | 1.04× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,200.0 | 2,100.0 | 1.05× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,900.0 | 16,100.0 | 1.05× faster |
| Output reuse: log10 | 512 × 3, float64 | 8,800.0 | 8,350.0 | 1.05× faster |
| Output reuse: expm1 | 512 × 3, float64 | 9,740.0 | 9,235.0 | 1.05× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,400.0 | 15,500.0 | 1.06× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 21,800.0 | 20,600.0 | 1.06× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,600.0 | 3,400.0 | 1.06× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 20,540.0 | 19,380.0 | 1.06× faster |
| arctan2 | 1,024 elements | 13,744.0 | 12,931.5 | 1.06× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,800.0 | 12,000.0 | 1.07× faster |
| log10 | 1,024 elements | 6,130.5 | 5,744.5 | 1.07× faster |
| Output reuse: exp | 512 × 3, float64 | 8,720.0 | 8,170.0 | 1.07× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 8,900.0 | 1.07× faster |
| log1p | 1,024 elements | 7,888.5 | 7,389.0 | 1.07× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 18,800.0 | 17,600.0 | 1.07× faster |
| Output reuse: greater | 512 × 3, float64 | 930.0 | 870.0 | 1.07× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,450.0 | 8,830.0 | 1.07× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| expm1 | 1,024 elements | 6,422.0 | 5,975.0 | 1.07× faster |
| less | 1,024 elements | 683.8 | 635.7 | 1.08× faster |
| Array method: tobytes | 3 elements | 102.2 | 95.0 | 1.08× faster |
| Output reuse: sin | 512 × 3, float64 | 5,095.0 | 4,730.0 | 1.08× faster |
| sinh | 1,024 elements | 9,069.0 | 8,404.0 | 1.08× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 19,000.0 | 17,600.0 | 1.08× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 13,300.0 | 12,300.0 | 1.08× faster |
| arccos | 1,024 elements | 7,014.7 | 6,469.4 | 1.08× faster |
| around.decimals | 1,024 elements | 4,476.0 | 4,117.0 | 1.09× faster |
| logical not | 1,024 elements | 1,215.8 | 1,113.2 | 1.09× faster |
| hypot | 1,024 elements | 5,106.5 | 4,675.2 | 1.09× faster |
| divmod | 1,024 elements | 14,155.0 | 12,955.0 | 1.09× faster |
| Output reuse: cos | 512 × 3, float64 | 4,765.0 | 4,355.0 | 1.09× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,335.0 | 7,610.0 | 1.10× faster |
| log | 1,024 elements | 6,031.0 | 5,500.5 | 1.10× faster |
| tan | 1,024 elements | 6,582.8 | 5,994.3 | 1.10× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 3,550.0 | 1.10× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 82,745.0 | 75,210.0 | 1.10× faster |
| greater | 1,024 elements | 703.9 | 636.2 | 1.11× faster |
| Output reuse: hypot | 512 × 3, float64 | 7,540.0 | 6,780.0 | 1.11× faster |
| Output reuse: floor divide | 512 × 3, float64 | 24,540.0 | 22,000.0 | 1.12× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 83,665.0 | 74,980.0 | 1.12× faster |
| integer divmod | 1,024 elements, int64 | 9,081.1 | 8,130.3 | 1.12× faster |
| operator.divmod | 1,024 elements | 9,366.7 | 8,357.8 | 1.12× faster |
| Array method: tobytes | 1,024 elements | 244.8 | 217.8 | 1.12× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,050.0 | 3,600.0 | 1.12× faster |
| ptp | 1,024 elements | 2,842.5 | 2,526.5 | 1.13× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 21,400.0 | 19,000.0 | 1.13× faster |
| Array method: tolist | 3 elements | 142.4 | 126.1 | 1.13× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,500.0 | 19,000.0 | 1.13× faster |
| Array protocol: reversed | 3 int64 elements | 344.8 | 303.5 | 1.14× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,800.0 | 9,500.0 | 1.14× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,100.0 | 3,600.0 | 1.14× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,700.0 | 19,050.0 | 1.14× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 21,600.0 | 18,950.0 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 76,820.0 | 67,279.5 | 1.14× faster |
| integer equal | 1,024 elements, int64 | 759.7 | 661.0 | 1.15× faster |
| Output reuse: less equal | 512 × 3, float64 | 920.0 | 800.0 | 1.15× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,220.0 | 2,795.0 | 1.15× faster |
| cos | 1,024 elements | 4,356.0 | 3,780.1 | 1.15× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 91,706.5 | 79,479.5 | 1.15× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,750.0 | 4,100.0 | 1.16× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 10,100.0 | 8,700.0 | 1.16× faster |
| integer not equal | 1,024 elements, int64 | 802.7 | 691.4 | 1.16× faster |
| Array method: tolist | 1,024 elements | 17,072.0 | 14,676.0 | 1.16× faster |
| floor divide | 1,024 elements | 15,067.0 | 12,949.5 | 1.16× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,500.0 | 18,450.0 | 1.17× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 3,600.0 | 1.17× faster |
| Output reuse: greater equal | 512 × 3, float64 | 910.0 | 780.0 | 1.17× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 21,600.0 | 18,500.0 | 1.17× faster |
| sin | 1,024 elements | 4,278.5 | 3,656.1 | 1.17× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 69,206.0 | 58,921.0 | 1.17× faster |
| interp | 1,024 elements | 8,230.0 | 6,980.0 | 1.18× faster |
| vecdot | 1,024 elements | 960.0 | 814.0 | 1.18× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 1,100.0 | 1.18× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 55,622.0 | 46,971.5 | 1.18× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 3,800.0 | 1.18× faster |
| left shift | 1,024 elements | 1,585.5 | 1,336.9 | 1.19× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 10,000.0 | 8,400.0 | 1.19× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 22,650.0 | 19,000.0 | 1.19× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 835.0 | 700.0 | 1.19× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,550.0 | 18,900.0 | 1.19× faster |
| right shift | 1,024 elements | 2,123.3 | 1,779.6 | 1.19× faster |
| integer less | 1,024 elements, int64 | 790.4 | 660.1 | 1.20× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,400.0 | 7,800.0 | 1.21× faster |
| integer less equal | 1,024 elements, int64 | 795.6 | 659.9 | 1.21× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,100.0 | 5,000.0 | 1.22× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,650.0 | 3,800.0 | 1.22× faster |
| Array method: tolist.rows | 3 × 3 float64 | 239.5 | 195.5 | 1.23× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,700.0 | 7,900.0 | 1.23× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,500.0 | 18,300.0 | 1.23× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Arguments: array copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 14,040.0 | 11,400.0 | 1.23× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,800.0 | 17,700.0 | 1.23× faster |
| sign | 1,024 elements | 1,594.7 | 1,293.6 | 1.23× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 24,600.0 | 19,900.0 | 1.24× faster |
| greater equal | 1,024 elements | 711.1 | 575.2 | 1.24× faster |
| vector norm: ord=3, axis=0 | 512 elements | 14,095.0 | 11,390.0 | 1.24× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,640.0 | 1,325.0 | 1.24× faster |
| amin | 1,024 elements | 1,609.7 | 1,297.9 | 1.24× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,200.0 | 18,700.0 | 1.24× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 5,100.0 | 4,100.0 | 1.24× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,100.0 | 4,900.0 | 1.24× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,600.0 | 5,300.0 | 1.25× faster |
| integer greater equal | 1,024 elements, int64 | 905.8 | 727.3 | 1.25× faster |
| less equal | 1,024 elements | 707.3 | 567.3 | 1.25× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,250.0 | 17,800.0 | 1.25× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,500.0 | 4,400.0 | 1.25× faster |
| Array method: transpose | 3 elements | 283.5 | 226.5 | 1.25× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,725.0 | 2,170.0 | 1.26× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,050.0 | 18,300.0 | 1.26× faster |
| isinf | 1,024 elements | 970.5 | 769.0 | 1.26× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,300.0 | 3,400.0 | 1.26× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,800.0 | 17,200.0 | 1.27× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,260.0 | 1,780.0 | 1.27× faster |
| clip | 1,024 elements | 2,754.1 | 2,167.5 | 1.27× faster |
| operator.left shift | 1,024 elements | 1,728.4 | 1,358.7 | 1.27× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 24,650.0 | 19,350.0 | 1.27× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,100.0 | 4,000.0 | 1.27× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,700.0 | 2,900.0 | 1.28× faster |
| Array method: transpose | 1,024 elements | 279.5 | 219.0 | 1.28× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,400.0 | 5,010.0 | 1.28× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,100.0 | 7,900.0 | 1.28× faster |
| operator.right shift | 1,024 elements | 2,075.6 | 1,622.2 | 1.28× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,100.0 | 3,200.0 | 1.28× faster |
| amax | 1,024 elements | 1,629.6 | 1,269.1 | 1.28× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,400.0 | 4,200.0 | 1.29× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| Output reuse: argmin | 512 × 3, float64 | 6,160.0 | 4,780.0 | 1.29× faster |
| random.uniform | 1,024 elements | 9,293.0 | 7,207.5 | 1.29× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,300.0 | 7,200.0 | 1.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,200.0 | 1,700.0 | 1.29× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 850.0 | 1.29× faster |
| integer operator.less | 1,024 elements, int64 | 834.8 | 644.7 | 1.29× faster |
| integer operator.not equal | 1,024 elements, int64 | 917.2 | 707.3 | 1.30× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,500.0 | 5,000.0 | 1.30× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,550.0 | 7,300.0 | 1.31× faster |
| Output reuse: log2 | 8 × 3, float64 | 590.0 | 450.0 | 1.31× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,530.0 | 1,160.0 | 1.32× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 3,700.0 | 1.32× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,200.0 | 7,700.0 | 1.32× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 10,200.0 | 7,700.0 | 1.32× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,650.0 | 2,000.0 | 1.32× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,700.0 | 4,300.0 | 1.33× faster |
| arctan | 1,024 elements | 6,998.0 | 5,276.5 | 1.33× faster |
| bincount | 1,024 elements | 1,544.0 | 1,164.0 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,800.0 | 2,100.0 | 1.33× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 29,160.0 | 21,860.0 | 1.33× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 5,100.0 | 3,800.0 | 1.34× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,300.0 | 3,200.0 | 1.34× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,300.0 | 7,650.0 | 1.35× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 180.0 | 133.5 | 1.35× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,300.0 | 1,700.0 | 1.35× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,900.0 | 5,100.0 | 1.35× faster |
| Output reuse: sinh | 8 × 3, float64 | 600.0 | 440.0 | 1.36× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,200.0 | 3,800.0 | 1.37× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 6,300.0 | 4,600.0 | 1.37× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,450.0 | 13,400.0 | 1.38× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,400.0 | 13,300.0 | 1.38× faster |
| integer operator.greater | 1,024 elements, int64 | 889.1 | 642.2 | 1.38× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,600.0 | 2,600.0 | 1.38× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,410.0 | 1,015.0 | 1.39× faster |
| Output reuse: log1p | 8 × 3, float64 | 570.0 | 410.0 | 1.39× faster |
| Output reuse: arcsin | 8 × 3, float64 | 570.0 | 410.0 | 1.39× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,600.0 | 3,300.0 | 1.39× faster |
| Output reuse: log | 8 × 3, float64 | 530.0 | 380.0 | 1.39× faster |
| linspace: array endpoints, axis=1 | 512 samples | 26,305.0 | 18,810.0 | 1.40× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,500.0 | 2,500.0 | 1.40× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,495.0 | 3,210.0 | 1.40× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 3,650.0 | 2,600.0 | 1.40× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,600.0 | 4,700.0 | 1.40× faster |
| Output reuse: log10 | 8 × 3, float64 | 520.0 | 370.0 | 1.41× faster |
| Output reuse: exp | 8 × 3, float64 | 520.0 | 370.0 | 1.41× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 3,200.0 | 1.41× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 20,050.0 | 14,250.0 | 1.41× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,900.0 | 4,900.0 | 1.41× faster |
| integer operator.less equal | 1,024 elements, int64 | 946.6 | 671.9 | 1.41× faster |
| Output reuse: expm1 | 8 × 3, float64 | 550.0 | 390.0 | 1.41× faster |
| Arguments: bincount weights | 512 elements | 1,160.0 | 820.0 | 1.41× faster |
| float64 | scalar 1,024 | 133.0 | 94.0 | 1.41× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,100.0 | 3,600.0 | 1.42× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,800.0 | 4,800.0 | 1.42× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,800.0 | 4,800.0 | 1.42× faster |
| Array method: reshape | 1,024 elements | 233.1 | 164.5 | 1.42× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,400.0 | 4,510.0 | 1.42× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,700.0 | 3,300.0 | 1.42× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 3,000.0 | 2,105.0 | 1.43× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,270.0 | 890.0 | 1.43× faster |
| iterable | 3 elements | 132.0 | 92.5 | 1.43× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,000.0 | 3,500.0 | 1.43× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,000.0 | 2,800.0 | 1.43× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,545.0 | 3,880.0 | 1.43× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 3,700.0 | 1.43× faster |
| in-place floor divide | 1,024 elements | 2,150.0 | 1,500.0 | 1.43× faster |
| Output reuse: degrees | 8 × 3, float64 | 430.0 | 300.0 | 1.43× faster |
| integer operator.greater equal | 1,024 elements, int64 | 969.2 | 674.6 | 1.44× faster |
| frombuffer.writable | 3 elements | 360.0 | 250.5 | 1.44× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,860.0 | 1,990.0 | 1.44× faster |
| float64 | scalar 3 | 132.5 | 92.0 | 1.44× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,300.0 | 12,700.0 | 1.44× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,225.0 | 850.0 | 1.44× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 21,050.0 | 14,600.0 | 1.44× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,200.0 | 3,600.0 | 1.44× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,200.0 | 3,600.0 | 1.44× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,950.0 | 14,400.0 | 1.45× faster |
| integer operator.equal | 1,024 elements, int64 | 987.3 | 677.2 | 1.46× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,760.0 | 4,635.0 | 1.46× faster |
| power | 3 elements | 493.6 | 338.2 | 1.46× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 22,200.0 | 15,200.0 | 1.46× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,000.0 | 13,600.0 | 1.47× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 5,000.0 | 3,400.0 | 1.47× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 3,800.0 | 1.47× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 4,000.0 | 2,700.0 | 1.48× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 3,100.0 | 1.48× faster |
| integer negative | 1,024 elements, int64 | 759.4 | 511.5 | 1.48× faster |
| frombuffer.offset | 3 elements | 610.0 | 410.0 | 1.49× faster |
| iterable | 1,024 elements | 132.5 | 89.0 | 1.49× faster |
| integer floor divide | 1,024 elements, int64 | 7,937.4 | 5,316.1 | 1.49× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,400.0 | 3,600.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 750.0 | 500.0 | 1.50× faster |
| count nonzero | 1,024 elements | 1,076.5 | 717.0 | 1.50× faster |
| random.seed | seed value | 1,462.5 | 971.5 | 1.51× faster |
| fromiter | 1,024 elements | 18,064.5 | 11,995.0 | 1.51× faster |
| signbit | 1,024 elements | 935.0 | 619.0 | 1.51× faster |
| random.randint | 1,024 elements | 11,946.0 | 7,903.5 | 1.51× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,200.0 | 4,100.0 | 1.51× faster |
| Output reuse: arctan | 8 × 3, float64 | 560.0 | 370.0 | 1.51× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 5,000.0 | 3,300.0 | 1.52× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,290.0 | 850.0 | 1.52× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,250.0 | 2,800.0 | 1.52× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,600.0 | 3,000.0 | 1.53× faster |
| Output reuse: logical not | 8 × 3, float64 | 430.0 | 280.0 | 1.54× faster |
| integer maximum | 1,024 elements, int64 | 862.2 | 560.6 | 1.54× faster |
| Arguments: empty like shape | 8 × 3, float64 | 400.0 | 260.0 | 1.54× faster |
| pow | 3 elements | 524.3 | 340.6 | 1.54× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,710.0 | 1,110.0 | 1.54× faster |
| Arguments: fromiter count | 512 Python integers | 9,095.0 | 5,895.0 | 1.54× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,100.0 | 1.55× faster |
| Output reuse: power | 8 × 3, float64 | 1,100.0 | 710.0 | 1.55× faster |
| Output reuse: trunc | 8 × 3, float64 | 420.0 | 270.0 | 1.56× faster |
| atleast 1d | 3 elements | 300.5 | 193.0 | 1.56× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,050.0 | 2,600.0 | 1.56× faster |
| operator.floordiv | 1,024 elements | 8,343.0 | 5,355.0 | 1.56× faster |
| Array method: ravel | 1,024 elements | 161.3 | 103.5 | 1.56× faster |
| integer operator.negative | 1,024 elements, int64 | 711.5 | 456.3 | 1.56× faster |
| atleast 1d | 1,024 elements | 301.0 | 193.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,750.0 | 2,400.0 | 1.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,750.0 | 2,400.0 | 1.56× faster |
| Output reuse: divide | 512 × 3, float64 | 1,470.0 | 940.0 | 1.56× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,800.0 | 3,700.0 | 1.57× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,000.0 | 2,550.0 | 1.57× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 565.0 | 360.0 | 1.57× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,400.0 | 2,800.0 | 1.57× faster |
| Output reuse: arccos | 8 × 3, float64 | 550.0 | 350.0 | 1.57× faster |
| copysign | 1,024 elements | 2,886.5 | 1,836.5 | 1.57× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,100.0 | 16,600.0 | 1.57× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,200.0 | 3,300.0 | 1.58× faster |
| remainder | 3 elements | 466.5 | 295.0 | 1.58× faster |
| Array method: prod | 1,024 elements | 2,043.5 | 1,292.0 | 1.58× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 26,000.0 | 16,400.0 | 1.59× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,400.0 | 3,400.0 | 1.59× faster |
| Array method: ravel | 3 elements | 160.3 | 100.9 | 1.59× faster |
| Array method: reshape | 3 elements | 233.6 | 146.7 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 3,200.0 | 1.59× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,750.0 | 14,250.0 | 1.60× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| Arguments: fromiter count | 8 Python integers | 770.0 | 480.0 | 1.60× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 25,850.0 | 16,100.0 | 1.61× faster |
| mod | 3 elements | 478.9 | 297.8 | 1.61× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,225.0 | 760.0 | 1.61× faster |
| Arguments: transpose axes | 512 × 3, float64 | 500.0 | 310.0 | 1.61× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,500.0 | 3,400.0 | 1.62× faster |
| integer minimum | 1,024 elements, int64 | 888.2 | 548.7 | 1.62× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 27,100.0 | 16,700.0 | 1.62× faster |
| multiply | 1,024 elements | 784.5 | 483.3 | 1.62× faster |
| arange | 1,024 elements | 805.8 | 496.3 | 1.62× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,100.0 | 13,600.0 | 1.62× faster |
| Output reuse: copysign | 512 × 3, float64 | 3,970.0 | 2,440.0 | 1.63× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 29,000.0 | 17,800.0 | 1.63× faster |
| var | 1,024 elements | 11,230.0 | 6,892.0 | 1.63× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 451.9 | 277.2 | 1.63× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,900.0 | 3,000.0 | 1.63× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,900.0 | 3,000.0 | 1.63× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 3,000.0 | 1.63× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,900.0 | 3,000.0 | 1.63× faster |
| Arguments: transpose axes | 8 × 3, float64 | 490.0 | 300.0 | 1.63× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 1,100.0 | 1.64× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 1,100.0 | 1.64× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 1,100.0 | 1.64× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,400.0 | 3,300.0 | 1.64× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,800.0 | 13,900.0 | 1.64× faster |
| subtract | 3 elements | 429.6 | 261.9 | 1.64× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,400.0 | 3,900.0 | 1.64× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,600.0 | 16,200.0 | 1.64× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,750.0 | 3,500.0 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 3,100.0 | 1.65× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,100.0 | 3,100.0 | 1.65× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,000.0 | 12,150.0 | 1.65× faster |
| add | 3 elements | 432.6 | 262.4 | 1.65× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,700.0 | 13,750.0 | 1.65× faster |
| flip | 1,024 elements | 476.5 | 288.5 | 1.65× faster |
| flip | 3 elements | 476.5 | 287.5 | 1.66× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 2,050.0 | 1.66× faster |
| bitwise xor | 1,024 elements | 1,109.5 | 668.6 | 1.66× faster |
| integer greater | 1,024 elements, int64 | 1,172.3 | 706.3 | 1.66× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,900.0 | 2,950.0 | 1.66× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,900.0 | 4,750.0 | 1.66× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,300.0 | 14,000.0 | 1.66× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,500.0 | 3,300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 500.0 | 300.0 | 1.67× faster |
| in-place left shift | 1,024 elements | 1,500.0 | 900.0 | 1.67× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 29,350.0 | 17,600.0 | 1.67× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,700.0 | 11,200.0 | 1.67× faster |
| bitwise and | 1,024 elements | 1,117.5 | 669.3 | 1.67× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,000.0 | 13,750.0 | 1.67× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,200.0 | 3,700.0 | 1.68× faster |
| multiply | 3 elements | 438.4 | 261.6 | 1.68× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,650.0 | 15,900.0 | 1.68× faster |
| Output reuse: tan | 8 × 3, float64 | 520.0 | 310.0 | 1.68× faster |
| Output reuse: floor | 8 × 3, float64 | 420.0 | 250.0 | 1.68× faster |
| Output reuse: square | 8 × 3, float64 | 420.0 | 250.0 | 1.68× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 6,250.0 | 3,700.0 | 1.69× faster |
| Output reuse: sin | 8 × 3, float64 | 490.0 | 290.0 | 1.69× faster |
| integer absolute | 1,024 elements, int64 | 1,142.6 | 674.7 | 1.69× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,050.0 | 620.0 | 1.69× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,600.0 | 3,300.0 | 1.70× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 2,000.0 | 1.70× faster |
| integer abs | 1,024 elements, int64 | 1,140.8 | 670.1 | 1.70× faster |
| diagonal | 1 × 3 | 735.0 | 431.5 | 1.70× faster |
| Output reuse: negative | 512 × 3, float64 | 750.0 | 440.0 | 1.70× faster |
| subtract | 1,024 elements | 827.2 | 484.7 | 1.71× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,690.0 | 990.0 | 1.71× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,300.0 | 11,300.0 | 1.71× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,200.0 | 4,800.0 | 1.71× faster |
| Output reuse: rint | 8 × 3, float64 | 410.0 | 240.0 | 1.71× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,300.0 | 3,100.0 | 1.71× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,900.0 | 12,800.0 | 1.71× faster |
| Output reuse: radians | 8 × 3, float64 | 445.0 | 260.0 | 1.71× faster |
| concatenate | 3 elements | 752.0 | 438.5 | 1.71× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,350.0 | 3,700.0 | 1.72× faster |
| linalg.norm | 1,024 elements | 1,511.9 | 880.9 | 1.72× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,500.0 | 3,200.0 | 1.72× faster |
| Output reuse: square | 512 × 3, float64 | 860.0 | 500.0 | 1.72× faster |
| zeros | 3 elements | 193.9 | 112.5 | 1.72× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,650.0 | 11,400.0 | 1.72× faster |
| Output reuse: cos | 8 × 3, float64 | 500.0 | 290.0 | 1.72× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 1,100.0 | 1.73× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 1,100.0 | 1.73× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 1,100.0 | 1.73× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 1,100.0 | 1.73× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,162.5 | 2,406.4 | 1.73× faster |
| nvarray | 3 elements | 197.5 | 114.1 | 1.73× faster |
| diagonal | 32 × 32 | 744.5 | 430.0 | 1.73× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 3,000.0 | 1.73× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,685.0 | 970.0 | 1.74× faster |
| squeeze | 1 × 3 | 390.0 | 223.5 | 1.74× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,600.0 | 3,200.0 | 1.75× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 3,200.0 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,750.0 | 1,000.0 | 1.75× faster |
| where(condition): 1d | 8 elements | 420.0 | 240.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| unique | 1,024 elements | 13,830.0 | 7,902.7 | 1.75× faster |
| empty | 3 elements | 190.4 | 108.5 | 1.75× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,050.0 | 2,300.0 | 1.76× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 2,100.0 | 1.76× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,350.0 | 3,600.0 | 1.76× faster |
| zeros | 1,024 elements | 337.6 | 191.3 | 1.76× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 760.0 | 430.0 | 1.77× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,500.0 | 3,100.0 | 1.77× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 27,490.0 | 15,480.0 | 1.78× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 450.0 | 1.78× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,330.0 | 1,310.0 | 1.78× faster |
| fromiter | 3 elements | 610.0 | 342.5 | 1.78× faster |
| Array protocol: pickle | 1,024 int64 elements | 6,860.3 | 3,848.4 | 1.78× faster |
| Arguments: take clip | 8 × 3, float64 | 1,160.0 | 650.0 | 1.78× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,400.0 | 12,550.0 | 1.78× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 5,000.0 | 2,800.0 | 1.79× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 27,720.0 | 15,480.0 | 1.79× faster |
| Output reuse: ceil | 8 × 3, float64 | 430.0 | 240.0 | 1.79× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,200.0 | 2,900.0 | 1.79× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 5,200.0 | 2,900.0 | 1.79× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 1,950.0 | 1.79× faster |
| frombuffer | 3 elements | 286.5 | 159.5 | 1.80× faster |
| frombuffer | 1,024 elements | 286.5 | 159.5 | 1.80× faster |
| var | 3 elements | 9,338.5 | 5,198.5 | 1.80× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,959.3 | 1,645.2 | 1.80× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 9,900.0 | 5,500.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,600.0 | 2,000.0 | 1.80× faster |
| negative | 1,024 elements | 712.9 | 396.0 | 1.80× faster |
| atleast 2d | 1,024 elements | 553.0 | 307.0 | 1.80× faster |
| Array protocol: unpickle | 3 int64 elements | 3,686.5 | 2,045.3 | 1.80× faster |
| integer greater | 3 elements, int64 | 421.9 | 234.0 | 1.80× faster |
| floor divide | 3 elements | 465.1 | 257.8 | 1.80× faster |
| true divide | 3 elements | 421.6 | 232.7 | 1.81× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 580.0 | 320.0 | 1.81× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 9,800.0 | 5,400.0 | 1.81× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,900.0 | 2,700.0 | 1.81× faster |
| normalize | 1,024 elements | 3,062.8 | 1,685.3 | 1.82× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,000.0 | 2,200.0 | 1.82× faster |
| atleast 2d | 3 elements | 556.5 | 306.0 | 1.82× faster |
| integer divide | 1,024 elements, int64 | 2,631.3 | 1,444.7 | 1.82× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 2,800.0 | 1.82× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 2,800.0 | 1.82× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,130.0 | 620.0 | 1.82× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 28,645.0 | 15,710.0 | 1.82× faster |
| integer true divide | 1,024 elements, int64 | 2,654.1 | 1,452.0 | 1.83× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 2,400.0 | 1.83× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,850.0 | 2,100.0 | 1.83× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 550.0 | 300.0 | 1.83× faster |
| interp.periodic | 1,024 elements | 51,558.0 | 28,012.0 | 1.84× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,900.0 | 1.84× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,900.0 | 3,200.0 | 1.84× faster |
| divide | 3 elements | 416.6 | 225.7 | 1.85× faster |
| Output reuse: sign | 8 × 3, float64 | 425.0 | 230.0 | 1.85× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 2,000.0 | 1.85× faster |
| add | 1,024 elements | 799.6 | 431.9 | 1.85× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 10,000.0 | 5,400.0 | 1.85× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 2,800.0 | 1.86× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| absolute | 1,024 elements | 761.5 | 409.0 | 1.86× faster |
| operator.xor | 1,024 elements | 1,234.6 | 663.1 | 1.86× faster |
| copysign | 3 elements | 438.5 | 235.5 | 1.86× faster |
| fmin | 3 elements | 477.5 | 256.0 | 1.87× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 990.0 | 530.0 | 1.87× faster |
| abs | 1,024 elements | 729.5 | 390.4 | 1.87× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,800.0 | 3,100.0 | 1.87× faster |
| isscalar | 1,024 elements | 678.5 | 362.0 | 1.87× faster |
| fabs | 3 elements | 411.5 | 219.5 | 1.87× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 750.0 | 400.0 | 1.88× faster |
| integer positive | 3 elements, int64 | 422.3 | 225.2 | 1.88× faster |
| Output reuse: invert | 512 × 3, int64 | 1,315.0 | 700.0 | 1.88× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 6,200.0 | 3,300.0 | 1.88× faster |
| Arguments: empty like shape | 512 × 3, float64 | 490.0 | 260.0 | 1.88× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,101.4 | 584.0 | 1.89× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,244.6 | 659.9 | 1.89× faster |
| integer pow | 1,024 elements, int64 | 2,141.0 | 1,134.8 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,700.0 | 900.0 | 1.89× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,700.0 | 900.0 | 1.89× faster |
| integer power | 1,024 elements, int64 | 2,144.6 | 1,134.3 | 1.89× faster |
| size | 1,024 elements | 246.0 | 130.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,600.0 | 5,600.0 | 1.89× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 1,900.0 | 1.89× faster |
| Output reuse: stack | 512 × 3, float64 | 7,740.0 | 4,080.0 | 1.90× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 1,000.0 | 1.90× faster |
| in-place right shift | 1,024 elements | 1,900.0 | 1,000.0 | 1.90× faster |
| ndim | 1,024 elements | 211.0 | 111.0 | 1.90× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,900.0 | 3,100.0 | 1.90× faster |
| Arguments: argsort descending | 512 × 3, float64 | 13,365.0 | 7,015.0 | 1.91× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,430.0 | 2,850.0 | 1.91× faster |
| array equal | 1,024 elements | 2,130.5 | 1,116.5 | 1.91× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,200.0 | 2,200.0 | 1.91× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,300.0 | 3,300.0 | 1.91× faster |
| Output reuse: sqrt | 8 × 3, float64 | 420.0 | 220.0 | 1.91× faster |
| Output reuse: abs | 512 × 3, float64 | 840.0 | 440.0 | 1.91× faster |
| fmax | 3 elements | 494.5 | 258.5 | 1.91× faster |
| nvarray | 1,024 elements | 334.0 | 174.1 | 1.92× faster |
| empty like | 3 elements | 339.5 | 176.5 | 1.92× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 27,975.0 | 14,525.0 | 1.93× faster |
| size | 3 elements | 248.5 | 129.0 | 1.93× faster |
| Arguments: sort descending | 512 × 3, float64 | 13,260.0 | 6,875.0 | 1.93× faster |
| Output reuse: remainder | 512 × 3, float64 | 23,590.0 | 12,225.0 | 1.93× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,750.0 | 9,700.0 | 1.93× faster |
| square | 3 elements | 415.0 | 214.5 | 1.93× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,550.0 | 800.0 | 1.94× faster |
| Output reuse: take | 8 × 3, float64 | 1,735.0 | 895.0 | 1.94× faster |
| mod | 1,024 elements | 14,980.0 | 7,720.1 | 1.94× faster |
| where(condition): 2d | 8 × 2 | 720.0 | 370.0 | 1.95× faster |
| arcsinh | 3 elements | 455.5 | 234.0 | 1.95× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,400.0 | 3,800.0 | 1.95× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 760.0 | 390.0 | 1.95× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,100.0 | 2,100.0 | 1.95× faster |
| bitwise or | 1,024 elements | 1,105.9 | 565.9 | 1.95× faster |
| Output reuse: isnan | 8 × 3, float64 | 430.0 | 220.0 | 1.95× faster |
| Output reuse: isfinite | 8 × 3, float64 | 430.0 | 220.0 | 1.95× faster |
| sin out | 8 elements | 450.0 | 230.0 | 1.96× faster |
| ndim | 3 elements | 217.5 | 111.0 | 1.96× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,550.0 | 1,300.0 | 1.96× faster |
| isscalar | 3 elements | 663.5 | 337.5 | 1.97× faster |
| 3D vector addition | pre-existing rows | 483.7 | 246.0 | 1.97× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,200.0 | 3,150.0 | 1.97× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,300.0 | 3,200.0 | 1.97× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,400.0 | 3,250.0 | 1.97× faster |
| 3D vector component-wise multiplication | pre-existing rows | 485.4 | 246.4 | 1.97× faster |
| 2D vector component-wise multiplication | pre-existing rows | 477.9 | 242.2 | 1.97× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,500.0 | 3,800.0 | 1.97× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,140.0 | 1,590.0 | 1.97× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,150.0 | 2,100.0 | 1.98× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,150.0 | 2,100.0 | 1.98× faster |
| 2D vector addition | pre-existing rows | 477.9 | 241.2 | 1.98× faster |
| array | 3 elements | 381.3 | 192.3 | 1.98× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,350.0 | 3,700.0 | 1.99× faster |
| 3D vector subtraction | pre-existing rows | 494.1 | 248.1 | 1.99× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,800.0 | 900.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 2,200.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| in-place power | 1,024 elements | 1,200.0 | 600.0 | 2.00× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 480.0 | 240.0 | 2.00× faster |
| Output reuse: signbit | 8 × 3, float64 | 420.0 | 210.0 | 2.00× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 800.0 | 400.0 | 2.00× faster |
| Arguments: stack dtype | 512 × 3, float64 | 4,895.0 | 2,430.0 | 2.01× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,000.0 | 9,400.0 | 2.02× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,700.0 | 3,800.0 | 2.03× faster |
| arcsin | 3 elements | 446.0 | 220.0 | 2.03× faster |
| integer operator.power | 1,024 elements, int64 | 2,269.5 | 1,118.6 | 2.03× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,900.0 | 3,400.0 | 2.03× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,700.0 | 3,300.0 | 2.03× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,500.0 | 2,700.0 | 2.04× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,650.0 | 1,300.0 | 2.04× faster |
| rad2deg | 3 elements | 387.8 | 189.8 | 2.04× faster |
| sinh | 3 elements | 452.0 | 221.0 | 2.05× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,500.0 | 2,200.0 | 2.05× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 17,800.0 | 8,700.0 | 2.05× faster |
| Output reuse: isinf | 8 × 3, float64 | 430.0 | 210.0 | 2.05× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,900.0 | 1,900.0 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 7,000.0 | 3,400.0 | 2.06× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,500.0 | 1,700.0 | 2.06× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,290.0 | 625.0 | 2.06× faster |
| 2D vector subtraction | pre-existing rows | 503.7 | 243.9 | 2.07× faster |
| Array protocol: pickle | 3 int64 elements | 5,851.4 | 2,829.9 | 2.07× faster |
| rint | 3 elements | 414.0 | 200.0 | 2.07× faster |
| radians | 3 elements | 386.9 | 186.9 | 2.07× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 520.0 | 250.0 | 2.08× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 7,700.0 | 3,700.0 | 2.08× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,750.0 | 1,800.0 | 2.08× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,000.0 | 2,400.0 | 2.08× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 20,250.0 | 9,700.0 | 2.09× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,100.0 | 3,400.0 | 2.09× faster |
| arctan | 3 elements | 412.5 | 197.5 | 2.09× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 3,300.0 | 2.09× faster |
| deg2rad | 3 elements | 391.3 | 187.0 | 2.09× faster |
| degrees | 3 elements | 397.9 | 189.9 | 2.10× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 6,100.0 | 2,900.0 | 2.10× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 1,900.0 | 2.11× faster |
| log10 | 3 elements | 446.0 | 211.5 | 2.11× faster |
| log1p | 3 elements | 420.0 | 199.0 | 2.11× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,800.0 | 2.11× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,800.0 | 2.11× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,800.0 | 1,800.0 | 2.11× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 4,055.0 | 1,920.0 | 2.11× faster |
| array equiv | 1,024 elements | 2,606.0 | 1,232.0 | 2.12× faster |
| log2 | 3 elements | 436.0 | 206.0 | 2.12× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,000.0 | 3,300.0 | 2.12× faster |
| Array method: flatten | 3 elements | 279.6 | 131.8 | 2.12× faster |
| log | 3 elements | 431.0 | 203.0 | 2.12× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 1,600.0 | 2.12× faster |
| Output reuse: negative | 8 × 3, float64 | 425.0 | 200.0 | 2.12× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,400.0 | 3,000.0 | 2.13× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,600.0 | 750.0 | 2.13× faster |
| empty | 1,024 elements | 240.2 | 112.5 | 2.14× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,680.0 | 2,660.0 | 2.14× faster |
| Output reuse: add | 512 × 3, float64 | 1,090.0 | 510.0 | 2.14× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,850.0 | 1,800.0 | 2.14× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,850.0 | 1,800.0 | 2.14× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,570.0 | 1,200.0 | 2.14× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,500.0 | 2,100.0 | 2.14× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| in-place bitwise and | 1,024 elements | 1,500.0 | 700.0 | 2.14× faster |
| in-place bitwise xor | 1,024 elements | 1,500.0 | 700.0 | 2.14× faster |
| Arguments: bincount weights | 8 elements | 600.0 | 280.0 | 2.14× faster |
| Array method: copy | 3 elements | 283.8 | 132.4 | 2.14× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,300.0 | 3,400.0 | 2.15× faster |
| matmul | 1,024 elements | 1,049.5 | 488.6 | 2.15× faster |
| exp | 3 elements | 440.5 | 205.0 | 2.15× faster |
| Output reuse: abs | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 650.0 | 2.15× faster |
| where(condition): 2d | 512 × 2 | 6,550.0 | 3,035.0 | 2.16× faster |
| bincount | 3 elements | 454.5 | 210.5 | 2.16× faster |
| integer greater equal | 3 elements, int64 | 436.5 | 201.7 | 2.16× faster |
| invert | 1,024 elements | 1,054.2 | 486.7 | 2.17× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,300.0 | 600.0 | 2.17× faster |
| prod | 1,024 elements | 2,405.5 | 1,108.5 | 2.17× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,700.0 | 2.18× faster |
| integer floor divide | 3 elements, int64 | 440.6 | 202.4 | 2.18× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 3,300.0 | 2.18× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,680.0 | 770.0 | 2.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,500.0 | 1,600.0 | 2.19× faster |
| Output reuse: maximum | 8 × 3, float64 | 700.0 | 320.0 | 2.19× faster |
| bitwise invert | 1,024 elements | 1,059.7 | 484.3 | 2.19× faster |
| dot | 1,024 elements | 805.6 | 367.8 | 2.19× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,600.0 | 2,100.0 | 2.19× faster |
| logical xor | 3 elements | 431.1 | 196.8 | 2.19× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 27,000.0 | 12,300.0 | 2.20× faster |
| integer multiply | 1,024 elements, int64 | 1,136.5 | 517.6 | 2.20× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,670.0 | 760.0 | 2.20× faster |
| bitwise not | 1,024 elements | 1,116.2 | 507.6 | 2.20× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,600.0 | 3,000.0 | 2.20× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 1,500.0 | 2.20× faster |
| Output reuse: positive | 8 × 3, float64 | 440.0 | 200.0 | 2.20× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 25,100.0 | 11,400.0 | 2.20× faster |
| logical or | 3 elements | 430.5 | 195.3 | 2.20× faster |
| remainder | 1,024 elements | 17,093.0 | 7,751.9 | 2.21× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,550.0 | 700.0 | 2.21× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 27,150.0 | 12,250.0 | 2.22× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,110.0 | 500.0 | 2.22× faster |
| equal | 3 elements | 432.8 | 194.8 | 2.22× faster |
| Arguments: astype dtype | 8 × 3, float64 | 400.0 | 180.0 | 2.22× faster |
| arctan2 | 3 elements | 457.1 | 205.6 | 2.22× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,700.0 | 12,000.0 | 2.23× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,800.0 | 2,600.0 | 2.23× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,730.0 | 2,110.0 | 2.24× faster |
| integer not equal | 3 elements, int64 | 434.0 | 193.5 | 2.24× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,000.0 | 10,700.0 | 2.24× faster |
| integer mod | 3 elements, int64 | 454.0 | 201.9 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| Output reuse: fabs | 8 × 3, float64 | 450.0 | 200.0 | 2.25× faster |
| integer remainder | 3 elements, int64 | 455.4 | 202.3 | 2.25× faster |
| square | 1,024 elements | 797.5 | 354.0 | 2.25× faster |
| integer pow | 3 elements, int64 | 415.3 | 184.1 | 2.26× faster |
| integer power | 3 elements, int64 | 418.1 | 185.2 | 2.26× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,500.0 | 1,550.0 | 2.26× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,040.0 | 460.0 | 2.26× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,800.0 | 11,400.0 | 2.26× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,900.0 | 2.26× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,900.0 | 2.26× faster |
| sqrt out | 8 elements | 430.0 | 190.0 | 2.26× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,400.0 | 1,500.0 | 2.27× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 750.0 | 2.27× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,020.0 | 450.0 | 2.27× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,135.0 | 500.0 | 2.27× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,900.0 | 11,400.0 | 2.27× faster |
| integer less equal | 3 elements, int64 | 423.6 | 186.4 | 2.27× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,800.0 | 2,550.0 | 2.27× faster |
| less | 3 elements | 432.5 | 190.1 | 2.28× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,800.0 | 2.28× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,800.0 | 2.28× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 27,800.0 | 12,200.0 | 2.28× faster |
| 3D vector component-wise division | pre-existing rows | 480.8 | 210.8 | 2.28× faster |
| Output reuse: minimum | 8 × 3, float64 | 730.0 | 320.0 | 2.28× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,192.3 | 522.6 | 2.28× faster |
| integer less | 3 elements, int64 | 427.0 | 187.1 | 2.28× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 700.0 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 700.0 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 700.0 | 2.29× faster |
| column stack | 1,024 elements | 3,257.5 | 1,425.0 | 2.29× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,950.0 | 2,600.0 | 2.29× faster |
| Output reuse: round | 8 × 3, float64 | 1,100.0 | 480.0 | 2.29× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,800.0 | 3,400.0 | 2.29× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,700.0 | 2.29× faster |
| integer equal | 3 elements, int64 | 424.9 | 184.6 | 2.30× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,700.0 | 2,900.0 | 2.31× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,700.0 | 1,600.0 | 2.31× faster |
| isneginf | 1,024 elements | 2,609.0 | 1,128.0 | 2.31× faster |
| less equal | 3 elements | 435.9 | 188.3 | 2.31× faster |
| nanmin | 1,024 elements, finite/NaN | 3,323.5 | 1,435.5 | 2.32× faster |
| greater equal | 3 elements | 437.7 | 188.8 | 2.32× faster |
| not equal | 3 elements | 446.7 | 192.4 | 2.32× faster |
| array split | 1,024 elements | 7,131.0 | 3,070.5 | 2.32× faster |
| cumprod | 1,024 elements | 5,202.1 | 2,236.9 | 2.33× faster |
| minimum | 3 elements | 436.9 | 187.5 | 2.33× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| integer operator.invert | 1,024 elements, int64 | 1,062.9 | 454.8 | 2.34× faster |
| right shift | 3 elements | 456.9 | 195.2 | 2.34× faster |
| where(condition): 1d | 512 elements | 1,990.0 | 850.0 | 2.34× faster |
| 2D vector component-wise division | pre-existing rows | 488.1 | 208.2 | 2.34× faster |
| Array method: astype | 1,024 elements | 1,061.6 | 452.0 | 2.35× faster |
| greater | 3 elements | 437.9 | 185.9 | 2.36× faster |
| left shift | 3 elements | 421.7 | 179.0 | 2.36× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,600.0 | 2,800.0 | 2.36× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,650.0 | 700.0 | 2.36× faster |
| nanmax | 1,024 elements, finite/NaN | 3,388.5 | 1,437.0 | 2.36× faster |
| integer add | 3 elements, int64 | 416.0 | 175.9 | 2.36× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,550.0 | 1,500.0 | 2.37× faster |
| operator.matmul | 1,024 elements | 1,013.0 | 428.0 | 2.37× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,890.0 | 1,640.0 | 2.37× faster |
| bitwise xor | 3 elements | 424.7 | 179.0 | 2.37× faster |
| bitwise and | 3 elements | 421.4 | 177.3 | 2.38× faster |
| Array method: astype | 3 elements | 380.0 | 159.6 | 2.38× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,430.0 | 600.0 | 2.38× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 6,200.0 | 2,600.0 | 2.38× faster |
| integer multiply | 3 elements, int64 | 418.9 | 175.4 | 2.39× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,300.0 | 1,800.0 | 2.39× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,800.0 | 2.39× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,800.0 | 2.39× faster |
| floor | 3 elements | 400.4 | 167.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,200.0 | 1,750.0 | 2.40× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,400.0 | 1,000.0 | 2.40× faster |
| isnan | 3 elements | 401.5 | 167.0 | 2.40× faster |
| maximum | 3 elements | 435.1 | 180.9 | 2.41× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,000.0 | 2,900.0 | 2.41× faster |
| isfinite | 3 elements | 431.0 | 178.5 | 2.41× faster |
| Output reuse: hypot | 8 × 3, float64 | 785.0 | 325.0 | 2.42× faster |
| bitwise or | 3 elements | 432.3 | 178.7 | 2.42× faster |
| integer operator.greater | 3 elements, int64 | 459.2 | 189.8 | 2.42× faster |
| squared length | 1,024 elements | 879.6 | 362.6 | 2.43× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,221.9 | 503.0 | 2.43× faster |
| isinf | 3 elements | 424.5 | 174.5 | 2.43× faster |
| hypot | 3 elements | 424.6 | 174.2 | 2.44× faster |
| Output reuse: right shift | 8 × 3, int64 | 780.0 | 320.0 | 2.44× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,100.0 | 450.0 | 2.44× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,800.0 | 2.44× faster |
| squeeze | 1 × 16 × 64 | 379.0 | 155.0 | 2.45× faster |
| around.decimals | 3 elements | 2,881.5 | 1,177.5 | 2.45× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,400.0 | 2,200.0 | 2.45× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,080.0 | 440.0 | 2.45× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 650.0 | 2.46× faster |
| split | 1,024 elements | 7,864.0 | 3,189.5 | 2.47× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,700.0 | 2.47× faster |
| Output reuse: invert | 8 × 3, int64 | 420.0 | 170.0 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,950.0 | 2,000.0 | 2.48× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,200.0 | 2,500.0 | 2.48× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 11,450.0 | 4,600.0 | 2.49× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,750.0 | 700.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,750.0 | 700.0 | 2.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| in-place mod | 3 elements | 1,000.0 | 400.0 | 2.50× faster |
| in-place bitwise or | 1,024 elements | 1,500.0 | 600.0 | 2.50× faster |
| operator.divmod | 3 elements | 1,187.9 | 474.7 | 2.50× faster |
| integer subtract | 3 elements, int64 | 437.0 | 174.6 | 2.50× faster |
| arccos | 3 elements | 415.1 | 165.7 | 2.51× faster |
| logical and | 3 elements | 428.0 | 170.8 | 2.51× faster |
| Output reuse: concatenate | 8 × 3, float64 | 980.0 | 390.0 | 2.51× faster |
| linspace: dtype=int64 | 512 samples | 8,170.0 | 3,250.0 | 2.51× faster |
| signbit | 3 elements | 436.5 | 173.5 | 2.52× faster |
| integer divmod | 3 elements, int64 | 1,088.5 | 432.6 | 2.52× faster |
| Output reuse: clip | 8 × 3, float64 | 2,045.0 | 810.0 | 2.52× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,500.0 | 2.53× faster |
| Output reuse: copysign | 8 × 3, float64 | 710.0 | 280.0 | 2.54× faster |
| array split | 3 elements | 6,192.5 | 2,439.0 | 2.54× faster |
| ceil | 3 elements | 423.0 | 166.1 | 2.55× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,695.0 | 1,450.0 | 2.55× faster |
| transpose | 1 × 3 | 392.5 | 154.0 | 2.55× faster |
| integer operator.remainder | 3 elements, int64 | 482.1 | 188.7 | 2.55× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,800.0 | 2.56× faster |
| Output reuse: add | 8 × 3, float64 | 690.0 | 270.0 | 2.56× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 431.0 | 168.5 | 2.56× faster |
| arange | 3 elements | 462.1 | 180.5 | 2.56× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,300.0 | 2,850.0 | 2.56× faster |
| Arguments: tobytes order | 8 × 3, float64 | 410.0 | 160.0 | 2.56× faster |
| Output reuse: left shift | 8 × 3, int64 | 820.0 | 320.0 | 2.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,400.0 | 2,100.0 | 2.57× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,400.0 | 2,100.0 | 2.57× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,400.0 | 2,100.0 | 2.57× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 700.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 700.0 | 2.57× faster |
| squared distance | 1,024 elements | 1,928.9 | 748.7 | 2.58× faster |
| transpose | 16 × 64 | 393.5 | 152.5 | 2.58× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,550.0 | 2.58× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,700.0 | 2.59× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 960.0 | 370.0 | 2.59× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,450.0 | 2,100.0 | 2.60× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,450.0 | 2,100.0 | 2.60× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 650.0 | 2.62× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 650.0 | 2.62× faster |
| Output reuse: subtract | 8 × 3, float64 | 680.0 | 260.0 | 2.62× faster |
| Output reuse: multiply | 8 × 3, float64 | 680.0 | 260.0 | 2.62× faster |
| Output reuse: divide | 8 × 3, float64 | 680.0 | 260.0 | 2.62× faster |
| shape | 1,024 elements | 238.0 | 91.0 | 2.62× faster |
| inner | 1,024 elements | 1,062.0 | 405.5 | 2.62× faster |
| copy | 3 elements | 578.0 | 220.5 | 2.62× faster |
| tan | 3 elements | 382.0 | 145.7 | 2.62× faster |
| operator.floordiv | 3 elements | 501.6 | 190.7 | 2.63× faster |
| Output reuse: isposinf | 512 × 3, float64 | 3,030.0 | 1,150.0 | 2.63× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 1,400.0 | 2.64× faster |
| Arguments: searchsorted right | 512 elements | 1,110.0 | 420.0 | 2.64× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,620.0 | 990.0 | 2.65× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,300.0 | 2,000.0 | 2.65× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 5,300.0 | 2,000.0 | 2.65× faster |
| expm1 | 3 elements | 541.0 | 204.0 | 2.65× faster |
| Output reuse: ptp | 512 × 3, float64 | 32,435.0 | 12,230.0 | 2.65× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 610.0 | 230.0 | 2.65× faster |
| concatenate | 1,024 elements | 1,470.0 | 552.5 | 2.66× faster |
| sin | 3 elements | 395.0 | 148.4 | 2.66× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,000.0 | 1,500.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| invert | 3 elements | 397.1 | 148.6 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,300.0 | 2.69× faster |
| Output reuse: fmax | 8 × 3, float64 | 700.0 | 260.0 | 2.69× faster |
| sign | 3 elements | 404.6 | 149.9 | 2.70× faster |
| variable-count repeat | 512 elements, float64, reversed | 16,900.0 | 6,250.0 | 2.70× faster |
| Array method: copy | 1,024 elements | 542.3 | 200.5 | 2.70× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,400.0 | 2.71× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 1,400.0 | 2.71× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| bitwise invert | 3 elements | 416.3 | 152.8 | 2.72× faster |
| trunc | 3 elements | 631.0 | 231.5 | 2.73× faster |
| shape | 3 elements | 244.0 | 89.5 | 2.73× faster |
| absolute | 3 elements | 405.6 | 148.6 | 2.73× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 4,100.0 | 1,500.0 | 2.73× faster |
| positive | 3 elements | 407.2 | 148.8 | 2.74× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,200.0 | 1,900.0 | 2.74× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,200.0 | 1,900.0 | 2.74× faster |
| Array protocol: reversed | 1,024 int64 elements | 32,905.0 | 12,011.0 | 2.74× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,600.0 | 2.75× faster |
| in-place floor divide | 3 elements | 1,100.0 | 400.0 | 2.75× faster |
| Arguments: interp period | 512 elements | 21,465.0 | 7,805.0 | 2.75× faster |
| integer operator.add | 3 elements, int64 | 497.1 | 180.6 | 2.75× faster |
| unravel index | 3 elements | 902.0 | 327.5 | 2.75× faster |
| cos | 3 elements | 404.9 | 146.9 | 2.76× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 8,000.0 | 2,900.0 | 2.76× faster |
| result type | 3 elements | 222.8 | 80.7 | 2.76× faster |
| integer minimum | 3 elements, int64 | 437.0 | 158.0 | 2.77× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,526.9 | 551.8 | 2.77× faster |
| split | 3 elements | 6,975.5 | 2,520.5 | 2.77× faster |
| logical not | 3 elements | 401.7 | 145.0 | 2.77× faster |
| integer operator.power | 3 elements, int64 | 465.7 | 168.1 | 2.77× faster |
| result type | 1,024 elements | 222.3 | 80.2 | 2.77× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,100.0 | 2,200.0 | 2.77× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,550.0 | 2,000.0 | 2.77× faster |
| integer maximum | 3 elements, int64 | 435.2 | 156.8 | 2.78× faster |
| nonzero | 3 elements | 624.5 | 225.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,300.0 | 1,900.0 | 2.79× faster |
| Output reuse: amax | 512 × 3, float64 | 16,035.0 | 5,740.0 | 2.79× faster |
| count nonzero | 3 elements | 319.0 | 114.0 | 2.80× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,600.0 | 2,000.0 | 2.80× faster |
| Array method: flatten | 1,024 elements | 547.5 | 195.2 | 2.80× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,600.0 | 2.81× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,600.0 | 2.81× faster |
| integer operator.not equal | 3 elements, int64 | 507.5 | 180.3 | 2.81× faster |
| integer abs | 3 elements, int64 | 421.7 | 149.8 | 2.82× faster |
| integer operator.less equal | 3 elements, int64 | 483.0 | 171.3 | 2.82× faster |
| variable-count repeat | 512 elements, int64, contiguous | 16,100.0 | 5,700.0 | 2.82× faster |
| integer operator.less | 3 elements, int64 | 460.4 | 162.9 | 2.83× faster |
| operator.left shift | 3 elements | 489.8 | 173.3 | 2.83× faster |
| integer absolute | 3 elements, int64 | 419.9 | 148.4 | 2.83× faster |
| Array protocol: iter | 1,024 int64 elements | 33,031.0 | 11,670.0 | 2.83× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,125.0 | 750.0 | 2.83× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 600.0 | 2.83× faster |
| Array protocol: contains | 1,024 int64 elements | 2,282.6 | 804.6 | 2.84× faster |
| operator.right shift | 3 elements | 491.7 | 172.6 | 2.85× faster |
| integer operator.bitwise and | 3 elements, int64 | 474.4 | 166.1 | 2.86× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,400.0 | 2.86× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,000.0 | 1,750.0 | 2.86× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,070.0 | 3,170.0 | 2.86× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,300.0 | 2,200.0 | 2.86× faster |
| variable-count repeat | 512 elements, int64, reversed | 16,900.0 | 5,900.0 | 2.86× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,900.0 | 2,050.0 | 2.88× faster |
| integer operator.equal | 3 elements, int64 | 471.5 | 163.8 | 2.88× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 720.0 | 250.0 | 2.88× faster |
| bitwise not | 3 elements | 453.8 | 157.5 | 2.88× faster |
| round.decimals | 3 elements | 3,585.0 | 1,243.0 | 2.88× faster |
| Output reuse: fmin | 8 × 3, float64 | 750.0 | 260.0 | 2.88× faster |
| operator.xor | 3 elements | 489.4 | 169.2 | 2.89× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 12,150.0 | 4,200.0 | 2.89× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,500.0 | 1,900.0 | 2.89× faster |
| linspace: dtype=float64 | 512 samples | 6,605.0 | 2,280.0 | 2.90× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,650.0 | 1,600.0 | 2.91× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,400.0 | 2,200.0 | 2.91× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,730.0 | 1,280.0 | 2.91× faster |
| integer negative | 3 elements, int64 | 450.3 | 154.4 | 2.92× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 700.0 | 240.0 | 2.92× faster |
| reshape | 1,024 elements | 777.0 | 265.0 | 2.93× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,500.0 | 2.93× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,500.0 | 2.93× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,000.0 | 1,700.0 | 2.94× faster |
| interp.unordered | 1,024 elements | 45,025.0 | 15,287.5 | 2.95× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,900.0 | 2,000.0 | 2.95× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,800.0 | 5,350.0 | 2.95× faster |
| sqrt | 3 elements | 389.8 | 131.7 | 2.96× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,400.0 | 2,500.0 | 2.96× faster |
| integer operator.multiply | 3 elements, int64 | 472.0 | 159.2 | 2.96× faster |
| Output reuse: amin | 512 × 3, float64 | 16,260.0 | 5,480.0 | 2.97× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,380.0 | 800.0 | 2.97× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,030.0 | 345.0 | 2.99× faster |
| 3D vector absolute value | pre-existing rows | 416.2 | 139.4 | 2.99× faster |
| nonzero | 1,024 elements | 4,801.0 | 1,608.0 | 2.99× faster |
| negative | 3 elements | 409.6 | 137.0 | 2.99× faster |
| 2D vector absolute value | pre-existing rows | 416.2 | 139.1 | 2.99× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,500.0 | 500.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,200.0 | 400.0 | 3.00× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 12,300.0 | 4,100.0 | 3.00× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,500.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| in-place power | 3 elements | 600.0 | 200.0 | 3.00× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,050.0 | 350.0 | 3.00× faster |
| empty like | 1,024 elements | 515.0 | 170.5 | 3.02× faster |
| abs | 3 elements | 414.6 | 137.2 | 3.02× faster |
| Output reuse: not equal | 8 × 3, float64 | 700.0 | 230.0 | 3.04× faster |
| Output reuse: less equal | 8 × 3, float64 | 700.0 | 230.0 | 3.04× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,040.0 | 670.0 | 3.04× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 6,100.0 | 2,000.0 | 3.05× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.0 | 1,800.0 | 3.06× faster |
| indices | 32 × 32 | 4,049.0 | 1,322.0 | 3.06× faster |
| where | 1,024 elements | 2,195.0 | 716.1 | 3.07× faster |
| integer operator.subtract | 3 elements, int64 | 527.8 | 171.7 | 3.07× faster |
| flatnonzero | 1,024 elements | 5,193.0 | 1,687.0 | 3.08× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,850.0 | 600.0 | 3.08× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,650.0 | 4,100.0 | 3.09× faster |
| Output reuse: equal | 8 × 3, float64 | 710.0 | 230.0 | 3.09× faster |
| Output reuse: greater equal | 8 × 3, float64 | 710.0 | 230.0 | 3.09× faster |
| sort | 3 elements, non-monotonic | 966.5 | 313.0 | 3.09× faster |
| random.rand | 3 elements | 647.0 | 209.5 | 3.09× faster |
| bool | scalar 1,024 | 287.5 | 93.0 | 3.09× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,330.0 | 750.0 | 3.11× faster |
| reshape | 3 elements | 734.0 | 236.0 | 3.11× faster |
| Array method: prod | 3 elements | 768.0 | 246.5 | 3.12× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,400.0 | 4,300.0 | 3.12× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,125.0 | 360.0 | 3.12× faster |
| Output reuse: less | 8 × 3, float64 | 720.0 | 230.0 | 3.13× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,500.0 | 3.13× faster |
| integer operator.bitwise or | 3 elements, int64 | 490.3 | 156.0 | 3.14× faster |
| diag | 3 elements | 1,210.5 | 385.0 | 3.14× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,900.0 | 4,100.0 | 3.15× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 888.8 | 282.2 | 3.15× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,100.0 | 4,450.0 | 3.17× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,400.0 | 1,700.0 | 3.18× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,700.0 | 3.18× faster |
| Output reuse: greater | 8 × 3, float64 | 700.0 | 220.0 | 3.18× faster |
| copy | 1,024 elements | 901.0 | 283.0 | 3.18× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 13,100.0 | 4,100.0 | 3.20× faster |
| Arguments: index range | 512 × 3, float64 | 30,360.0 | 9,500.0 | 3.20× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,400.0 | 4,500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 500.0 | 3.20× faster |
| Output reuse: cumprod | 512 × 3, float64 | 7,210.0 | 2,250.0 | 3.20× faster |
| broadcast arrays | 3 elements | 1,307.5 | 408.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,850.0 | 4,000.0 | 3.21× faster |
| integer subtract | 1,024 elements, int64 | 1,149.7 | 357.8 | 3.21× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,555.0 | 795.0 | 3.21× faster |
| moveaxis | 1 × 3 | 2,413.0 | 750.5 | 3.22× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,150.0 | 4,400.0 | 3.22× faster |
| bool | scalar 3 | 286.5 | 89.0 | 3.22× faster |
| array equal | 3 elements | 1,458.5 | 452.0 | 3.23× faster |
| integer add | 1,024 elements, int64 | 1,145.1 | 354.7 | 3.23× faster |
| integer operator.invert | 3 elements, int64 | 412.9 | 127.6 | 3.24× faster |
| 3D vector unary plus | pre-existing rows | 434.7 | 134.3 | 3.24× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,300.0 | 3,800.0 | 3.24× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 12,950.0 | 4,000.0 | 3.24× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 1,200.0 | 3.25× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,470.0 | 760.0 | 3.25× faster |
| column stack | 3 elements | 2,059.5 | 633.5 | 3.25× faster |
| distance | 1,024 elements | 2,738.1 | 841.0 | 3.26× faster |
| unique: return counts | 512 elements | 13,985.0 | 4,290.0 | 3.26× faster |
| integer operator.positive | 3 elements, int64 | 414.7 | 127.2 | 3.26× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,500.0 | 2,300.0 | 3.26× faster |
| take | 1,024 elements | 4,546.5 | 1,393.5 | 3.26× faster |
| linspace: retstep=True | 512 samples | 5,945.0 | 1,820.0 | 3.27× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 1,500.0 | 3.27× faster |
| Array method: all | 1,024 elements | 2,535.7 | 776.0 | 3.27× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 550.0 | 3.27× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 15,420.0 | 4,710.0 | 3.27× faster |
| vstack | 3 elements | 2,071.0 | 632.5 | 3.27× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,244.5 | 379.6 | 3.28× faster |
| Output reuse: sum | 512 × 3, float64 | 7,345.0 | 2,240.0 | 3.28× faster |
| 2D vector unary plus | pre-existing rows | 439.4 | 133.7 | 3.29× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,600.0 | 1,700.0 | 3.29× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,600.0 | 1,700.0 | 3.29× faster |
| diag | 32 elements | 1,608.5 | 488.0 | 3.30× faster |
| integer operator.greater equal | 3 elements, int64 | 572.4 | 173.4 | 3.30× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 760.0 | 230.0 | 3.30× faster |
| vstack | 1,024 elements | 2,827.5 | 854.0 | 3.31× faster |
| integer operator.negative | 3 elements, int64 | 420.5 | 127.0 | 3.31× faster |
| fliplr | 1,024 elements | 414.0 | 125.0 | 3.31× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,600.0 | 3.31× faster |
| broadcast arrays | 1,024 elements | 1,307.5 | 394.5 | 3.31× faster |
| isclose | 1,024 elements | 19,306.5 | 5,804.5 | 3.33× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,650.0 | 3,500.0 | 3.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,000.0 | 300.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,500.0 | 4,350.0 | 3.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 5,000.0 | 1,500.0 | 3.33× faster |
| Output reuse: positive | 512 × 3, float64 | 1,000.0 | 300.0 | 3.33× faster |
| fliplr | 3 elements | 415.0 | 124.5 | 3.33× faster |
| linspace: dtype=bool | 512 samples | 7,610.0 | 2,280.0 | 3.34× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,210.0 | 360.0 | 3.36× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,150.0 | 3,600.0 | 3.38× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,600.0 | 3.38× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,750.0 | 1,700.0 | 3.38× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,200.0 | 3,900.0 | 3.38× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,900.0 | 4,400.0 | 3.39× faster |
| Output reuse: cumsum | 512 × 3, float64 | 7,090.0 | 2,090.0 | 3.39× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,700.0 | 500.0 | 3.40× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 500.0 | 3.40× faster |
| diff | 3 elements | 2,019.0 | 592.5 | 3.41× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,590.0 | 760.0 | 3.41× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,500.0 | 2,200.0 | 3.41× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,000.0 | 4,400.0 | 3.41× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,350.0 | 3,900.0 | 3.42× faster |
| eye | 32 × 32 | 1,643.5 | 479.5 | 3.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,200.0 | 2,100.0 | 3.43× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,270.0 | 660.0 | 3.44× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,800.0 | 4,300.0 | 3.44× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 933.9 | 270.7 | 3.45× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 3,140.0 | 910.0 | 3.45× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,500.0 | 3,900.0 | 3.46× faster |
| integer operator.absolute | 3 elements, int64 | 430.0 | 124.1 | 3.46× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,500.0 | 3.47× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 13,550.0 | 3,900.0 | 3.47× faster |
| Array method: sum | 1,024 elements | 991.9 | 285.4 | 3.48× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,950.0 | 4,300.0 | 3.48× faster |
| Array method: max | 3 elements | 711.7 | 204.5 | 3.48× faster |
| 2D vector addition | indexed row, tuple as right operand | 1,007.8 | 289.5 | 3.48× faster |
| isposinf | 1,024 elements | 3,125.5 | 897.5 | 3.48× faster |
| linspace: endpoint=False | 512 samples | 5,230.0 | 1,500.0 | 3.49× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,350.0 | 2,100.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,700.0 | 2,200.0 | 3.50× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,900.0 | 1,400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,940.0 | 1,980.0 | 3.51× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,580.0 | 1,020.0 | 3.51× faster |
| Output reuse: stack | 8 × 3, float64 | 2,600.0 | 740.0 | 3.51× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,400.0 | 2,100.0 | 3.52× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,350.0 | 1,800.0 | 3.53× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,000.0 | 1,700.0 | 3.53× faster |
| integer operator.add | 1,024 elements, int64 | 1,316.4 | 372.2 | 3.54× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 15,250.0 | 4,300.0 | 3.55× faster |
| array equiv | 3 elements | 1,932.0 | 544.5 | 3.55× faster |
| Arguments: searchsorted right | 8 elements | 1,030.0 | 290.0 | 3.55× faster |
| Array method: min | 3 elements | 757.2 | 213.1 | 3.55× faster |
| Arguments: index range | 8 × 3, float64 | 2,250.0 | 630.0 | 3.57× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 385.0 | 107.5 | 3.58× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,500.0 | 3.60× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,800.0 | 500.0 | 3.60× faster |
| moveaxis | 16 × 64 | 2,556.5 | 707.5 | 3.61× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 1,013.2 | 279.5 | 3.63× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,615.0 | 1,270.0 | 3.63× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,650.0 | 4,300.0 | 3.64× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,400.0 | 3,400.0 | 3.65× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 1,012.4 | 277.4 | 3.65× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.0 | 1,500.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,100.0 | 300.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,100.0 | 300.0 | 3.67× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,430.0 | 390.0 | 3.67× faster |
| 2D vector negation | pre-existing rows | 450.7 | 122.8 | 3.67× faster |
| intp | scalar 3 | 317.5 | 86.5 | 3.67× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,150.0 | 3,850.0 | 3.68× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,500.0 | 3,400.0 | 3.68× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 1,009.9 | 274.6 | 3.68× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,760.0 | 750.0 | 3.68× faster |
| unique: return index | 512 elements | 16,480.0 | 4,470.0 | 3.69× faster |
| 2D vector addition | indexed row, tuple as left operand | 1,000.5 | 271.3 | 3.69× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,012.2 | 273.2 | 3.70× faster |
| int64 | scalar 1,024 | 317.0 | 85.5 | 3.71× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 990.0 | 266.9 | 3.71× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,200.0 | 1,400.0 | 3.71× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,300.0 | 3,850.0 | 3.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,600.0 | 700.0 | 3.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,600.0 | 700.0 | 3.71× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,340.0 | 630.0 | 3.71× faster |
| intp | scalar 1,024 | 325.0 | 87.5 | 3.71× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,610.0 | 970.0 | 3.72× faster |
| int64 | scalar 3 | 318.5 | 85.5 | 3.73× faster |
| 3D vector negation | pre-existing rows | 459.7 | 123.4 | 3.73× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,029.1 | 275.7 | 3.73× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 1,017.8 | 272.4 | 3.74× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,056.0 | 282.0 | 3.74× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| divmod | 3 elements | 1,158.5 | 308.9 | 3.75× faster |
| flatnonzero | 3 elements | 1,171.0 | 312.0 | 3.75× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,061.0 | 282.6 | 3.75× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,051.3 | 279.5 | 3.76× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,400.0 | 1,700.0 | 3.76× faster |
| Array protocol: iter | 3 int64 elements | 626.5 | 166.3 | 3.77× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,900.0 | 4,200.0 | 3.79× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,050.0 | 276.3 | 3.80× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,058.3 | 278.4 | 3.80× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,400.0 | 630.0 | 3.81× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,925.0 | 1,290.0 | 3.82× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,058.5 | 277.2 | 3.82× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,500.0 | 1,700.0 | 3.82× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,150.0 | 2,900.0 | 3.84× faster |
| allclose | 1,024 elements | 21,860.5 | 5,683.5 | 3.85× faster |
| rollaxis | 16 × 64 | 729.0 | 189.5 | 3.85× faster |
| cumsum | 1,024 elements | 4,173.5 | 1,082.5 | 3.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,700.0 | 700.0 | 3.86× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,620.0 | 420.0 | 3.86× faster |
| rollaxis | 1 × 3 | 733.5 | 190.0 | 3.86× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 750.0 | 3.87× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,440.0 | 1,920.0 | 3.88× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 3,100.0 | 800.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,000.0 | 1,800.0 | 3.89× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,630.0 | 1,190.0 | 3.89× faster |
| Array method: any | 3 elements | 1,608.0 | 413.0 | 3.89× faster |
| diff | 1,024 elements | 3,038.0 | 780.0 | 3.89× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,385.0 | 3,410.0 | 3.93× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,770.0 | 450.0 | 3.93× faster |
| determinant | 32 × 32 | 10,843.0 | 2,754.3 | 3.94× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,300.0 | 1,600.0 | 3.94× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,300.0 | 1,600.0 | 3.94× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,660.0 | 420.0 | 3.95× faster |
| trace | 32 × 32 | 1,344.5 | 339.5 | 3.96× faster |
| eye | 2 × 2 | 1,447.0 | 365.0 | 3.96× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,150.0 | 1,800.0 | 3.97× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,350.0 | 3,100.0 | 3.98× faster |
| Output reuse: take | 512 × 3, float64 | 6,220.0 | 1,560.0 | 3.99× faster |
| positive | 1,024 elements | 843.6 | 211.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,800.0 | 700.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 775.2 | 193.4 | 4.01× faster |
| identity | 2 × 2 | 1,614.0 | 402.0 | 4.01× faster |
| stack | 1,024 elements | 3,259.2 | 806.2 | 4.04× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,500.0 | 1,600.0 | 4.06× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,250.0 | 800.0 | 4.06× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,250.0 | 800.0 | 4.06× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,300.0 | 1,300.0 | 4.08× faster |
| linalg.det | 32 × 32 | 11,111.5 | 2,723.4 | 4.08× faster |
| take | 3 elements | 1,036.5 | 254.0 | 4.08× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 772.0 | 188.3 | 4.10× faster |
| 2D vector addition | existing row, tuple as right operand | 776.4 | 189.2 | 4.10× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,400.0 | 1,800.0 | 4.11× faster |
| cross | 1,024 × 3 | 26,562.5 | 6,457.8 | 4.11× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,860.0 | 1,180.0 | 4.12× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,340.0 | 325.0 | 4.12× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| ravel multi index | 3 elements | 1,005.0 | 243.5 | 4.13× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,200.0 | 1,500.0 | 4.13× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,800.0 | 1,400.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,900.0 | 700.0 | 4.14× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 815.0 | 196.7 | 4.14× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,330.0 | 320.0 | 4.16× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,330.0 | 320.0 | 4.16× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,200.0 | 1,250.0 | 4.16× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,310.0 | 795.0 | 4.16× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,500.0 | 1,800.0 | 4.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,500.0 | 600.0 | 4.17× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 776.1 | 186.2 | 4.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,350.0 | 800.0 | 4.19× faster |
| meshgrid | two 32-element vectors | 13,238.0 | 3,161.0 | 4.19× faster |
| 2D vector subtraction | existing row, tuple as left operand | 781.7 | 186.5 | 4.19× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 775.7 | 184.8 | 4.20× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,340.0 | 1,510.0 | 4.20× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,300.0 | 1,500.0 | 4.20× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,300.0 | 1,500.0 | 4.20× faster |
| 2D vector addition | existing row, tuple as left operand | 775.2 | 184.0 | 4.21× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,950.0 | 700.0 | 4.21× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,950.0 | 700.0 | 4.21× faster |
| stack | 3 elements | 2,386.0 | 566.1 | 4.21× faster |
| Arguments: std ddof | 512 × 3, float64 | 27,010.0 | 6,405.0 | 4.22× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,195.0 | 520.0 | 4.22× faster |
| 3D vector subtraction | existing row, tuple as right operand | 827.0 | 195.8 | 4.22× faster |
| fmin.different | 3 elements | 863.0 | 204.0 | 4.23× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,850.0 | 910.0 | 4.23× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,780.0 | 420.0 | 4.24× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,210.0 | 520.0 | 4.25× faster |
| 3D vector addition | existing row, tuple as right operand | 817.9 | 192.2 | 4.26× faster |
| identity | 32 × 32 | 2,209.5 | 519.0 | 4.26× faster |
| ix  | 1,024 elements | 2,219.3 | 520.5 | 4.26× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 750.0 | 4.27× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 750.0 | 4.27× faster |
| Arguments: take clip | 512 × 3, float64 | 6,610.0 | 1,545.0 | 4.28× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| 2D vector subtraction | existing row, tuple as right operand | 824.0 | 192.2 | 4.29× faster |
| Output reuse: prod | 512 × 3, float64 | 6,490.0 | 1,510.0 | 4.30× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 650.0 | 4.31× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 650.0 | 4.31× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,600.0 | 1,300.0 | 4.31× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 650.0 | 4.31× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,600.0 | 1,300.0 | 4.31× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,810.0 | 420.0 | 4.31× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,135.0 | 1,650.0 | 4.32× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 829.2 | 191.5 | 4.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 3D vector addition | existing row, tuple as left operand | 818.5 | 188.7 | 4.34× faster |
| trace | 1 × 3 | 1,347.0 | 310.5 | 4.34× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 816.0 | 188.0 | 4.34× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,700.0 | 1,300.0 | 4.38× faster |
| Arguments: prod dtype | 512 × 3, float64 | 7,865.0 | 1,790.0 | 4.39× faster |
| full | 3 elements | 857.5 | 195.0 | 4.40× faster |
| rad2deg | 1,024 elements | 2,097.9 | 476.5 | 4.40× faster |
| ix  | 3 elements | 2,222.0 | 504.5 | 4.40× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 851.1 | 192.8 | 4.41× faster |
| full like | 3 elements | 1,150.5 | 260.5 | 4.42× faster |
| expand dims | 3 elements | 1,500.5 | 339.5 | 4.42× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,200.0 | 1,400.0 | 4.43× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| expand dims | 1,024 elements | 1,499.5 | 338.5 | 4.43× faster |
| degrees | 1,024 elements | 2,152.3 | 482.5 | 4.46× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 25,300.0 | 5,650.0 | 4.48× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,750.0 | 1,730.0 | 4.48× faster |
| integer positive | 1,024 elements, int64 | 992.1 | 221.2 | 4.49× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,150.0 | 700.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,150.0 | 700.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,150.0 | 700.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| in-place bitwise or | 3 elements | 900.0 | 200.0 | 4.50× faster |
| Output reuse: var | 512 × 3, float64 | 28,720.0 | 6,380.0 | 4.50× faster |
| 3D vector subtraction | existing row, tuple as left operand | 860.0 | 189.6 | 4.54× faster |
| frombuffer.offset | 1,024 elements | 909.5 | 200.5 | 4.54× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,950.0 | 650.0 | 4.54× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 550.0 | 4.55× faster |
| broadcast to | 3 elements | 2,351.5 | 517.0 | 4.55× faster |
| outer | 1,024 elements | 16,806.5 | 3,687.0 | 4.56× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,400.0 | 1,400.0 | 4.57× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,400.0 | 1,400.0 | 4.57× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,400.0 | 1,400.0 | 4.57× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| Output reuse: std | 512 × 3, float64 | 29,630.0 | 6,480.0 | 4.57× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,375.0 | 6,180.0 | 4.59× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,200.0 | 1,350.0 | 4.59× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 27,800.0 | 6,050.0 | 4.60× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,300.0 | 1,150.0 | 4.61× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 650.0 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 6,000.0 | 1,300.0 | 4.62× faster |
| integer true divide | 3 elements, int64 | 987.2 | 213.2 | 4.63× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,500.0 | 1,400.0 | 4.64× faster |
| broadcast shapes | 3 elements | 1,340.5 | 288.5 | 4.65× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 25,150.0 | 5,400.0 | 4.66× faster |
| integer divide | 3 elements, int64 | 995.8 | 213.5 | 4.66× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| matmul | 3 elements | 892.4 | 191.0 | 4.67× faster |
| broadcast shapes | 1,024 elements | 1,356.5 | 290.0 | 4.68× faster |
| Arguments: var correction | 512 × 3, float64 | 28,730.0 | 6,130.0 | 4.69× faster |
| all | 1,024 elements | 3,375.5 | 718.6 | 4.70× faster |
| Output reuse: radians | 512 × 3, float64 | 2,680.0 | 570.0 | 4.70× faster |
| Arguments: std correction | 512 × 3, float64 | 30,260.0 | 6,435.0 | 4.70× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,650.0 | 1,200.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 3,300.0 | 700.0 | 4.71× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,200.0 | 1,100.0 | 4.73× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,220.0 | 680.0 | 4.74× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| vecdot | 3 elements | 817.5 | 172.0 | 4.75× faster |
| interp.unordered | 3 elements | 1,121.5 | 235.5 | 4.76× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,440.0 | 720.0 | 4.78× faster |
| full like | 1,024 elements | 1,472.0 | 307.5 | 4.79× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,945.0 | 6,035.0 | 4.80× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,200.0 | 1,500.0 | 4.80× faster |
| interp | 3 elements | 1,049.0 | 218.5 | 4.80× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,970.0 | 410.0 | 4.80× faster |
| Arguments: std dtype | 512 × 3, float64 | 30,070.0 | 6,245.0 | 4.82× faster |
| broadcast to | 1,024 elements | 2,505.5 | 518.5 | 4.83× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,530.0 | 730.0 | 4.84× faster |
| where | 3 elements | 964.9 | 199.5 | 4.84× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,300.0 | 1,300.0 | 4.85× faster |
| full | 1,024 elements | 1,153.0 | 237.5 | 4.85× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,400.0 | 700.0 | 4.86× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,400.0 | 700.0 | 4.86× faster |
| std | 1,024 elements | 11,922.0 | 2,454.0 | 4.86× faster |
| Arguments: unique equal nan | 512 elements | 13,830.0 | 2,820.0 | 4.90× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,950.0 | 600.0 | 4.92× faster |
| integer operator.positive | 1,024 elements, int64 | 938.1 | 190.8 | 4.92× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 650.0 | 4.92× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,400.0 | 1,300.0 | 4.92× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 650.0 | 4.92× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 10,170.0 | 2,065.0 | 4.92× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,450.0 | 700.0 | 4.93× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,715.0 | 1,970.0 | 4.93× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,090.0 | 220.0 | 4.95× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,990.0 | 600.0 | 4.98× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,000.0 | 1,400.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| in-place bitwise and | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place left shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place right shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 9,690.0 | 1,920.0 | 5.05× faster |
| searchsorted | 3 elements | 1,032.0 | 204.0 | 5.06× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,340.0 | 660.0 | 5.06× faster |
| repeat | 3 elements | 1,003.0 | 198.0 | 5.07× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,100.0 | 1,200.0 | 5.08× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,400.0 | 1,250.0 | 5.12× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,200.0 | 4,700.0 | 5.15× faster |
| array | 1,024 elements | 36,659.5 | 7,107.2 | 5.16× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,415.0 | 660.0 | 5.17× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 8,045.0 | 1,550.0 | 5.19× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,300.0 | 1,400.0 | 5.21× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,150.0 | 600.0 | 5.25× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,150.0 | 600.0 | 5.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,050.0 | 200.0 | 5.25× faster |
| hstack | 1,024 elements | 2,428.1 | 459.5 | 5.28× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 6,350.0 | 1,200.0 | 5.29× faster |
| Array protocol: repr | 1,024 int64 elements | 33,804.5 | 6,375.9 | 5.30× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,555.0 | 480.0 | 5.32× faster |
| Array method: mean | 1,024 elements | 2,986.0 | 560.5 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| fabs | 1,024 elements | 2,581.0 | 483.5 | 5.34× faster |
| integer operator.true divide | 3 elements, int64 | 1,133.6 | 211.8 | 5.35× faster |
| meshgrid | two 3-element vectors | 11,728.0 | 2,189.5 | 5.36× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,315.0 | 800.0 | 5.39× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,750.0 | 1,060.0 | 5.42× faster |
| Output reuse: mean | 512 × 3, float64 | 10,260.0 | 1,890.0 | 5.43× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,860.0 | 2,000.0 | 5.43× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,780.0 | 1,060.0 | 5.45× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,100.0 | 1,300.0 | 5.46× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,545.0 | 830.0 | 5.48× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,100.0 | 200.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,100.0 | 200.0 | 5.50× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,900.0 | 700.0 | 5.57× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,320.0 | 770.0 | 5.61× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,900.0 | 1,400.0 | 5.64× faster |
| integer operator.matmul | 3 elements, int64 | 1,013.5 | 178.9 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,530.0 | 270.0 | 5.67× faster |
| Array method: sum | 3 elements | 652.7 | 114.4 | 5.71× faster |
| argmax | 3 elements | 1,025.0 | 179.5 | 5.71× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,470.0 | 2,180.0 | 5.72× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,380.0 | 590.0 | 5.73× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,450.0 | 600.0 | 5.75× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,450.0 | 600.0 | 5.75× faster |
| argmin | 3 elements | 1,114.5 | 193.5 | 5.76× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 4,050.0 | 700.0 | 5.79× faster |
| repeat | 1,024 elements | 6,932.0 | 1,197.0 | 5.79× faster |
| sum | 1,024 elements | 1,736.0 | 299.7 | 5.79× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,700.0 | 1,300.0 | 5.92× faster |
| 2D vector cross product | pre-existing rows | 516.4 | 86.8 | 5.95× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,895.0 | 3,320.0 | 5.99× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| nansum | 1,024 elements, finite/NaN | 9,881.0 | 1,641.5 | 6.02× faster |
| ravel multi index | 1,024 elements | 6,408.5 | 1,060.0 | 6.05× faster |
| zeros like: dtype=bool | 8 elements | 1,270.0 | 210.0 | 6.05× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,540.0 | 750.0 | 6.05× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,830.0 | 300.0 | 6.10× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 75,365.0 | 12,255.0 | 6.15× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,400.0 | 1,200.0 | 6.17× faster |
| Output reuse: amin | 8 × 3, float64 | 2,230.0 | 360.0 | 6.19× faster |
| deg2rad | 1,024 elements | 2,067.5 | 333.6 | 6.20× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,480.0 | 400.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,450.0 | 1,200.0 | 6.21× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 76,020.0 | 12,165.0 | 6.25× faster |
| zeros like: dtype=int | 8 elements | 1,250.0 | 200.0 | 6.25× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,130.0 | 500.0 | 6.26× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 24,800.0 | 3,950.0 | 6.28× faster |
| zeros like: dtype=float | 8 elements | 1,260.0 | 200.0 | 6.30× faster |
| operator.matmul | 3 elements | 896.5 | 141.5 | 6.34× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,720.0 | 1,060.0 | 6.34× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,850.0 | 3,125.0 | 6.35× faster |
| radians | 1,024 elements | 2,087.9 | 328.6 | 6.35× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 68,160.0 | 10,720.0 | 6.36× faster |
| argwhere | 1,024 elements | 7,434.3 | 1,167.9 | 6.37× faster |
| Output reuse: amax | 8 × 3, float64 | 2,230.0 | 350.0 | 6.37× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,070.0 | 480.0 | 6.40× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 10,250.0 | 1,600.0 | 6.41× faster |
| Array method: any | 1,024 elements | 2,640.5 | 411.5 | 6.42× faster |
| zeros like: dtype=bool | 512 elements | 1,350.0 | 210.0 | 6.43× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,895.0 | 760.0 | 6.44× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,800.0 | 1,200.0 | 6.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,600.0 | 400.0 | 6.50× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,985.0 | 920.0 | 6.51× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,910.0 | 290.0 | 6.59× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,880.0 | 740.0 | 6.59× faster |
| zeros like: dtype=float | 512 elements | 1,460.0 | 220.0 | 6.64× faster |
| Array method: mean | 3 elements | 2,504.0 | 376.5 | 6.65× faster |
| around | 3 elements | 1,452.0 | 218.0 | 6.66× faster |
| ones | 1,024 elements | 1,262.5 | 189.2 | 6.67× faster |
| Arguments: unique options | 512 elements | 33,010.0 | 4,935.0 | 6.69× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 70,725.0 | 10,550.0 | 6.70× faster |
| Array method: all | 3 elements | 1,369.7 | 204.2 | 6.71× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,020.0 | 300.0 | 6.73× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| unique: return index, return counts, return inverse | 512 elements | 33,785.0 | 4,990.0 | 6.77× faster |
| zeros like: dtype=int | 512 elements | 1,490.0 | 220.0 | 6.77× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,855.0 | 715.0 | 6.79× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,920.0 | 430.0 | 6.79× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,000.0 | 2,200.0 | 6.82× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,020.0 | 730.0 | 6.88× faster |
| argsort | 3 elements, non-monotonic | 1,372.5 | 199.5 | 6.88× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,495.0 | 650.0 | 6.92× faster |
| unique with inverse indices | 512 elements, int64, reversed | 26,000.0 | 3,750.0 | 6.93× faster |
| Output reuse: sum | 8 × 3, float64 | 2,090.0 | 300.0 | 6.97× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 500.0 | 7.00× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 14,900.0 | 2,100.0 | 7.10× faster |
| Output reuse: prod | 8 × 3, float64 | 2,000.0 | 280.0 | 7.14× faster |
| inner | 3 elements | 944.0 | 132.0 | 7.15× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,300.0 | 600.0 | 7.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| ones like | 3 elements | 1,367.0 | 188.0 | 7.27× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 8,000.0 | 1,100.0 | 7.27× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 319,720.0 | 43,815.0 | 7.30× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,400.0 | 600.0 | 7.33× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,770.0 | 240.0 | 7.38× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 57,180.0 | 7,650.0 | 7.47× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,500.0 | 600.0 | 7.50× faster |
| round | 3 elements | 1,100.5 | 146.0 | 7.54× faster |
| ones like | 1,024 elements | 1,799.0 | 238.5 | 7.54× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,850.0 | 245.0 | 7.55× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,480.0 | 195.0 | 7.59× faster |
| prod | 3 elements | 1,336.0 | 176.0 | 7.59× faster |
| Arguments: interp period | 8 elements | 10,660.0 | 1,390.0 | 7.67× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,455.0 | 450.0 | 7.68× faster |
| ones | 3 elements | 932.5 | 121.1 | 7.70× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,470.0 | 970.0 | 7.70× faster |
| zeros like | 1,024 elements | 1,445.2 | 187.3 | 7.72× faster |
| sort | 1,024 elements, non-monotonic, repeated | 22,393.5 | 2,897.5 | 7.73× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 57,290.0 | 7,390.0 | 7.75× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,175.0 | 280.0 | 7.77× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 60,800.0 | 7,800.0 | 7.79× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,285.0 | 7,710.0 | 7.82× faster |
| indices | 2 × 2 | 2,660.0 | 340.0 | 7.82× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,705.0 | 7,860.0 | 7.85× faster |
| Output reuse: all | 8 × 3, float64 | 2,130.0 | 270.0 | 7.89× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 60,725.0 | 7,660.0 | 7.93× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,615.0 | 7,765.0 | 7.93× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 350.0 | 8.00× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 61,715.0 | 7,680.0 | 8.04× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,585.0 | 690.0 | 8.09× faster |
| hstack | 3 elements | 1,631.1 | 200.2 | 8.15× faster |
| mean | 1,024 elements | 2,963.0 | 363.0 | 8.16× faster |
| isneginf | 3 elements | 1,446.0 | 177.0 | 8.17× faster |
| random.uniform | 3 elements | 2,008.5 | 245.5 | 8.18× faster |
| cumsum | 3 elements | 1,534.0 | 187.5 | 8.18× faster |
| mean function: out | 512 × 4 × 3, float64 | 61,855.0 | 7,540.0 | 8.20× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 26,465.5 | 3,225.5 | 8.21× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,415.0 | 7,450.0 | 8.24× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 61,545.0 | 7,450.0 | 8.26× faster |
| linspace | 1,024 elements | 6,225.2 | 743.3 | 8.38× faster |
| diagflat | 32 elements | 4,913.0 | 585.0 | 8.40× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,510.0 | 650.0 | 8.48× faster |
| unique: return index | 8 elements | 5,640.0 | 665.0 | 8.48× faster |
| outer | 3 elements | 2,169.5 | 255.0 | 8.51× faster |
| clip | 3 elements | 2,078.0 | 243.2 | 8.54× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,030.0 | 7,020.0 | 8.55× faster |
| diagflat | 3 elements | 4,307.5 | 503.5 | 8.56× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 350.0 | 8.57× faster |
| tile | 1,024 elements | 3,247.0 | 378.5 | 8.58× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| Output reuse: any | 8 × 3, float64 | 2,265.0 | 260.0 | 8.71× faster |
| 2D vector dot product | pre-existing rows | 730.6 | 83.5 | 8.75× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 400.0 | 8.75× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,675.0 | 6,685.0 | 8.78× faster |
| linspace: dtype=int64 | 8 samples | 6,600.0 | 750.0 | 8.80× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,760.0 | 200.0 | 8.80× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,580.0 | 630.0 | 8.86× faster |
| 3D vector dot product | pre-existing rows | 738.5 | 83.2 | 8.88× faster |
| zeros like | 3 elements | 1,149.4 | 128.2 | 8.97× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,630.0 | 620.0 | 9.08× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,640.0 | 180.0 | 9.11× faster |
| ptp | 3 elements | 2,195.5 | 240.5 | 9.13× faster |
| sum method: out | 512 × 4 × 3, float64 | 56,785.0 | 6,210.0 | 9.14× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 17,500.0 | 1,900.0 | 9.21× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,700.0 | 400.0 | 9.25× faster |
| any | 3 elements | 2,139.0 | 230.5 | 9.28× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 59,285.0 | 6,305.0 | 9.40× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 17,900.0 | 1,900.0 | 9.42× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,790.0 | 190.0 | 9.42× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,450.0 | 1,850.0 | 9.43× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 57,290.0 | 6,070.0 | 9.44× faster |
| dot | 3 elements | 746.8 | 78.0 | 9.57× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 18,300.0 | 1,900.0 | 9.63× faster |
| interp.periodic | 3 elements | 12,392.5 | 1,268.0 | 9.77× faster |
| amax | 3 elements | 1,355.1 | 136.3 | 9.94× faster |
| amin | 3 elements | 1,371.5 | 136.9 | 10.02× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,110.0 | 210.0 | 10.05× faster |
| unique with inverse indices | 8 elements, float64, reversed | 15,150.0 | 1,500.0 | 10.10× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 21,590.0 | 2,130.0 | 10.14× faster |
| cumprod | 3 elements | 1,520.7 | 148.7 | 10.23× faster |
| linspace: dtype=float64 | 8 samples | 5,740.0 | 560.0 | 10.25× faster |
| Output reuse: all | 512 × 3, float64 | 9,840.0 | 960.0 | 10.25× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,685.0 | 2,010.0 | 10.29× faster |
| sum | 3 elements | 1,363.7 | 131.0 | 10.41× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 21,070.0 | 2,020.0 | 10.43× faster |
| unravel index | 1,024 elements | 17,609.0 | 1,658.5 | 10.62× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,240.0 | 210.0 | 10.67× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,420.0 | 320.0 | 10.69× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,280.0 | 400.0 | 10.70× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,370.0 | 310.0 | 10.87× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,370.0 | 400.0 | 10.93× faster |
| isposinf | 3 elements | 1,919.5 | 171.5 | 11.19× faster |
| 3D vector squared length | pre-existing rows | 799.8 | 71.4 | 11.20× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 25,250.0 | 2,250.0 | 11.22× faster |
| squared length | 3 elements | 800.8 | 71.3 | 11.23× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 17,450.0 | 1,550.0 | 11.26× faster |
| linspace: dtype=bool | 8 samples | 6,280.0 | 550.0 | 11.42× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,800.0 | 1,200.0 | 11.50× faster |
| unique: axis=0, return counts | 512 × 2 | 231,875.0 | 20,160.0 | 11.50× faster |
| 2D vector squared length | pre-existing rows | 814.8 | 70.8 | 11.51× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,695.0 | 230.0 | 11.72× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,150.0 | 1,200.0 | 11.79× faster |
| mean | 3 elements | 2,450.5 | 206.5 | 11.87× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,200.0 | 1,100.0 | 12.00× faster |
| linspace: endpoint=False | 8 samples | 4,680.0 | 380.0 | 12.32× faster |
| linspace: retstep=True | 8 samples | 5,270.0 | 420.0 | 12.55× faster |
| unique: axis=0, return index | 512 × 2 | 254,350.0 | 20,145.0 | 12.63× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,100.0 | 400.0 | 12.75× faster |
| nansum | 3 elements, finite/NaN | 4,248.0 | 330.0 | 12.87× faster |
| any | 1,024 elements | 3,316.5 | 253.0 | 13.11× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 274,185.0 | 20,885.0 | 13.13× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,100.0 | 1,150.0 | 13.13× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,600.0 | 1,100.0 | 13.27× faster |
| tile | 3 elements | 2,723.0 | 203.5 | 13.38× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,400.0 | 400.0 | 13.50× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,500.0 | 1,000.0 | 13.50× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,900.0 | 1,100.0 | 13.55× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,535.0 | 260.0 | 13.60× faster |
| roll | 1,024 elements | 7,521.0 | 533.0 | 14.11× faster |
| unique with inverse indices | 512 elements, float64, reversed | 29,950.0 | 2,100.0 | 14.26× faster |
| 3D vector distance | pre-existing rows | 2,058.5 | 141.7 | 14.53× faster |
| all | 3 elements | 2,129.6 | 146.0 | 14.59× faster |
| Output reuse: mean | 8 × 3, float64 | 4,390.0 | 300.0 | 14.63× faster |
| argwhere | 3 elements | 2,365.5 | 160.8 | 14.71× faster |
| 2D vector length (norm) | pre-existing rows | 1,378.0 | 93.5 | 14.74× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,800.0 | 1,000.0 | 14.80× faster |
| distance | 3 elements | 2,064.4 | 138.7 | 14.88× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,400.0 | 900.0 | 14.89× faster |
| 3D vector squared distance | pre-existing rows | 1,332.6 | 89.5 | 14.89× faster |
| linalg.norm | 3 elements | 1,419.1 | 94.8 | 14.97× faster |
| 2D vector distance | pre-existing rows | 2,066.4 | 138.0 | 14.97× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,000.0 | 1,000.0 | 15.00× faster |
| linspace: array endpoints, axis=1 | 8 samples | 16,090.0 | 1,070.0 | 15.04× faster |
| 3D vector length (norm) | pre-existing rows | 1,435.5 | 95.4 | 15.05× faster |
| squared distance | 3 elements | 1,352.8 | 88.7 | 15.25× faster |
| 2D vector squared distance | pre-existing rows | 1,347.4 | 87.7 | 15.36× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,010.0 | 195.0 | 15.44× faster |
| Output reuse: var | 8 × 3, float64 | 10,690.0 | 690.0 | 15.49× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,650.0 | 800.0 | 15.81× faster |
| random.randint | 3 elements | 4,719.5 | 294.5 | 16.03× faster |
| determinant | 3 × 3 | 2,915.1 | 181.4 | 16.07× faster |
| linalg.det | 3 × 3 | 2,950.1 | 181.0 | 16.30× faster |
| Output reuse: std | 8 × 3, float64 | 11,435.0 | 695.0 | 16.45× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,900.0 | 900.0 | 16.56× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,300.0 | 800.0 | 16.62× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,590.0 | 215.0 | 16.70× faster |
| roll | 3 elements | 6,833.0 | 398.5 | 17.15× faster |
| normalize | 3 elements | 2,242.0 | 128.6 | 17.43× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,150.0 | 800.0 | 17.69× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,300.0 | 800.0 | 17.88× faster |
| Output reuse: any | 512 × 3, float64 | 9,315.0 | 510.0 | 18.26× faster |
| 3D vector normalization | pre-existing rows | 2,365.9 | 128.5 | 18.41× faster |
| 2D vector normalization | pre-existing rows | 2,370.7 | 127.6 | 18.58× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,050.0 | 700.0 | 18.64× faster |
| nanmax | 3 elements, finite/NaN | 2,875.5 | 154.0 | 18.67× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,630.0 | 300.0 | 18.77× faster |
| nanmin | 3 elements, finite/NaN | 2,935.0 | 156.0 | 18.81× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,575.0 | 240.0 | 19.06× faster |
| unique: return counts | 8 elements | 10,525.0 | 540.0 | 19.49× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,700.0 | 600.0 | 19.50× faster |
| linspace | 3 elements | 5,011.6 | 251.5 | 19.93× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,200.0 | 600.0 | 20.33× faster |
| Arguments: unique equal nan | 8 elements | 9,465.0 | 450.0 | 21.03× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,950.0 | 600.0 | 21.58× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,590.0 | 490.0 | 21.61× faster |
| unique: return index, return counts, return inverse | 8 elements | 19,460.0 | 900.0 | 21.62× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 13,000.0 | 600.0 | 21.67× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 13,100.0 | 600.0 | 21.83× faster |
| Arguments: unique options | 8 elements | 18,230.0 | 800.0 | 22.79× faster |
| Arguments: var correction | 8 × 3, float64 | 10,485.0 | 450.0 | 23.30× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,450.0 | 600.0 | 24.08× faster |
| Array protocol: contains | 3 int64 elements | 1,715.2 | 70.4 | 24.36× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,680.0 | 435.0 | 24.55× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,200.0 | 450.0 | 24.89× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,450.0 | 500.0 | 24.90× faster |
| Arguments: std correction | 8 × 3, float64 | 11,240.0 | 430.0 | 26.14× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,280.0 | 420.0 | 26.86× faster |
| unique | 3 elements | 7,300.0 | 270.9 | 26.95× faster |
| std | 3 elements | 10,100.0 | 290.5 | 34.77× faster |
| isclose | 3 elements | 15,648.0 | 391.5 | 39.97× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 41,030.0 | 980.0 | 41.87× faster |
| unique: axis=0, return index | 8 × 2 | 34,285.0 | 665.0 | 51.56× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 51,325.0 | 940.0 | 54.60× faster |
| unique: axis=0, return counts | 8 × 2 | 40,140.0 | 660.0 | 60.82× faster |
| allclose | 3 elements | 17,020.0 | 263.0 | 64.71× faster |
| cross | 3 elements | 17,165.0 | 139.4 | 123.13× faster |
| 3D vector cross product | pre-existing rows | 17,962.0 | 139.1 | 129.13× faster |
| Array protocol: repr | 3 int64 elements | 22,394.5 | 109.5 | 204.52× faster |
| coplanar | 4 points | 22,512.0 | 74.0 | 304.22× faster |
| coplanar | 1,024 points | 1,413,669.5 | 2,154.5 | 656.15× faster |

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
