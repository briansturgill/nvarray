# nvarray common-path full benchmark (amd64, windows)

**2026-12-15 17:07 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1878/1997**
Median nvarray vs NumPy: **2.55× faster** · Average nvarray vs NumPy: **4.48× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 860.0 | 3,500.0 | 4.07× slower |
| Output reuse: floor **NumPy wins** | 512 × 3, float64 | 860.0 | 3,450.0 | 4.01× slower |
| maximum **NumPy wins** | 1,024 elements | 779.2 | 2,918.7 | 3.75× slower |
| Output reuse: ceil **NumPy wins** | 512 × 3, float64 | 830.0 | 3,070.0 | 3.70× slower |
| argmin **NumPy wins** | 1,024 elements | 1,371.0 | 5,027.0 | 3.67× slower |
| minimum **NumPy wins** | 1,024 elements | 818.3 | 2,868.5 | 3.51× slower |
| Output reuse: maximum **NumPy wins** | 512 × 3, float64 | 1,550.0 | 5,000.0 | 3.23× slower |
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 840.0 | 2,660.0 | 3.17× slower |
| Output reuse: minimum **NumPy wins** | 512 × 3, float64 | 1,765.0 | 5,030.0 | 2.85× slower |
| floor **NumPy wins** | 1,024 elements | 723.7 | 2,033.5 | 2.81× slower |
| trunc **NumPy wins** | 1,024 elements | 755.0 | 2,097.5 | 2.78× slower |
| argmax **NumPy wins** | 1,024 elements | 1,354.0 | 3,749.5 | 2.77× slower |
| fmin **NumPy wins** | 1,024 elements | 871.0 | 2,340.5 | 2.69× slower |
| fmin.different **NumPy wins** | 1,024 elements | 811.0 | 2,093.5 | 2.58× slower |
| ceil **NumPy wins** | 1,024 elements | 791.7 | 2,042.4 | 2.58× slower |
| Output reuse: fmax **NumPy wins** | 512 × 3, float64 | 1,350.0 | 3,210.0 | 2.38× slower |
| Output reuse: fmin **NumPy wins** | 512 × 3, float64 | 1,380.0 | 3,220.0 | 2.33× slower |
| fmax **NumPy wins** | 1,024 elements | 875.5 | 2,007.5 | 2.29× slower |
| 2D function addition with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 2,200.0 | 4,900.0 | 2.23× slower |
| rint **NumPy wins** | 1,024 elements | 740.0 | 1,595.0 | 2.16× slower |
| 2D operator addition with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 2,100.0 | 4,400.0 | 2.10× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 1,450.0 | 2,840.0 | 1.96× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 1,450.0 | 2,840.0 | 1.96× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 2,773.6 | 5,126.0 | 1.85× slower |
| Output reuse: isnan **NumPy wins** | 512 × 3, float64 | 750.0 | 1,270.0 | 1.69× slower |
| Output reuse: round **NumPy wins** | 512 × 3, float64 | 1,860.0 | 3,070.0 | 1.65× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 880.0 | 1,440.0 | 1.64× slower |
| Output reuse: sqrt **NumPy wins** | 512 × 3, float64 | 1,650.0 | 2,605.0 | 1.58× slower |
| 2D function less-than with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 2,300.0 | 3,600.0 | 1.57× slower |
| Output reuse: isfinite **NumPy wins** | 512 × 3, float64 | 770.0 | 1,170.0 | 1.52× slower |
| 2D operator less-than with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 2,200.0 | 3,250.0 | 1.48× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,310.0 | 1,925.0 | 1.47× slower |
| Array method: max **NumPy wins** | 1,024 elements | 889.1 | 1,305.2 | 1.47× slower |
| Array method: min **NumPy wins** | 1,024 elements | 888.6 | 1,300.7 | 1.46× slower |
| Output reuse: signbit **NumPy wins** | 512 × 3, float64 | 710.0 | 1,010.0 | 1.42× slower |
| logical xor **NumPy wins** | 1,024 elements | 2,179.4 | 2,994.3 | 1.37× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 3,783.8 | 5,109.1 | 1.35× slower |
| sqrt **NumPy wins** | 1,024 elements | 1,347.5 | 1,818.1 | 1.35× slower |
| logical and **NumPy wins** | 1,024 elements | 1,529.6 | 2,029.7 | 1.33× slower |
| sum method: dtype=bool **NumPy wins** | 8 × 4 × 3, float64 | 2,700.0 | 3,580.0 | 1.33× slower |
| in-place mod **NumPy wins** | 1,024 elements | 10,300.0 | 13,600.0 | 1.32× slower |
| Output reuse: clip **NumPy wins** | 512 × 3, float64 | 3,145.0 | 4,120.0 | 1.31× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 20,500.0 | 26,600.0 | 1.30× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 20,800.0 | 26,700.0 | 1.28× slower |
| sort **NumPy wins** | 1,024 elements, non-monotonic, repeated | 20,824.0 | 26,206.5 | 1.26× slower |
| not equal **NumPy wins** | 1,024 elements | 681.9 | 855.0 | 1.25× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,000.0 | 7,500.0 | 1.25× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 21,450.0 | 26,800.0 | 1.25× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,100.0 | 6,300.0 | 1.24× slower |
| searchsorted **NumPy wins** | 1,024 elements | 16,048.5 | 19,806.5 | 1.23× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 21,900.0 | 26,600.0 | 1.21× slower |
| equal **NumPy wins** | 1,024 elements | 693.0 | 833.9 | 1.20× slower |
| Output reuse: cos **NumPy wins** | 512 × 3, float64 | 4,720.0 | 5,670.0 | 1.20× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,900.0 | 5,850.0 | 1.19× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,250.0 | 6,200.0 | 1.18× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,200.0 | 7,300.0 | 1.18× slower |
| Arguments: round decimals **NumPy wins** | 512 × 3, float64 | 4,150.0 | 4,850.0 | 1.17× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 19,870.0 | 22,940.0 | 1.15× slower |
| Output reuse: sign **NumPy wins** | 512 × 3, float64 | 1,750.0 | 2,010.0 | 1.15× slower |
| 2D remainder with broadcast output **NumPy wins** | 8 × 3, int64/float64, contiguous | 1,800.0 | 2,050.0 | 1.14× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 21,000.0 | 23,900.0 | 1.14× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 21,400.0 | 24,300.0 | 1.14× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 22,100.0 | 24,900.0 | 1.13× slower |
| Output reuse: arcsinh **NumPy wins** | 512 × 3, float64 | 28,030.0 | 31,460.0 | 1.12× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 3,300.0 | 3,700.0 | 1.12× slower |
| integer mod **NumPy wins** | 1,024 elements, int64 | 7,973.5 | 8,926.5 | 1.12× slower |
| Output reuse: arccos **NumPy wins** | 512 × 3, float64 | 9,365.0 | 10,440.0 | 1.11× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,400.0 | 4,900.0 | 1.11× slower |
| Output reuse: tan **NumPy wins** | 512 × 3, float64 | 6,560.0 | 7,230.0 | 1.10× slower |
| Output reuse: not equal **NumPy wins** | 512 × 3, float64 | 890.0 | 980.0 | 1.10× slower |
| Output reuse: arctan **NumPy wins** | 512 × 3, float64 | 8,330.0 | 9,150.0 | 1.10× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,100.0 | 5,600.0 | 1.10× slower |
| divide **NumPy wins** | 1,024 elements | 965.8 | 1,055.1 | 1.09× slower |
| Output reuse: log **NumPy wins** | 512 × 3, float64 | 7,800.0 | 8,510.0 | 1.09× slower |
| Output reuse: sinh **NumPy wins** | 512 × 3, float64 | 12,480.0 | 13,540.0 | 1.08× slower |
| Output reuse: arcsin **NumPy wins** | 512 × 3, float64 | 10,495.0 | 11,385.0 | 1.08× slower |
| Output reuse: power **NumPy wins** | 512 × 3, float64 | 27,235.0 | 29,490.0 | 1.08× slower |
| Output reuse: less **NumPy wins** | 512 × 3, float64 | 900.0 | 970.0 | 1.08× slower |
| true divide **NumPy wins** | 1,024 elements | 1,160.2 | 1,247.0 | 1.07× slower |
| Output reuse: log1p **NumPy wins** | 512 × 3, float64 | 10,600.0 | 11,305.0 | 1.07× slower |
| sqrt out **NumPy wins** | 512 elements | 760.0 | 810.0 | 1.07× slower |
| Arguments: divmod partial out **NumPy wins** | 512 × 3, float64 | 18,360.0 | 19,450.0 | 1.06× slower |
| integer remainder **NumPy wins** | 1,024 elements, int64 | 8,316.1 | 8,744.5 | 1.05× slower |
| Output reuse: log2 **NumPy wins** | 512 × 3, float64 | 13,980.0 | 14,700.0 | 1.05× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 58,500.0 | 61,500.0 | 1.05× slower |
| Output reuse: sin **NumPy wins** | 512 × 3, float64 | 4,975.0 | 5,220.0 | 1.05× slower |
| Output reuse: expm1 **NumPy wins** | 512 × 3, float64 | 9,490.0 | 9,955.0 | 1.05× slower |
| Output reuse: equal **NumPy wins** | 512 × 3, float64 | 950.0 | 995.0 | 1.05× slower |
| logical or **NumPy wins** | 1,024 elements | 1,529.5 | 1,600.8 | 1.05× slower |
| Output reuse: log10 **NumPy wins** | 512 × 3, float64 | 8,600.0 | 8,995.0 | 1.05× slower |
| Arguments: clip bounds **NumPy wins** | 512 × 3, float64 | 3,060.0 | 3,190.0 | 1.04× slower |
| Array method: tolist **NumPy wins** | 3 elements | 138.4 | 143.8 | 1.04× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, reversed | 59,300.0 | 61,600.0 | 1.04× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,200.0 | 7,400.0 | 1.03× slower |
| 2D axis 1 sum **NumPy wins** | 48 × 64 source, float64, reversed | 3,600.0 | 3,700.0 | 1.03× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,700.0 | 3,800.0 | 1.03× slower |
| 2D cos finite-domain **NumPy wins** | 48 × 64, float64, reversed | 9,200.0 | 9,400.0 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 92.5 | 94.5 | 1.02× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,800.0 | 5,900.0 | 1.02× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,100.0 | 6,200.0 | 1.02× slower |
| asarray **NumPy wins** | 1,024 elements | 92.0 | 93.5 | 1.02× slower |
| arcsin **NumPy wins** | 1,024 elements | 6,520.0 | 6,620.5 | 1.02× slower |
| 2D log2 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 27,500.0 | 27,900.0 | 1.01× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 24,245.0 | 24,560.0 | 1.01× slower |
| 2D exp finite-domain **NumPy wins** | 48 × 64, float64, reversed | 16,000.0 | 16,200.0 | 1.01× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 18,000.0 | 18,200.0 | 1.01× slower |
| 2D mean reduction **NumPy wins** | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,100.0 | 9,200.0 | 1.01× slower |
| Output reuse: left shift **NumPy wins** | 512 × 3, int64 | 1,540.0 | 1,550.0 | 1.01× slower |
| sum method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 72,745.0 | 73,205.0 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 93.0 | 93.5 | 1.01× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 23,000.0 | 23,100.0 | 1.00× slower |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 3,900.0 | same speed |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,700.0 | 8,700.0 | same speed |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,700.0 | 8,700.0 | same speed |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,800.0 | 8,800.0 | same speed |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 17,000.0 | 17,000.0 | same speed |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,100.0 | same speed |
| 2D log finite-domain | 48 × 64, float64, contiguous | 15,900.0 | 15,900.0 | same speed |
| Array protocol: len | 3 int64 elements | 51.3 | 51.3 | same speed |
| Output reuse: right shift | 512 × 3, int64 | 1,745.0 | 1,740.0 | 1.00× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 21,500.0 | 21,400.0 | 1.00× faster |
| asarray | 3 elements | 93.0 | 92.5 | 1.01× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 17,500.0 | 17,400.0 | 1.01× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 17,000.0 | 16,900.0 | 1.01× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,050.0 | 6,000.0 | 1.01× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,000.0 | 11,900.0 | 1.01× faster |
| round | 1,024 elements | 1,756.1 | 1,739.5 | 1.01× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,850.0 | 4,800.0 | 1.01× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 21,085.0 | 20,850.0 | 1.01× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 26,300.0 | 26,000.0 | 1.01× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,600.0 | 8,500.0 | 1.01× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,400.0 | 16,200.0 | 1.01× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 28,300.0 | 27,900.0 | 1.01× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,100.0 | 17,800.0 | 1.02× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 72,810.0 | 71,455.0 | 1.02× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,100.0 | 5,000.0 | 1.02× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,000.0 | 4,900.0 | 1.02× faster |
| around | 1,024 elements | 1,746.0 | 1,709.5 | 1.02× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,350.0 | 3,270.0 | 1.02× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,500.0 | 7,300.0 | 1.03× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,700.0 | 3,600.0 | 1.03× faster |
| arcsinh | 1,024 elements | 18,256.5 | 17,756.0 | 1.03× faster |
| Array protocol: reversed | 3 int64 elements | 339.2 | 329.9 | 1.03× faster |
| log2 | 1,024 elements | 8,762.5 | 8,496.5 | 1.03× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 8,800.0 | 1.03× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 26,353.0 | 25,415.0 | 1.04× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 27,000.0 | 26,000.0 | 1.04× faster |
| Output reuse: exp | 512 × 3, float64 | 8,940.0 | 8,600.0 | 1.04× faster |
| Output reuse: hypot | 512 × 3, float64 | 8,120.0 | 7,810.0 | 1.04× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 17,700.0 | 17,000.0 | 1.04× faster |
| pow | 1,024 elements | 17,379.5 | 16,675.0 | 1.04× faster |
| random.rand | 1,024 elements | 7,141.0 | 6,843.0 | 1.04× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 22,350.0 | 21,400.0 | 1.04× faster |
| integer operator.remainder | 1,024 elements, int64 | 9,740.2 | 9,322.9 | 1.04× faster |
| sin out | 512 elements | 2,800.0 | 2,680.0 | 1.04× faster |
| sinh | 1,024 elements | 8,705.5 | 8,324.5 | 1.05× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 17,700.0 | 16,900.0 | 1.05× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 17,750.0 | 16,900.0 | 1.05× faster |
| log1p | 1,024 elements | 7,403.5 | 7,046.5 | 1.05× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 3,600.0 | 1.06× faster |
| arctan | 1,024 elements | 5,944.5 | 5,629.0 | 1.06× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 16,800.0 | 15,900.0 | 1.06× faster |
| log | 1,024 elements | 5,534.0 | 5,212.0 | 1.06× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,900.0 | 11,200.0 | 1.06× faster |
| divmod | 1,024 elements | 13,900.0 | 13,030.5 | 1.07× faster |
| Array protocol: len | 1,024 int64 elements | 52.2 | 48.9 | 1.07× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 17,300.0 | 16,200.0 | 1.07× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,100.0 | 5,700.0 | 1.07× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| around.decimals | 1,024 elements | 4,253.5 | 3,966.0 | 1.07× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 20,200.0 | 18,800.0 | 1.07× faster |
| arctan2 | 1,024 elements | 13,871.0 | 12,895.0 | 1.08× faster |
| round.decimals | 1,024 elements | 4,278.5 | 3,976.5 | 1.08× faster |
| Array method: tobytes | 3 elements | 110.6 | 102.7 | 1.08× faster |
| Output reuse: greater | 512 × 3, float64 | 1,060.0 | 980.0 | 1.08× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,900.0 | 3,600.0 | 1.08× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 80,880.0 | 74,645.0 | 1.08× faster |
| exp | 1,024 elements | 5,604.5 | 5,157.0 | 1.09× faster |
| log10 | 1,024 elements | 5,969.5 | 5,482.0 | 1.09× faster |
| expm1 | 1,024 elements | 6,345.5 | 5,821.5 | 1.09× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,400.0 | 2,200.0 | 1.09× faster |
| sin | 1,024 elements | 4,332.9 | 3,958.4 | 1.09× faster |
| ptp | 1,024 elements | 2,917.5 | 2,662.0 | 1.10× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,400.0 | 3,100.0 | 1.10× faster |
| greater | 1,024 elements | 730.8 | 666.1 | 1.10× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,150.0 | 5,600.0 | 1.10× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 81,875.0 | 74,535.0 | 1.10× faster |
| hypot | 1,024 elements | 5,449.5 | 4,960.3 | 1.10× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,600.0 | 18,700.0 | 1.10× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,500.0 | 18,600.0 | 1.10× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 18,200.0 | 16,500.0 | 1.10× faster |
| power | 1,024 elements | 20,255.0 | 18,343.0 | 1.10× faster |
| tan | 1,024 elements | 6,956.2 | 6,298.7 | 1.10× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 92,805.5 | 83,774.5 | 1.11× faster |
| less | 1,024 elements | 687.3 | 619.6 | 1.11× faster |
| integer negative | 1,024 elements, int64 | 681.0 | 612.9 | 1.11× faster |
| integer divmod | 1,024 elements, int64 | 10,225.0 | 9,148.2 | 1.12× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 21,050.0 | 18,800.0 | 1.12× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,800.0 | 8,700.0 | 1.13× faster |
| isinf | 1,024 elements | 1,057.0 | 937.5 | 1.13× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,510.0 | 3,110.0 | 1.13× faster |
| floor divide | 1,024 elements | 14,694.0 | 13,013.5 | 1.13× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 77,456.0 | 68,419.5 | 1.13× faster |
| integer equal | 1,024 elements, int64 | 733.5 | 645.5 | 1.14× faster |
| operator.divmod | 1,024 elements | 9,050.0 | 7,949.2 | 1.14× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 20,400.0 | 17,900.0 | 1.14× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,700.0 | 5,000.0 | 1.14× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,000.0 | 3,500.0 | 1.14× faster |
| Arguments: array copy | 512 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 20,950.0 | 18,250.0 | 1.15× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,580.0 | 5,700.0 | 1.15× faster |
| integer not equal | 1,024 elements, int64 | 760.2 | 658.4 | 1.15× faster |
| arccos | 1,024 elements | 6,673.5 | 5,772.5 | 1.16× faster |
| Output reuse: greater equal | 512 × 3, float64 | 1,020.0 | 880.0 | 1.16× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,200.0 | 18,150.0 | 1.17× faster |
| Output reuse: less equal | 512 × 3, float64 | 1,030.0 | 880.0 | 1.17× faster |
| integer greater | 1,024 elements, int64 | 779.7 | 660.8 | 1.18× faster |
| logical not | 1,024 elements | 1,228.7 | 1,041.3 | 1.18× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,250.0 | 3,600.0 | 1.18× faster |
| integer less | 1,024 elements, int64 | 778.6 | 659.3 | 1.18× faster |
| interp | 1,024 elements | 8,353.0 | 7,068.0 | 1.18× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 1,100.0 | 1.18× faster |
| isnan | 1,024 elements | 1,011.5 | 853.5 | 1.19× faster |
| left shift | 1,024 elements | 1,576.2 | 1,327.6 | 1.19× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 3,700.0 | 1.19× faster |
| vecdot | 1,024 elements | 946.5 | 795.0 | 1.19× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 21,900.0 | 18,350.0 | 1.19× faster |
| Array method: tolist | 1,024 elements | 19,104.0 | 15,996.0 | 1.19× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,300.0 | 3,600.0 | 1.19× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 81,592.5 | 68,301.5 | 1.19× faster |
| Array method: tolist.rows | 3 × 3 float64 | 201.0 | 168.0 | 1.20× faster |
| Array method: tobytes | 1,024 elements | 316.8 | 264.5 | 1.20× faster |
| integer greater equal | 1,024 elements, int64 | 792.4 | 660.8 | 1.20× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,708.5 | 48,956.5 | 1.20× faster |
| integer less equal | 1,024 elements, int64 | 794.1 | 661.1 | 1.20× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,800.0 | 5,660.0 | 1.20× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,900.0 | 4,900.0 | 1.20× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 3,900.0 | 1.21× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,500.0 | 2,900.0 | 1.21× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,450.0 | 4,500.0 | 1.21× faster |
| less equal | 1,024 elements | 677.2 | 557.0 | 1.22× faster |
| Array method: transpose | 3 elements | 271.0 | 222.5 | 1.22× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,500.0 | 17,600.0 | 1.22× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,000.0 | 4,900.0 | 1.22× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,700.0 | 7,100.0 | 1.23× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| amax | 1,024 elements | 1,631.8 | 1,324.6 | 1.23× faster |
| greater equal | 1,024 elements | 680.1 | 550.8 | 1.23× faster |
| operator.left shift | 1,024 elements | 1,652.7 | 1,333.0 | 1.24× faster |
| integer operator.negative | 1,024 elements, int64 | 818.6 | 660.1 | 1.24× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,900.0 | 4,750.0 | 1.24× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 24,600.0 | 19,800.0 | 1.24× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,200.0 | 7,400.0 | 1.24× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,600.0 | 3,700.0 | 1.24× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,750.0 | 3,800.0 | 1.25× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| clip | 1,024 elements | 2,709.2 | 2,164.0 | 1.25× faster |
| sign | 1,024 elements | 1,696.1 | 1,349.9 | 1.26× faster |
| vector norm: ord=3, axis=0 | 512 elements | 13,635.0 | 10,840.0 | 1.26× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 13,650.0 | 10,850.0 | 1.26× faster |
| Array method: transpose | 1,024 elements | 268.5 | 212.5 | 1.26× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,500.0 | 17,800.0 | 1.26× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 9,500.0 | 7,500.0 | 1.27× faster |
| integer operator.not equal | 1,024 elements, int64 | 809.2 | 638.6 | 1.27× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 830.0 | 655.0 | 1.27× faster |
| cos | 1,024 elements | 4,561.7 | 3,598.0 | 1.27× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,700.0 | 3,700.0 | 1.27× faster |
| amin | 1,024 elements | 1,541.5 | 1,210.5 | 1.27× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,050.0 | 16,500.0 | 1.28× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,000.0 | 3,900.0 | 1.28× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,570.0 | 1,220.0 | 1.29× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,300.0 | 16,550.0 | 1.29× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 20,600.0 | 16,000.0 | 1.29× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,900.0 | 3,800.0 | 1.29× faster |
| bincount | 1,024 elements | 1,575.5 | 1,216.5 | 1.30× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,800.0 | 7,550.0 | 1.30× faster |
| isfinite | 1,024 elements | 1,041.5 | 801.5 | 1.30× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,900.0 | 3,000.0 | 1.30× faster |
| Output reuse: argmin | 512 × 3, float64 | 6,605.0 | 5,080.0 | 1.30× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 9,500.0 | 7,300.0 | 1.30× faster |
| Arguments: astype copy | 512 × 3, float64 | 170.0 | 130.0 | 1.31× faster |
| Array method: reshape | 1,024 elements | 215.4 | 164.5 | 1.31× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 28,580.0 | 21,825.0 | 1.31× faster |
| random.uniform | 1,024 elements | 9,337.0 | 7,119.5 | 1.31× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,200.0 | 3,200.0 | 1.31× faster |
| count nonzero | 1,024 elements | 1,063.5 | 810.0 | 1.31× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,200.0 | 16,900.0 | 1.31× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,700.0 | 6,600.0 | 1.32× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,900.0 | 2,200.0 | 1.32× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,100.0 | 6,900.0 | 1.32× faster |
| Output reuse: divide | 512 × 3, float64 | 1,390.0 | 1,050.0 | 1.32× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,400.0 | 16,900.0 | 1.33× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,920.0 | 2,200.0 | 1.33× faster |
| integer operator.less | 1,024 elements, int64 | 939.2 | 705.9 | 1.33× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 3,000.0 | 1.33× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,400.0 | 1,800.0 | 1.33× faster |
| integer operator.equal | 1,024 elements, int64 | 846.9 | 627.5 | 1.35× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,080.0 | 800.0 | 1.35× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,350.0 | 4,700.0 | 1.35× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 3,400.0 | 1.35× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 5,700.0 | 4,200.0 | 1.36× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 191.5 | 141.0 | 1.36× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,100.0 | 6,700.0 | 1.36× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,500.0 | 3,300.0 | 1.36× faster |
| Output reuse: invert | 512 × 3, int64 | 1,310.0 | 960.0 | 1.36× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 3,900.0 | 2,850.0 | 1.37× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,250.0 | 12,600.0 | 1.37× faster |
| integer operator.less equal | 1,024 elements, int64 | 867.7 | 633.3 | 1.37× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,700.0 | 2,700.0 | 1.37× faster |
| Output reuse: argmax | 512 × 3, float64 | 7,030.0 | 5,120.0 | 1.37× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,050.0 | 4,400.0 | 1.38× faster |
| integer operator.greater equal | 1,024 elements, int64 | 878.3 | 638.1 | 1.38× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 406.8 | 294.3 | 1.38× faster |
| integer operator.greater | 1,024 elements, int64 | 931.3 | 672.2 | 1.39× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 16,800.0 | 12,100.0 | 1.39× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,750.0 | 2,700.0 | 1.39× faster |
| linspace: array endpoints, axis=1 | 512 samples | 25,525.0 | 18,335.0 | 1.39× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,600.0 | 3,300.0 | 1.39× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| copysign | 1,024 elements | 2,725.5 | 1,945.5 | 1.40× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,900.0 | 14,200.0 | 1.40× faster |
| Arguments: bincount weights | 512 elements | 1,165.0 | 830.0 | 1.40× faster |
| bitwise invert | 1,024 elements | 1,015.9 | 723.3 | 1.40× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,500.0 | 3,200.0 | 1.41× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,500.0 | 3,200.0 | 1.41× faster |
| operator.right shift | 1,024 elements | 1,909.0 | 1,353.7 | 1.41× faster |
| in-place floor divide | 1,024 elements | 2,400.0 | 1,700.0 | 1.41× faster |
| signbit | 1,024 elements | 988.0 | 698.0 | 1.42× faster |
| subtract | 3 elements | 437.4 | 309.0 | 1.42× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,730.0 | 1,220.0 | 1.42× faster |
| right shift | 1,024 elements | 1,931.3 | 1,358.6 | 1.42× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,700.0 | 2,600.0 | 1.42× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,700.0 | 3,300.0 | 1.42× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,500.0 | 1,750.0 | 1.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,500.0 | 1,750.0 | 1.43× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,430.0 | 1,000.0 | 1.43× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,475.0 | 1,730.0 | 1.43× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,750.0 | 1,220.0 | 1.43× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 2,300.0 | 1.43× faster |
| Output reuse: arcsin | 8 × 3, float64 | 560.0 | 390.0 | 1.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,300.0 | 1,600.0 | 1.44× faster |
| Output reuse: copysign | 512 × 3, float64 | 3,910.0 | 2,720.0 | 1.44× faster |
| float64 | scalar 3 | 128.0 | 89.0 | 1.44× faster |
| Output reuse: log2 | 8 × 3, float64 | 590.0 | 410.0 | 1.44× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,900.0 | 12,400.0 | 1.44× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,950.0 | 13,800.0 | 1.45× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,670.0 | 1,150.0 | 1.45× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,650.0 | 3,200.0 | 1.45× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,800.0 | 3,300.0 | 1.45× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,800.0 | 3,300.0 | 1.45× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,400.0 | 4,400.0 | 1.45× faster |
| float64 | scalar 1,024 | 127.5 | 87.5 | 1.46× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,350.0 | 13,900.0 | 1.46× faster |
| Arguments: fromiter count | 512 Python integers | 8,915.0 | 6,075.0 | 1.47× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,100.0 | 13,000.0 | 1.47× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,000.0 | 3,400.0 | 1.47× faster |
| Output reuse: negative | 512 × 3, float64 | 750.0 | 510.0 | 1.47× faster |
| fromiter | 1,024 elements | 17,273.0 | 11,640.0 | 1.48× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,900.0 | 3,300.0 | 1.48× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 3,500.0 | 1.49× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,200.0 | 3,500.0 | 1.49× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,900.0 | 2,600.0 | 1.50× faster |
| pow | 3 elements | 461.0 | 307.0 | 1.50× faster |
| power | 3 elements | 494.9 | 328.3 | 1.51× faster |
| operator.floordiv | 1,024 elements | 8,643.5 | 5,731.2 | 1.51× faster |
| integer floor divide | 1,024 elements, int64 | 7,984.8 | 5,291.6 | 1.51× faster |
| Output reuse: log1p | 8 × 3, float64 | 560.0 | 370.0 | 1.51× faster |
| Output reuse: log10 | 8 × 3, float64 | 530.0 | 350.0 | 1.51× faster |
| iterable | 3 elements | 129.5 | 85.5 | 1.51× faster |
| Output reuse: log | 8 × 3, float64 | 515.0 | 340.0 | 1.51× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,000.0 | 3,300.0 | 1.52× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,300.0 | 4,150.0 | 1.52× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,500.0 | 3,600.0 | 1.53× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 3,400.0 | 1.53× faster |
| iterable | 1,024 elements | 131.0 | 85.5 | 1.53× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,750.0 | 3,750.0 | 1.53× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,000.0 | 2,600.0 | 1.54× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,310.0 | 850.0 | 1.54× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 3,500.0 | 1.54× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,400.0 | 3,500.0 | 1.54× faster |
| in-place left shift | 1,024 elements | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,800.0 | 3,100.0 | 1.55× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,750.0 | 13,400.0 | 1.55× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 700.0 | 450.0 | 1.56× faster |
| Output reuse: arctan | 8 × 3, float64 | 530.0 | 340.0 | 1.56× faster |
| integer maximum | 1,024 elements, int64 | 785.1 | 503.6 | 1.56× faster |
| random.seed | seed value | 1,457.5 | 934.5 | 1.56× faster |
| remainder | 3 elements | 467.8 | 299.8 | 1.56× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 6,100.0 | 3,900.0 | 1.56× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 3,700.0 | 1.57× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,450.0 | 4,110.0 | 1.57× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,320.0 | 840.0 | 1.57× faster |
| Output reuse: expm1 | 8 × 3, float64 | 550.0 | 350.0 | 1.57× faster |
| Output reuse: exp | 8 × 3, float64 | 520.0 | 330.0 | 1.58× faster |
| Arguments: empty like shape | 8 × 3, float64 | 410.0 | 260.0 | 1.58× faster |
| Output reuse: square | 512 × 3, float64 | 900.0 | 570.0 | 1.58× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,450.0 | 3,450.0 | 1.58× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,580.0 | 1,630.0 | 1.58× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 24,600.0 | 15,500.0 | 1.59× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 3,400.0 | 1.59× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,240.0 | 1,410.0 | 1.59× faster |
| Output reuse: logical and | 512 × 3, float64 | 5,055.0 | 3,180.0 | 1.59× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 23,700.0 | 14,900.0 | 1.59× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 2,200.0 | 1.59× faster |
| Array method: prod | 1,024 elements | 1,704.0 | 1,070.5 | 1.59× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 750.0 | 470.0 | 1.60× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,550.0 | 2,850.0 | 1.60× faster |
| invert | 1,024 elements | 1,026.9 | 643.2 | 1.60× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,800.0 | 3,000.0 | 1.60× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,000.0 | 2,500.0 | 1.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,600.0 | 3,500.0 | 1.60× faster |
| Output reuse: sinh | 8 × 3, float64 | 640.0 | 400.0 | 1.60× faster |
| Output reuse: trunc | 8 × 3, float64 | 400.0 | 250.0 | 1.60× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 25,300.0 | 15,800.0 | 1.60× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 3,300.0 | 1.61× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 755.0 | 470.0 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,500.0 | 2,800.0 | 1.61× faster |
| Array method: ravel | 1,024 elements | 148.2 | 92.1 | 1.61× faster |
| random.randint | 1,024 elements | 12,118.5 | 7,522.0 | 1.61× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 24,650.0 | 15,300.0 | 1.61× faster |
| Array method: ravel | 3 elements | 147.9 | 91.7 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,000.0 | 3,100.0 | 1.61× faster |
| mod | 3 elements | 449.8 | 278.0 | 1.62× faster |
| Array method: reshape | 3 elements | 216.1 | 133.1 | 1.62× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,100.0 | 15,450.0 | 1.62× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,500.0 | 4,000.0 | 1.62× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,900.0 | 2,400.0 | 1.62× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,900.0 | 2,400.0 | 1.62× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,200.0 | 3,200.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,900.0 | 2,400.0 | 1.62× faster |
| atleast 1d | 3 elements | 304.0 | 187.0 | 1.63× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 20,700.0 | 12,700.0 | 1.63× faster |
| arange | 1,024 elements | 769.7 | 471.8 | 1.63× faster |
| bitwise and | 1,024 elements | 1,114.9 | 683.2 | 1.63× faster |
| bitwise not | 1,024 elements | 1,215.1 | 743.3 | 1.63× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,600.0 | 13,200.0 | 1.64× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,800.0 | 1,100.0 | 1.64× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,800.0 | 1,100.0 | 1.64× faster |
| atleast 1d | 1,024 elements | 304.5 | 186.0 | 1.64× faster |
| Output reuse: power | 8 × 3, float64 | 1,090.0 | 665.0 | 1.64× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,943.0 | 2,405.2 | 1.64× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 2,500.0 | 1.64× faster |
| Arguments: transpose axes | 512 × 3, float64 | 510.0 | 310.0 | 1.65× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,400.0 | 13,000.0 | 1.65× faster |
| Output reuse: abs | 512 × 3, float64 | 840.0 | 510.0 | 1.65× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,800.0 | 2,300.0 | 1.65× faster |
| Output reuse: logical not | 8 × 3, float64 | 430.0 | 260.0 | 1.65× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,500.0 | 13,600.0 | 1.65× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 25,000.0 | 15,100.0 | 1.66× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,800.0 | 3,500.0 | 1.66× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 780.0 | 470.0 | 1.66× faster |
| integer minimum | 1,024 elements, int64 | 841.0 | 506.0 | 1.66× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 29,150.0 | 17,500.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 300.0 | 1.67× faster |
| add | 3 elements | 453.6 | 271.6 | 1.67× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,420.0 | 850.0 | 1.67× faster |
| Output reuse: stack | 512 × 3, float64 | 6,975.0 | 4,170.0 | 1.67× faster |
| diagonal | 32 × 32 | 694.0 | 414.0 | 1.68× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,700.0 | 3,400.0 | 1.68× faster |
| bitwise xor | 1,024 elements | 1,172.7 | 699.2 | 1.68× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,200.0 | 3,100.0 | 1.68× faster |
| flip | 1,024 elements | 455.5 | 271.5 | 1.68× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 2,800.0 | 1.68× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,700.0 | 2,800.0 | 1.68× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,700.0 | 2,800.0 | 1.68× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 20,700.0 | 12,300.0 | 1.68× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,700.0 | 11,100.0 | 1.68× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,915.0 | 1,730.0 | 1.68× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,500.0 | 10,950.0 | 1.69× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,300.0 | 12,600.0 | 1.69× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,700.0 | 16,350.0 | 1.69× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,800.0 | 4,600.0 | 1.70× faster |
| Output reuse: floor | 8 × 3, float64 | 390.0 | 230.0 | 1.70× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,750.0 | 2,800.0 | 1.70× faster |
| Output reuse: multiply | 512 × 3, float64 | 950.0 | 560.0 | 1.70× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 25,800.0 | 15,200.0 | 1.70× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,650.0 | 2,150.0 | 1.70× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 3,000.0 | 1.70× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,200.0 | 10,700.0 | 1.70× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 17,700.0 | 10,400.0 | 1.70× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 26,020.0 | 15,280.0 | 1.70× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,800.0 | 12,800.0 | 1.70× faster |
| Output reuse: arccos | 8 × 3, float64 | 545.0 | 320.0 | 1.70× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,670.0 | 980.0 | 1.70× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,450.0 | 850.0 | 1.71× faster |
| Output reuse: take | 8 × 3, float64 | 1,740.0 | 1,020.0 | 1.71× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 2,750.0 | 1.71× faster |
| multiply | 3 elements | 422.9 | 246.9 | 1.71× faster |
| unique | 1,024 elements | 13,382.0 | 7,810.9 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,500.0 | 3,200.0 | 1.72× faster |
| flip | 3 elements | 465.0 | 270.5 | 1.72× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,850.0 | 3,400.0 | 1.72× faster |
| Array protocol: pickle | 1,024 int64 elements | 6,633.0 | 3,851.8 | 1.72× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,350.0 | 3,100.0 | 1.73× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,500.0 | 5,500.0 | 1.73× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,800.0 | 2,200.0 | 1.73× faster |
| frombuffer.writable | 3 elements | 278.5 | 161.0 | 1.73× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,900.0 | 3,400.0 | 1.74× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,900.0 | 1.74× faster |
| Output reuse: ceil | 8 × 3, float64 | 400.0 | 230.0 | 1.74× faster |
| integer operator.invert | 1,024 elements, int64 | 1,149.4 | 660.2 | 1.74× faster |
| var | 1,024 elements | 11,059.0 | 6,336.5 | 1.75× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,000.0 | 12,600.0 | 1.75× faster |
| negative | 1,024 elements | 668.6 | 382.3 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| in-place power | 1,024 elements | 1,400.0 | 800.0 | 1.75× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 26,780.0 | 15,205.0 | 1.76× faster |
| zeros | 3 elements | 185.3 | 105.2 | 1.76× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 2,100.0 | 1.76× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,700.0 | 2,100.0 | 1.76× faster |
| 3D vector addition | pre-existing rows | 477.6 | 270.7 | 1.76× faster |
| integer abs | 1,024 elements, int64 | 1,121.9 | 634.0 | 1.77× faster |
| frombuffer.writable | 1,024 elements | 282.5 | 159.5 | 1.77× faster |
| nvarray | 3 elements | 191.6 | 108.0 | 1.77× faster |
| integer divide | 1,024 elements, int64 | 2,518.4 | 1,415.9 | 1.78× faster |
| Output reuse: subtract | 512 × 3, float64 | 980.0 | 550.0 | 1.78× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 2,300.0 | 1.78× faster |
| diagonal | 1 × 3 | 718.0 | 402.5 | 1.78× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,000.0 | 2,800.0 | 1.79× faster |
| where(condition): 1d | 8 elements | 420.0 | 235.0 | 1.79× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,600.0 | 4,250.0 | 1.79× faster |
| add | 1,024 elements | 775.0 | 433.1 | 1.79× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,900.0 | 1.79× faster |
| copysign | 3 elements | 429.5 | 240.0 | 1.79× faster |
| frombuffer | 3 elements | 284.0 | 158.5 | 1.79× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 2,900.0 | 1.79× faster |
| Output reuse: add | 512 × 3, float64 | 1,040.0 | 580.0 | 1.79× faster |
| interp.periodic | 1,024 elements | 49,191.5 | 27,412.5 | 1.79× faster |
| integer true divide | 1,024 elements, int64 | 2,555.3 | 1,421.1 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,600.0 | 2,000.0 | 1.80× faster |
| Output reuse: remainder | 512 × 3, float64 | 23,205.0 | 12,870.0 | 1.80× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,600.0 | 2,550.0 | 1.80× faster |
| trunc | 3 elements | 399.5 | 221.0 | 1.81× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,990.7 | 1,651.0 | 1.81× faster |
| empty | 3 elements | 183.0 | 101.0 | 1.81× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,450.0 | 800.0 | 1.81× faster |
| floor divide | 3 elements | 449.0 | 247.3 | 1.82× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,450.0 | 1,900.0 | 1.82× faster |
| Output reuse: tan | 8 × 3, float64 | 510.0 | 280.0 | 1.82× faster |
| frombuffer | 1,024 elements | 285.5 | 156.5 | 1.82× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,650.0 | 2,000.0 | 1.83× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,095.0 | 600.0 | 1.83× faster |
| integer absolute | 1,024 elements, int64 | 1,158.3 | 634.5 | 1.83× faster |
| operator.xor | 1,024 elements | 1,180.9 | 645.4 | 1.83× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,800.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,500.0 | 3,000.0 | 1.83× faster |
| in-place right shift | 1,024 elements | 2,200.0 | 1,200.0 | 1.83× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 27,490.0 | 14,980.0 | 1.84× faster |
| multiply | 1,024 elements | 779.7 | 424.3 | 1.84× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,600.0 | 2,500.0 | 1.84× faster |
| Arguments: empty like shape | 512 × 3, float64 | 480.0 | 260.0 | 1.85× faster |
| Output reuse: sin | 8 × 3, float64 | 480.0 | 260.0 | 1.85× faster |
| Output reuse: cos | 8 × 3, float64 | 480.0 | 260.0 | 1.85× faster |
| Arguments: stack dtype | 512 × 3, float64 | 4,915.0 | 2,660.0 | 1.85× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 6,100.0 | 3,300.0 | 1.85× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,850.0 | 1,000.0 | 1.85× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,850.0 | 1,000.0 | 1.85× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,850.0 | 1,000.0 | 1.85× faster |
| Arguments: argsort descending | 512 × 3, float64 | 13,130.0 | 7,090.0 | 1.85× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,750.0 | 3,100.0 | 1.85× faster |
| array equal | 1,024 elements | 2,166.5 | 1,168.0 | 1.85× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,900.0 | 2,100.0 | 1.86× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| squeeze | 1 × 3 | 365.0 | 196.5 | 1.86× faster |
| empty like | 3 elements | 331.0 | 178.0 | 1.86× faster |
| zeros | 1,024 elements | 327.3 | 175.8 | 1.86× faster |
| Arguments: sort descending | 512 × 3, float64 | 13,200.0 | 7,090.0 | 1.86× faster |
| Array protocol: unpickle | 3 int64 elements | 3,511.1 | 1,883.9 | 1.86× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 750.0 | 1.87× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,600.0 | 3,000.0 | 1.87× faster |
| ndim | 3 elements | 205.5 | 110.0 | 1.87× faster |
| ndim | 1,024 elements | 205.5 | 110.0 | 1.87× faster |
| Output reuse: round | 8 × 3, float64 | 1,140.0 | 610.0 | 1.87× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,000.0 | 3,200.0 | 1.88× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,600.0 | 2,450.0 | 1.88× faster |
| var | 3 elements | 9,210.5 | 4,903.5 | 1.88× faster |
| Output reuse: degrees | 8 × 3, float64 | 470.0 | 250.0 | 1.88× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 640.0 | 340.0 | 1.88× faster |
| 2D vector subtraction | pre-existing rows | 482.4 | 256.1 | 1.88× faster |
| normalize | 1,024 elements | 3,022.6 | 1,603.5 | 1.89× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 900.0 | 1.89× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 900.0 | 1.89× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,700.0 | 900.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 9,450.0 | 5,000.0 | 1.89× faster |
| divide | 3 elements | 427.6 | 226.1 | 1.89× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,350.0 | 2,300.0 | 1.89× faster |
| fmax | 3 elements | 462.0 | 244.0 | 1.89× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 5,500.0 | 2,900.0 | 1.90× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,020.0 | 1,590.0 | 1.90× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 1,000.0 | 1.90× faster |
| Arguments: transpose axes | 8 × 3, float64 | 570.0 | 300.0 | 1.90× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 9,900.0 | 5,200.0 | 1.90× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,000.0 | 2,100.0 | 1.90× faster |
| Output reuse: rint | 8 × 3, float64 | 400.0 | 210.0 | 1.90× faster |
| Output reuse: square | 8 × 3, float64 | 420.0 | 220.0 | 1.91× faster |
| Output reuse: invert | 8 × 3, int64 | 420.0 | 220.0 | 1.91× faster |
| 3D vector subtraction | pre-existing rows | 489.3 | 256.2 | 1.91× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 2,400.0 | 1.92× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,800.0 | 5,100.0 | 1.92× faster |
| unique with inverse indices | 512 elements, float64, reversed | 30,000.0 | 15,600.0 | 1.92× faster |
| Output reuse: right shift | 8 × 3, int64 | 750.0 | 390.0 | 1.92× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,367.2 | 710.8 | 1.92× faster |
| Output reuse: left shift | 8 × 3, int64 | 770.0 | 400.0 | 1.93× faster |
| size | 3 elements | 247.5 | 128.5 | 1.93× faster |
| 2D vector component-wise multiplication | pre-existing rows | 468.4 | 243.1 | 1.93× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 28,325.0 | 14,700.0 | 1.93× faster |
| 3D vector component-wise multiplication | pre-existing rows | 467.2 | 242.0 | 1.93× faster |
| integer pow | 1,024 elements, int64 | 2,230.3 | 1,153.4 | 1.93× faster |
| remainder | 1,024 elements | 15,691.0 | 8,114.5 | 1.93× faster |
| integer power | 1,024 elements, int64 | 2,344.0 | 1,210.2 | 1.94× faster |
| fmin | 3 elements | 466.0 | 240.5 | 1.94× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,050.0 | 2,600.0 | 1.94× faster |
| integer operator.power | 1,024 elements, int64 | 2,519.3 | 1,295.1 | 1.95× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,700.0 | 1,900.0 | 1.95× faster |
| sin out | 8 elements | 410.0 | 210.0 | 1.95× faster |
| size | 1,024 elements | 248.0 | 127.0 | 1.95× faster |
| linalg.norm | 1,024 elements | 1,744.0 | 892.5 | 1.95× faster |
| bitwise or | 1,024 elements | 1,103.6 | 564.5 | 1.96× faster |
| arcsinh | 3 elements | 454.0 | 232.0 | 1.96× faster |
| 3D vector component-wise division | pre-existing rows | 460.7 | 235.2 | 1.96× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,900.0 | 3,500.0 | 1.97× faster |
| where(condition): 2d | 8 × 2 | 710.0 | 360.0 | 1.97× faster |
| concatenate | 3 elements | 784.0 | 397.0 | 1.97× faster |
| isscalar | 1,024 elements | 616.5 | 312.0 | 1.98× faster |
| fromiter | 3 elements | 593.5 | 300.0 | 1.98× faster |
| rint | 3 elements | 394.0 | 199.0 | 1.98× faster |
| mod | 1,024 elements | 14,601.0 | 7,373.5 | 1.98× faster |
| atleast 2d | 3 elements | 554.0 | 279.5 | 1.98× faster |
| abs | 1,024 elements | 794.5 | 400.4 | 1.98× faster |
| atleast 2d | 1,024 elements | 554.5 | 278.5 | 1.99× faster |
| Array method: flatten | 3 elements | 328.2 | 164.5 | 2.00× faster |
| square | 3 elements | 447.0 | 224.0 | 2.00× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,530.0 | 2,770.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 2,000.0 | 1,000.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,000.0 | 3,500.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,400.0 | 3,200.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 900.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 900.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,900.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| in-place floor divide | 3 elements | 1,200.0 | 600.0 | 2.00× faster |
| Arguments: take clip | 8 × 3, float64 | 1,340.0 | 670.0 | 2.00× faster |
| Arguments: fromiter count | 8 Python integers | 880.0 | 440.0 | 2.00× faster |
| Output reuse: sign | 8 × 3, float64 | 440.0 | 220.0 | 2.00× faster |
| absolute | 1,024 elements | 788.2 | 394.0 | 2.00× faster |
| fabs | 3 elements | 457.0 | 228.0 | 2.00× faster |
| 2D vector addition | pre-existing rows | 465.5 | 230.9 | 2.02× faster |
| array equiv | 1,024 elements | 2,701.0 | 1,339.0 | 2.02× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,397.6 | 692.4 | 2.02× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,715.0 | 1,840.0 | 2.02× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 960.0 | 475.0 | 2.02× faster |
| sinh | 3 elements | 429.5 | 212.5 | 2.02× faster |
| subtract | 1,024 elements | 1,038.3 | 513.5 | 2.02× faster |
| isscalar | 3 elements | 631.0 | 312.0 | 2.02× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,100.0 | 3,500.0 | 2.03× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,550.0 | 1,750.0 | 2.03× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,450.0 | 1,700.0 | 2.03× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,300.0 | 3,100.0 | 2.03× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,300.0 | 3,100.0 | 2.03× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,300.0 | 3,100.0 | 2.03× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,200.0 | 3,050.0 | 2.03× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,660.0 | 2,780.0 | 2.04× faster |
| exp | 3 elements | 419.0 | 205.5 | 2.04× faster |
| integer multiply | 1,024 elements, int64 | 1,147.0 | 562.5 | 2.04× faster |
| nvarray | 1,024 elements | 342.0 | 167.4 | 2.04× faster |
| Output reuse: radians | 8 × 3, float64 | 470.0 | 230.0 | 2.04× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 2,100.0 | 2.05× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,100.0 | 2,000.0 | 2.05× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 4,100.0 | 2,000.0 | 2.05× faster |
| Output reuse: isinf | 8 × 3, float64 | 410.0 | 200.0 | 2.05× faster |
| Output reuse: isfinite | 8 × 3, float64 | 410.0 | 200.0 | 2.05× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,900.0 | 1,900.0 | 2.05× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,850.0 | 2.05× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,700.0 | 1,800.0 | 2.06× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,700.0 | 1,800.0 | 2.06× faster |
| arcsin | 3 elements | 424.5 | 206.5 | 2.06× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,100.0 | 3,450.0 | 2.06× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,600.0 | 3,200.0 | 2.06× faster |
| array | 3 elements | 371.2 | 179.7 | 2.07× faster |
| Array protocol: pickle | 3 int64 elements | 5,611.9 | 2,715.3 | 2.07× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,450.0 | 700.0 | 2.07× faster |
| square | 1,024 elements | 789.5 | 381.0 | 2.07× faster |
| logical xor | 3 elements | 416.8 | 200.7 | 2.08× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 520.0 | 250.0 | 2.08× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,750.0 | 1,800.0 | 2.08× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,250.0 | 600.0 | 2.08× faster |
| empty | 1,024 elements | 255.4 | 122.5 | 2.08× faster |
| expm1 | 3 elements | 410.5 | 196.5 | 2.09× faster |
| log1p | 3 elements | 406.5 | 194.5 | 2.09× faster |
| degrees | 3 elements | 370.8 | 177.4 | 2.09× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,000.0 | 8,600.0 | 2.09× faster |
| fmin.different | 3 elements | 411.5 | 196.5 | 2.09× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,100.0 | 2,900.0 | 2.10× faster |
| true divide | 3 elements | 550.3 | 260.8 | 2.11× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,800.0 | 2.11× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,800.0 | 2.11× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,500.0 | 2,600.0 | 2.12× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,200.0 | 3,400.0 | 2.12× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,300.0 | 2,500.0 | 2.12× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 6,800.0 | 3,200.0 | 2.12× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,800.0 | 3,200.0 | 2.12× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,600.0 | 2.12× faster |
| in-place bitwise and | 1,024 elements | 1,700.0 | 800.0 | 2.12× faster |
| in-place bitwise xor | 1,024 elements | 1,700.0 | 800.0 | 2.12× faster |
| log2 | 3 elements | 420.5 | 197.5 | 2.13× faster |
| log | 3 elements | 398.5 | 187.0 | 2.13× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 17,050.0 | 8,000.0 | 2.13× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 25,150.0 | 11,800.0 | 2.13× faster |
| Output reuse: concatenate | 8 × 3, float64 | 960.0 | 450.0 | 2.13× faster |
| rad2deg | 3 elements | 376.5 | 176.4 | 2.13× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 17,750.0 | 8,300.0 | 2.14× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,500.0 | 3,500.0 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,500.0 | 700.0 | 2.14× faster |
| matmul | 1,024 elements | 1,013.3 | 472.0 | 2.15× faster |
| log10 | 3 elements | 409.0 | 190.5 | 2.15× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,300.0 | 3,400.0 | 2.15× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,300.0 | 2,000.0 | 2.15× faster |
| arctan | 3 elements | 407.0 | 189.0 | 2.15× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 650.0 | 2.15× faster |
| bincount | 3 elements | 448.0 | 208.0 | 2.15× faster |
| Output reuse: signbit | 8 × 3, float64 | 410.0 | 190.0 | 2.16× faster |
| integer remainder | 3 elements, int64 | 430.4 | 199.2 | 2.16× faster |
| Array method: copy | 3 elements | 273.3 | 126.4 | 2.16× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 16,900.0 | 7,800.0 | 2.17× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| integer mod | 3 elements, int64 | 432.4 | 199.4 | 2.17× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,700.0 | 1,700.0 | 2.18× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,700.0 | 1,700.0 | 2.18× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,800.0 | 1,285.0 | 2.18× faster |
| integer floor divide | 3 elements, int64 | 431.1 | 197.4 | 2.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,500.0 | 1,600.0 | 2.19× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,400.0 | 11,600.0 | 2.19× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,188.6 | 542.4 | 2.19× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,800.0 | 3,100.0 | 2.19× faster |
| prod | 1,024 elements | 2,604.5 | 1,187.0 | 2.19× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,400.0 | 2,000.0 | 2.20× faster |
| cumprod | 1,024 elements | 4,888.7 | 2,220.4 | 2.20× faster |
| radians | 3 elements | 380.7 | 172.9 | 2.20× faster |
| concatenate | 1,024 elements | 1,346.5 | 611.0 | 2.20× faster |
| deg2rad | 3 elements | 377.6 | 171.1 | 2.21× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,950.0 | 11,300.0 | 2.21× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 24,400.0 | 11,050.0 | 2.21× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,900.0 | 2.21× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,900.0 | 2.21× faster |
| Output reuse: abs | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| Output reuse: sqrt | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| Output reuse: isnan | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| isneginf | 1,024 elements | 2,679.0 | 1,211.0 | 2.21× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,550.0 | 700.0 | 2.21× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,100.0 | 3,200.0 | 2.22× faster |
| signbit | 3 elements | 433.0 | 195.0 | 2.22× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,650.0 | 11,100.0 | 2.22× faster |
| logical or | 3 elements | 421.4 | 189.6 | 2.22× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 24,500.0 | 11,000.0 | 2.23× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,700.0 | 2.24× faster |
| sqrt out | 8 elements | 380.0 | 170.0 | 2.24× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,600.0 | 2,500.0 | 2.24× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 560.0 | 250.0 | 2.24× faster |
| isfinite | 3 elements | 446.5 | 198.5 | 2.25× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,300.0 | 2,800.0 | 2.25× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,500.0 | 2,000.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,350.0 | 600.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| in-place bitwise or | 1,024 elements | 1,800.0 | 800.0 | 2.25× faster |
| dot | 1,024 elements | 801.5 | 356.0 | 2.25× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,330.0 | 590.0 | 2.25× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 24,600.0 | 10,900.0 | 2.26× faster |
| arctan2 | 3 elements | 456.0 | 201.9 | 2.26× faster |
| greater | 3 elements | 425.4 | 188.3 | 2.26× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,100.0 | 2,700.0 | 2.26× faster |
| Output reuse: negative | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,850.0 | 2.27× faster |
| Array method: astype | 1,024 elements | 997.8 | 439.3 | 2.27× faster |
| array split | 1,024 elements | 6,503.5 | 2,859.5 | 2.27× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,700.0 | 10,800.0 | 2.29× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,830.0 | 800.0 | 2.29× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,100.0 | 480.0 | 2.29× faster |
| integer pow | 3 elements, int64 | 451.1 | 196.6 | 2.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 6,200.0 | 2,700.0 | 2.30× faster |
| integer less equal | 3 elements, int64 | 418.3 | 182.0 | 2.30× faster |
| integer equal | 3 elements, int64 | 452.5 | 196.3 | 2.31× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 650.0 | 2.31× faster |
| integer less | 3 elements, int64 | 413.0 | 178.8 | 2.31× faster |
| 2D vector component-wise division | pre-existing rows | 464.8 | 199.4 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,100.0 | 900.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 300.0 | 2.33× faster |
| Output reuse: positive | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| where(condition): 1d | 512 elements | 1,940.0 | 830.0 | 2.34× faster |
| equal | 3 elements | 422.7 | 180.7 | 2.34× faster |
| bitwise and | 3 elements | 419.6 | 179.0 | 2.34× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 680.0 | 290.0 | 2.34× faster |
| Output reuse: maximum | 8 × 3, float64 | 680.0 | 290.0 | 2.34× faster |
| integer greater equal | 3 elements, int64 | 420.6 | 179.3 | 2.35× faster |
| less equal | 3 elements | 424.5 | 180.9 | 2.35× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,010.0 | 430.0 | 2.35× faster |
| round.decimals | 3 elements | 2,789.0 | 1,186.5 | 2.35× faster |
| integer not equal | 3 elements, int64 | 417.0 | 177.4 | 2.35× faster |
| less | 3 elements | 423.8 | 180.2 | 2.35× faster |
| integer greater | 3 elements, int64 | 418.7 | 177.7 | 2.36× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,300.0 | 1,400.0 | 2.36× faster |
| integer operator.power | 3 elements, int64 | 463.5 | 196.2 | 2.36× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 550.0 | 2.36× faster |
| not equal | 3 elements | 426.9 | 180.5 | 2.37× faster |
| Output reuse: fabs | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,600.0 | 2.38× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,645.0 | 1,530.0 | 2.38× faster |
| right shift | 3 elements | 441.4 | 185.2 | 2.38× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 6,200.0 | 2,600.0 | 2.38× faster |
| integer add | 3 elements, int64 | 408.1 | 170.8 | 2.39× faster |
| where(condition): 2d | 512 × 2 | 6,550.0 | 2,740.0 | 2.39× faster |
| left shift | 3 elements | 426.2 | 178.1 | 2.39× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,364.7 | 569.4 | 2.40× faster |
| isinf | 3 elements | 446.0 | 186.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,200.0 | 500.0 | 2.40× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 500.0 | 2.40× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,200.0 | 500.0 | 2.40× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,200.0 | 500.0 | 2.40× faster |
| in-place mod | 3 elements | 1,200.0 | 500.0 | 2.40× faster |
| greater equal | 3 elements | 453.3 | 188.5 | 2.40× faster |
| bitwise or | 3 elements | 428.8 | 178.2 | 2.41× faster |
| integer multiply | 3 elements, int64 | 418.0 | 173.5 | 2.41× faster |
| around.decimals | 3 elements | 2,800.5 | 1,161.5 | 2.41× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,100.0 | 1,700.0 | 2.41× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,450.0 | 600.0 | 2.42× faster |
| operator.matmul | 1,024 elements | 1,073.5 | 443.0 | 2.42× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 850.0 | 350.0 | 2.43× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,650.0 | 1,500.0 | 2.43× faster |
| integer subtract | 3 elements, int64 | 414.3 | 170.0 | 2.44× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,440.0 | 590.0 | 2.44× faster |
| isnan | 3 elements | 449.5 | 184.0 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 6,600.0 | 2,700.0 | 2.44× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,100.0 | 450.0 | 2.44× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,400.0 | 1,800.0 | 2.44× faster |
| copy | 3 elements | 500.0 | 204.5 | 2.44× faster |
| split | 1,024 elements | 7,404.0 | 3,026.0 | 2.45× faster |
| Output reuse: minimum | 8 × 3, float64 | 710.0 | 290.0 | 2.45× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,740.0 | 710.0 | 2.45× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 10,800.0 | 4,400.0 | 2.45× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,150.0 | 2,500.0 | 2.46× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 650.0 | 2.46× faster |
| ceil | 3 elements | 424.5 | 172.4 | 2.46× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,650.0 | 2,700.0 | 2.46× faster |
| floor | 3 elements | 386.5 | 156.7 | 2.47× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,200.0 | 1,700.0 | 2.47× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,700.0 | 2.47× faster |
| Arguments: tobytes order | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,200.0 | 2,100.0 | 2.48× faster |
| minimum | 3 elements | 425.4 | 171.6 | 2.48× faster |
| column stack | 1,024 elements | 3,536.5 | 1,426.5 | 2.48× faster |
| linspace: dtype=int64 | 512 samples | 7,890.0 | 3,160.0 | 2.50× faster |
| squared distance | 1,024 elements | 1,919.6 | 768.3 | 2.50× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,050.0 | 420.0 | 2.50× faster |
| Array method: astype | 3 elements | 378.5 | 151.1 | 2.50× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,530.0 | 610.0 | 2.51× faster |
| logical and | 3 elements | 417.8 | 166.3 | 2.51× faster |
| array split | 3 elements | 5,733.0 | 2,271.0 | 2.52× faster |
| squeeze | 1 × 16 × 64 | 391.0 | 154.5 | 2.53× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,500.0 | 2.53× faster |
| Arguments: searchsorted right | 512 elements | 1,090.0 | 430.0 | 2.53× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,525.0 | 1,780.0 | 2.54× faster |
| operator.divmod | 3 elements | 1,134.9 | 446.1 | 2.54× faster |
| Output reuse: hypot | 8 × 3, float64 | 790.0 | 310.0 | 2.55× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,100.0 | 2,000.0 | 2.55× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,100.0 | 2,000.0 | 2.55× faster |
| nanmax | 1,024 elements, finite/NaN | 3,161.5 | 1,239.5 | 2.55× faster |
| maximum | 3 elements | 453.6 | 177.7 | 2.55× faster |
| Arguments: interp period | 512 elements | 20,950.0 | 8,200.0 | 2.55× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 700.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 700.0 | 2.57× faster |
| inner | 1,024 elements | 1,033.0 | 401.5 | 2.57× faster |
| bitwise xor | 3 elements | 425.6 | 165.2 | 2.58× faster |
| integer power | 3 elements, int64 | 457.4 | 177.5 | 2.58× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,900.0 | 1,900.0 | 2.58× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,550.0 | 600.0 | 2.58× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,700.0 | 2.59× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,700.0 | 2.59× faster |
| Array method: copy | 1,024 elements | 515.6 | 198.4 | 2.60× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,200.0 | 2,000.0 | 2.60× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,200.0 | 2,000.0 | 2.60× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| nanmin | 1,024 elements, finite/NaN | 3,222.5 | 1,239.0 | 2.60× faster |
| arccos | 3 elements | 406.7 | 156.2 | 2.60× faster |
| Arguments: astype dtype | 8 × 3, float64 | 470.0 | 180.0 | 2.61× faster |
| squared length | 1,024 elements | 950.0 | 362.2 | 2.62× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,600.0 | 2.62× faster |
| sin | 3 elements | 391.4 | 149.0 | 2.63× faster |
| count nonzero | 3 elements | 311.5 | 118.5 | 2.63× faster |
| Arguments: bincount weights | 8 elements | 710.0 | 270.0 | 2.63× faster |
| invert | 3 elements | 377.2 | 143.1 | 2.64× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 445.5 | 169.0 | 2.64× faster |
| transpose | 1 × 3 | 389.0 | 147.5 | 2.64× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 1,400.0 | 2.64× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,400.0 | 2.64× faster |
| operator.floordiv | 3 elements | 480.7 | 181.7 | 2.65× faster |
| arange | 3 elements | 458.1 | 173.1 | 2.65× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,300.0 | 2,000.0 | 2.65× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,300.0 | 2,000.0 | 2.65× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,200.0 | 450.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| positive | 3 elements | 377.8 | 141.6 | 2.67× faster |
| tan | 3 elements | 419.0 | 156.4 | 2.68× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,300.0 | 2,350.0 | 2.68× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 1,600.0 | 2.69× faster |
| shape | 3 elements | 228.5 | 85.0 | 2.69× faster |
| shape | 1,024 elements | 228.5 | 85.0 | 2.69× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,650.0 | 2,100.0 | 2.69× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,750.0 | 650.0 | 2.69× faster |
| hypot | 3 elements | 444.7 | 165.1 | 2.69× faster |
| result type | 3 elements | 216.6 | 80.3 | 2.70× faster |
| bitwise not | 3 elements | 438.4 | 162.5 | 2.70× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,400.0 | 2,000.0 | 2.70× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,300.0 | 2,700.0 | 2.70× faster |
| split | 3 elements | 6,397.0 | 2,365.5 | 2.70× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,700.0 | 2.71× faster |
| result type | 1,024 elements | 216.6 | 80.0 | 2.71× faster |
| nonzero | 3 elements | 569.0 | 210.0 | 2.71× faster |
| integer abs | 3 elements, int64 | 511.5 | 188.5 | 2.71× faster |
| cos | 3 elements | 411.5 | 151.5 | 2.72× faster |
| isposinf | 1,024 elements | 3,246.5 | 1,193.5 | 2.72× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,900.0 | 1,800.0 | 2.72× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 6,000.0 | 2,200.0 | 2.73× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,500.0 | 550.0 | 2.73× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,550.0 | 1,300.0 | 2.73× faster |
| integer negative | 3 elements, int64 | 382.5 | 140.0 | 2.73× faster |
| integer positive | 3 elements, int64 | 378.2 | 138.2 | 2.74× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 630.0 | 230.0 | 2.74× faster |
| Output reuse: clip | 8 × 3, float64 | 2,110.0 | 770.0 | 2.74× faster |
| unravel index | 3 elements | 874.0 | 318.5 | 2.74× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 11,800.0 | 4,300.0 | 2.74× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,600.0 | 2.75× faster |
| linspace: dtype=float64 | 512 samples | 6,380.0 | 2,320.0 | 2.75× faster |
| Output reuse: subtract | 8 × 3, float64 | 660.0 | 240.0 | 2.75× faster |
| Array method: flatten | 1,024 elements | 588.1 | 213.1 | 2.76× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 13,700.0 | 4,950.0 | 2.77× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,100.0 | 2,200.0 | 2.77× faster |
| interp.unordered | 1,024 elements | 37,400.5 | 13,471.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,000.0 | 1,800.0 | 2.78× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,000.0 | 360.0 | 2.78× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,700.0 | 1,330.0 | 2.78× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 1,400.0 | 2.79× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,400.0 | 2.79× faster |
| Output reuse: multiply | 8 × 3, float64 | 670.0 | 240.0 | 2.79× faster |
| integer minimum | 3 elements, int64 | 391.2 | 140.0 | 2.79× faster |
| integer operator.greater equal | 3 elements, int64 | 459.3 | 164.1 | 2.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,400.0 | 500.0 | 2.80× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,500.0 | 2.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 12,600.0 | 4,500.0 | 2.80× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,400.0 | 500.0 | 2.80× faster |
| integer operator.remainder | 3 elements, int64 | 514.4 | 183.4 | 2.80× faster |
| logical not | 3 elements | 399.0 | 142.1 | 2.81× faster |
| integer operator.greater | 3 elements, int64 | 484.0 | 172.3 | 2.81× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,800.0 | 1,700.0 | 2.82× faster |
| operator.left shift | 3 elements | 461.9 | 163.5 | 2.83× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,700.0 | 600.0 | 2.83× faster |
| Output reuse: add | 8 × 3, float64 | 680.0 | 240.0 | 2.83× faster |
| Output reuse: divide | 8 × 3, float64 | 680.0 | 240.0 | 2.83× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,020.0 | 360.0 | 2.83× faster |
| sign | 3 elements | 438.9 | 154.8 | 2.84× faster |
| integer operator.less | 3 elements, int64 | 502.1 | 176.7 | 2.84× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 1,300.0 | 2.85× faster |
| Array protocol: contains | 1,024 int64 elements | 2,191.3 | 768.2 | 2.85× faster |
| Output reuse: positive | 512 × 3, float64 | 970.0 | 340.0 | 2.85× faster |
| Array protocol: iter | 1,024 int64 elements | 32,671.0 | 11,448.0 | 2.85× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,700.0 | 5,500.0 | 2.85× faster |
| integer operator.bitwise and | 3 elements, int64 | 506.2 | 177.3 | 2.86× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,400.0 | 2.86× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,000.0 | 2,100.0 | 2.86× faster |
| Output reuse: greater equal | 8 × 3, float64 | 700.0 | 245.0 | 2.86× faster |
| integer absolute | 3 elements, int64 | 422.7 | 147.6 | 2.86× faster |
| operator.right shift | 3 elements | 469.1 | 163.4 | 2.87× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,600.0 | 2.88× faster |
| Output reuse: copysign | 8 × 3, float64 | 690.0 | 240.0 | 2.88× faster |
| integer operator.equal | 3 elements, int64 | 466.0 | 162.0 | 2.88× faster |
| integer maximum | 3 elements, int64 | 413.7 | 143.8 | 2.88× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,890.0 | 1,000.0 | 2.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,800.0 | 2,000.0 | 2.90× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 11,500.0 | 3,950.0 | 2.91× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,750.0 | 600.0 | 2.92× faster |
| Output reuse: fmin | 8 × 3, float64 | 700.0 | 240.0 | 2.92× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,514.2 | 519.1 | 2.92× faster |
| operator.xor | 3 elements | 491.1 | 168.3 | 2.92× faster |
| variable-count repeat | 512 elements, int64, reversed | 18,100.0 | 6,200.0 | 2.92× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,000.0 | 680.0 | 2.94× faster |
| empty like | 1,024 elements | 503.0 | 171.0 | 2.94× faster |
| reshape | 1,024 elements | 728.5 | 247.5 | 2.94× faster |
| Output reuse: ptp | 512 × 3, float64 | 33,610.0 | 11,415.0 | 2.94× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,950.0 | 2,700.0 | 2.94× faster |
| Array protocol: reversed | 1,024 int64 elements | 32,897.0 | 11,171.5 | 2.94× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 2,000.0 | 2.95× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,050.0 | 5,100.0 | 2.95× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,155.0 | 730.0 | 2.95× faster |
| integer operator.add | 3 elements, int64 | 497.5 | 168.5 | 2.95× faster |
| Output reuse: less equal | 8 × 3, float64 | 710.0 | 240.0 | 2.96× faster |
| absolute | 3 elements | 405.4 | 136.9 | 2.96× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,450.0 | 1,500.0 | 2.97× faster |
| bitwise invert | 3 elements | 410.6 | 138.2 | 2.97× faster |
| nonzero | 1,024 elements | 4,516.0 | 1,517.5 | 2.98× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,250.0 | 2,100.0 | 2.98× faster |
| sqrt | 3 elements | 390.1 | 131.0 | 2.98× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,100.0 | 4,050.0 | 2.99× faster |
| integer operator.multiply | 3 elements, int64 | 503.9 | 168.6 | 2.99× faster |
| integer divmod | 3 elements, int64 | 1,316.6 | 440.3 | 2.99× faster |
| flatnonzero | 1,024 elements | 4,873.0 | 1,629.5 | 2.99× faster |
| frombuffer.offset | 3 elements | 600.5 | 200.5 | 3.00× faster |
| transpose | 16 × 64 | 437.5 | 146.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,200.0 | 400.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,200.0 | 400.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,900.0 | 4,300.0 | 3.00× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 2,000.0 | 3.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,700.0 | 1,900.0 | 3.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 600.0 | 3.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,200.0 | 400.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| in-place power | 3 elements | 600.0 | 200.0 | 3.00× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 1,110.0 | 370.0 | 3.00× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,080.0 | 360.0 | 3.00× faster |
| abs | 3 elements | 393.6 | 131.1 | 3.00× faster |
| integer add | 1,024 elements, int64 | 1,071.7 | 355.3 | 3.02× faster |
| 2D vector absolute value | pre-existing rows | 403.5 | 133.3 | 3.03× faster |
| unique: return counts | 512 elements | 13,290.0 | 4,390.0 | 3.03× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,110.0 | 3,005.0 | 3.03× faster |
| integer operator.not equal | 3 elements, int64 | 490.9 | 161.7 | 3.04× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 883.5 | 290.9 | 3.04× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 730.0 | 240.0 | 3.04× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 730.0 | 240.0 | 3.04× faster |
| Output reuse: fmax | 8 × 3, float64 | 700.0 | 230.0 | 3.04× faster |
| Output reuse: greater | 8 × 3, float64 | 700.0 | 230.0 | 3.04× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,850.0 | 5,200.0 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,900.0 | 3,900.0 | 3.05× faster |
| indices | 32 × 32 | 3,949.0 | 1,293.0 | 3.05× faster |
| take | 1,024 elements | 4,314.0 | 1,409.5 | 3.06× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,374.3 | 449.0 | 3.06× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,900.0 | 1,600.0 | 3.06× faster |
| 3D vector absolute value | pre-existing rows | 402.7 | 131.4 | 3.06× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,500.0 | 3.07× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,500.0 | 3.07× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,500.0 | 3.07× faster |
| Arguments: index range | 512 × 3, float64 | 29,860.0 | 9,725.0 | 3.07× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,900.0 | 4,200.0 | 3.07× faster |
| Output reuse: amin | 512 × 3, float64 | 17,260.0 | 5,610.0 | 3.08× faster |
| 2D vector unary plus | pre-existing rows | 420.6 | 136.7 | 3.08× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,400.0 | 780.0 | 3.08× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,850.0 | 1,900.0 | 3.08× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 550.0 | 3.09× faster |
| Array method: all | 1,024 elements | 2,435.8 | 787.8 | 3.09× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,450.0 | 3.10× faster |
| linspace: dtype=bool | 512 samples | 7,265.0 | 2,340.0 | 3.10× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,900.0 | 1,900.0 | 3.11× faster |
| where | 1,024 elements | 2,122.7 | 682.1 | 3.11× faster |
| integer operator.subtract | 3 elements, int64 | 502.9 | 160.9 | 3.13× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,600.0 | 4,350.0 | 3.13× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,200.0 | 2,300.0 | 3.13× faster |
| integer subtract | 1,024 elements, int64 | 1,148.3 | 366.6 | 3.13× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,700.0 | 1,500.0 | 3.13× faster |
| 3D vector unary plus | pre-existing rows | 430.7 | 137.3 | 3.14× faster |
| integer operator.less equal | 3 elements, int64 | 491.8 | 156.3 | 3.15× faster |
| negative | 3 elements | 402.7 | 127.8 | 3.15× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,300.0 | 3,900.0 | 3.15× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,600.0 | 4,300.0 | 3.16× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,750.0 | 1,500.0 | 3.17× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| diag | 3 elements | 1,125.0 | 355.0 | 3.17× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 730.0 | 230.0 | 3.17× faster |
| Output reuse: less | 8 × 3, float64 | 730.0 | 230.0 | 3.17× faster |
| Output reuse: equal | 8 × 3, float64 | 700.0 | 220.0 | 3.18× faster |
| Output reuse: not equal | 8 × 3, float64 | 700.0 | 220.0 | 3.18× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,260.0 | 710.0 | 3.18× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,600.0 | 3.19× faster |
| array equiv | 3 elements | 2,001.0 | 626.5 | 3.19× faster |
| vstack | 1,024 elements | 3,068.0 | 959.0 | 3.20× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,600.0 | 500.0 | 3.20× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,500.0 | 3.20× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 1,500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| bool | scalar 1,024 | 280.0 | 87.5 | 3.20× faster |
| bool | scalar 3 | 278.5 | 87.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,350.0 | 3,850.0 | 3.21× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,400.0 | 3.21× faster |
| copy | 1,024 elements | 868.0 | 269.0 | 3.23× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,600.0 | 800.0 | 3.25× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 14,470.0 | 4,450.0 | 3.25× faster |
| integer operator.negative | 3 elements, int64 | 450.9 | 138.6 | 3.25× faster |
| sort | 3 elements, non-monotonic | 930.5 | 285.5 | 3.26× faster |
| moveaxis | 1 × 3 | 2,335.0 | 716.0 | 3.26× faster |
| Output reuse: stack | 8 × 3, float64 | 2,610.0 | 800.0 | 3.26× faster |
| linspace: retstep=True | 512 samples | 5,870.0 | 1,795.0 | 3.27× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,900.0 | 1,800.0 | 3.28× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,300.0 | 700.0 | 3.29× faster |
| diag | 32 elements | 1,495.0 | 454.0 | 3.29× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,550.0 | 3,500.0 | 3.30× faster |
| frombuffer.offset | 1,024 elements | 598.5 | 180.5 | 3.32× faster |
| fliplr | 1,024 elements | 397.0 | 119.5 | 3.32× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,000.0 | 1,800.0 | 3.33× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,500.0 | 3.33× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,200.0 | 360.0 | 3.33× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,770.0 | 530.0 | 3.34× faster |
| integer operator.bitwise or | 3 elements, int64 | 515.8 | 154.3 | 3.34× faster |
| reshape | 3 elements | 767.5 | 229.5 | 3.34× faster |
| moveaxis | 16 × 64 | 2,350.0 | 702.0 | 3.35× faster |
| Output reuse: amax | 512 × 3, float64 | 17,260.0 | 5,155.0 | 3.35× faster |
| Array method: min | 3 elements | 661.2 | 197.3 | 3.35× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,700.0 | 1,700.0 | 3.35× faster |
| fliplr | 3 elements | 399.5 | 119.0 | 3.36× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,800.0 | 4,100.0 | 3.37× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,760.0 | 820.0 | 3.37× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,980.0 | 885.0 | 3.37× faster |
| Arguments: index range | 8 × 3, float64 | 2,290.0 | 680.0 | 3.37× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,400.0 | 1,900.0 | 3.37× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,350.0 | 400.0 | 3.38× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,200.0 | 4,200.0 | 3.38× faster |
| Array method: prod | 3 elements | 664.0 | 196.0 | 3.39× faster |
| broadcast arrays | 3 elements | 1,274.0 | 376.0 | 3.39× faster |
| array equal | 3 elements | 1,583.5 | 467.0 | 3.39× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,600.0 | 4,300.0 | 3.40× faster |
| Output reuse: cumprod | 512 × 3, float64 | 7,780.0 | 2,290.0 | 3.40× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 500.0 | 3.40× faster |
| linspace: endpoint=False | 512 samples | 5,140.0 | 1,510.0 | 3.40× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,525.0 | 1,910.0 | 3.42× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,550.0 | 3.42× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,800.0 | 3,450.0 | 3.42× faster |
| column stack | 3 elements | 2,214.0 | 646.5 | 3.42× faster |
| broadcast arrays | 1,024 elements | 1,313.0 | 383.0 | 3.43× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,200.0 | 2,100.0 | 3.43× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,400.0 | 700.0 | 3.43× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,150.0 | 1,500.0 | 3.43× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.0 | 1,600.0 | 3.44× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,100.0 | 3,800.0 | 3.45× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 13,450.0 | 3,900.0 | 3.45× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,800.0 | 4,000.0 | 3.45× faster |
| Output reuse: take | 512 × 3, float64 | 5,520.0 | 1,600.0 | 3.45× faster |
| Array method: max | 3 elements | 684.5 | 197.7 | 3.46× faster |
| integer operator.invert | 3 elements, int64 | 474.9 | 136.9 | 3.47× faster |
| integer operator.add | 1,024 elements, int64 | 1,175.2 | 338.3 | 3.47× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,300.0 | 2,100.0 | 3.48× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,400.0 | 3,850.0 | 3.48× faster |
| eye | 32 × 32 | 1,681.5 | 482.5 | 3.48× faster |
| isclose | 1,024 elements | 19,334.0 | 5,547.5 | 3.49× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 6,300.0 | 1,800.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,700.0 | 2,200.0 | 3.50× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,250.0 | 1,500.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,750.0 | 500.0 | 3.50× faster |
| distance | 1,024 elements | 2,877.3 | 821.3 | 3.50× faster |
| Array method: sum | 1,024 elements | 1,035.8 | 295.6 | 3.50× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,400.0 | 4,100.0 | 3.51× faster |
| random.rand | 3 elements | 666.0 | 189.5 | 3.51× faster |
| Array protocol: iter | 3 int64 elements | 598.5 | 169.8 | 3.52× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,600.0 | 3,850.0 | 3.53× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 15,550.0 | 4,400.0 | 3.53× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 24,150.0 | 6,800.0 | 3.55× faster |
| expand dims | 3 elements | 1,422.5 | 400.0 | 3.56× faster |
| integer operator.absolute | 3 elements, int64 | 500.2 | 140.4 | 3.56× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 403.5 | 113.0 | 3.57× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,500.0 | 700.0 | 3.57× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,450.0 | 3,200.0 | 3.58× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,405.0 | 950.0 | 3.58× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,900.0 | 2,200.0 | 3.59× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,550.0 | 2,100.0 | 3.60× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| vstack | 3 elements | 2,377.0 | 658.0 | 3.61× faster |
| 3D vector negation | pre-existing rows | 436.4 | 120.6 | 3.62× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,450.0 | 950.0 | 3.63× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 965.2 | 265.5 | 3.64× faster |
| diff | 3 elements | 1,951.5 | 536.5 | 3.64× faster |
| divmod | 3 elements | 1,105.9 | 303.8 | 3.64× faster |
| Output reuse: cumsum | 512 × 3, float64 | 7,830.0 | 2,150.0 | 3.64× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 981.1 | 269.2 | 3.64× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 947.5 | 259.7 | 3.65× faster |
| unique: return index | 512 elements | 16,185.0 | 4,430.0 | 3.65× faster |
| cumsum | 1,024 elements | 4,338.0 | 1,187.0 | 3.65× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,700.0 | 3,200.0 | 3.66× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 987.1 | 269.4 | 3.66× faster |
| 2D vector addition | indexed row, tuple as right operand | 973.2 | 265.5 | 3.67× faster |
| integer operator.positive | 3 elements, int64 | 486.2 | 132.5 | 3.67× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 942.8 | 256.8 | 3.67× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,030.9 | 280.7 | 3.67× faster |
| Output reuse: sum | 512 × 3, float64 | 8,110.0 | 2,200.0 | 3.69× faster |
| flatnonzero | 3 elements | 1,141.0 | 307.5 | 3.71× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,300.0 | 350.0 | 3.71× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,020.0 | 274.3 | 3.72× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,350.0 | 900.0 | 3.72× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 750.0 | 3.73× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 992.2 | 265.7 | 3.73× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,720.0 | 460.0 | 3.74× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 992.9 | 265.5 | 3.74× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,135.0 | 570.0 | 3.75× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,500.0 | 400.0 | 3.75× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,500.0 | 400.0 | 3.75× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,020.5 | 271.4 | 3.76× faster |
| intp | scalar 3 | 306.5 | 81.5 | 3.76× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 24,100.0 | 6,400.0 | 3.77× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,024.5 | 271.7 | 3.77× faster |
| 2D vector negation | pre-existing rows | 437.1 | 115.7 | 3.78× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,025.6 | 271.1 | 3.78× faster |
| 2D vector addition | indexed row, tuple as left operand | 1,002.1 | 264.6 | 3.79× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,017.1 | 268.5 | 3.79× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 12,920.0 | 3,410.0 | 3.79× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,400.0 | 3,800.0 | 3.79× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,650.0 | 3,600.0 | 3.79× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,440.0 | 1,170.0 | 3.79× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,900.0 | 500.0 | 3.80× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,700.0 | 3,600.0 | 3.81× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,790.0 | 470.0 | 3.81× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 992.1 | 260.4 | 3.81× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,790.0 | 730.0 | 3.82× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 16,500.0 | 4,300.0 | 3.84× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,385.0 | 620.0 | 3.85× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,700.0 | 2,000.0 | 3.85× faster |
| int64 | scalar 3 | 314.0 | 81.5 | 3.85× faster |
| Arguments: stack axis | 8 × 3, float64 | 3,045.0 | 790.0 | 3.85× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| intp | scalar 1,024 | 312.5 | 81.0 | 3.86× faster |
| Arguments: take clip | 512 × 3, float64 | 5,880.0 | 1,520.0 | 3.87× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,360.0 | 350.0 | 3.89× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| Array method: any | 3 elements | 1,484.5 | 381.5 | 3.89× faster |
| rollaxis | 16 × 64 | 701.5 | 180.0 | 3.90× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,945.0 | 1,780.0 | 3.90× faster |
| allclose | 1,024 elements | 22,942.5 | 5,842.0 | 3.93× faster |
| rollaxis | 1 × 3 | 703.0 | 179.0 | 3.93× faster |
| diff | 1,024 elements | 2,843.0 | 722.5 | 3.93× faster |
| int64 | scalar 1,024 | 317.5 | 80.5 | 3.94× faster |
| positive | 1,024 elements | 806.9 | 204.5 | 3.95× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,900.0 | 2,000.0 | 3.95× faster |
| identity | 2 × 2 | 1,638.0 | 412.0 | 3.98× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,535.0 | 1,140.0 | 3.98× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,400.0 | 1,600.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,400.0 | 600.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,800.0 | 700.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,400.0 | 350.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,200.0 | 300.0 | 4.00× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,430.0 | 1,105.0 | 4.01× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,170.0 | 540.0 | 4.02× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,175.0 | 540.0 | 4.03× faster |
| trace | 32 × 32 | 1,258.0 | 312.0 | 4.03× faster |
| eye | 2 × 2 | 1,500.5 | 370.5 | 4.05× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,700.0 | 1,900.0 | 4.05× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,100.0 | 1,500.0 | 4.07× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,100.0 | 1,500.0 | 4.07× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,850.0 | 700.0 | 4.07× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,450.0 | 600.0 | 4.08× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,350.0 | 330.0 | 4.09× faster |
| stack | 1,024 elements | 3,028.2 | 739.8 | 4.09× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,020.0 | 1,470.0 | 4.10× faster |
| cross | 1,024 × 3 | 25,494.0 | 6,224.3 | 4.10× faster |
| ravel multi index | 3 elements | 1,063.0 | 258.5 | 4.11× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,350.0 | 3,000.0 | 4.12× faster |
| take | 3 elements | 980.0 | 238.0 | 4.12× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,650.0 | 400.0 | 4.12× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,200.0 | 1,500.0 | 4.13× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,200.0 | 1,500.0 | 4.13× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 750.0 | 4.13× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 1,400.0 | 4.14× faster |
| broadcast to | 1,024 elements | 2,269.0 | 546.5 | 4.15× faster |
| 2D vector subtraction | existing row, tuple as right operand | 759.2 | 182.6 | 4.16× faster |
| identity | 32 × 32 | 2,202.5 | 529.5 | 4.16× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,000.0 | 1,200.0 | 4.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,500.0 | 600.0 | 4.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,500.0 | 600.0 | 4.17× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,250.0 | 300.0 | 4.17× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,250.0 | 300.0 | 4.17× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 796.4 | 189.7 | 4.20× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,055.0 | 1,680.0 | 4.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 2,100.0 | 500.0 | 4.20× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 758.0 | 180.4 | 4.20× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 744.1 | 176.8 | 4.21× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,900.0 | 1,400.0 | 4.21× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,750.0 | 415.0 | 4.22× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,715.0 | 405.0 | 4.23× faster |
| broadcast to | 3 elements | 2,330.5 | 550.0 | 4.24× faster |
| meshgrid | two 32-element vectors | 12,549.0 | 2,959.5 | 4.24× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,550.0 | 600.0 | 4.25× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,900.0 | 2,800.0 | 4.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 400.0 | 4.25× faster |
| Arguments: searchsorted right | 8 elements | 1,190.0 | 280.0 | 4.25× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,600.0 | 1,550.0 | 4.26× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,605.0 | 1,080.0 | 4.26× faster |
| 2D vector addition | existing row, tuple as right operand | 760.8 | 178.4 | 4.26× faster |
| 2D vector subtraction | existing row, tuple as left operand | 774.3 | 180.8 | 4.28× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 6,000.0 | 1,400.0 | 4.29× faster |
| 3D vector subtraction | existing row, tuple as right operand | 805.1 | 187.8 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 650.0 | 4.31× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 22,850.0 | 5,300.0 | 4.31× faster |
| degrees | 1,024 elements | 1,979.8 | 459.0 | 4.31× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 786.8 | 182.1 | 4.32× faster |
| 2D vector addition | existing row, tuple as left operand | 769.9 | 177.7 | 4.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 3D vector addition | existing row, tuple as right operand | 799.4 | 183.8 | 4.35× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 6,100.0 | 1,400.0 | 4.36× faster |
| rad2deg | 1,024 elements | 1,993.5 | 456.9 | 4.36× faster |
| integer positive | 1,024 elements, int64 | 897.1 | 205.5 | 4.37× faster |
| trace | 1 × 3 | 1,236.0 | 283.0 | 4.37× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,750.0 | 400.0 | 4.38× faster |
| full like | 3 elements | 1,137.5 | 260.0 | 4.38× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,150.0 | 1,400.0 | 4.39× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 791.2 | 180.1 | 4.39× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 786.3 | 178.2 | 4.41× faster |
| 3D vector subtraction | existing row, tuple as left operand | 821.9 | 186.0 | 4.42× faster |
| integer operator.positive | 1,024 elements, int64 | 977.7 | 221.0 | 4.42× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,200.0 | 1,400.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| expand dims | 1,024 elements | 1,463.0 | 328.5 | 4.45× faster |
| ix  | 3 elements | 2,302.8 | 517.0 | 4.45× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,900.0 | 650.0 | 4.46× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,430.0 | 320.0 | 4.47× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,430.0 | 320.0 | 4.47× faster |
| full | 3 elements | 867.0 | 194.0 | 4.47× faster |
| integer divide | 3 elements, int64 | 996.4 | 221.6 | 4.50× faster |
| 3D vector addition | existing row, tuple as left operand | 817.1 | 181.6 | 4.50× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| Output reuse: radians | 512 × 3, float64 | 2,680.0 | 595.0 | 4.50× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,170.0 | 700.0 | 4.53× faster |
| ix  | 1,024 elements | 2,427.7 | 536.0 | 4.53× faster |
| all | 1,024 elements | 3,694.4 | 815.2 | 4.53× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,570.0 | 785.0 | 4.55× faster |
| Arguments: unique equal nan | 512 elements | 13,895.0 | 3,055.0 | 4.55× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 788.7 | 173.3 | 4.55× faster |
| Arguments: prod dtype | 512 × 3, float64 | 8,145.0 | 1,785.0 | 4.56× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,105.0 | 680.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,400.0 | 1,400.0 | 4.57× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,200.0 | 700.0 | 4.57× faster |
| integer true divide | 3 elements, int64 | 967.1 | 211.2 | 4.58× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,750.0 | 600.0 | 4.58× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,750.0 | 600.0 | 4.58× faster |
| determinant | 32 × 32 | 10,461.0 | 2,280.7 | 4.59× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,365.0 | 730.0 | 4.61× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,705.0 | 1,670.0 | 4.61× faster |
| linalg.det | 32 × 32 | 12,121.0 | 2,624.9 | 4.62× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,100.0 | 1,100.0 | 4.64× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,250.0 | 700.0 | 4.64× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 864.1 | 185.6 | 4.66× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 7,850.0 | 1,680.0 | 4.67× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 22,050.0 | 4,700.0 | 4.69× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,050.0 | 650.0 | 4.69× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,200.0 | 1,100.0 | 4.73× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,200.0 | 1,100.0 | 4.73× faster |
| broadcast shapes | 3 elements | 1,305.5 | 276.0 | 4.73× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,090.0 | 230.0 | 4.74× faster |
| interp.unordered | 3 elements | 923.5 | 194.5 | 4.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,850.0 | 600.0 | 4.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,850.0 | 600.0 | 4.75× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,850.0 | 600.0 | 4.75× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,200.0 | 670.0 | 4.78× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,260.0 | 680.0 | 4.79× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,630.0 | 2,000.0 | 4.81× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,800.0 | 1,200.0 | 4.83× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,300.0 | 1,300.0 | 4.85× faster |
| stack | 3 elements | 2,433.3 | 502.0 | 4.85× faster |
| broadcast shapes | 1,024 elements | 1,343.5 | 277.0 | 4.85× faster |
| vecdot | 3 elements | 796.5 | 164.0 | 4.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,400.0 | 700.0 | 4.86× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,700.0 | 1,995.0 | 4.86× faster |
| full like | 1,024 elements | 1,476.0 | 303.0 | 4.87× faster |
| interp | 3 elements | 1,061.0 | 217.5 | 4.88× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,990.0 | 405.0 | 4.91× faster |
| full | 1,024 elements | 1,178.5 | 239.5 | 4.92× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 650.0 | 4.92× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,450.0 | 700.0 | 4.93× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,200.0 | 1,450.0 | 4.97× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 6,000.0 | 1,200.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,000.0 | 200.0 | 5.00× faster |
| Array method: mean | 1,024 elements | 2,514.5 | 502.5 | 5.00× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,405.0 | 680.0 | 5.01× faster |
| hstack | 1,024 elements | 2,602.2 | 517.6 | 5.03× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,050.0 | 1,400.0 | 5.04× faster |
| Output reuse: std | 512 × 3, float64 | 31,885.0 | 6,330.0 | 5.04× faster |
| Output reuse: mean | 512 × 3, float64 | 11,130.0 | 2,200.0 | 5.06× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 9,580.0 | 1,890.0 | 5.07× faster |
| outer | 1,024 elements | 16,060.0 | 3,166.0 | 5.07× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,790.0 | 550.0 | 5.07× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,100.0 | 1,200.0 | 5.08× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 6,100.0 | 1,200.0 | 5.08× faster |
| searchsorted | 3 elements | 1,045.5 | 205.5 | 5.09× faster |
| Array protocol: repr | 1,024 int64 elements | 31,500.0 | 6,159.3 | 5.11× faster |
| Output reuse: var | 512 × 3, float64 | 30,685.0 | 5,990.0 | 5.12× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,150.0 | 1,200.0 | 5.12× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,170.0 | 810.0 | 5.15× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,200.0 | 1,200.0 | 5.17× faster |
| repeat | 3 elements | 1,018.0 | 196.5 | 5.18× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,810.0 | 5,740.0 | 5.19× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,870.0 | 5,750.0 | 5.19× faster |
| matmul | 3 elements | 968.0 | 186.3 | 5.20× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| Arguments: var correction | 512 × 3, float64 | 27,965.0 | 5,370.0 | 5.21× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,250.0 | 1,200.0 | 5.21× faster |
| 2D vector cross product | pre-existing rows | 489.8 | 93.9 | 5.22× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,440.0 | 275.0 | 5.24× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,835.0 | 5,495.0 | 5.25× faster |
| where | 3 elements | 926.6 | 176.5 | 5.25× faster |
| Arguments: std correction | 512 × 3, float64 | 29,590.0 | 5,625.0 | 5.26× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,350.0 | 1,200.0 | 5.29× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,300.0 | 1,000.0 | 5.30× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,190.0 | 790.0 | 5.30× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,400.0 | 1,200.0 | 5.33× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,400.0 | 1,200.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,500.0 | 1,400.0 | 5.36× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,890.0 | 5,355.0 | 5.39× faster |
| Output reuse: nansum | 512 × 3, float64 | 13,440.0 | 2,490.0 | 5.40× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,600.0 | 1,400.0 | 5.43× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,900.0 | 900.0 | 5.44× faster |
| fabs | 1,024 elements | 2,703.0 | 496.0 | 5.45× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,600.0 | 1,200.0 | 5.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,300.0 | 600.0 | 5.50× faster |
| in-place left shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,590.0 | 470.0 | 5.51× faster |
| array | 1,024 elements | 35,606.0 | 6,436.5 | 5.53× faster |
| integer operator.matmul | 3 elements, int64 | 901.4 | 162.6 | 5.54× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,800.0 | 1,400.0 | 5.57× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,900.0 | 700.0 | 5.57× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,785.0 | 1,930.0 | 5.59× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,990.0 | 1,050.0 | 5.70× faster |
| zeros like: dtype=bool | 8 elements | 1,200.0 | 210.0 | 5.71× faster |
| std | 1,024 elements | 11,839.5 | 2,053.0 | 5.77× faster |
| argmax | 3 elements | 1,113.5 | 193.0 | 5.77× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,330.0 | 750.0 | 5.77× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| sum | 1,024 elements | 1,663.1 | 286.7 | 5.80× faster |
| nansum | 1,024 elements, finite/NaN | 10,374.0 | 1,782.5 | 5.82× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,500.0 | 600.0 | 5.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,500.0 | 600.0 | 5.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,500.0 | 600.0 | 5.83× faster |
| argmin | 3 elements | 1,117.0 | 191.0 | 5.85× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,880.0 | 320.0 | 5.88× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,360.0 | 740.0 | 5.89× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 75,935.0 | 12,780.0 | 5.94× faster |
| repeat | 1,024 elements | 6,856.0 | 1,145.0 | 5.99× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,600.0 | 600.0 | 6.00× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,120.0 | 520.0 | 6.00× faster |
| in-place bitwise and | 3 elements | 1,200.0 | 200.0 | 6.00× faster |
| in-place bitwise or | 3 elements | 1,200.0 | 200.0 | 6.00× faster |
| in-place bitwise xor | 3 elements | 1,200.0 | 200.0 | 6.00× faster |
| in-place right shift | 3 elements | 1,200.0 | 200.0 | 6.00× faster |
| argsort | 3 elements, non-monotonic | 1,351.5 | 224.5 | 6.02× faster |
| ravel multi index | 1,024 elements | 6,052.5 | 1,003.0 | 6.03× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,450.0 | 1,400.0 | 6.04× faster |
| integer operator.true divide | 3 elements, int64 | 1,275.8 | 210.8 | 6.05× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 73,125.0 | 12,045.0 | 6.07× faster |
| Output reuse: amin | 8 × 3, float64 | 2,250.0 | 370.0 | 6.08× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 57,310.0 | 9,385.0 | 6.11× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,000.0 | 1,800.0 | 6.11× faster |
| Array method: sum | 3 elements | 667.8 | 108.9 | 6.13× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 57,440.0 | 9,350.0 | 6.14× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,530.0 | 410.0 | 6.17× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,770.0 | 770.0 | 6.19× faster |
| zeros like: dtype=bool | 512 elements | 1,310.0 | 210.0 | 6.24× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,500.0 | 400.0 | 6.25× faster |
| Output reuse: amax | 8 × 3, float64 | 2,255.0 | 360.0 | 6.26× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,885.0 | 300.0 | 6.28× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,600.0 | 1,200.0 | 6.33× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,800.0 | 600.0 | 6.33× faster |
| Output reuse: prod | 512 × 3, float64 | 7,175.0 | 1,130.0 | 6.35× faster |
| zeros like: dtype=float | 8 elements | 1,210.0 | 190.0 | 6.37× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,090.0 | 485.0 | 6.37× faster |
| argwhere | 1,024 elements | 7,171.4 | 1,121.3 | 6.40× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 64,900.0 | 10,120.0 | 6.41× faster |
| around | 3 elements | 1,218.5 | 190.0 | 6.41× faster |
| deg2rad | 1,024 elements | 1,978.7 | 306.8 | 6.45× faster |
| Output reuse: sum | 8 × 3, float64 | 2,000.0 | 310.0 | 6.45× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,515.0 | 9,490.0 | 6.48× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,905.0 | 910.0 | 6.49× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 59,770.0 | 9,155.0 | 6.53× faster |
| operator.matmul | 3 elements | 966.5 | 148.0 | 6.53× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,640.0 | 710.0 | 6.54× faster |
| meshgrid | two 3-element vectors | 12,473.0 | 1,906.0 | 6.54× faster |
| radians | 1,024 elements | 1,990.5 | 303.7 | 6.55× faster |
| zeros like: dtype=int | 512 elements | 1,410.0 | 215.0 | 6.56× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 65,700.0 | 10,010.0 | 6.56× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,900.0 | 1,200.0 | 6.58× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,650.0 | 1,010.0 | 6.58× faster |
| Arguments: array split axis | 8 × 3, float64 | 6,650.0 | 1,010.0 | 6.58× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,300.0 | 500.0 | 6.60× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,135.0 | 9,090.0 | 6.62× faster |
| zeros like: dtype=int | 8 elements | 1,260.0 | 190.0 | 6.63× faster |
| Output reuse: prod | 8 × 3, float64 | 1,990.0 | 300.0 | 6.63× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,200.0 | 4,100.0 | 6.63× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,300.0 | 1,100.0 | 6.64× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,315.0 | 9,070.0 | 6.65× faster |
| unique: return index, return counts, return inverse | 512 elements | 32,440.0 | 4,870.0 | 6.66× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 59,105.0 | 8,840.0 | 6.69× faster |
| Array method: all | 3 elements | 1,309.9 | 195.9 | 6.69× faster |
| ones | 1,024 elements | 1,234.4 | 183.5 | 6.73× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,840.0 | 420.0 | 6.76× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,490.0 | 220.0 | 6.77× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,915.0 | 8,780.0 | 6.82× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,450.0 | 500.0 | 6.90× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,900.0 | 710.0 | 6.90× faster |
| zeros like: dtype=float | 512 elements | 1,450.0 | 210.0 | 6.90× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,600.0 | 1,100.0 | 6.91× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,180.0 | 460.0 | 6.91× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,200.0 | 600.0 | 7.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,640.0 | 520.0 | 7.00× faster |
| Array method: mean | 3 elements | 2,322.5 | 331.5 | 7.01× faster |
| Arguments: unique options | 512 elements | 33,050.0 | 4,710.0 | 7.02× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,670.0 | 660.0 | 7.08× faster |
| Array method: any | 1,024 elements | 2,693.5 | 378.0 | 7.13× faster |
| ones like | 3 elements | 1,329.5 | 186.0 | 7.15× faster |
| inner | 3 elements | 897.5 | 125.5 | 7.15× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,665.0 | 230.0 | 7.24× faster |
| Output reuse: nanmax | 512 × 3, float64 | 21,090.0 | 2,910.0 | 7.25× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| Output reuse: nanmin | 512 × 3, float64 | 21,300.0 | 2,930.0 | 7.27× faster |
| unique with inverse indices | 512 elements, int64, reversed | 29,950.0 | 4,100.0 | 7.30× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,900.0 | 260.0 | 7.31× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,000.0 | 2,050.0 | 7.32× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,330.0 | 1,000.0 | 7.33× faster |
| Output reuse: all | 8 × 3, float64 | 2,130.0 | 290.0 | 7.34× faster |
| prod | 3 elements | 1,407.0 | 191.5 | 7.35× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 14,700.0 | 2,000.0 | 7.35× faster |
| indices | 2 × 2 | 2,540.0 | 339.0 | 7.49× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,655.0 | 220.0 | 7.52× faster |
| sum function: out | 512 × 4 × 3, float64 | 55,145.0 | 7,280.0 | 7.57× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 59,420.0 | 7,810.0 | 7.61× faster |
| mean method: out | 512 × 4 × 3, float64 | 59,820.0 | 7,840.0 | 7.63× faster |
| ones like | 1,024 elements | 1,782.5 | 233.5 | 7.63× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,225.0 | 680.0 | 7.68× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 61,465.0 | 7,870.0 | 7.81× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 320,110.0 | 40,970.0 | 7.81× faster |
| zeros like | 1,024 elements | 1,373.0 | 174.8 | 7.85× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,950.0 | 500.0 | 7.90× faster |
| Output reuse: any | 8 × 3, float64 | 2,180.0 | 275.0 | 7.93× faster |
| mean function: out | 512 × 4 × 3, float64 | 60,250.0 | 7,600.0 | 7.93× faster |
| hstack | 3 elements | 1,623.7 | 204.0 | 7.96× faster |
| cumsum | 3 elements | 1,658.0 | 208.0 | 7.97× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,510.0 | 690.0 | 7.99× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| ones | 3 elements | 968.6 | 119.4 | 8.11× faster |
| mean | 1,024 elements | 3,191.0 | 391.5 | 8.15× faster |
| round | 3 elements | 1,171.0 | 143.2 | 8.18× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,300.0 | 400.0 | 8.25× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,370.0 | 650.0 | 8.26× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,400.0 | 290.0 | 8.28× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| 3D vector dot product | pre-existing rows | 723.6 | 86.3 | 8.38× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,200.0 | 500.0 | 8.40× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,850.0 | 220.0 | 8.41× faster |
| 2D vector dot product | pre-existing rows | 720.4 | 85.2 | 8.46× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,550.0 | 300.0 | 8.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,400.0 | 400.0 | 8.50× faster |
| sum method: out | 512 × 4 × 3, float64 | 56,775.0 | 6,675.0 | 8.51× faster |
| Arguments: diff order axis | 8 × 3, float64 | 5,210.0 | 610.0 | 8.54× faster |
| isneginf | 3 elements | 1,565.5 | 182.0 | 8.60× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,410.0 | 280.0 | 8.61× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| diagflat | 32 elements | 4,628.5 | 534.0 | 8.67× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,295.0 | 610.0 | 8.68× faster |
| unique: return index | 8 elements | 5,510.0 | 630.0 | 8.75× faster |
| linspace | 1,024 elements | 6,879.9 | 784.1 | 8.77× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 54,245.0 | 6,120.0 | 8.86× faster |
| Arguments: interp period | 8 elements | 12,190.0 | 1,365.0 | 8.93× faster |
| zeros like | 3 elements | 1,069.2 | 119.6 | 8.94× faster |
| ptp | 3 elements | 2,432.5 | 270.5 | 8.99× faster |
| random.uniform | 3 elements | 2,145.5 | 238.5 | 9.00× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,620.0 | 180.0 | 9.00× faster |
| clip | 3 elements | 2,076.2 | 229.6 | 9.04× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,990.0 | 220.0 | 9.05× faster |
| linspace: dtype=int64 | 8 samples | 6,520.0 | 720.0 | 9.06× faster |
| tile | 1,024 elements | 3,241.0 | 356.5 | 9.09× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 55,265.0 | 6,060.0 | 9.12× faster |
| any | 3 elements | 2,219.5 | 239.0 | 9.29× faster |
| dot | 3 elements | 744.8 | 78.4 | 9.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,800.0 | 400.0 | 9.50× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,100.0 | 1,800.0 | 9.50× faster |
| diagflat | 3 elements | 4,124.0 | 430.5 | 9.58× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,300.0 | 240.0 | 9.58× faster |
| interp.periodic | 3 elements | 10,339.5 | 1,075.5 | 9.61× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 17,400.0 | 1,800.0 | 9.67× faster |
| unique: axis=0, return counts | 512 × 2 | 226,705.0 | 23,250.0 | 9.75× faster |
| linspace: dtype=float64 | 8 samples | 5,675.0 | 580.0 | 9.78× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,395.0 | 2,080.0 | 9.81× faster |
| outer | 3 elements | 2,292.5 | 233.0 | 9.84× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,260.0 | 2,040.0 | 9.93× faster |
| isposinf | 3 elements | 1,974.0 | 197.0 | 10.02× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 17,100.0 | 1,700.0 | 10.06× faster |
| sum | 3 elements | 1,298.8 | 129.1 | 10.06× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 21,165.0 | 2,080.0 | 10.18× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,300.0 | 420.0 | 10.24× faster |
| cumprod | 3 elements | 1,453.2 | 141.5 | 10.27× faster |
| amax | 3 elements | 1,442.0 | 140.4 | 10.27× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,600.0 | 1,700.0 | 10.35× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,315.0 | 320.0 | 10.36× faster |
| amin | 3 elements | 1,360.6 | 130.0 | 10.47× faster |
| unique: axis=0, return index | 512 × 2 | 245,360.0 | 22,820.0 | 10.75× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,470.0 | 320.0 | 10.84× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,245.0 | 390.0 | 10.88× faster |
| linspace: dtype=bool | 8 samples | 6,145.0 | 560.0 | 10.97× faster |
| Output reuse: all | 512 × 3, float64 | 10,595.0 | 965.0 | 10.98× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 16,885.0 | 1,520.0 | 11.11× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,560.0 | 230.0 | 11.13× faster |
| squared length | 3 elements | 788.9 | 70.2 | 11.24× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 267,235.0 | 23,435.0 | 11.40× faster |
| 3D vector squared length | pre-existing rows | 807.2 | 70.2 | 11.50× faster |
| 2D vector squared length | pre-existing rows | 795.4 | 69.0 | 11.53× faster |
| nansum | 3 elements, finite/NaN | 4,237.5 | 354.0 | 11.97× faster |
| mean | 3 elements | 2,653.0 | 221.0 | 12.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,350.0 | 1,100.0 | 12.14× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,500.0 | 1,000.0 | 12.50× faster |
| linspace: retstep=True | 8 samples | 5,140.0 | 410.0 | 12.54× faster |
| linspace: endpoint=False | 8 samples | 4,660.0 | 370.0 | 12.59× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,800.0 | 1,000.0 | 12.80× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,200.0 | 400.0 | 13.00× faster |
| Output reuse: mean | 8 × 3, float64 | 4,445.0 | 340.0 | 13.07× faster |
| tile | 3 elements | 2,615.0 | 197.5 | 13.24× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,250.0 | 1,000.0 | 13.25× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,300.0 | 1,000.0 | 13.30× faster |
| 3D vector distance | pre-existing rows | 2,054.7 | 147.3 | 13.95× faster |
| unravel index | 1,024 elements | 15,002.5 | 1,075.5 | 13.95× faster |
| 2D vector distance | pre-existing rows | 2,037.5 | 145.0 | 14.05× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,950.0 | 350.0 | 14.14× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,200.0 | 1,000.0 | 14.20× faster |
| distance | 3 elements | 2,032.6 | 140.2 | 14.50× faster |
| squared distance | 3 elements | 1,302.6 | 88.5 | 14.72× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,050.0 | 950.0 | 14.79× faster |
| roll | 1,024 elements | 8,437.0 | 567.0 | 14.88× faster |
| 3D vector squared distance | pre-existing rows | 1,320.6 | 88.3 | 14.96× faster |
| linalg.norm | 3 elements | 1,392.2 | 92.8 | 15.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,550.0 | 900.0 | 15.06× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,880.0 | 190.0 | 15.16× faster |
| linspace: array endpoints, axis=1 | 8 samples | 15,370.0 | 1,010.0 | 15.22× faster |
| any | 1,024 elements | 3,632.0 | 238.5 | 15.23× faster |
| 2D vector squared distance | pre-existing rows | 1,316.6 | 85.9 | 15.33× faster |
| all | 3 elements | 2,325.1 | 151.6 | 15.34× faster |
| argwhere | 3 elements | 2,291.8 | 146.8 | 15.61× faster |
| 3D vector length (norm) | pre-existing rows | 1,406.1 | 89.5 | 15.71× faster |
| Output reuse: std | 8 × 3, float64 | 11,150.0 | 700.0 | 15.93× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,900.0 | 800.0 | 16.12× faster |
| 2D vector length (norm) | pre-existing rows | 1,389.5 | 86.1 | 16.14× faster |
| Output reuse: var | 8 × 3, float64 | 10,690.0 | 660.0 | 16.20× faster |
| random.randint | 3 elements | 4,612.5 | 284.5 | 16.21× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,000.0 | 800.0 | 16.25× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 4,070.0 | 250.0 | 16.28× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,425.0 | 330.0 | 16.44× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,475.0 | 210.0 | 16.55× faster |
| linalg.det | 3 × 3 | 3,181.2 | 191.5 | 16.61× faster |
| determinant | 3 × 3 | 3,219.9 | 191.1 | 16.85× faster |
| roll | 3 elements | 7,375.0 | 432.5 | 17.05× faster |
| nanmax | 3 elements, finite/NaN | 2,692.5 | 153.5 | 17.54× faster |
| normalize | 3 elements | 2,235.1 | 124.9 | 17.90× faster |
| nanmin | 3 elements, finite/NaN | 2,765.5 | 153.0 | 18.08× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,750.0 | 700.0 | 18.21× faster |
| unique: return counts | 8 elements | 9,795.0 | 530.0 | 18.48× faster |
| 3D vector normalization | pre-existing rows | 2,318.1 | 125.4 | 18.49× faster |
| 2D vector normalization | pre-existing rows | 2,264.6 | 122.4 | 18.50× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,900.0 | 750.0 | 18.53× faster |
| Output reuse: logical or | 512 × 3, float64 | 5,050.0 | 270.0 | 18.70× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,300.0 | 700.0 | 19.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,650.0 | 700.0 | 19.50× faster |
| Output reuse: any | 512 × 3, float64 | 10,225.0 | 520.0 | 19.66× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,800.0 | 700.0 | 19.71× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,950.0 | 700.0 | 19.93× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,400.0 | 600.0 | 20.67× faster |
| unique: return index, return counts, return inverse | 8 elements | 18,450.0 | 870.0 | 21.21× faster |
| linspace | 3 elements | 5,573.7 | 262.2 | 21.26× faster |
| unique with inverse indices | 8 elements, float64, reversed | 15,200.0 | 700.0 | 21.71× faster |
| Arguments: unique equal nan | 8 elements | 9,650.0 | 430.0 | 22.44× faster |
| unique with inverse indices | 8 elements, int64, reversed | 13,550.0 | 600.0 | 22.58× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,300.0 | 500.0 | 22.60× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 13,900.0 | 600.0 | 23.17× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,600.0 | 500.0 | 23.20× faster |
| Arguments: var correction | 8 × 3, float64 | 10,625.0 | 450.0 | 23.61× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,900.0 | 500.0 | 23.80× faster |
| Array protocol: contains | 3 int64 elements | 1,678.1 | 68.2 | 24.61× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,900.0 | 600.0 | 24.83× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,590.0 | 420.0 | 25.21× faster |
| Arguments: var ddof | 8 × 3, float64 | 12,160.0 | 480.0 | 25.33× faster |
| Arguments: std correction | 8 × 3, float64 | 10,925.0 | 420.0 | 26.01× faster |
| unique | 3 elements | 7,300.0 | 271.4 | 26.90× faster |
| Arguments: std ddof | 8 × 3, float64 | 12,740.0 | 470.0 | 27.11× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,450.0 | 405.0 | 28.27× faster |
| Arguments: unique options | 8 elements | 21,130.0 | 740.0 | 28.55× faster |
| isclose | 3 elements | 15,257.5 | 432.5 | 35.28× faster |
| std | 3 elements | 9,863.5 | 278.0 | 35.48× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 40,050.0 | 1,000.0 | 40.05× faster |
| unique: axis=0, return index | 8 × 2 | 32,590.0 | 670.0 | 48.64× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 49,520.0 | 990.0 | 50.02× faster |
| unique: axis=0, return counts | 8 × 2 | 39,455.0 | 670.0 | 58.89× faster |
| allclose | 3 elements | 17,042.0 | 275.5 | 61.86× faster |
| cross | 3 elements | 16,732.0 | 133.3 | 125.52× faster |
| 3D vector cross product | pre-existing rows | 17,759.0 | 140.5 | 126.40× faster |
| Array protocol: repr | 3 int64 elements | 21,018.0 | 100.7 | 208.72× faster |
| coplanar | 4 points | 22,293.5 | 70.0 | 318.48× faster |
| coplanar | 1,024 points | 1,397,062.0 | 2,204.5 | 633.73× faster |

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
