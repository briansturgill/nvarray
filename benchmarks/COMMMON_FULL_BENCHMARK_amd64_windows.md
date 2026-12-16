# nvarray common-path full benchmark (amd64, windows)

**2026-12-15 23:59 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1894/1997**
Median nvarray vs NumPy: **2.67× faster** · Average nvarray vs NumPy: **4.70× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: ceil **NumPy wins** | 512 × 3, float64 | 840.0 | 3,290.0 | 3.92× slower |
| Output reuse: floor **NumPy wins** | 512 × 3, float64 | 860.0 | 3,290.0 | 3.83× slower |
| ceil **NumPy wins** | 1,024 elements | 767.7 | 2,451.2 | 3.19× slower |
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 870.0 | 2,530.0 | 2.91× slower |
| minimum **NumPy wins** | 1,024 elements | 857.9 | 2,466.0 | 2.87× slower |
| maximum **NumPy wins** | 1,024 elements | 857.8 | 2,395.6 | 2.79× slower |
| floor **NumPy wins** | 1,024 elements | 744.6 | 1,842.1 | 2.47× slower |
| fmin.different **NumPy wins** | 1,024 elements | 829.5 | 2,014.0 | 2.43× slower |
| fmin **NumPy wins** | 1,024 elements | 868.5 | 2,050.5 | 2.36× slower |
| trunc **NumPy wins** | 1,024 elements | 797.0 | 1,815.0 | 2.28× slower |
| fmax **NumPy wins** | 1,024 elements | 902.0 | 2,026.0 | 2.25× slower |
| rint **NumPy wins** | 1,024 elements | 821.5 | 1,661.0 | 2.02× slower |
| 2D function addition with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 2,150.0 | 4,200.0 | 1.95× slower |
| Output reuse: round **NumPy wins** | 512 × 3, float64 | 1,610.0 | 3,130.0 | 1.94× slower |
| 2D operator addition with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 2,200.0 | 3,900.0 | 1.77× slower |
| 2D function less-than with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 2,200.0 | 3,550.0 | 1.61× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 1,510.0 | 2,280.0 | 1.51× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 1,515.0 | 2,260.0 | 1.49× slower |
| Output reuse: clip **NumPy wins** | 512 × 3, float64 | 2,960.0 | 4,380.0 | 1.48× slower |
| 2D operator less-than with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 2,300.0 | 3,400.0 | 1.48× slower |
| Output reuse: maximum **NumPy wins** | 512 × 3, float64 | 1,485.0 | 2,150.0 | 1.45× slower |
| logical xor **NumPy wins** | 1,024 elements | 2,155.5 | 3,052.3 | 1.42× slower |
| Array method: max **NumPy wins** | 1,024 elements | 957.3 | 1,345.9 | 1.41× slower |
| Array method: min **NumPy wins** | 1,024 elements | 955.6 | 1,341.2 | 1.40× slower |
| Output reuse: signbit **NumPy wins** | 512 × 3, float64 | 685.0 | 960.0 | 1.40× slower |
| Output reuse: minimum **NumPy wins** | 512 × 3, float64 | 1,490.0 | 2,070.0 | 1.39× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 3,309.8 | 4,561.2 | 1.38× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,350.0 | 1,820.0 | 1.35× slower |
| Output reuse: sign **NumPy wins** | 512 × 3, float64 | 1,560.0 | 2,060.0 | 1.32× slower |
| Output reuse: fmax **NumPy wins** | 512 × 3, float64 | 1,530.0 | 2,015.0 | 1.32× slower |
| Output reuse: fmin **NumPy wins** | 512 × 3, float64 | 1,500.0 | 1,970.0 | 1.31× slower |
| true divide **NumPy wins** | 1,024 elements | 1,033.1 | 1,343.7 | 1.30× slower |
| divide **NumPy wins** | 1,024 elements | 1,018.5 | 1,315.7 | 1.29× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,200.0 | 5,350.0 | 1.27× slower |
| equal **NumPy wins** | 1,024 elements | 722.8 | 920.1 | 1.27× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,300.0 | 6,650.0 | 1.25× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,600.0 | 7,000.0 | 1.25× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 21,800.0 | 27,200.0 | 1.25× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 21,100.0 | 26,200.0 | 1.24× slower |
| searchsorted **NumPy wins** | 1,024 elements | 15,446.5 | 19,176.5 | 1.24× slower |
| in-place mod **NumPy wins** | 1,024 elements | 8,800.0 | 10,800.0 | 1.23× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 21,900.0 | 26,800.0 | 1.22× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 21,500.0 | 26,200.0 | 1.22× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,400.0 | 5,300.0 | 1.20× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,500.0 | 6,600.0 | 1.20× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,900.0 | 7,000.0 | 1.19× slower |
| logical or **NumPy wins** | 1,024 elements | 1,586.9 | 1,877.6 | 1.18× slower |
| not equal **NumPy wins** | 1,024 elements | 749.3 | 882.2 | 1.18× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 20,975.0 | 24,510.0 | 1.17× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,900.0 | 5,700.0 | 1.16× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 21,100.0 | 24,350.0 | 1.15× slower |
| argmax **NumPy wins** | 1,024 elements | 1,345.5 | 1,548.5 | 1.15× slower |
| Arguments: round decimals **NumPy wins** | 512 × 3, float64 | 4,295.0 | 4,890.0 | 1.14× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,300.0 | 4,850.0 | 1.13× slower |
| Output reuse: cos **NumPy wins** | 512 × 3, float64 | 4,620.0 | 5,185.0 | 1.12× slower |
| Output reuse: tan **NumPy wins** | 512 × 3, float64 | 6,420.0 | 7,120.0 | 1.11× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 22,150.0 | 24,300.0 | 1.10× slower |
| Output reuse: not equal **NumPy wins** | 512 × 3, float64 | 960.0 | 1,040.0 | 1.08× slower |
| divmod **NumPy wins** | 1,024 elements | 12,992.0 | 13,967.0 | 1.08× slower |
| Output reuse: log2 **NumPy wins** | 512 × 3, float64 | 13,055.0 | 14,020.0 | 1.07× slower |
| integer remainder **NumPy wins** | 1,024 elements, int64 | 8,092.1 | 8,688.9 | 1.07× slower |
| sum method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 75,090.0 | 80,585.0 | 1.07× slower |
| Output reuse: arccos **NumPy wins** | 512 × 3, float64 | 9,265.0 | 9,940.0 | 1.07× slower |
| integer mod **NumPy wins** | 1,024 elements, int64 | 8,136.6 | 8,696.1 | 1.07× slower |
| Output reuse: log1p **NumPy wins** | 512 × 3, float64 | 10,105.0 | 10,780.0 | 1.07× slower |
| integer operator.remainder **NumPy wins** | 1,024 elements, int64 | 7,991.0 | 8,494.1 | 1.06× slower |
| Arguments: divmod partial out **NumPy wins** | 512 × 3, float64 | 18,300.0 | 19,420.0 | 1.06× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 2,654.4 | 2,809.7 | 1.06× slower |
| 2D axis 1 sum **NumPy wins** | 48 × 64 source, float64, reversed | 3,500.0 | 3,700.0 | 1.06× slower |
| Output reuse: sin **NumPy wins** | 512 × 3, float64 | 4,835.0 | 5,110.0 | 1.06× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,200.0 | 6,550.0 | 1.06× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 22,100.0 | 23,300.0 | 1.05× slower |
| 2D log finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 14,900.0 | 15,700.0 | 1.05× slower |
| Output reuse: logical xor **NumPy wins** | 512 × 3, float64 | 3,220.0 | 3,365.0 | 1.05× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,100.0 | 5,300.0 | 1.04× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,850.0 | 4,000.0 | 1.04× slower |
| Output reuse: power **NumPy wins** | 512 × 3, float64 | 26,900.0 | 27,940.0 | 1.04× slower |
| Output reuse: left shift **NumPy wins** | 512 × 3, int64 | 1,570.0 | 1,630.0 | 1.04× slower |
| Output reuse: exp **NumPy wins** | 512 × 3, float64 | 7,895.0 | 8,175.0 | 1.04× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 13,150.0 | 13,600.0 | 1.03× slower |
| 2D cos finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 9,200.0 | 9,500.0 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 95.0 | 98.0 | 1.03× slower |
| Output reuse: right shift **NumPy wins** | 512 × 3, int64 | 1,810.0 | 1,865.0 | 1.03× slower |
| Output reuse: expm1 **NumPy wins** | 512 × 3, float64 | 9,170.0 | 9,445.0 | 1.03× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,700.0 | 6,900.0 | 1.03× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,050.0 | 5,200.0 | 1.03× slower |
| Output reuse: arcsinh **NumPy wins** | 512 × 3, float64 | 27,775.0 | 28,585.0 | 1.03× slower |
| Output reuse: sinh **NumPy wins** | 512 × 3, float64 | 12,540.0 | 12,900.0 | 1.03× slower |
| random.rand **NumPy wins** | 1,024 elements | 7,240.5 | 7,434.5 | 1.03× slower |
| 2D mean reduction **NumPy wins** | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,500.0 | 9,750.0 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 95.0 | 97.5 | 1.03× slower |
| Output reuse: arcsin **NumPy wins** | 512 × 3, float64 | 9,790.0 | 10,010.0 | 1.02× slower |
| logical and **NumPy wins** | 1,024 elements | 1,594.1 | 1,626.0 | 1.02× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 20,800.0 | 21,200.0 | 1.02× slower |
| Arguments: clip bounds **NumPy wins** | 512 × 3, float64 | 3,200.0 | 3,260.0 | 1.02× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,500.0 | 6,600.0 | 1.02× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,900.0 | 7,000.0 | 1.01× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,950.0 | 4,000.0 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 92.5 | 93.5 | 1.01× slower |
| round **NumPy wins** | 1,024 elements | 1,559.3 | 1,573.0 | 1.01× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 12,500.0 | 12,600.0 | 1.01× slower |
| 2D log2 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 25,700.0 | 25,900.0 | 1.01× slower |
| Output reuse: log **NumPy wins** | 512 × 3, float64 | 8,060.0 | 8,080.0 | 1.00× slower |
| Output reuse: arctan2 | 512 × 3, float64 | 19,905.0 | 19,860.0 | 1.00× faster |
| integer equal | 1,024 elements, int64 | 792.9 | 789.6 | 1.00× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 18,800.0 | 18,700.0 | 1.01× faster |
| ascontiguousarray | 3 elements | 94.0 | 93.5 | 1.01× faster |
| Array method: tobytes | 1,024 elements | 257.3 | 255.7 | 1.01× faster |
| Array protocol: len | 3 int64 elements | 52.9 | 52.5 | 1.01× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 10,100.0 | 10,000.0 | 1.01× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,900.0 | 9,800.0 | 1.01× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 4,450.0 | 1.01× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 15,300.0 | 15,100.0 | 1.01× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 24,600.0 | 24,250.0 | 1.01× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 54,600.0 | 53,800.0 | 1.01× faster |
| Array protocol: len | 1,024 int64 elements | 53.5 | 52.7 | 1.02× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,800.0 | 5,700.0 | 1.02× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,400.0 | 5,300.0 | 1.02× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 17,950.0 | 17,600.0 | 1.02× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 26,450.0 | 25,900.0 | 1.02× faster |
| Output reuse: greater | 512 × 3, float64 | 950.0 | 930.0 | 1.02× faster |
| Output reuse: hypot | 512 × 3, float64 | 7,590.0 | 7,430.0 | 1.02× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 17,900.0 | 17,500.0 | 1.02× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,150.0 | 7,960.0 | 1.02× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,100.0 | 20,600.0 | 1.02× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 21,050.0 | 20,500.0 | 1.03× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,800.0 | 3,700.0 | 1.03× faster |
| around | 1,024 elements | 1,686.5 | 1,641.5 | 1.03× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 55,300.0 | 53,800.0 | 1.03× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,600.0 | 3,500.0 | 1.03× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 76,080.0 | 73,965.0 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 17,400.0 | 16,900.0 | 1.03× faster |
| log | 1,024 elements | 5,517.0 | 5,353.0 | 1.03× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 16,600.0 | 16,100.0 | 1.03× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,600.0 | 9,300.0 | 1.03× faster |
| Array method: tobytes | 3 elements | 104.1 | 100.8 | 1.03× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 20,900.0 | 20,200.0 | 1.03× faster |
| Output reuse: less | 512 × 3, float64 | 965.0 | 930.0 | 1.04× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,600.0 | 9,250.0 | 1.04× faster |
| log2 | 1,024 elements | 9,085.5 | 8,749.5 | 1.04× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 15,600.0 | 15,000.0 | 1.04× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 21,400.0 | 20,500.0 | 1.04× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 25,900.0 | 24,800.0 | 1.04× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,700.0 | 4,500.0 | 1.04× faster |
| power | 1,024 elements | 18,300.0 | 17,515.0 | 1.04× faster |
| log1p | 1,024 elements | 7,649.5 | 7,291.0 | 1.05× faster |
| exp | 1,024 elements | 5,627.0 | 5,363.0 | 1.05× faster |
| sinh | 1,024 elements | 8,622.0 | 8,208.5 | 1.05× faster |
| integer divmod | 1,024 elements, int64 | 9,689.9 | 9,206.4 | 1.05× faster |
| arcsinh | 1,024 elements | 18,770.5 | 17,813.5 | 1.05× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,900.0 | 3,700.0 | 1.05× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 19,400.0 | 18,400.0 | 1.05× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,800.0 | 3,600.0 | 1.06× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,660.0 | 1,570.0 | 1.06× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 21,500.0 | 20,300.0 | 1.06× faster |
| sin out | 512 elements | 3,040.0 | 2,860.0 | 1.06× faster |
| arcsin | 1,024 elements | 6,876.0 | 6,459.5 | 1.06× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 16,900.0 | 15,800.0 | 1.07× faster |
| operator.divmod | 1,024 elements | 9,185.7 | 8,584.9 | 1.07× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| log10 | 1,024 elements | 6,048.0 | 5,643.5 | 1.07× faster |
| Output reuse: log10 | 512 × 3, float64 | 9,180.0 | 8,535.0 | 1.08× faster |
| arccos | 1,024 elements | 6,667.1 | 6,197.1 | 1.08× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,100.0 | 19,600.0 | 1.08× faster |
| expm1 | 1,024 elements | 6,442.5 | 5,984.5 | 1.08× faster |
| Output reuse: equal | 512 × 3, float64 | 960.0 | 890.0 | 1.08× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,000.0 | 14,800.0 | 1.08× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 17,000.0 | 15,700.0 | 1.08× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 10,300.0 | 9,500.0 | 1.08× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,630.0 | 3,340.0 | 1.09× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,500.0 | 9,650.0 | 1.09× faster |
| pow | 1,024 elements | 18,849.0 | 17,300.5 | 1.09× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 88,405.0 | 81,035.0 | 1.09× faster |
| tan | 1,024 elements | 6,238.3 | 5,717.9 | 1.09× faster |
| Array protocol: reversed | 3 int64 elements | 337.6 | 309.1 | 1.09× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 18,600.0 | 17,000.0 | 1.09× faster |
| less | 1,024 elements | 716.5 | 654.4 | 1.09× faster |
| isnan | 1,024 elements | 895.0 | 817.0 | 1.10× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 87,685.0 | 80,040.0 | 1.10× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,700.0 | 19,800.0 | 1.10× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,600.0 | 19,700.0 | 1.10× faster |
| Array method: tolist | 3 elements | 135.9 | 123.9 | 1.10× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 22,400.0 | 20,400.0 | 1.10× faster |
| Output reuse: floor divide | 512 × 3, float64 | 23,820.0 | 21,675.0 | 1.10× faster |
| hypot | 1,024 elements | 5,332.6 | 4,846.9 | 1.10× faster |
| Output reuse: greater equal | 512 × 3, float64 | 930.0 | 840.0 | 1.11× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,100.0 | 3,700.0 | 1.11× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,000.0 | 3,600.0 | 1.11× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,000.0 | 3,600.0 | 1.11× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 88,106.0 | 79,185.5 | 1.11× faster |
| logical not | 1,024 elements | 1,216.1 | 1,092.0 | 1.11× faster |
| greater | 1,024 elements | 717.5 | 643.1 | 1.12× faster |
| Output reuse: less equal | 512 × 3, float64 | 940.0 | 840.0 | 1.12× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,500.0 | 5,800.0 | 1.12× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,400.0 | 5,700.0 | 1.12× faster |
| sin | 1,024 elements | 4,286.4 | 3,809.3 | 1.13× faster |
| round.decimals | 1,024 elements | 4,228.5 | 3,752.0 | 1.13× faster |
| interp | 1,024 elements | 8,011.5 | 7,108.0 | 1.13× faster |
| cos | 1,024 elements | 4,240.5 | 3,741.2 | 1.13× faster |
| arctan2 | 1,024 elements | 15,321.5 | 13,494.0 | 1.14× faster |
| vecdot | 1,024 elements | 1,014.0 | 891.5 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 76,095.5 | 66,869.0 | 1.14× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 18,000.0 | 15,800.0 | 1.14× faster |
| Array method: tolist | 1,024 elements | 18,247.5 | 15,973.0 | 1.14× faster |
| around.decimals | 1,024 elements | 4,154.0 | 3,626.0 | 1.15× faster |
| Arguments: array copy | 512 × 3, float64 | 155.0 | 135.0 | 1.15× faster |
| ptp | 1,024 elements | 2,925.0 | 2,539.5 | 1.15× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,450.0 | 5,590.0 | 1.15× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,200.0 | 1,900.0 | 1.16× faster |
| arctan | 1,024 elements | 5,964.5 | 5,139.5 | 1.16× faster |
| isfinite | 1,024 elements | 964.0 | 822.5 | 1.17× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 68,542.0 | 58,134.5 | 1.18× faster |
| Output reuse: argmin | 512 × 3, float64 | 6,035.0 | 5,115.0 | 1.18× faster |
| integer not equal | 1,024 elements, int64 | 868.5 | 732.9 | 1.19× faster |
| Array method: transpose | 3 elements | 241.5 | 203.5 | 1.19× faster |
| Array method: tolist.rows | 3 × 3 float64 | 202.0 | 170.0 | 1.19× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 55,305.5 | 46,223.5 | 1.20× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,100.0 | 3,400.0 | 1.21× faster |
| argmin | 1,024 elements | 1,329.5 | 1,100.0 | 1.21× faster |
| floor divide | 1,024 elements | 15,003.5 | 12,412.0 | 1.21× faster |
| integer greater | 1,024 elements, int64 | 796.6 | 659.0 | 1.21× faster |
| integer less equal | 1,024 elements, int64 | 807.0 | 661.8 | 1.22× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,400.0 | 4,400.0 | 1.23× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 3,500.0 | 1.23× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Array method: transpose | 1,024 elements | 244.0 | 198.0 | 1.23× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,550.0 | 4,500.0 | 1.23× faster |
| integer greater equal | 1,024 elements, int64 | 815.7 | 660.7 | 1.23× faster |
| amax | 1,024 elements | 1,623.0 | 1,312.2 | 1.24× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,900.0 | 8,000.0 | 1.24× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,700.0 | 4,600.0 | 1.24× faster |
| greater equal | 1,024 elements | 728.1 | 586.4 | 1.24× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 4,100.0 | 3,300.0 | 1.24× faster |
| random.uniform | 1,024 elements | 9,302.0 | 7,475.0 | 1.24× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,600.0 | 4,500.0 | 1.24× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 23,200.0 | 18,600.0 | 1.25× faster |
| vector norm: ord=3, axis=0 | 512 elements | 14,360.0 | 11,510.0 | 1.25× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 14,280.0 | 11,445.0 | 1.25× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 3,600.0 | 1.25× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 120.0 | 1.25× faster |
| integer floor divide | 1,024 elements, int64 | 8,047.7 | 6,422.6 | 1.25× faster |
| amin | 1,024 elements | 1,635.3 | 1,302.8 | 1.26× faster |
| less equal | 1,024 elements | 727.9 | 579.7 | 1.26× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,050.0 | 4,000.0 | 1.26× faster |
| Output reuse: trunc | 512 × 3, float64 | 860.0 | 680.0 | 1.26× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,400.0 | 5,030.0 | 1.27× faster |
| operator.floordiv | 1,024 elements | 8,082.7 | 6,342.6 | 1.27× faster |
| Output reuse: invert | 512 × 3, int64 | 1,290.0 | 1,010.0 | 1.28× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,000.0 | 18,000.0 | 1.28× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,800.0 | 18,600.0 | 1.28× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,850.0 | 3,000.0 | 1.28× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,850.0 | 17,800.0 | 1.28× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,900.0 | 7,700.0 | 1.29× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,800.0 | 7,600.0 | 1.29× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 2,700.0 | 1.30× faster |
| sqrt | 1,024 elements | 1,177.9 | 908.6 | 1.30× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,800.0 | 3,700.0 | 1.30× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 1,000.0 | 1.30× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,500.0 | 18,000.0 | 1.31× faster |
| integer operator.not equal | 1,024 elements, int64 | 836.9 | 640.2 | 1.31× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,100.0 | 3,900.0 | 1.31× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,700.0 | 18,100.0 | 1.31× faster |
| Output reuse: copysign | 512 × 3, float64 | 3,850.0 | 2,940.0 | 1.31× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 172.5 | 131.5 | 1.31× faster |
| isinf | 1,024 elements | 1,011.5 | 770.5 | 1.31× faster |
| clip | 1,024 elements | 2,873.8 | 2,181.7 | 1.32× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 3,100.0 | 1.32× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 820.0 | 620.0 | 1.32× faster |
| sign | 1,024 elements | 1,572.8 | 1,183.8 | 1.33× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,250.0 | 7,700.0 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,100.0 | 17,300.0 | 1.34× faster |
| integer operator.less | 1,024 elements, int64 | 860.2 | 640.8 | 1.34× faster |
| Output reuse: isnan | 512 × 3, float64 | 700.0 | 520.0 | 1.35× faster |
| integer operator.equal | 1,024 elements, int64 | 861.8 | 639.8 | 1.35× faster |
| bincount | 1,024 elements | 1,601.5 | 1,188.0 | 1.35× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 10,250.0 | 7,600.0 | 1.35× faster |
| integer less | 1,024 elements, int64 | 887.3 | 657.6 | 1.35× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,400.0 | 7,700.0 | 1.35× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 3,400.0 | 1.35× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,400.0 | 3,250.0 | 1.35× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,700.0 | 7,100.0 | 1.37× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,400.0 | 7,600.0 | 1.37× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,800.0 | 3,500.0 | 1.37× faster |
| float64 | scalar 1,024 | 128.0 | 93.0 | 1.38× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,100.0 | 3,700.0 | 1.38× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,450.0 | 17,000.0 | 1.38× faster |
| integer operator.greater equal | 1,024 elements, int64 | 892.1 | 645.4 | 1.38× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,400.0 | 3,900.0 | 1.38× faster |
| integer operator.greater | 1,024 elements, int64 | 888.2 | 640.7 | 1.39× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,300.0 | 3,100.0 | 1.39× faster |
| Output reuse: log2 | 8 × 3, float64 | 570.0 | 410.0 | 1.39× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,760.0 | 3,410.0 | 1.40× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,725.0 | 4,815.0 | 1.40× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,900.0 | 3,500.0 | 1.40× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| Output reuse: divide | 512 × 3, float64 | 1,485.0 | 1,060.0 | 1.40× faster |
| Output reuse: isfinite | 512 × 3, float64 | 730.0 | 520.0 | 1.40× faster |
| copysign | 1,024 elements | 2,826.0 | 2,012.0 | 1.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,800.0 | 2,700.0 | 1.41× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,900.0 | 4,900.0 | 1.41× faster |
| Array method: reshape | 1,024 elements | 214.8 | 152.3 | 1.41× faster |
| sqrt out | 512 elements | 830.0 | 585.0 | 1.42× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,750.0 | 13,900.0 | 1.42× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,200.0 | 13,500.0 | 1.42× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,700.0 | 2,600.0 | 1.42× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,700.0 | 3,300.0 | 1.42× faster |
| integer operator.less equal | 1,024 elements, int64 | 914.4 | 640.9 | 1.43× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| float64 | scalar 3 | 129.0 | 90.0 | 1.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,300.0 | 1,600.0 | 1.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,300.0 | 1,600.0 | 1.44× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,530.0 | 1,750.0 | 1.45× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,800.0 | 4,700.0 | 1.45× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,750.0 | 1,900.0 | 1.45× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 30,580.0 | 21,070.0 | 1.45× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,600.0 | 12,750.0 | 1.46× faster |
| Output reuse: isinf | 512 × 3, float64 | 760.0 | 520.0 | 1.46× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 3,030.0 | 2,070.0 | 1.46× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,600.0 | 12,700.0 | 1.46× faster |
| signbit | 1,024 elements | 943.0 | 640.5 | 1.47× faster |
| pow | 3 elements | 481.0 | 326.5 | 1.47× faster |
| Output reuse: sinh | 8 × 3, float64 | 590.0 | 400.0 | 1.48× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,400.0 | 2,300.0 | 1.48× faster |
| power | 3 elements | 481.5 | 325.7 | 1.48× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 21,300.0 | 14,400.0 | 1.48× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,700.0 | 2,500.0 | 1.48× faster |
| vector norm: ord=2, axis=0 | 512 elements | 3,050.0 | 2,060.0 | 1.48× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.0 | 4,450.0 | 1.48× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,600.0 | 3,100.0 | 1.48× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,900.0 | 3,300.0 | 1.48× faster |
| Output reuse: arcsin | 8 × 3, float64 | 550.0 | 370.0 | 1.49× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 21,500.0 | 14,400.0 | 1.49× faster |
| fromiter | 1,024 elements | 17,817.5 | 11,927.0 | 1.49× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,570.0 | 1,050.0 | 1.50× faster |
| random.seed | seed value | 1,426.0 | 953.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,100.0 | 3,400.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,250.0 | 3,500.0 | 1.50× faster |
| Output reuse: arccos | 8 × 3, float64 | 540.0 | 360.0 | 1.50× faster |
| linspace: array endpoints, axis=1 | 512 samples | 27,665.0 | 18,405.0 | 1.50× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,270.0 | 840.0 | 1.51× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,210.0 | 800.0 | 1.51× faster |
| Output reuse: log1p | 8 × 3, float64 | 560.0 | 370.0 | 1.51× faster |
| Output reuse: expm1 | 8 × 3, float64 | 530.0 | 350.0 | 1.51× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,800.0 | 13,700.0 | 1.52× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 1,050.0 | 1.52× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,600.0 | 1,050.0 | 1.52× faster |
| add | 3 elements | 431.8 | 283.3 | 1.52× faster |
| Output reuse: log10 | 8 × 3, float64 | 520.0 | 340.0 | 1.53× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,900.0 | 3,200.0 | 1.53× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,150.0 | 1,400.0 | 1.54× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,490.0 | 970.0 | 1.54× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,150.0 | 2,700.0 | 1.54× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,000.0 | 2,600.0 | 1.54× faster |
| right shift | 1,024 elements | 1,935.7 | 1,256.8 | 1.54× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 3,300.0 | 1.55× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 2,200.0 | 1.55× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,100.0 | 2,000.0 | 1.55× faster |
| Arguments: bincount weights | 512 elements | 1,210.0 | 780.0 | 1.55× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,600.0 | 3,600.0 | 1.56× faster |
| Output reuse: logical not | 8 × 3, float64 | 420.0 | 270.0 | 1.56× faster |
| Output reuse: square | 512 × 3, float64 | 840.0 | 540.0 | 1.56× faster |
| integer minimum | 1,024 elements, int64 | 803.6 | 515.8 | 1.56× faster |
| Output reuse: log | 8 × 3, float64 | 515.0 | 330.0 | 1.56× faster |
| Output reuse: exp | 8 × 3, float64 | 500.0 | 320.0 | 1.56× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,705.0 | 1,090.0 | 1.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 3,000.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,700.0 | 3,000.0 | 1.57× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,800.0 | 3,700.0 | 1.57× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,250.0 | 2,700.0 | 1.57× faster |
| subtract | 3 elements | 418.7 | 265.8 | 1.58× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 3,300.0 | 1.58× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 3,300.0 | 1.58× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,200.0 | 3,300.0 | 1.58× faster |
| Output reuse: arctan | 8 × 3, float64 | 520.0 | 330.0 | 1.58× faster |
| bitwise or | 1,024 elements | 1,083.4 | 687.2 | 1.58× faster |
| Arguments: fromiter count | 512 Python integers | 9,140.0 | 5,765.0 | 1.59× faster |
| Array method: reshape | 3 elements | 216.0 | 136.1 | 1.59× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 2,700.0 | 1.59× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 443.5 | 278.3 | 1.59× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,100.0 | 3,200.0 | 1.59× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,900.0 | 3,700.0 | 1.59× faster |
| Output reuse: negative | 512 × 3, float64 | 750.0 | 470.0 | 1.60× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 3,030.0 | 1,895.0 | 1.60× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,600.0 | 3,500.0 | 1.60× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 2,250.0 | 1.60× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,680.0 | 1,050.0 | 1.60× faster |
| multiply | 3 elements | 426.6 | 265.5 | 1.61× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 21,400.0 | 13,300.0 | 1.61× faster |
| remainder | 3 elements | 465.6 | 289.0 | 1.61× faster |
| iterable | 3 elements | 142.0 | 88.0 | 1.61× faster |
| mod | 3 elements | 466.4 | 288.9 | 1.61× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,900.0 | 14,800.0 | 1.61× faster |
| random.randint | 1,024 elements | 12,439.0 | 7,701.5 | 1.62× faster |
| Array method: ravel | 1,024 elements | 149.8 | 92.7 | 1.62× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,500.0 | 3,400.0 | 1.62× faster |
| Array method: ravel | 3 elements | 149.5 | 92.4 | 1.62× faster |
| Array method: prod | 1,024 elements | 1,931.0 | 1,187.0 | 1.63× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,000.0 | 4,300.0 | 1.63× faster |
| atleast 1d | 1,024 elements | 303.0 | 186.0 | 1.63× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,900.0 | 16,500.0 | 1.63× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 3,000.0 | 1.63× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,900.0 | 3,000.0 | 1.63× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 27,050.0 | 16,550.0 | 1.63× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,700.0 | 14,500.0 | 1.63× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,400.0 | 16,150.0 | 1.63× faster |
| Output reuse: stack | 512 × 3, float64 | 7,820.0 | 4,780.0 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,400.0 | 3,300.0 | 1.64× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 1,100.0 | 1.64× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 1,100.0 | 1.64× faster |
| iterable | 1,024 elements | 144.0 | 88.0 | 1.64× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 27,200.0 | 16,600.0 | 1.64× faster |
| atleast 1d | 3 elements | 303.0 | 184.5 | 1.64× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,600.0 | 2,800.0 | 1.64× faster |
| invert | 1,024 elements | 1,036.3 | 630.2 | 1.64× faster |
| bitwise not | 1,024 elements | 1,040.2 | 630.5 | 1.65× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 2,000.0 | 1.65× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,600.0 | 16,100.0 | 1.65× faster |
| frombuffer.writable | 3 elements | 255.5 | 154.5 | 1.65× faster |
| Output reuse: degrees | 8 × 3, float64 | 430.0 | 260.0 | 1.65× faster |
| bitwise invert | 1,024 elements | 1,041.6 | 629.4 | 1.65× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 27,150.0 | 16,400.0 | 1.66× faster |
| integer maximum | 1,024 elements, int64 | 858.4 | 518.5 | 1.66× faster |
| subtract | 1,024 elements | 789.6 | 476.8 | 1.66× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 3,200.0 | 1.66× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,150.0 | 3,700.0 | 1.66× faster |
| Output reuse: trunc | 8 × 3, float64 | 410.0 | 245.0 | 1.67× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 26,450.0 | 15,800.0 | 1.67× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,390.0 | 830.0 | 1.67× faster |
| frombuffer.writable | 1,024 elements | 258.0 | 154.0 | 1.68× faster |
| linalg.norm | 1,024 elements | 1,603.5 | 956.3 | 1.68× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 20,300.0 | 12,100.0 | 1.68× faster |
| Arguments: transpose axes | 512 × 3, float64 | 505.0 | 300.0 | 1.68× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,600.0 | 15,800.0 | 1.68× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 2,850.0 | 1.68× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,100.0 | 13,700.0 | 1.69× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,400.0 | 3,200.0 | 1.69× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,700.0 | 1,600.0 | 1.69× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,300.0 | 13,800.0 | 1.69× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,750.0 | 14,000.0 | 1.70× faster |
| Output reuse: sin | 8 × 3, float64 | 475.0 | 280.0 | 1.70× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,470.0 | 3,810.0 | 1.70× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,000.0 | 1.70× faster |
| multiply | 1,024 elements | 813.0 | 477.3 | 1.70× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,300.0 | 3,100.0 | 1.71× faster |
| Arguments: fromiter count | 8 Python integers | 770.0 | 450.0 | 1.71× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,800.0 | 2,800.0 | 1.71× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,750.0 | 13,850.0 | 1.71× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,900.0 | 4,600.0 | 1.72× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,502.2 | 2,614.4 | 1.72× faster |
| Arguments: transpose axes | 8 × 3, float64 | 500.0 | 290.0 | 1.72× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,800.0 | 13,200.0 | 1.73× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 1,100.0 | 1.73× faster |
| zeros | 3 elements | 189.4 | 109.6 | 1.73× faster |
| arange | 1,024 elements | 849.7 | 491.6 | 1.73× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,200.0 | 5,900.0 | 1.73× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 5,800.0 | 3,350.0 | 1.73× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,950.0 | 13,250.0 | 1.73× faster |
| operator.right shift | 1,024 elements | 2,112.4 | 1,217.2 | 1.74× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,375.0 | 790.0 | 1.74× faster |
| abs | 1,024 elements | 736.7 | 423.1 | 1.74× faster |
| integer operator.invert | 1,024 elements, int64 | 1,071.5 | 615.3 | 1.74× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,100.0 | 3,500.0 | 1.74× faster |
| unique | 1,024 elements | 13,925.5 | 7,982.3 | 1.74× faster |
| add | 1,024 elements | 822.7 | 470.6 | 1.75× faster |
| where(condition): 1d | 8 elements | 420.0 | 240.0 | 1.75× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 41,150.0 | 23,500.0 | 1.75× faster |
| integer abs | 1,024 elements, int64 | 1,057.5 | 603.8 | 1.75× faster |
| nvarray | 3 elements | 191.3 | 109.0 | 1.76× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 20,200.0 | 11,500.0 | 1.76× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 25,940.0 | 14,765.0 | 1.76× faster |
| Output reuse: tan | 8 × 3, float64 | 510.0 | 290.0 | 1.76× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 810.0 | 460.0 | 1.76× faster |
| zeros | 1,024 elements | 325.0 | 184.5 | 1.76× faster |
| Output reuse: power | 8 × 3, float64 | 1,110.0 | 630.0 | 1.76× faster |
| flip | 1,024 elements | 498.0 | 282.5 | 1.76× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 3,400.0 | 1.76× faster |
| frombuffer | 3 elements | 271.5 | 153.5 | 1.77× faster |
| in-place floor divide | 1,024 elements | 2,300.0 | 1,300.0 | 1.77× faster |
| negative | 1,024 elements | 698.6 | 394.8 | 1.77× faster |
| frombuffer | 1,024 elements | 270.0 | 152.5 | 1.77× faster |
| integer absolute | 1,024 elements, int64 | 1,070.8 | 604.5 | 1.77× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,900.0 | 2,200.0 | 1.77× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,500.0 | 3,100.0 | 1.77× faster |
| fabs | 3 elements | 401.0 | 226.0 | 1.77× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,800.0 | 11,700.0 | 1.78× faster |
| in-place left shift | 1,024 elements | 1,600.0 | 900.0 | 1.78× faster |
| Output reuse: remainder | 512 × 3, float64 | 23,470.0 | 13,185.0 | 1.78× faster |
| Output reuse: floor | 8 × 3, float64 | 410.0 | 230.0 | 1.78× faster |
| Output reuse: square | 8 × 3, float64 | 410.0 | 230.0 | 1.78× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 820.0 | 460.0 | 1.78× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 820.0 | 460.0 | 1.78× faster |
| integer true divide | 1,024 elements, int64 | 2,637.4 | 1,477.8 | 1.78× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,000.0 | 2,800.0 | 1.79× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,900.0 | 3,300.0 | 1.79× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,900.0 | 1.79× faster |
| empty | 3 elements | 192.3 | 107.4 | 1.79× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,600.0 | 4,800.0 | 1.79× faster |
| flip | 3 elements | 497.0 | 276.5 | 1.80× faster |
| trunc | 3 elements | 417.5 | 232.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 1,000.0 | 1.80× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 955.0 | 530.0 | 1.80× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,820.0 | 7,110.0 | 1.80× faster |
| divide | 3 elements | 416.0 | 230.7 | 1.80× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,050.0 | 2,800.0 | 1.80× faster |
| Arguments: empty like shape | 8 × 3, float64 | 460.0 | 255.0 | 1.80× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,030.0 | 570.0 | 1.81× faster |
| matmul | 1,024 elements | 1,064.0 | 588.4 | 1.81× faster |
| squeeze | 1 × 3 | 377.5 | 208.5 | 1.81× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,800.0 | 3,200.0 | 1.81× faster |
| interp.periodic | 1,024 elements | 50,310.0 | 27,693.5 | 1.82× faster |
| integer divide | 1,024 elements, int64 | 2,634.4 | 1,449.8 | 1.82× faster |
| in-place right shift | 1,024 elements | 2,000.0 | 1,100.0 | 1.82× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 600.0 | 330.0 | 1.82× faster |
| floor divide | 3 elements | 461.2 | 253.6 | 1.82× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,740.0 | 955.0 | 1.82× faster |
| true divide | 3 elements | 421.5 | 231.3 | 1.82× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,100.0 | 11,000.0 | 1.83× faster |
| 3D vector addition | pre-existing rows | 474.7 | 259.7 | 1.83× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 1,750.0 | 1.83× faster |
| array equal | 1,024 elements | 2,124.0 | 1,161.5 | 1.83× faster |
| Array protocol: pickle | 1,024 int64 elements | 7,241.4 | 3,959.1 | 1.83× faster |
| var | 1,024 elements | 11,985.5 | 6,548.5 | 1.83× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,077.0 | 587.9 | 1.83× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,865.0 | 14,100.0 | 1.83× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,365.0 | 2,920.0 | 1.84× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,600.0 | 2,500.0 | 1.84× faster |
| absolute | 1,024 elements | 719.2 | 390.5 | 1.84× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,900.0 | 3,200.0 | 1.84× faster |
| Arguments: empty like shape | 512 × 3, float64 | 480.0 | 260.0 | 1.85× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,700.0 | 2,000.0 | 1.85× faster |
| ndim | 1,024 elements | 208.5 | 112.5 | 1.85× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,200.0 | 2,800.0 | 1.86× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 2,800.0 | 1.86× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,500.0 | 3,500.0 | 1.86× faster |
| copysign | 3 elements | 446.0 | 240.0 | 1.86× faster |
| ndim | 3 elements | 210.0 | 113.0 | 1.86× faster |
| Output reuse: ceil | 8 × 3, float64 | 410.0 | 220.0 | 1.86× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,450.0 | 1,850.0 | 1.86× faster |
| 2D vector addition | pre-existing rows | 474.3 | 254.2 | 1.87× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,600.0 | 3,000.0 | 1.87× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 28,550.0 | 15,275.0 | 1.87× faster |
| Output reuse: radians | 8 × 3, float64 | 430.0 | 230.0 | 1.87× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,200.0 | 5,450.0 | 1.87× faster |
| Output reuse: abs | 512 × 3, float64 | 880.0 | 470.0 | 1.87× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 10,300.0 | 5,500.0 | 1.87× faster |
| remainder | 1,024 elements | 14,919.0 | 7,957.3 | 1.87× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 6,000.0 | 3,200.0 | 1.88× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,700.0 | 2,500.0 | 1.88× faster |
| Output reuse: take | 8 × 3, float64 | 1,880.0 | 1,000.0 | 1.88× faster |
| diagonal | 32 × 32 | 701.5 | 373.0 | 1.88× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,950.0 | 2,100.0 | 1.88× faster |
| mod | 1,024 elements | 14,927.5 | 7,933.7 | 1.88× faster |
| 3D vector subtraction | pre-existing rows | 472.4 | 250.8 | 1.88× faster |
| diagonal | 1 × 3 | 702.0 | 372.5 | 1.88× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,693.8 | 1,427.8 | 1.89× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,700.0 | 900.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,400.0 | 5,500.0 | 1.89× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 2,800.0 | 1.89× faster |
| 3D vector component-wise multiplication | pre-existing rows | 468.7 | 247.6 | 1.89× faster |
| empty like | 3 elements | 331.5 | 175.0 | 1.89× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 950.0 | 1.89× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 2,900.0 | 1.90× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,800.0 | 2,000.0 | 1.90× faster |
| Output reuse: cos | 8 × 3, float64 | 475.0 | 250.0 | 1.90× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,250.1 | 657.4 | 1.90× faster |
| Arguments: sort descending | 512 × 3, float64 | 13,720.0 | 7,215.0 | 1.90× faster |
| square | 3 elements | 412.0 | 216.5 | 1.90× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 29,010.0 | 15,220.0 | 1.91× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,300.0 | 3,300.0 | 1.91× faster |
| size | 3 elements | 252.0 | 132.0 | 1.91× faster |
| 2D vector subtraction | pre-existing rows | 469.7 | 245.4 | 1.91× faster |
| fmin | 3 elements | 484.0 | 252.5 | 1.92× faster |
| where(condition): 2d | 8 × 2 | 710.0 | 370.0 | 1.92× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,800.0 | 2,500.0 | 1.92× faster |
| size | 1,024 elements | 253.5 | 132.0 | 1.92× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,300.0 | 3,800.0 | 1.92× faster |
| Output reuse: invert | 8 × 3, int64 | 405.0 | 210.0 | 1.93× faster |
| fmax | 3 elements | 475.0 | 245.5 | 1.93× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,200.0 | 3,200.0 | 1.94× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,300.0 | 670.0 | 1.94× faster |
| 2D vector component-wise multiplication | pre-existing rows | 474.8 | 244.6 | 1.94× faster |
| var | 3 elements | 9,847.0 | 5,068.5 | 1.94× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,800.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 1,900.0 | 1.95× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,900.0 | 2,000.0 | 1.95× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 2,100.0 | 1.95× faster |
| Output reuse: rint | 8 × 3, float64 | 410.0 | 210.0 | 1.95× faster |
| bitwise xor | 1,024 elements | 1,069.7 | 547.7 | 1.95× faster |
| log | 3 elements | 433.5 | 221.5 | 1.96× faster |
| rad2deg | 3 elements | 386.6 | 197.2 | 1.96× faster |
| arcsinh | 3 elements | 451.0 | 230.0 | 1.96× faster |
| nvarray | 1,024 elements | 331.2 | 168.5 | 1.97× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 5,900.0 | 3,000.0 | 1.97× faster |
| bitwise and | 1,024 elements | 1,182.1 | 600.8 | 1.97× faster |
| fromiter | 3 elements | 655.0 | 332.5 | 1.97× faster |
| Output reuse: right shift | 8 × 3, int64 | 790.0 | 400.0 | 1.97× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,660.0 | 840.0 | 1.98× faster |
| concatenate | 3 elements | 788.0 | 397.0 | 1.98× faster |
| rint | 3 elements | 402.0 | 202.5 | 1.99× faster |
| bitwise and | 3 elements | 423.8 | 213.0 | 1.99× faster |
| isscalar | 3 elements | 645.5 | 324.0 | 1.99× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,800.0 | 900.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,000.0 | 2,000.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,400.0 | 2,200.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 900.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 900.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| sin out | 8 elements | 440.0 | 220.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 350.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,200.0 | 2,600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,800.0 | 1,900.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 350.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 300.0 | 2.00× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 500.0 | 250.0 | 2.00× faster |
| Output reuse: sign | 8 × 3, float64 | 420.0 | 210.0 | 2.00× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,610.0 | 2,790.0 | 2.01× faster |
| Output reuse: add | 512 × 3, float64 | 1,130.0 | 560.0 | 2.02× faster |
| integer multiply | 1,024 elements, int64 | 1,053.0 | 521.8 | 2.02× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,090.0 | 540.0 | 2.02× faster |
| normalize | 1,024 elements | 3,748.0 | 1,855.0 | 2.02× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,850.0 | 1,900.0 | 2.03× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,500.0 | 3,700.0 | 2.03× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,700.0 | 3,300.0 | 2.03× faster |
| left shift | 1,024 elements | 1,619.1 | 796.9 | 2.03× faster |
| sinh | 3 elements | 436.0 | 214.5 | 2.03× faster |
| arctan | 3 elements | 397.0 | 195.0 | 2.04× faster |
| isscalar | 1,024 elements | 645.0 | 316.5 | 2.04× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,300.0 | 2,600.0 | 2.04× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 490.0 | 240.0 | 2.04× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,750.0 | 3,300.0 | 2.05× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,300.0 | 2,100.0 | 2.05× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 2,100.0 | 2.05× faster |
| Arguments: take clip | 8 × 3, float64 | 1,270.0 | 620.0 | 2.05× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,100.0 | 2,000.0 | 2.05× faster |
| Output reuse: sqrt | 8 × 3, float64 | 410.0 | 200.0 | 2.05× faster |
| log1p | 3 elements | 412.5 | 201.0 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,600.0 | 3,700.0 | 2.05× faster |
| arcsin | 3 elements | 428.5 | 208.5 | 2.06× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,400.0 | 3,600.0 | 2.06× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,800.0 | 2.06× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,800.0 | 2.06× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,800.0 | 2.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,700.0 | 1,800.0 | 2.06× faster |
| empty | 1,024 elements | 237.6 | 115.2 | 2.06× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,400.0 | 9,400.0 | 2.06× faster |
| square | 1,024 elements | 758.5 | 367.5 | 2.06× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 1,550.0 | 2.06× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| Arguments: stack dtype | 512 × 3, float64 | 4,920.0 | 2,375.0 | 2.07× faster |
| operator.xor | 1,024 elements | 1,114.2 | 537.3 | 2.07× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,200.0 | 2,500.0 | 2.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,200.0 | 2,500.0 | 2.08× faster |
| Array method: flatten | 3 elements | 277.0 | 133.0 | 2.08× faster |
| logical xor | 3 elements | 427.4 | 205.2 | 2.08× faster |
| degrees | 3 elements | 388.4 | 186.1 | 2.09× faster |
| expm1 | 3 elements | 428.0 | 205.0 | 2.09× faster |
| fmin.different | 3 elements | 433.0 | 207.0 | 2.09× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,400.0 | 2,100.0 | 2.10× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,930.0 | 1,875.0 | 2.10× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,280.0 | 610.0 | 2.10× faster |
| Output reuse: isinf | 8 × 3, float64 | 420.0 | 200.0 | 2.10× faster |
| log2 | 3 elements | 435.5 | 207.0 | 2.10× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,000.0 | 1,900.0 | 2.11× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,122.4 | 532.4 | 2.11× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,800.0 | 850.0 | 2.12× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| logical or | 3 elements | 435.1 | 205.2 | 2.12× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,000.0 | 3,300.0 | 2.12× faster |
| Array protocol: unpickle | 3 int64 elements | 4,235.1 | 1,994.2 | 2.12× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,470.0 | 1,160.0 | 2.13× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,130.0 | 530.0 | 2.13× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,400.0 | 3,000.0 | 2.13× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,400.0 | 3,000.0 | 2.13× faster |
| radians | 3 elements | 387.6 | 181.4 | 2.14× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| Array protocol: pickle | 3 int64 elements | 5,970.9 | 2,782.7 | 2.15× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,750.0 | 9,200.0 | 2.15× faster |
| log10 | 3 elements | 440.5 | 205.0 | 2.15× faster |
| Output reuse: abs | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| Output reuse: isnan | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 7,100.0 | 3,300.0 | 2.15× faster |
| deg2rad | 3 elements | 386.5 | 179.5 | 2.15× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 650.0 | 2.15× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 3,200.0 | 2.16× faster |
| exp | 3 elements | 431.5 | 200.0 | 2.16× faster |
| Output reuse: positive | 8 × 3, float64 | 410.0 | 190.0 | 2.16× faster |
| Output reuse: isfinite | 8 × 3, float64 | 410.0 | 190.0 | 2.16× faster |
| Output reuse: signbit | 8 × 3, float64 | 410.0 | 190.0 | 2.16× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,150.0 | 3,300.0 | 2.17× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,850.0 | 2,700.0 | 2.17× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,300.0 | 600.0 | 2.17× faster |
| operator.left shift | 1,024 elements | 1,702.8 | 784.6 | 2.17× faster |
| Array method: copy | 3 elements | 281.8 | 129.8 | 2.17× faster |
| integer remainder | 3 elements, int64 | 442.4 | 203.3 | 2.18× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,700.0 | 2.18× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,700.0 | 2.18× faster |
| array equiv | 1,024 elements | 2,635.5 | 1,209.0 | 2.18× faster |
| integer floor divide | 3 elements, int64 | 442.8 | 203.1 | 2.18× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,400.0 | 1,100.0 | 2.18× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,060.0 | 1,400.0 | 2.19× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,500.0 | 1,600.0 | 2.19× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 27,200.0 | 12,400.0 | 2.19× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,250.0 | 3,300.0 | 2.20× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,400.0 | 2,000.0 | 2.20× faster |
| integer mod | 3 elements, int64 | 445.2 | 201.8 | 2.21× faster |
| array | 3 elements | 407.5 | 184.7 | 2.21× faster |
| Output reuse: negative | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,800.0 | 8,500.0 | 2.21× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,300.0 | 3,300.0 | 2.21× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,550.0 | 700.0 | 2.21× faster |
| Output reuse: left shift | 8 × 3, int64 | 820.0 | 370.0 | 2.22× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 27,300.0 | 12,300.0 | 2.22× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 900.0 | 2.22× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 900.0 | 2.22× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,800.0 | 2.22× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,800.0 | 2.22× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 2,700.0 | 2.22× faster |
| atleast 2d | 3 elements | 610.5 | 274.5 | 2.22× faster |
| 3D vector component-wise division | pre-existing rows | 467.6 | 210.2 | 2.22× faster |
| Arguments: bincount weights | 8 elements | 690.0 | 310.0 | 2.23× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,750.0 | 2.23× faster |
| atleast 2d | 1,024 elements | 610.0 | 273.5 | 2.23× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,800.0 | 2,600.0 | 2.23× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,800.0 | 1,700.0 | 2.24× faster |
| isinf | 3 elements | 407.5 | 182.0 | 2.24× faster |
| integer not equal | 3 elements, int64 | 465.6 | 207.6 | 2.24× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 27,600.0 | 12,300.0 | 2.24× faster |
| Array method: astype | 1,024 elements | 1,001.7 | 446.3 | 2.24× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 27,450.0 | 12,200.0 | 2.25× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,350.0 | 600.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,350.0 | 600.0 | 2.25× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,400.0 | 8,600.0 | 2.26× faster |
| arctan2 | 3 elements | 490.7 | 217.5 | 2.26× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,000.0 | 11,500.0 | 2.26× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 26,250.0 | 11,600.0 | 2.26× faster |
| 2D vector component-wise division | pre-existing rows | 465.8 | 205.2 | 2.27× faster |
| prod | 1,024 elements | 2,442.5 | 1,072.5 | 2.28× faster |
| sqrt out | 8 elements | 410.0 | 180.0 | 2.28× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,700.0 | 2,500.0 | 2.28× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,700.0 | 2,500.0 | 2.28× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,600.0 | 700.0 | 2.29× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 800.0 | 350.0 | 2.29× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 640.0 | 280.0 | 2.29× faster |
| integer power | 3 elements, int64 | 420.2 | 183.4 | 2.29× faster |
| not equal | 3 elements | 446.9 | 194.9 | 2.29× faster |
| bitwise xor | 3 elements | 424.9 | 185.1 | 2.30× faster |
| integer greater equal | 3 elements, int64 | 425.4 | 185.1 | 2.30× faster |
| cumprod | 1,024 elements | 5,028.8 | 2,185.6 | 2.30× faster |
| integer negative | 1,024 elements, int64 | 690.1 | 299.8 | 2.30× faster |
| integer pow | 3 elements, int64 | 422.5 | 183.5 | 2.30× faster |
| left shift | 3 elements | 420.1 | 182.4 | 2.30× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 26,500.0 | 11,500.0 | 2.30× faster |
| right shift | 3 elements | 425.9 | 184.6 | 2.31× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,700.0 | 1,600.0 | 2.31× faster |
| integer greater | 3 elements, int64 | 426.0 | 183.9 | 2.32× faster |
| integer less equal | 3 elements, int64 | 419.2 | 180.9 | 2.32× faster |
| greater equal | 3 elements | 441.6 | 190.4 | 2.32× faster |
| integer less | 3 elements, int64 | 461.9 | 199.0 | 2.32× faster |
| where(condition): 1d | 512 elements | 1,980.0 | 850.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,900.0 | 2,100.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 300.0 | 2.33× faster |
| isfinite | 3 elements | 417.5 | 178.0 | 2.35× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,715.0 | 730.0 | 2.35× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,185.2 | 504.2 | 2.35× faster |
| bitwise or | 3 elements | 459.2 | 195.3 | 2.35× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 5,120.0 | 2,175.0 | 2.35× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,300.0 | 3,100.0 | 2.35× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 550.0 | 2.36× faster |
| isnan | 3 elements | 391.5 | 165.5 | 2.37× faster |
| greater | 3 elements | 443.0 | 186.8 | 2.37× faster |
| less equal | 3 elements | 438.1 | 184.7 | 2.37× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,020.0 | 430.0 | 2.37× faster |
| Output reuse: concatenate | 8 × 3, float64 | 1,020.0 | 430.0 | 2.37× faster |
| less | 3 elements | 440.2 | 185.5 | 2.37× faster |
| integer add | 3 elements, int64 | 423.4 | 178.4 | 2.37× faster |
| bincount | 3 elements | 483.0 | 203.5 | 2.37× faster |
| dot | 1,024 elements | 886.0 | 373.2 | 2.37× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,700.0 | 2,400.0 | 2.38× faster |
| signbit | 3 elements | 411.5 | 173.0 | 2.38× faster |
| equal | 3 elements | 438.7 | 184.0 | 2.38× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,650.0 | 1,950.0 | 2.38× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,400.0 | 3,100.0 | 2.39× faster |
| maximum | 3 elements | 427.3 | 178.8 | 2.39× faster |
| integer power | 1,024 elements, int64 | 2,186.8 | 915.0 | 2.39× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,600.0 | 2,750.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 250.0 | 2.40× faster |
| in-place power | 1,024 elements | 1,200.0 | 500.0 | 2.40× faster |
| Output reuse: maximum | 8 × 3, float64 | 720.0 | 300.0 | 2.40× faster |
| Output reuse: round | 8 × 3, float64 | 1,060.0 | 440.0 | 2.41× faster |
| integer multiply | 3 elements, int64 | 421.6 | 175.0 | 2.41× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,100.0 | 1,700.0 | 2.41× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,700.0 | 2.41× faster |
| Arguments: astype dtype | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| minimum | 3 elements | 438.2 | 181.2 | 2.42× faster |
| Array method: astype | 3 elements | 375.3 | 155.1 | 2.42× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,100.0 | 2,100.0 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 700.0 | 2.43× faster |
| squeeze | 1 × 16 × 64 | 375.5 | 154.5 | 2.43× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 27,500.0 | 11,300.0 | 2.43× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 1,600.0 | 2.44× faster |
| integer subtract | 3 elements, int64 | 421.6 | 172.6 | 2.44× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,800.0 | 2.44× faster |
| Output reuse: fabs | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| logical and | 3 elements | 431.2 | 176.0 | 2.45× faster |
| operator.matmul | 1,024 elements | 1,055.0 | 430.5 | 2.45× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 1,550.0 | 2.45× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 650.0 | 2.46× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,400.0 | 3,000.0 | 2.47× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,950.0 | 1,600.0 | 2.47× faster |
| integer pow | 1,024 elements, int64 | 2,372.6 | 960.4 | 2.47× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,700.0 | 2.47× faster |
| Output reuse: ptp | 512 × 3, float64 | 32,095.0 | 12,990.0 | 2.47× faster |
| ceil | 3 elements | 402.5 | 162.6 | 2.48× faster |
| hypot | 3 elements | 425.4 | 171.1 | 2.49× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,100.0 | 2,050.0 | 2.49× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,750.0 | 700.0 | 2.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| in-place power | 3 elements | 500.0 | 200.0 | 2.50× faster |
| Arguments: tobytes order | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| where(condition): 2d | 512 × 2 | 6,495.0 | 2,590.0 | 2.51× faster |
| integer equal | 3 elements, int64 | 473.3 | 188.5 | 2.51× faster |
| floor | 3 elements | 402.9 | 160.3 | 2.51× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,670.0 | 1,460.0 | 2.51× faster |
| integer operator.power | 1,024 elements, int64 | 2,259.1 | 898.6 | 2.51× faster |
| concatenate | 1,024 elements | 1,480.0 | 587.5 | 2.52× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,300.0 | 2,100.0 | 2.52× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,300.0 | 2,100.0 | 2.52× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,300.0 | 2,100.0 | 2.52× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,140.0 | 450.0 | 2.53× faster |
| Array method: flatten | 1,024 elements | 518.6 | 204.6 | 2.53× faster |
| round.decimals | 3 elements | 2,763.0 | 1,089.0 | 2.54× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,200.0 | 1,650.0 | 2.55× faster |
| Output reuse: fmax | 8 × 3, float64 | 700.0 | 275.0 | 2.55× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,100.0 | 2,000.0 | 2.55× faster |
| Output reuse: minimum | 8 × 3, float64 | 740.0 | 290.0 | 2.55× faster |
| operator.divmod | 3 elements | 1,155.5 | 451.8 | 2.56× faster |
| copy | 3 elements | 533.5 | 208.0 | 2.56× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,490.0 | 580.0 | 2.57× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,550.0 | 600.0 | 2.58× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 11,900.0 | 4,600.0 | 2.59× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,000.0 | 2,700.0 | 2.59× faster |
| transpose | 16 × 64 | 410.5 | 158.0 | 2.60× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| squared length | 1,024 elements | 930.5 | 357.7 | 2.60× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,070.0 | 410.0 | 2.61× faster |
| transpose | 1 × 3 | 421.5 | 161.5 | 2.61× faster |
| integer divmod | 3 elements, int64 | 1,131.1 | 433.2 | 2.61× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 650.0 | 2.62× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 650.0 | 2.62× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 650.0 | 2.62× faster |
| operator.floordiv | 3 elements | 489.2 | 186.6 | 2.62× faster |
| nanmax | 1,024 elements, finite/NaN | 3,314.0 | 1,263.0 | 2.62× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,050.0 | 400.0 | 2.62× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,050.0 | 400.0 | 2.62× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,750.0 | 2.63× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,000.0 | 1,900.0 | 2.63× faster |
| Array method: copy | 1,024 elements | 525.1 | 199.5 | 2.63× faster |
| arange | 3 elements | 476.1 | 180.8 | 2.63× faster |
| integer operator.remainder | 3 elements, int64 | 482.2 | 183.1 | 2.63× faster |
| Arguments: interp period | 512 elements | 21,660.0 | 8,220.0 | 2.64× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,850.0 | 700.0 | 2.64× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 980.0 | 370.0 | 2.65× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,200.0 | 450.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| Output reuse: fmin | 8 × 3, float64 | 720.0 | 270.0 | 2.67× faster |
| inner | 1,024 elements | 1,124.5 | 421.0 | 2.67× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 427.5 | 160.0 | 2.67× faster |
| nonzero | 3 elements | 594.5 | 222.5 | 2.67× faster |
| arccos | 3 elements | 402.9 | 150.5 | 2.68× faster |
| Output reuse: amax | 512 × 3, float64 | 16,295.0 | 6,080.0 | 2.68× faster |
| around.decimals | 3 elements | 2,785.0 | 1,037.5 | 2.68× faster |
| integer operator.negative | 1,024 elements, int64 | 716.5 | 266.8 | 2.69× faster |
| result type | 1,024 elements | 216.6 | 80.6 | 2.69× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,600.0 | 2.69× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,000.0 | 2,600.0 | 2.69× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 1,300.0 | 2.69× faster |
| column stack | 1,024 elements | 3,573.0 | 1,326.5 | 2.69× faster |
| count nonzero | 3 elements | 310.0 | 115.0 | 2.70× faster |
| integer positive | 3 elements, int64 | 390.5 | 144.7 | 2.70× faster |
| sin | 3 elements | 393.2 | 145.7 | 2.70× faster |
| shape | 3 elements | 237.5 | 88.0 | 2.70× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,300.0 | 1,590.0 | 2.70× faster |
| result type | 3 elements | 219.9 | 81.0 | 2.71× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,900.0 | 1,800.0 | 2.72× faster |
| Output reuse: cumprod | 512 × 3, float64 | 6,920.0 | 2,540.0 | 2.72× faster |
| shape | 1,024 elements | 237.5 | 87.0 | 2.73× faster |
| Array protocol: reversed | 1,024 int64 elements | 32,221.0 | 11,792.5 | 2.73× faster |
| integer negative | 3 elements, int64 | 389.3 | 142.3 | 2.74× faster |
| interp.unordered | 1,024 elements | 38,042.5 | 13,903.5 | 2.74× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,150.0 | 1,150.0 | 2.74× faster |
| cos | 3 elements | 383.8 | 139.9 | 2.74× faster |
| tan | 3 elements | 399.4 | 145.5 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,650.0 | 600.0 | 2.75× faster |
| in-place mod | 3 elements | 1,100.0 | 400.0 | 2.75× faster |
| unravel index | 3 elements | 907.5 | 330.0 | 2.75× faster |
| reshape | 1,024 elements | 719.5 | 261.0 | 2.76× faster |
| Output reuse: hypot | 8 × 3, float64 | 800.0 | 290.0 | 2.76× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,374.8 | 497.5 | 2.76× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,700.0 | 1,700.0 | 2.76× faster |
| bitwise not | 3 elements | 391.5 | 141.6 | 2.76× faster |
| Output reuse: copysign | 8 × 3, float64 | 720.0 | 260.0 | 2.77× faster |
| operator.left shift | 3 elements | 466.8 | 168.5 | 2.77× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,940.0 | 1,060.0 | 2.77× faster |
| integer operator.add | 3 elements, int64 | 456.1 | 164.3 | 2.78× faster |
| Array protocol: iter | 1,024 int64 elements | 32,689.0 | 11,766.0 | 2.78× faster |
| integer abs | 3 elements, int64 | 383.2 | 137.8 | 2.78× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 12,250.0 | 4,400.0 | 2.78× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,400.0 | 2.79× faster |
| operator.right shift | 3 elements | 466.9 | 167.3 | 2.79× faster |
| Output reuse: divide | 8 × 3, float64 | 670.0 | 240.0 | 2.79× faster |
| bitwise invert | 3 elements | 393.7 | 141.0 | 2.79× faster |
| nanmin | 1,024 elements, finite/NaN | 3,441.5 | 1,232.0 | 2.79× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,750.0 | 1,700.0 | 2.79× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,400.0 | 500.0 | 2.80× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,500.0 | 2.80× faster |
| positive | 3 elements | 399.0 | 142.5 | 2.80× faster |
| invert | 3 elements | 397.1 | 141.6 | 2.80× faster |
| squared distance | 1,024 elements | 2,068.0 | 736.8 | 2.81× faster |
| variable-count repeat | 512 elements, int64, reversed | 16,300.0 | 5,800.0 | 2.81× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,600.0 | 2.81× faster |
| variable-count repeat | 512 elements, float64, reversed | 16,750.0 | 5,950.0 | 2.82× faster |
| integer operator.power | 3 elements, int64 | 473.4 | 168.0 | 2.82× faster |
| integer operator.bitwise and | 3 elements, int64 | 467.1 | 165.3 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,250.0 | 1,150.0 | 2.83× faster |
| Output reuse: amin | 512 × 3, float64 | 16,825.0 | 5,950.0 | 2.83× faster |
| sign | 3 elements | 404.1 | 142.9 | 2.83× faster |
| integer maximum | 3 elements, int64 | 424.3 | 150.0 | 2.83× faster |
| integer operator.not equal | 3 elements, int64 | 470.7 | 166.4 | 2.83× faster |
| Output reuse: clip | 8 × 3, float64 | 2,180.0 | 770.0 | 2.83× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 600.0 | 2.83× faster |
| integer absolute | 3 elements, int64 | 387.5 | 136.7 | 2.83× faster |
| integer operator.equal | 3 elements, int64 | 472.2 | 165.9 | 2.85× faster |
| integer operator.less equal | 3 elements, int64 | 472.7 | 166.0 | 2.85× faster |
| integer operator.greater | 3 elements, int64 | 469.1 | 164.6 | 2.85× faster |
| Array method: prod | 3 elements | 684.0 | 239.5 | 2.86× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 2,100.0 | 2.86× faster |
| operator.xor | 3 elements | 473.7 | 165.6 | 2.86× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,500.0 | 2.87× faster |
| integer minimum | 3 elements, int64 | 431.8 | 150.6 | 2.87× faster |
| logical not | 3 elements | 403.7 | 140.7 | 2.87× faster |
| Output reuse: add | 8 × 3, float64 | 690.0 | 240.0 | 2.88× faster |
| integer operator.greater equal | 3 elements, int64 | 474.7 | 165.0 | 2.88× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,050.0 | 2,100.0 | 2.88× faster |
| Arguments: searchsorted right | 512 elements | 1,210.0 | 420.0 | 2.88× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 1,800.0 | 2.89× faster |
| integer subtract | 1,024 elements, int64 | 1,076.3 | 372.1 | 2.89× faster |
| integer operator.bitwise or | 3 elements, int64 | 479.1 | 165.4 | 2.90× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,450.0 | 500.0 | 2.90× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,100.0 | 2,100.0 | 2.90× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,100.0 | 2.91× faster |
| integer operator.less | 3 elements, int64 | 480.8 | 165.1 | 2.91× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 670.0 | 230.0 | 2.91× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,020.0 | 350.0 | 2.91× faster |
| isneginf | 1,024 elements | 2,573.0 | 879.0 | 2.93× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 4,100.0 | 1,400.0 | 2.93× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,700.0 | 2.94× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,300.0 | 5,200.0 | 2.94× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 1,800.0 | 2.94× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 1,800.0 | 2.94× faster |
| linspace: dtype=int64 | 512 samples | 8,895.0 | 3,020.0 | 2.95× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,900.0 | 2,000.0 | 2.95× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,215.0 | 750.0 | 2.95× faster |
| copy | 1,024 elements | 898.0 | 304.0 | 2.95× faster |
| Output reuse: subtract | 8 × 3, float64 | 680.0 | 230.0 | 2.96× faster |
| Array protocol: contains | 1,024 int64 elements | 2,324.8 | 786.2 | 2.96× faster |
| Output reuse: equal | 8 × 3, float64 | 710.0 | 240.0 | 2.96× faster |
| where | 1,024 elements | 2,145.0 | 723.1 | 2.97× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,900.0 | 1,650.0 | 2.97× faster |
| integer add | 1,024 elements, int64 | 1,154.1 | 388.1 | 2.97× faster |
| integer operator.multiply | 3 elements, int64 | 468.3 | 156.9 | 2.98× faster |
| absolute | 3 elements | 403.2 | 134.7 | 2.99× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,700.0 | 1,900.0 | 3.00× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,300.0 | 2,100.0 | 3.00× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,100.0 | 700.0 | 3.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 2,100.0 | 700.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 200.0 | 3.00× faster |
| in-place floor divide | 3 elements | 1,200.0 | 400.0 | 3.00× faster |
| Output reuse: greater | 8 × 3, float64 | 720.0 | 240.0 | 3.00× faster |
| Output reuse: positive | 512 × 3, float64 | 990.0 | 330.0 | 3.00× faster |
| 3D vector absolute value | pre-existing rows | 407.3 | 135.6 | 3.00× faster |
| Output reuse: cumsum | 512 × 3, float64 | 7,195.0 | 2,390.0 | 3.01× faster |
| negative | 3 elements | 407.4 | 134.5 | 3.03× faster |
| abs | 3 elements | 405.6 | 133.9 | 3.03× faster |
| integer operator.subtract | 3 elements, int64 | 475.7 | 156.9 | 3.03× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,250.0 | 1,400.0 | 3.04× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,250.0 | 1,400.0 | 3.04× faster |
| sqrt | 3 elements | 387.2 | 127.5 | 3.04× faster |
| Output reuse: multiply | 8 × 3, float64 | 700.0 | 230.0 | 3.04× faster |
| empty like | 1,024 elements | 512.0 | 168.0 | 3.05× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,800.0 | 1,900.0 | 3.05× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,300.0 | 5,000.0 | 3.06× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,350.0 | 2,400.0 | 3.06× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,500.0 | 3.07× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,500.0 | 3.07× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,500.0 | 3.07× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,500.0 | 3.07× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 875.2 | 285.3 | 3.07× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,200.0 | 4,300.0 | 3.07× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 15,300.0 | 4,975.0 | 3.08× faster |
| reshape | 3 elements | 737.0 | 239.0 | 3.08× faster |
| Output reuse: not equal | 8 × 3, float64 | 710.0 | 230.0 | 3.09× faster |
| Output reuse: greater equal | 8 × 3, float64 | 710.0 | 230.0 | 3.09× faster |
| random.rand | 3 elements | 668.0 | 216.0 | 3.09× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 12,400.0 | 4,000.0 | 3.10× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 13,350.0 | 4,300.0 | 3.10× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 12,450.0 | 4,000.0 | 3.11× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 4,050.0 | 1,300.0 | 3.12× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,700.0 | 3.12× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 1,600.0 | 3.12× faster |
| Output reuse: less | 8 × 3, float64 | 720.0 | 230.0 | 3.13× faster |
| Output reuse: less equal | 8 × 3, float64 | 720.0 | 230.0 | 3.13× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,500.0 | 4,600.0 | 3.15× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,950.0 | 4,100.0 | 3.16× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,675.0 | 3,060.0 | 3.16× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,530.0 | 800.0 | 3.16× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,300.0 | 4,500.0 | 3.18× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,000.0 | 4,400.0 | 3.18× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,020.0 | 320.0 | 3.19× faster |
| bool | scalar 3 | 276.0 | 86.5 | 3.19× faster |
| Arguments: index range | 512 × 3, float64 | 30,000.0 | 9,395.0 | 3.19× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,120.0 | 350.0 | 3.20× faster |
| Output reuse: sum | 512 × 3, float64 | 7,230.0 | 2,255.0 | 3.21× faster |
| bool | scalar 1,024 | 280.0 | 87.0 | 3.22× faster |
| indices | 32 × 32 | 4,245.5 | 1,316.5 | 3.22× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,500.0 | 1,700.0 | 3.24× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| integer operator.positive | 3 elements, int64 | 415.9 | 127.9 | 3.25× faster |
| 3D vector unary plus | pre-existing rows | 420.0 | 128.8 | 3.26× faster |
| integer operator.negative | 3 elements, int64 | 420.4 | 128.9 | 3.26× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,400.0 | 4,100.0 | 3.27× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,400.0 | 3.29× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 13,150.0 | 4,000.0 | 3.29× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,400.0 | 2,250.0 | 3.29× faster |
| frombuffer.offset | 3 elements | 571.0 | 173.5 | 3.29× faster |
| integer operator.invert | 3 elements, int64 | 417.0 | 126.7 | 3.29× faster |
| 2D vector unary plus | pre-existing rows | 425.1 | 128.9 | 3.30× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,300.0 | 1,600.0 | 3.31× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 1,600.0 | 3.31× faster |
| frombuffer.offset | 1,024 elements | 571.0 | 172.0 | 3.32× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,650.0 | 1,400.0 | 3.32× faster |
| integer operator.add | 1,024 elements, int64 | 1,198.5 | 360.5 | 3.32× faster |
| 2D vector absolute value | pre-existing rows | 448.6 | 134.7 | 3.33× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 300.0 | 3.33× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,000.0 | 300.0 | 3.33× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| linspace: dtype=float64 | 512 samples | 7,380.0 | 2,210.0 | 3.34× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,710.0 | 1,110.0 | 3.34× faster |
| sort | 3 elements, non-monotonic | 987.0 | 295.0 | 3.35× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,510.0 | 750.0 | 3.35× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 1,400.0 | 3.36× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,250.0 | 670.0 | 3.36× faster |
| array equal | 3 elements | 1,496.5 | 443.5 | 3.37× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,400.0 | 1,600.0 | 3.38× faster |
| column stack | 3 elements | 2,344.5 | 694.5 | 3.38× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,100.0 | 1,800.0 | 3.39× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 780.0 | 230.0 | 3.39× faster |
| Array method: all | 1,024 elements | 2,584.1 | 761.4 | 3.39× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,650.0 | 780.0 | 3.40× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,800.0 | 2,000.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,700.0 | 500.0 | 3.40× faster |
| in-place bitwise and | 1,024 elements | 1,700.0 | 500.0 | 3.40× faster |
| in-place bitwise or | 1,024 elements | 1,700.0 | 500.0 | 3.40× faster |
| in-place bitwise xor | 1,024 elements | 1,700.0 | 500.0 | 3.40× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,995.0 | 880.0 | 3.40× faster |
| isclose | 1,024 elements | 20,203.5 | 5,936.0 | 3.40× faster |
| count nonzero | 1,024 elements | 1,025.0 | 301.0 | 3.41× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,520.0 | 740.0 | 3.41× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,800.0 | 1,700.0 | 3.41× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,400.0 | 4,500.0 | 3.42× faster |
| unique: return counts | 512 elements | 14,735.0 | 4,300.0 | 3.43× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,400.0 | 700.0 | 3.43× faster |
| fliplr | 3 elements | 450.0 | 131.0 | 3.44× faster |
| integer operator.absolute | 3 elements, int64 | 416.4 | 121.2 | 3.44× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,500.0 | 4,500.0 | 3.44× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 15,200.0 | 4,400.0 | 3.45× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 760.0 | 220.0 | 3.45× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,850.0 | 1,400.0 | 3.46× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,500.0 | 3.47× faster |
| distance | 1,024 elements | 2,892.4 | 833.4 | 3.47× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,900.0 | 4,000.0 | 3.48× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 800.0 | 230.0 | 3.48× faster |
| diff | 1,024 elements | 3,080.5 | 884.0 | 3.48× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,550.0 | 3,600.0 | 3.49× faster |
| eye | 32 × 32 | 1,651.0 | 473.5 | 3.49× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,650.0 | 1,900.0 | 3.50× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,400.0 | 4,400.0 | 3.50× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,900.0 | 1,400.0 | 3.50× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,900.0 | 1,400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,750.0 | 500.0 | 3.50× faster |
| moveaxis | 16 × 64 | 2,442.5 | 693.5 | 3.52× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,500.0 | 4,400.0 | 3.52× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,750.0 | 3,900.0 | 3.53× faster |
| Arguments: index range | 8 × 3, float64 | 2,400.0 | 680.0 | 3.53× faster |
| array equiv | 3 elements | 1,945.5 | 551.0 | 3.53× faster |
| diag | 32 elements | 1,681.0 | 475.5 | 3.54× faster |
| fliplr | 1,024 elements | 438.5 | 124.0 | 3.54× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 7,575.0 | 2,140.0 | 3.54× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,600.0 | 3,550.0 | 3.55× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,800.0 | 3,600.0 | 3.56× faster |
| Arguments: searchsorted right | 8 elements | 1,140.0 | 320.0 | 3.56× faster |
| Array method: min | 3 elements | 713.3 | 200.1 | 3.56× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,500.0 | 3,500.0 | 3.57× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,500.0 | 700.0 | 3.57× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 364.5 | 102.0 | 3.57× faster |
| take | 1,024 elements | 4,844.0 | 1,355.5 | 3.57× faster |
| diff | 3 elements | 2,127.5 | 595.0 | 3.58× faster |
| Arguments: take clip | 512 × 3, float64 | 6,330.0 | 1,770.0 | 3.58× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,950.0 | 3,900.0 | 3.58× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,800.0 | 1,900.0 | 3.58× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,445.0 | 1,240.0 | 3.58× faster |
| 3D vector negation | pre-existing rows | 436.0 | 121.6 | 3.59× faster |
| isposinf | 1,024 elements | 3,222.5 | 897.5 | 3.59× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,200.0 | 2,000.0 | 3.60× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,320.0 | 1,200.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| diag | 3 elements | 1,274.0 | 353.0 | 3.61× faster |
| Array method: max | 3 elements | 723.9 | 199.9 | 3.62× faster |
| vstack | 3 elements | 2,450.5 | 676.0 | 3.62× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,247.1 | 343.6 | 3.63× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 1,350.0 | 3.63× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 2,000.0 | 550.0 | 3.64× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,100.0 | 3,600.0 | 3.64× faster |
| linspace: retstep=True | 512 samples | 6,425.0 | 1,765.0 | 3.64× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,550.0 | 700.0 | 3.64× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,400.0 | 3.64× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,275.0 | 350.0 | 3.64× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,380.0 | 1,750.0 | 3.65× faster |
| 2D vector addition | indexed row, tuple as left operand | 1,022.1 | 279.5 | 3.66× faster |
| divmod | 3 elements | 1,145.3 | 312.9 | 3.66× faster |
| Array method: any | 3 elements | 1,365.5 | 373.0 | 3.66× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,490.0 | 680.0 | 3.66× faster |
| 2D vector negation | pre-existing rows | 432.6 | 118.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,100.0 | 300.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,100.0 | 300.0 | 3.67× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,700.0 | 4,000.0 | 3.67× faster |
| allclose | 1,024 elements | 22,240.0 | 6,050.5 | 3.68× faster |
| Array method: sum | 1,024 elements | 998.7 | 271.7 | 3.68× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,000.0 | 1,900.0 | 3.68× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,300.0 | 3.69× faster |
| flatnonzero | 3 elements | 1,135.0 | 306.5 | 3.70× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,370.0 | 1,180.0 | 3.70× faster |
| Output reuse: take | 512 × 3, float64 | 6,190.0 | 1,670.0 | 3.71× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,580.0 | 965.0 | 3.71× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,400.0 | 3.71× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,400.0 | 1,450.0 | 3.72× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 996.0 | 267.3 | 3.73× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 1,500.0 | 3.73× faster |
| linspace: dtype=bool | 512 samples | 8,270.0 | 2,215.0 | 3.73× faster |
| moveaxis | 1 × 3 | 2,429.5 | 649.0 | 3.74× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,800.0 | 480.0 | 3.75× faster |
| vstack | 1,024 elements | 3,534.5 | 942.5 | 3.75× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,700.0 | 3,900.0 | 3.77× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,645.0 | 960.0 | 3.80× faster |
| 2D vector addition | indexed row, tuple as right operand | 1,084.4 | 285.6 | 3.80× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,850.0 | 1,800.0 | 3.81× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,950.0 | 3,400.0 | 3.81× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,830.0 | 480.0 | 3.81× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,034.2 | 271.2 | 3.81× faster |
| linspace: endpoint=False | 512 samples | 5,620.0 | 1,470.0 | 3.82× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,500.0 | 1,700.0 | 3.82× faster |
| Array protocol: iter | 3 int64 elements | 612.5 | 159.6 | 3.84× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 1,083.8 | 282.0 | 3.84× faster |
| cumsum | 1,024 elements | 4,137.0 | 1,075.5 | 3.85× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,810.0 | 730.0 | 3.85× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,400.0 | 3.86× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,755.0 | 455.0 | 3.86× faster |
| int64 | scalar 3 | 328.5 | 85.0 | 3.86× faster |
| intp | scalar 3 | 330.5 | 85.5 | 3.87× faster |
| trace | 32 × 32 | 1,285.5 | 332.5 | 3.87× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,100.0 | 3,900.0 | 3.87× faster |
| eye | 2 × 2 | 1,422.0 | 366.5 | 3.88× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,150.0 | 3,900.0 | 3.88× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,800.0 | 3,800.0 | 3.89× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,124.3 | 288.2 | 3.90× faster |
| int64 | scalar 1,024 | 331.0 | 84.5 | 3.92× faster |
| intp | scalar 1,024 | 331.0 | 84.5 | 3.92× faster |
| 2D vector addition | existing row, tuple as right operand | 780.2 | 198.2 | 3.94× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,700.0 | 1,700.0 | 3.94× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,900.0 | 5,045.0 | 3.94× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,620.0 | 410.0 | 3.95× faster |
| Output reuse: stack | 8 × 3, float64 | 2,965.0 | 750.0 | 3.95× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 1,096.0 | 275.5 | 3.98× faster |
| positive | 1,024 elements | 847.4 | 212.3 | 3.99× faster |
| unique: return index | 512 elements | 16,620.0 | 4,160.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 650.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,800.0 | 700.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,200.0 | 300.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,000.0 | 250.0 | 4.00× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,920.0 | 730.0 | 4.00× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 8,385.0 | 2,090.0 | 4.01× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,470.0 | 1,110.0 | 4.03× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,850.0 | 1,700.0 | 4.03× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,125.4 | 279.2 | 4.03× faster |
| 3D vector addition | existing row, tuple as right operand | 810.0 | 200.9 | 4.03× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 1,106.3 | 274.1 | 4.04× faster |
| 2D vector addition | existing row, tuple as left operand | 786.6 | 194.6 | 4.04× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,134.9 | 280.2 | 4.05× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 770.5 | 190.0 | 4.06× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,900.0 | 1,700.0 | 4.06× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,149.1 | 283.1 | 4.06× faster |
| 2D vector subtraction | existing row, tuple as right operand | 776.6 | 191.2 | 4.06× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,500.0 | 1,600.0 | 4.06× faster |
| stack | 1,024 elements | 3,408.1 | 835.2 | 4.08× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,165.0 | 530.0 | 4.08× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,460.0 | 600.0 | 4.10× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,600.0 | 1,600.0 | 4.12× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| cross | 1,024 × 3 | 28,864.0 | 6,993.0 | 4.13× faster |
| Output reuse: prod | 512 × 3, float64 | 6,525.0 | 1,580.0 | 4.13× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 750.0 | 4.13× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 1,118.5 | 270.4 | 4.14× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 25,300.0 | 6,100.0 | 4.15× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 650.0 | 4.15× faster |
| trace | 1 × 3 | 1,220.0 | 293.5 | 4.16× faster |
| 3D vector subtraction | existing row, tuple as right operand | 814.3 | 195.8 | 4.16× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,410.0 | 3,220.0 | 4.16× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,500.0 | 600.0 | 4.17× faster |
| Output reuse: var | 512 × 3, float64 | 28,630.0 | 6,860.0 | 4.17× faster |
| Output reuse: std | 512 × 3, float64 | 29,890.0 | 7,160.0 | 4.17× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,700.0 | 1,600.0 | 4.19× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 1,122.1 | 267.6 | 4.19× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 814.5 | 194.2 | 4.19× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 778.5 | 185.6 | 4.19× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,600.0 | 3,000.0 | 4.20× faster |
| rollaxis | 16 × 64 | 792.5 | 188.5 | 4.20× faster |
| linalg.det | 32 × 32 | 10,872.0 | 2,583.0 | 4.21× faster |
| 3D vector addition | existing row, tuple as left operand | 831.1 | 197.1 | 4.22× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,650.0 | 3,000.0 | 4.22× faster |
| ravel multi index | 3 elements | 1,107.0 | 262.5 | 4.22× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,750.0 | 1,600.0 | 4.22× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,350.0 | 320.0 | 4.22× faster |
| broadcast arrays | 3 elements | 1,451.5 | 343.5 | 4.23× faster |
| determinant | 32 × 32 | 11,119.0 | 2,626.8 | 4.23× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,156.7 | 272.7 | 4.24× faster |
| broadcast arrays | 1,024 elements | 1,461.5 | 344.0 | 4.25× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| degrees | 1,024 elements | 2,057.9 | 484.0 | 4.25× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,190.0 | 515.0 | 4.25× faster |
| rollaxis | 1 × 3 | 796.0 | 187.0 | 4.26× faster |
| ix  | 1,024 elements | 2,212.1 | 519.1 | 4.26× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,450.0 | 340.0 | 4.26× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,165.5 | 272.7 | 4.27× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 810.0 | 189.0 | 4.29× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| identity | 2 × 2 | 1,758.0 | 410.0 | 4.29× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 773.0 | 180.1 | 4.29× faster |
| take | 3 elements | 1,102.5 | 256.5 | 4.30× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 776.5 | 180.6 | 4.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,450.0 | 1,500.0 | 4.30× faster |
| 2D vector subtraction | existing row, tuple as left operand | 788.3 | 183.0 | 4.31× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 650.0 | 4.31× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,800.0 | 650.0 | 4.31× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,900.0 | 1,600.0 | 4.31× faster |
| identity | 32 × 32 | 2,241.5 | 519.5 | 4.31× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,400.0 | 1,250.0 | 4.32× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,500.0 | 1,500.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,600.0 | 600.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| rad2deg | 1,024 elements | 2,053.0 | 471.3 | 4.36× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,840.0 | 880.0 | 4.36× faster |
| 3D vector subtraction | existing row, tuple as left operand | 814.7 | 186.6 | 4.37× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,700.0 | 1,300.0 | 4.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,850.0 | 650.0 | 4.38× faster |
| ix  | 3 elements | 2,214.3 | 505.0 | 4.38× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 813.0 | 185.3 | 4.39× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 750.0 | 4.40× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,850.0 | 420.0 | 4.40× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,300.0 | 1,200.0 | 4.42× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 7,500.0 | 1,695.0 | 4.42× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 818.2 | 184.7 | 4.43× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,223.1 | 275.1 | 4.45× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,800.0 | 1,300.0 | 4.46× faster |
| Output reuse: radians | 512 × 3, float64 | 2,600.0 | 580.0 | 4.48× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,460.0 | 770.0 | 4.49× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,310.0 | 1,625.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,850.0 | 1,300.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,150.0 | 700.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 9,210.0 | 2,030.0 | 4.54× faster |
| integer true divide | 3 elements, int64 | 986.0 | 217.0 | 4.54× faster |
| integer divide | 3 elements, int64 | 989.5 | 217.6 | 4.55× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 26,400.0 | 5,800.0 | 4.55× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,600.0 | 350.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,750.0 | 600.0 | 4.58× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 1,200.0 | 4.58× faster |
| expand dims | 1,024 elements | 1,536.0 | 333.5 | 4.61× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,890.0 | 410.0 | 4.61× faster |
| integer positive | 1,024 elements, int64 | 953.4 | 206.8 | 4.61× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 650.0 | 4.62× faster |
| full like | 3 elements | 1,182.0 | 255.5 | 4.63× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 23,150.0 | 5,000.0 | 4.63× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,245.0 | 700.0 | 4.64× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,600.0 | 5,300.0 | 4.64× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,500.0 | 1,400.0 | 4.64× faster |
| meshgrid | two 32-element vectors | 14,123.5 | 3,028.5 | 4.66× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| flatnonzero | 1,024 elements | 5,114.0 | 1,094.5 | 4.67× faster |
| expand dims | 3 elements | 1,553.0 | 331.5 | 4.68× faster |
| full | 3 elements | 908.5 | 193.5 | 4.70× faster |
| broadcast to | 1,024 elements | 2,426.5 | 516.0 | 4.70× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,410.0 | 720.0 | 4.74× faster |
| nonzero | 1,024 elements | 4,644.5 | 980.5 | 4.74× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,850.0 | 600.0 | 4.75× faster |
| Arguments: var correction | 512 × 3, float64 | 28,360.0 | 5,955.0 | 4.76× faster |
| all | 1,024 elements | 3,406.6 | 713.8 | 4.77× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,700.0 | 1,400.0 | 4.79× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,300.0 | 1,100.0 | 4.82× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 1,100.0 | 4.82× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,060.0 | 220.0 | 4.82× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,205.0 | 6,060.0 | 4.82× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,300.0 | 1,300.0 | 4.85× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,580.0 | 530.0 | 4.87× faster |
| broadcast shapes | 1,024 elements | 1,376.0 | 282.5 | 4.87× faster |
| stack | 3 elements | 2,557.9 | 523.8 | 4.88× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,985.0 | 610.0 | 4.89× faster |
| broadcast shapes | 3 elements | 1,378.0 | 281.0 | 4.90× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 1,100.0 | 4.91× faster |
| Arguments: array split axis | 8 × 3, float64 | 6,285.0 | 1,280.0 | 4.91× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,950.0 | 600.0 | 4.92× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,950.0 | 600.0 | 4.92× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,950.0 | 600.0 | 4.92× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,950.0 | 600.0 | 4.92× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,400.0 | 1,300.0 | 4.92× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,200.0 | 650.0 | 4.92× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,095.0 | 6,105.0 | 4.93× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,275.0 | 5,930.0 | 4.94× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 1,050.0 | 4.95× faster |
| Arguments: std dtype | 512 × 3, float64 | 30,125.0 | 6,070.0 | 4.96× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,540.0 | 310.0 | 4.97× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,590.0 | 320.0 | 4.97× faster |
| integer operator.positive | 1,024 elements, int64 | 969.6 | 194.7 | 4.98× faster |
| broadcast to | 3 elements | 2,407.0 | 482.0 | 4.99× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,500.0 | 1,300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,500.0 | 700.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| interp | 3 elements | 1,056.0 | 211.0 | 5.00× faster |
| interp.unordered | 3 elements | 984.0 | 196.5 | 5.01× faster |
| where | 3 elements | 939.5 | 187.5 | 5.01× faster |
| Arguments: std correction | 512 × 3, float64 | 30,315.0 | 6,050.0 | 5.01× faster |
| vecdot | 3 elements | 855.5 | 170.0 | 5.03× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,600.0 | 1,300.0 | 5.08× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,600.0 | 1,300.0 | 5.08× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,600.0 | 1,300.0 | 5.08× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 650.0 | 5.08× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,050.0 | 600.0 | 5.08× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,575.0 | 1,490.0 | 5.08× faster |
| Arguments: prod dtype | 512 × 3, float64 | 8,390.0 | 1,650.0 | 5.08× faster |
| full like | 1,024 elements | 1,516.5 | 298.0 | 5.09× faster |
| outer | 1,024 elements | 16,995.5 | 3,336.0 | 5.09× faster |
| Output reuse: nansum | 512 × 3, float64 | 11,975.0 | 2,340.0 | 5.12× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,050.0 | 400.0 | 5.12× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,495.0 | 680.0 | 5.14× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,700.0 | 1,300.0 | 5.15× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,200.0 | 1,200.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 3,100.0 | 600.0 | 5.17× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,700.0 | 1,100.0 | 5.18× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,920.0 | 1,910.0 | 5.19× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,500.0 | 670.0 | 5.22× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,150.0 | 600.0 | 5.25× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,150.0 | 600.0 | 5.25× faster |
| matmul | 3 elements | 1,009.6 | 192.3 | 5.25× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,520.0 | 670.0 | 5.25× faster |
| Array protocol: repr | 1,024 int64 elements | 33,007.0 | 6,269.9 | 5.26× faster |
| full | 1,024 elements | 1,238.0 | 235.0 | 5.27× faster |
| integer operator.matmul | 3 elements, int64 | 897.0 | 169.0 | 5.31× faster |
| Arguments: unique equal nan | 512 elements | 14,435.0 | 2,710.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| fabs | 1,024 elements | 2,584.5 | 484.5 | 5.33× faster |
| repeat | 1,024 elements | 6,892.0 | 1,287.5 | 5.35× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,585.0 | 1,790.0 | 5.35× faster |
| integer operator.true divide | 3 elements, int64 | 1,041.7 | 194.2 | 5.36× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,400.0 | 1,000.0 | 5.40× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| Output reuse: mean | 512 × 3, float64 | 10,640.0 | 1,970.0 | 5.40× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 12,040.0 | 2,210.0 | 5.45× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,230.0 | 770.0 | 5.49× faster |
| in-place bitwise and | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise or | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise xor | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place left shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place right shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| searchsorted | 3 elements | 1,139.0 | 207.0 | 5.50× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,610.0 | 470.0 | 5.55× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,170.0 | 750.0 | 5.56× faster |
| repeat | 3 elements | 1,141.0 | 205.0 | 5.57× faster |
| Array method: mean | 1,024 elements | 2,872.5 | 516.0 | 5.57× faster |
| hstack | 1,024 elements | 2,532.7 | 454.6 | 5.57× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,900.0 | 700.0 | 5.57× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,900.0 | 700.0 | 5.57× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,750.0 | 1,200.0 | 5.62× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 7,285.0 | 1,295.0 | 5.63× faster |
| argmax | 3 elements | 1,067.5 | 189.0 | 5.65× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,400.0 | 600.0 | 5.67× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,430.0 | 780.0 | 5.68× faster |
| 2D vector cross product | pre-existing rows | 487.9 | 85.6 | 5.70× faster |
| Output reuse: isposinf | 512 × 3, float64 | 3,120.0 | 540.0 | 5.78× faster |
| nansum | 1,024 elements, finite/NaN | 9,820.5 | 1,694.5 | 5.80× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| argsort | 3 elements, non-monotonic | 1,259.5 | 215.5 | 5.84× faster |
| argmin | 3 elements | 1,111.5 | 188.5 | 5.90× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 25,032.0 | 4,228.5 | 5.92× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,440.0 | 580.0 | 5.93× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,545.0 | 260.0 | 5.94× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 25,100.0 | 4,200.0 | 5.98× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,255.0 | 710.0 | 5.99× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.0 | 1,100.0 | 6.00× faster |
| Arguments: array split axis | 512 × 3, float64 | 6,610.0 | 1,100.0 | 6.01× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 80,335.0 | 13,320.0 | 6.03× faster |
| array | 1,024 elements | 36,826.5 | 6,090.2 | 6.05× faster |
| Output reuse: nanmax | 512 × 3, float64 | 20,335.0 | 3,360.0 | 6.05× faster |
| Array method: sum | 3 elements | 682.1 | 112.1 | 6.08× faster |
| zeros like: dtype=bool | 8 elements | 1,280.0 | 210.0 | 6.10× faster |
| sum | 1,024 elements | 1,797.7 | 294.0 | 6.11× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,400.0 | 1,200.0 | 6.17× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,964.5 | 3,396.0 | 6.17× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 68,530.0 | 11,100.0 | 6.17× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,800.0 | 1,100.0 | 6.18× faster |
| std | 1,024 elements | 12,674.0 | 2,047.5 | 6.19× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| deg2rad | 1,024 elements | 2,033.0 | 326.2 | 6.23× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,550.0 | 730.0 | 6.23× faster |
| ravel multi index | 1,024 elements | 6,306.0 | 1,011.5 | 6.23× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,500.0 | 400.0 | 6.25× faster |
| radians | 1,024 elements | 2,041.6 | 326.5 | 6.25× faster |
| meshgrid | two 3-element vectors | 12,482.0 | 1,990.0 | 6.27× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,890.0 | 300.0 | 6.30× faster |
| around | 3 elements | 1,139.0 | 180.0 | 6.33× faster |
| split | 1,024 elements | 8,140.0 | 1,279.5 | 6.36× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,000.0 | 1,100.0 | 6.36× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 10,200.0 | 1,600.0 | 6.38× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,555.0 | 400.0 | 6.39× faster |
| array split | 1,024 elements | 7,448.5 | 1,150.0 | 6.48× faster |
| unique with inverse indices | 512 elements, int64, reversed | 27,950.0 | 4,300.0 | 6.50× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 69,505.0 | 10,680.0 | 6.51× faster |
| zeros like: dtype=int | 8 elements | 1,270.0 | 195.0 | 6.51× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,200.0 | 1,100.0 | 6.55× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,600.0 | 1,000.0 | 6.60× faster |
| array split | 3 elements | 6,423.0 | 971.0 | 6.61× faster |
| zeros like: dtype=float | 512 elements | 1,460.0 | 220.0 | 6.64× faster |
| split | 3 elements | 7,221.5 | 1,083.0 | 6.67× faster |
| zeros like: dtype=bool | 512 elements | 1,380.0 | 205.0 | 6.73× faster |
| zeros like: dtype=float | 8 elements | 1,280.0 | 190.0 | 6.74× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| argwhere | 1,024 elements | 7,517.7 | 1,108.8 | 6.78× faster |
| operator.matmul | 3 elements | 961.5 | 141.5 | 6.80× faster |
| Output reuse: amin | 8 × 3, float64 | 2,180.0 | 320.0 | 6.81× faster |
| Array method: all | 3 elements | 1,384.6 | 202.3 | 6.84× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,440.0 | 210.0 | 6.86× faster |
| zeros like: dtype=int | 512 elements | 1,515.0 | 220.0 | 6.89× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,900.0 | 1,000.0 | 6.90× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,175.0 | 460.0 | 6.90× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,350.0 | 485.0 | 6.91× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,180.0 | 460.0 | 6.91× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,635.0 | 805.0 | 7.00× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 89,775.0 | 12,820.0 | 7.00× faster |
| Output reuse: amax | 8 × 3, float64 | 2,180.0 | 310.0 | 7.03× faster |
| unique: return index, return counts, return inverse | 512 elements | 34,310.0 | 4,820.0 | 7.12× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,880.0 | 260.0 | 7.23× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| Arguments: interp period | 8 elements | 11,380.0 | 1,560.0 | 7.29× faster |
| Array method: mean | 3 elements | 2,494.5 | 341.0 | 7.32× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,400.0 | 600.0 | 7.33× faster |
| Arguments: unique options | 512 elements | 34,145.0 | 4,650.0 | 7.34× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,700.0 | 2,000.0 | 7.35× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 5,375.0 | 730.0 | 7.36× faster |
| prod | 3 elements | 1,289.0 | 174.5 | 7.39× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,770.0 | 780.0 | 7.40× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,095.0 | 280.0 | 7.48× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,720.0 | 630.0 | 7.49× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 64,215.0 | 8,570.0 | 7.49× faster |
| ones like | 3 elements | 1,407.5 | 186.0 | 7.57× faster |
| Array method: any | 1,024 elements | 2,736.0 | 360.5 | 7.59× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,400.0 | 840.0 | 7.62× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,050.0 | 400.0 | 7.62× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 64,660.0 | 8,440.0 | 7.66× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 65,520.0 | 8,515.0 | 7.69× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,730.0 | 7,750.0 | 7.71× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 322,790.0 | 41,870.0 | 7.71× faster |
| mean method: out | 512 × 4 × 3, float64 | 64,855.0 | 8,405.0 | 7.72× faster |
| inner | 3 elements | 1,002.5 | 129.5 | 7.74× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 57,560.0 | 7,435.0 | 7.74× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,650.0 | 600.0 | 7.75× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,430.0 | 7,905.0 | 7.77× faster |
| zeros like | 1,024 elements | 1,476.1 | 189.8 | 7.78× faster |
| Output reuse: sum | 8 × 3, float64 | 2,040.0 | 260.0 | 7.85× faster |
| ones | 1,024 elements | 1,406.2 | 178.6 | 7.87× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,690.0 | 7,825.0 | 7.88× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,130.0 | 270.0 | 7.89× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,240.0 | 410.0 | 7.90× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 61,910.0 | 7,805.0 | 7.93× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,630.0 | 960.0 | 7.95× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,830.0 | 230.0 | 7.96× faster |
| Output reuse: prod | 8 × 3, float64 | 1,990.0 | 250.0 | 7.96× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,865.0 | 7,520.0 | 7.96× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 61,630.0 | 7,730.0 | 7.97× faster |
| ones like | 1,024 elements | 1,899.5 | 238.0 | 7.98× faster |
| mean function: out | 512 × 4 × 3, float64 | 62,735.0 | 7,800.0 | 8.04× faster |
| round | 3 elements | 1,133.6 | 139.9 | 8.10× faster |
| cumsum | 3 elements | 1,491.0 | 183.5 | 8.13× faster |
| mean function: out | 8 × 4 × 3, float64 | 6,475.0 | 790.0 | 8.20× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 14,800.0 | 1,800.0 | 8.22× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,885.0 | 710.0 | 8.29× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,750.0 | 210.0 | 8.33× faster |
| ones | 3 elements | 1,050.6 | 125.7 | 8.36× faster |
| isneginf | 3 elements | 1,442.5 | 171.5 | 8.41× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,855.0 | 220.0 | 8.43× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,915.0 | 6,915.0 | 8.52× faster |
| indices | 2 × 2 | 2,941.5 | 342.0 | 8.60× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,750.0 | 200.0 | 8.75× faster |
| random.uniform | 3 elements | 2,137.5 | 243.5 | 8.78× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 6,430.0 | 730.0 | 8.81× faster |
| mean | 1,024 elements | 3,216.5 | 357.5 | 9.00× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,500.0 | 500.0 | 9.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 57,760.0 | 6,415.0 | 9.00× faster |
| outer | 3 elements | 2,217.0 | 244.0 | 9.09× faster |
| ptp | 3 elements | 2,245.0 | 247.0 | 9.09× faster |
| interp.periodic | 3 elements | 11,009.0 | 1,209.5 | 9.10× faster |
| hstack | 3 elements | 1,779.2 | 195.2 | 9.11× faster |
| 3D vector dot product | pre-existing rows | 763.2 | 83.7 | 9.12× faster |
| diagflat | 32 elements | 5,090.0 | 556.5 | 9.15× faster |
| any | 3 elements | 1,903.5 | 207.0 | 9.20× faster |
| dot | 3 elements | 771.8 | 83.9 | 9.20× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 6,090.0 | 660.0 | 9.23× faster |
| sum method: out | 512 × 4 × 3, float64 | 56,710.0 | 6,125.0 | 9.26× faster |
| Output reuse: all | 8 × 3, float64 | 2,140.0 | 230.0 | 9.30× faster |
| 2D vector dot product | pre-existing rows | 766.7 | 82.4 | 9.30× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 58,590.0 | 6,275.0 | 9.34× faster |
| clip | 3 elements | 2,214.6 | 237.0 | 9.34× faster |
| zeros like | 3 elements | 1,196.5 | 126.9 | 9.43× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,700.0 | 180.0 | 9.44× faster |
| Output reuse: any | 8 × 3, float64 | 2,220.0 | 235.0 | 9.45× faster |
| linspace | 1,024 elements | 7,575.2 | 790.0 | 9.59× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 300.0 | 9.67× faster |
| Output reuse: all | 512 × 3, float64 | 9,730.0 | 1,005.0 | 9.68× faster |
| tile | 1,024 elements | 3,530.5 | 362.0 | 9.75× faster |
| unique: return index | 8 elements | 5,910.0 | 600.0 | 9.85× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 300.0 | 10.00× faster |
| amin | 3 elements | 1,352.1 | 134.9 | 10.02× faster |
| linspace: dtype=int64 | 8 samples | 7,060.0 | 700.0 | 10.09× faster |
| amax | 3 elements | 1,376.0 | 136.4 | 10.09× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,400.0 | 1,700.0 | 10.24× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 19,600.0 | 1,910.0 | 10.26× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,370.0 | 230.0 | 10.30× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 300.0 | 10.33× faster |
| cumprod | 3 elements | 1,499.5 | 145.1 | 10.33× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 19,855.0 | 1,890.0 | 10.51× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 22,415.0 | 2,130.0 | 10.52× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 25,850.0 | 2,400.0 | 10.77× faster |
| diagflat | 3 elements | 4,646.5 | 427.5 | 10.87× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,340.0 | 215.0 | 10.88× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,380.0 | 310.0 | 10.90× faster |
| linspace: dtype=float64 | 8 samples | 6,285.0 | 570.0 | 11.03× faster |
| sum | 3 elements | 1,447.0 | 131.0 | 11.05× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,700.0 | 1,600.0 | 11.06× faster |
| unique with inverse indices | 512 elements, float64, reversed | 27,700.0 | 2,500.0 | 11.08× faster |
| 3D vector squared length | pre-existing rows | 829.1 | 72.9 | 11.37× faster |
| isposinf | 3 elements | 1,956.0 | 171.0 | 11.44× faster |
| squared length | 3 elements | 836.3 | 72.6 | 11.52× faster |
| unique: axis=0, return counts | 512 × 2 | 232,620.0 | 19,850.0 | 11.72× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,580.0 | 390.0 | 11.74× faster |
| 2D vector squared length | pre-existing rows | 846.5 | 72.0 | 11.76× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 18,995.0 | 1,610.0 | 11.80× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,865.0 | 405.0 | 12.01× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,400.0 | 280.0 | 12.14× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,820.0 | 230.0 | 12.26× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 17,450.0 | 1,400.0 | 12.46× faster |
| linspace: dtype=bool | 8 samples | 6,750.0 | 540.0 | 12.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,800.0 | 300.0 | 12.67× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 17,900.0 | 1,400.0 | 12.79× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,100.0 | 1,100.0 | 12.82× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,150.0 | 1,100.0 | 12.86× faster |
| unique: axis=0, return index | 512 × 2 | 256,915.0 | 19,845.0 | 12.95× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,250.0 | 1,100.0 | 12.95× faster |
| linspace: endpoint=False | 8 samples | 5,100.0 | 390.0 | 13.08× faster |
| nansum | 3 elements, finite/NaN | 4,259.5 | 322.5 | 13.21× faster |
| linspace: retstep=True | 8 samples | 5,700.0 | 420.0 | 13.57× faster |
| mean | 3 elements | 2,721.0 | 200.0 | 13.61× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 280,820.0 | 20,590.0 | 13.64× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,350.0 | 1,100.0 | 13.95× faster |
| unravel index | 1,024 elements | 15,342.0 | 1,093.0 | 14.04× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,200.0 | 1,000.0 | 14.20× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,700.0 | 400.0 | 14.25× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,700.0 | 1,100.0 | 14.27× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,770.0 | 260.0 | 14.50× faster |
| distance | 3 elements | 2,149.0 | 143.7 | 14.95× faster |
| tile | 3 elements | 2,993.0 | 198.0 | 15.12× faster |
| all | 3 elements | 2,125.0 | 138.2 | 15.38× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 15,400.0 | 1,000.0 | 15.40× faster |
| 3D vector squared distance | pre-existing rows | 1,484.6 | 96.3 | 15.42× faster |
| linalg.norm | 3 elements | 1,477.4 | 95.8 | 15.42× faster |
| 3D vector distance | pre-existing rows | 2,182.1 | 140.9 | 15.49× faster |
| any | 1,024 elements | 3,373.0 | 215.5 | 15.65× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,800.0 | 1,000.0 | 15.80× faster |
| 2D vector distance | pre-existing rows | 2,194.7 | 138.3 | 15.87× faster |
| roll | 1,024 elements | 8,770.5 | 551.5 | 15.90× faster |
| 3D vector length (norm) | pre-existing rows | 1,495.6 | 93.2 | 16.05× faster |
| Output reuse: var | 8 × 3, float64 | 10,875.0 | 670.0 | 16.23× faster |
| determinant | 3 × 3 | 2,947.3 | 181.3 | 16.26× faster |
| squared distance | 3 elements | 1,470.1 | 89.6 | 16.41× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,200.0 | 195.0 | 16.41× faster |
| 2D vector length (norm) | pre-existing rows | 1,507.8 | 91.6 | 16.46× faster |
| argwhere | 3 elements | 2,601.3 | 155.5 | 16.73× faster |
| linspace: array endpoints, axis=1 | 8 samples | 17,335.0 | 1,030.0 | 16.83× faster |
| 2D vector squared distance | pre-existing rows | 1,457.0 | 86.5 | 16.84× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,800.0 | 800.0 | 17.25× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,800.0 | 800.0 | 17.25× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,000.0 | 800.0 | 17.50× faster |
| Output reuse: any | 512 × 3, float64 | 9,320.0 | 530.0 | 17.58× faster |
| random.randint | 3 elements | 5,075.0 | 287.0 | 17.68× faster |
| linalg.det | 3 × 3 | 2,998.6 | 168.2 | 17.83× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,500.0 | 750.0 | 18.00× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,550.0 | 250.0 | 18.20× faster |
| Output reuse: mean | 8 × 3, float64 | 4,750.0 | 260.0 | 18.27× faster |
| Output reuse: std | 8 × 3, float64 | 11,790.0 | 640.0 | 18.42× faster |
| nanmin | 3 elements, finite/NaN | 2,978.5 | 161.5 | 18.44× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,905.0 | 210.0 | 18.60× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,600.0 | 300.0 | 18.67× faster |
| nanmax | 3 elements, finite/NaN | 2,919.5 | 155.0 | 18.84× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,150.0 | 800.0 | 18.94× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,400.0 | 800.0 | 19.25× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,550.0 | 800.0 | 19.44× faster |
| roll | 3 elements | 7,978.0 | 401.5 | 19.87× faster |
| unique: return counts | 8 elements | 10,805.0 | 540.0 | 20.01× faster |
| normalize | 3 elements | 2,727.3 | 135.6 | 20.11× faster |
| 3D vector normalization | pre-existing rows | 2,533.2 | 125.7 | 20.15× faster |
| 2D vector normalization | pre-existing rows | 2,567.9 | 123.4 | 20.81× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,600.0 | 700.0 | 20.86× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,600.0 | 600.0 | 21.00× faster |
| linspace | 3 elements | 6,072.7 | 282.5 | 21.50× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 13,100.0 | 600.0 | 21.83× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 13,300.0 | 600.0 | 22.17× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,800.0 | 260.0 | 22.31× faster |
| unique with inverse indices | 8 elements, int64, reversed | 13,600.0 | 600.0 | 22.67× faster |
| Arguments: unique equal nan | 8 elements | 10,440.0 | 450.0 | 23.20× faster |
| unique: return index, return counts, return inverse | 8 elements | 20,505.0 | 880.0 | 23.30× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,330.0 | 480.0 | 23.60× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,400.0 | 600.0 | 24.00× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,750.0 | 600.0 | 24.58× faster |
| Arguments: unique options | 8 elements | 19,615.0 | 790.0 | 24.83× faster |
| Arguments: var correction | 8 × 3, float64 | 11,085.0 | 440.0 | 25.19× faster |
| Array protocol: contains | 3 int64 elements | 1,767.0 | 69.9 | 25.28× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,700.0 | 500.0 | 25.40× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,680.0 | 455.0 | 25.67× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 13,200.0 | 500.0 | 26.40× faster |
| Arguments: var dtype | 8 × 3, float64 | 11,140.0 | 410.0 | 27.17× faster |
| Arguments: std correction | 8 × 3, float64 | 11,765.0 | 420.0 | 28.01× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,805.0 | 400.0 | 29.51× faster |
| unique | 3 elements | 8,100.0 | 265.3 | 30.53× faster |
| std | 3 elements | 10,569.0 | 287.5 | 36.76× faster |
| isclose | 3 elements | 15,535.5 | 415.5 | 37.39× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 44,490.0 | 940.0 | 47.33× faster |
| unique: axis=0, return index | 8 × 2 | 35,510.0 | 640.0 | 55.48× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 53,615.0 | 920.0 | 58.28× faster |
| unique: axis=0, return counts | 8 × 2 | 42,420.0 | 665.0 | 63.79× faster |
| allclose | 3 elements | 17,519.5 | 268.5 | 65.25× faster |
| 3D vector cross product | pre-existing rows | 18,458.0 | 138.9 | 132.89× faster |
| cross | 3 elements | 18,889.0 | 140.2 | 134.73× faster |
| Array protocol: repr | 3 int64 elements | 22,185.0 | 104.6 | 212.09× faster |
| coplanar | 4 points | 23,951.0 | 71.5 | 334.98× faster |
| coplanar | 1,024 points | 1,579,740.5 | 2,093.0 | 754.77× faster |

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
