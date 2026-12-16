# nvarray common-path full benchmark (amd64, windows)

**2026-12-15 19:39 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1893/1997**
Median nvarray vs NumPy: **2.62× faster** · Average nvarray vs NumPy: **4.65× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: floor **NumPy wins** | 512 × 3, float64 | 845.0 | 3,670.0 | 4.34× slower |
| argmin **NumPy wins** | 1,024 elements | 1,365.0 | 4,920.0 | 3.60× slower |
| Output reuse: ceil **NumPy wins** | 512 × 3, float64 | 840.0 | 2,920.0 | 3.48× slower |
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 850.0 | 2,920.0 | 3.44× slower |
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 870.0 | 2,970.0 | 3.41× slower |
| floor **NumPy wins** | 1,024 elements | 745.8 | 2,122.9 | 2.85× slower |
| maximum **NumPy wins** | 1,024 elements | 1,067.5 | 2,910.3 | 2.73× slower |
| minimum **NumPy wins** | 1,024 elements | 973.8 | 2,651.6 | 2.72× slower |
| argmax **NumPy wins** | 1,024 elements | 1,331.0 | 3,527.0 | 2.65× slower |
| fmax **NumPy wins** | 1,024 elements | 987.0 | 2,591.5 | 2.63× slower |
| trunc **NumPy wins** | 1,024 elements | 729.0 | 1,818.0 | 2.49× slower |
| ceil **NumPy wins** | 1,024 elements | 849.3 | 2,036.1 | 2.40× slower |
| fmin **NumPy wins** | 1,024 elements | 1,119.5 | 2,618.5 | 2.34× slower |
| fmin.different **NumPy wins** | 1,024 elements | 1,157.0 | 2,508.5 | 2.17× slower |
| rint **NumPy wins** | 1,024 elements | 879.0 | 1,808.0 | 2.06× slower |
| 2D function addition with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 2,100.0 | 4,100.0 | 1.95× slower |
| 2D operator addition with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 2,250.0 | 4,000.0 | 1.78× slower |
| Output reuse: log10 **NumPy wins** | 512 × 3, float64 | 8,280.0 | 14,155.0 | 1.71× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 1,410.0 | 2,370.0 | 1.68× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 1,410.0 | 2,320.0 | 1.65× slower |
| Output reuse: round **NumPy wins** | 512 × 3, float64 | 1,660.0 | 2,720.0 | 1.64× slower |
| Output reuse: sqrt **NumPy wins** | 512 × 3, float64 | 1,610.0 | 2,420.0 | 1.50× slower |
| 2D function less-than with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 2,200.0 | 3,300.0 | 1.50× slower |
| searchsorted **NumPy wins** | 1,024 elements | 16,038.0 | 23,764.5 | 1.48× slower |
| Array method: max **NumPy wins** | 1,024 elements | 945.5 | 1,373.2 | 1.45× slower |
| Array method: min **NumPy wins** | 1,024 elements | 954.8 | 1,366.9 | 1.43× slower |
| Output reuse: minimum **NumPy wins** | 512 × 3, float64 | 1,470.0 | 2,060.0 | 1.40× slower |
| Output reuse: maximum **NumPy wins** | 512 × 3, float64 | 1,470.0 | 2,050.0 | 1.39× slower |
| 2D operator less-than with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 2,300.0 | 3,200.0 | 1.39× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 3,089.9 | 4,273.2 | 1.38× slower |
| logical xor **NumPy wins** | 1,024 elements | 2,314.2 | 3,179.9 | 1.37× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,350.0 | 1,820.0 | 1.35× slower |
| logical and **NumPy wins** | 1,024 elements | 1,578.5 | 2,101.2 | 1.33× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 3,422.9 | 4,522.5 | 1.32× slower |
| Output reuse: fmax **NumPy wins** | 512 × 3, float64 | 1,530.0 | 2,010.0 | 1.31× slower |
| Output reuse: signbit **NumPy wins** | 512 × 3, float64 | 670.0 | 870.0 | 1.30× slower |
| Output reuse: fmin **NumPy wins** | 512 × 3, float64 | 1,520.0 | 1,960.0 | 1.29× slower |
| Output reuse: clip **NumPy wins** | 512 × 3, float64 | 2,960.0 | 3,810.0 | 1.29× slower |
| Output reuse: sign **NumPy wins** | 512 × 3, float64 | 1,500.0 | 1,920.0 | 1.28× slower |
| isnan **NumPy wins** | 1,024 elements | 923.5 | 1,160.5 | 1.26× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 21,400.0 | 26,400.0 | 1.23× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,200.0 | 6,400.0 | 1.23× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,000.0 | 6,150.0 | 1.23× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 21,400.0 | 26,300.0 | 1.23× slower |
| equal **NumPy wins** | 1,024 elements | 722.3 | 884.7 | 1.22× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 21,500.0 | 26,300.0 | 1.22× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,600.0 | 5,600.0 | 1.22× slower |
| Arguments: round decimals **NumPy wins** | 512 × 3, float64 | 4,155.0 | 5,055.0 | 1.22× slower |
| sqrt **NumPy wins** | 1,024 elements | 1,175.2 | 1,423.1 | 1.21× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 21,900.0 | 26,400.0 | 1.21× slower |
| not equal **NumPy wins** | 1,024 elements | 724.7 | 867.7 | 1.20× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,850.0 | 7,000.0 | 1.20× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,500.0 | 6,400.0 | 1.16× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,400.0 | 5,100.0 | 1.16× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 20,800.0 | 24,100.0 | 1.16× slower |
| integer remainder **NumPy wins** | 1,024 elements, int64 | 8,018.1 | 9,239.7 | 1.15× slower |
| in-place mod **NumPy wins** | 1,024 elements | 8,100.0 | 9,300.0 | 1.15× slower |
| integer mod **NumPy wins** | 1,024 elements, int64 | 8,089.6 | 9,228.9 | 1.14× slower |
| integer operator.remainder **NumPy wins** | 1,024 elements, int64 | 8,092.4 | 9,211.9 | 1.14× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,500.0 | 5,100.0 | 1.13× slower |
| Arguments: clip bounds **NumPy wins** | 512 × 3, float64 | 2,855.0 | 3,180.0 | 1.11× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 21,550.0 | 24,000.0 | 1.11× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,950.0 | 5,500.0 | 1.11× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 21,400.0 | 23,750.0 | 1.11× slower |
| 2D exp finite-domain **NumPy wins** | 48 × 64, float64, reversed | 14,250.0 | 15,400.0 | 1.08× slower |
| Output reuse: sin **NumPy wins** | 512 × 3, float64 | 4,980.0 | 5,370.0 | 1.08× slower |
| Output reuse: arcsinh **NumPy wins** | 512 × 3, float64 | 27,830.0 | 29,895.0 | 1.07× slower |
| Array method: tolist **NumPy wins** | 3 elements | 140.5 | 150.9 | 1.07× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 3,550.0 | 3,800.0 | 1.07× slower |
| logical or **NumPy wins** | 1,024 elements | 1,652.0 | 1,767.8 | 1.07× slower |
| Output reuse: arcsin **NumPy wins** | 512 × 3, float64 | 9,725.0 | 10,310.0 | 1.06× slower |
| sqrt out **NumPy wins** | 512 elements | 820.0 | 865.0 | 1.05× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 53,950.0 | 56,900.0 | 1.05× slower |
| Output reuse: log2 **NumPy wins** | 512 × 3, float64 | 13,310.0 | 13,980.0 | 1.05× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 22,300.0 | 23,400.0 | 1.05× slower |
| 2D axis 1 sum **NumPy wins** | 48 × 64 source, float64, reversed | 4,100.0 | 4,300.0 | 1.05× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,200.0 | 6,500.0 | 1.05× slower |
| Output reuse: log1p **NumPy wins** | 512 × 3, float64 | 10,340.0 | 10,820.0 | 1.05× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 21,520.0 | 22,465.0 | 1.04× slower |
| Arguments: divmod partial out **NumPy wins** | 512 × 3, float64 | 18,320.0 | 19,095.0 | 1.04× slower |
| log1p **NumPy wins** | 1,024 elements | 7,692.0 | 8,016.0 | 1.04× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, reversed | 54,700.0 | 56,950.0 | 1.04× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,500.0 | 5,700.0 | 1.04× slower |
| Output reuse: sinh **NumPy wins** | 512 × 3, float64 | 12,490.0 | 12,940.0 | 1.04× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,300.0 | 4,450.0 | 1.03× slower |
| Output reuse: exp **NumPy wins** | 512 × 3, float64 | 7,970.0 | 8,240.0 | 1.03× slower |
| Output reuse: power **NumPy wins** | 512 × 3, float64 | 27,460.0 | 28,030.0 | 1.02× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,100.0 | 5,200.0 | 1.02× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 12,400.0 | 12,600.0 | 1.02× slower |
| Array method: tobytes **NumPy wins** | 1,024 elements | 254.9 | 259.0 | 1.02× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,900.0 | 7,000.0 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 89.0 | 90.0 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 89.5 | 90.5 | 1.01× slower |
| operator.divmod **NumPy wins** | 1,024 elements | 9,820.9 | 9,928.0 | 1.01× slower |
| Output reuse: not equal **NumPy wins** | 512 × 3, float64 | 950.0 | 960.0 | 1.01× slower |
| 2D expm1 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 15,900.0 | 16,000.0 | 1.01× slower |
| Output reuse: arctan **NumPy wins** | 512 × 3, float64 | 8,035.0 | 8,060.0 | 1.00× slower |
| Output reuse: expm1 **NumPy wins** | 512 × 3, float64 | 9,490.0 | 9,515.0 | 1.00× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 55.7 | 55.8 | 1.00× slower |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,400.0 | 6,400.0 | same speed |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,300.0 | 5,300.0 | same speed |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.0 | 6,600.0 | same speed |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,700.0 | 12,700.0 | same speed |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 20,300.0 | 20,300.0 | same speed |
| Output reuse: log | 512 × 3, float64 | 7,950.0 | 7,920.0 | 1.00× faster |
| asarray | 3 elements | 93.0 | 92.5 | 1.01× faster |
| asarray | 1,024 elements | 92.5 | 92.0 | 1.01× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 19,950.0 | 19,840.0 | 1.01× faster |
| Array protocol: len | 1,024 int64 elements | 53.4 | 53.1 | 1.01× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 73,680.0 | 72,955.0 | 1.01× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,700.0 | 18,500.0 | 1.01× faster |
| random.rand | 1,024 elements | 7,230.0 | 7,144.0 | 1.01× faster |
| sin out | 512 elements | 3,010.0 | 2,970.0 | 1.01× faster |
| Output reuse: tan | 512 × 3, float64 | 6,650.0 | 6,560.0 | 1.01× faster |
| arcsinh | 1,024 elements | 18,486.0 | 18,234.5 | 1.01× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 24,700.0 | 24,300.0 | 1.02× faster |
| Output reuse: hypot | 512 × 3, float64 | 7,585.0 | 7,450.0 | 1.02× faster |
| round | 1,024 elements | 1,692.7 | 1,657.6 | 1.02× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 28,600.0 | 28,000.0 | 1.02× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,400.0 | 9,200.0 | 1.02× faster |
| Array method: tobytes | 3 elements | 106.0 | 103.7 | 1.02× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 16,500.0 | 16,100.0 | 1.02× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 76,385.0 | 74,465.0 | 1.03× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,000.0 | 10,700.0 | 1.03× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 21,400.0 | 20,800.0 | 1.03× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 15,700.0 | 15,200.0 | 1.03× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,800.0 | 5,600.0 | 1.04× faster |
| pow | 1,024 elements | 17,910.0 | 17,291.0 | 1.04× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 25,100.0 | 24,200.0 | 1.04× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,800.0 | 18,100.0 | 1.04× faster |
| log2 | 1,024 elements | 9,689.5 | 9,309.5 | 1.04× faster |
| power | 1,024 elements | 17,979.0 | 17,244.0 | 1.04× faster |
| arcsin | 1,024 elements | 7,041.5 | 6,744.0 | 1.04× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,400.0 | 9,000.0 | 1.04× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,460.0 | 9,040.0 | 1.05× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,500.0 | 4,300.0 | 1.05× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 18,000.0 | 17,200.0 | 1.05× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,200.0 | 2,100.0 | 1.05× faster |
| around | 1,024 elements | 1,714.0 | 1,631.5 | 1.05× faster |
| Output reuse: equal | 512 × 3, float64 | 970.0 | 920.0 | 1.05× faster |
| sinh | 1,024 elements | 8,362.0 | 7,886.0 | 1.06× faster |
| log | 1,024 elements | 5,755.0 | 5,422.0 | 1.06× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 18,300.0 | 17,200.0 | 1.06× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,545.0 | 1,450.0 | 1.07× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,740.0 | 1,630.0 | 1.07× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,300.0 | 8,700.0 | 1.07× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 16,250.0 | 15,200.0 | 1.07× faster |
| exp | 1,024 elements | 5,883.5 | 5,503.0 | 1.07× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 18,400.0 | 17,200.0 | 1.07× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| arctan2 | 1,024 elements | 13,866.0 | 12,908.0 | 1.07× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,580.0 | 3,330.0 | 1.08× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 18,500.0 | 17,200.0 | 1.08× faster |
| vecdot | 1,024 elements | 1,128.5 | 1,049.0 | 1.08× faster |
| right shift | 1,024 elements | 2,024.7 | 1,880.5 | 1.08× faster |
| Output reuse: less | 512 × 3, float64 | 960.0 | 890.0 | 1.08× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,400.0 | 8,700.0 | 1.08× faster |
| Output reuse: cos | 512 × 3, float64 | 4,675.0 | 4,325.0 | 1.08× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 27,650.0 | 25,500.0 | 1.08× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,450.0 | 4,100.0 | 1.09× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,900.0 | 4,500.0 | 1.09× faster |
| arccos | 1,024 elements | 6,705.2 | 6,154.9 | 1.09× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 18,200.0 | 16,700.0 | 1.09× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,200.0 | 16,700.0 | 1.09× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,600.0 | 3,300.0 | 1.09× faster |
| tan | 1,024 elements | 6,381.6 | 5,830.8 | 1.09× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 89,418.0 | 81,610.5 | 1.10× faster |
| Output reuse: floor divide | 512 × 3, float64 | 24,160.0 | 22,050.0 | 1.10× faster |
| divmod | 1,024 elements | 14,445.5 | 13,170.5 | 1.10× faster |
| expm1 | 1,024 elements | 6,688.5 | 6,090.5 | 1.10× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,900.0 | 9,000.0 | 1.10× faster |
| cos | 1,024 elements | 4,095.8 | 3,713.9 | 1.10× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 84,310.0 | 76,325.0 | 1.10× faster |
| Array protocol: reversed | 3 int64 elements | 342.5 | 308.7 | 1.11× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,000.0 | 14,400.0 | 1.11× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,000.0 | 3,600.0 | 1.11× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 85,925.0 | 77,290.0 | 1.11× faster |
| hypot | 1,024 elements | 5,323.3 | 4,781.5 | 1.11× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,100.0 | 18,800.0 | 1.12× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 9,900.0 | 8,800.0 | 1.12× faster |
| logical not | 1,024 elements | 1,226.8 | 1,090.2 | 1.13× faster |
| Array method: tolist | 1,024 elements | 18,310.0 | 16,257.0 | 1.13× faster |
| divide | 1,024 elements | 1,013.9 | 899.4 | 1.13× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,800.0 | 4,250.0 | 1.13× faster |
| ptp | 1,024 elements | 3,022.5 | 2,676.0 | 1.13× faster |
| less | 1,024 elements | 737.1 | 652.2 | 1.13× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,700.0 | 18,300.0 | 1.13× faster |
| around.decimals | 1,024 elements | 4,425.0 | 3,907.0 | 1.13× faster |
| integer divmod | 1,024 elements, int64 | 9,174.8 | 8,079.1 | 1.14× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 20,900.0 | 18,400.0 | 1.14× faster |
| integer equal | 1,024 elements, int64 | 769.2 | 675.3 | 1.14× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 21,100.0 | 18,500.0 | 1.14× faster |
| Array method: transpose | 1,024 elements | 377.5 | 330.5 | 1.14× faster |
| greater | 1,024 elements | 753.6 | 659.5 | 1.14× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,700.0 | 4,100.0 | 1.15× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 82,341.5 | 71,065.5 | 1.16× faster |
| isfinite | 1,024 elements | 1,000.5 | 857.5 | 1.17× faster |
| integer not equal | 1,024 elements, int64 | 786.3 | 673.7 | 1.17× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 21,600.0 | 18,500.0 | 1.17× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 8,100.0 | 1.17× faster |
| floor divide | 1,024 elements | 14,998.5 | 12,728.0 | 1.18× faster |
| log10 | 1,024 elements | 6,777.0 | 5,747.5 | 1.18× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 1,100.0 | 1.18× faster |
| copysign | 1,024 elements | 3,003.0 | 2,540.0 | 1.18× faster |
| left shift | 1,024 elements | 1,628.2 | 1,370.7 | 1.19× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,300.0 | 17,900.0 | 1.19× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 21,500.0 | 18,050.0 | 1.19× faster |
| integer greater | 1,024 elements, int64 | 803.5 | 674.1 | 1.19× faster |
| Output reuse: greater | 512 × 3, float64 | 960.0 | 805.0 | 1.19× faster |
| integer less | 1,024 elements, int64 | 804.7 | 673.2 | 1.20× faster |
| operator.right shift | 1,024 elements | 2,188.1 | 1,828.6 | 1.20× faster |
| Array method: tolist.rows | 3 × 3 float64 | 232.0 | 193.0 | 1.20× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 56,932.0 | 47,353.0 | 1.20× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,150.0 | 18,350.0 | 1.21× faster |
| vector norm: ord=3, axis=0 | 512 elements | 18,705.0 | 15,475.0 | 1.21× faster |
| amax | 1,024 elements | 1,592.0 | 1,313.0 | 1.21× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 3,700.0 | 1.22× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 3,700.0 | 1.22× faster |
| integer operator.greater equal | 1,024 elements, int64 | 895.0 | 734.6 | 1.22× faster |
| sign | 1,024 elements | 1,572.3 | 1,287.7 | 1.22× faster |
| integer less equal | 1,024 elements, int64 | 821.2 | 672.5 | 1.22× faster |
| sin | 1,024 elements | 4,290.1 | 3,510.6 | 1.22× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| integer greater equal | 1,024 elements, int64 | 821.7 | 669.9 | 1.23× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,900.0 | 4,800.0 | 1.23× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,900.0 | 4,800.0 | 1.23× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| greater equal | 1,024 elements | 731.5 | 594.0 | 1.23× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 830.0 | 670.0 | 1.24× faster |
| interp | 1,024 elements | 8,045.0 | 6,492.0 | 1.24× faster |
| amin | 1,024 elements | 1,620.6 | 1,306.1 | 1.24× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 73,624.5 | 59,266.0 | 1.24× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 3,300.0 | 1.24× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,305.0 | 2,660.0 | 1.24× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,600.0 | 3,700.0 | 1.24× faster |
| Output reuse: less equal | 512 × 3, float64 | 945.0 | 760.0 | 1.24× faster |
| Array method: transpose | 3 elements | 276.5 | 221.5 | 1.25× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,250.0 | 1,000.0 | 1.25× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,500.0 | 4,400.0 | 1.25× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,200.0 | 5,750.0 | 1.25× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,400.0 | 5,100.0 | 1.25× faster |
| arctan | 1,024 elements | 5,809.5 | 4,627.5 | 1.26× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,400.0 | 3,500.0 | 1.26× faster |
| operator.left shift | 1,024 elements | 1,794.5 | 1,426.1 | 1.26× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 13,180.0 | 10,460.0 | 1.26× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,700.0 | 4,500.0 | 1.27× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 25,900.0 | 20,400.0 | 1.27× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,700.0 | 3,700.0 | 1.27× faster |
| less equal | 1,024 elements | 746.5 | 582.6 | 1.28× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,650.0 | 7,500.0 | 1.29× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 25,100.0 | 19,500.0 | 1.29× faster |
| Output reuse: greater equal | 512 × 3, float64 | 940.0 | 730.0 | 1.29× faster |
| Output reuse: isnan | 512 × 3, float64 | 670.0 | 520.0 | 1.29× faster |
| clip | 1,024 elements | 3,030.9 | 2,352.2 | 1.29× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,550.0 | 17,500.0 | 1.29× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,000.0 | 3,100.0 | 1.29× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,750.0 | 7,550.0 | 1.29× faster |
| random.uniform | 1,024 elements | 9,359.0 | 7,232.0 | 1.29× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 3,400.0 | 1.29× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,800.0 | 3,700.0 | 1.30× faster |
| integer operator.not equal | 1,024 elements, int64 | 835.2 | 642.3 | 1.30× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,300.0 | 3,300.0 | 1.30× faster |
| true divide | 1,024 elements | 1,261.1 | 967.6 | 1.30× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,550.0 | 16,500.0 | 1.31× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,400.0 | 4,900.0 | 1.31× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,415.0 | 4,880.0 | 1.31× faster |
| float64 | scalar 1,024 | 146.0 | 111.0 | 1.32× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 176.5 | 134.0 | 1.32× faster |
| Output reuse: sinh | 8 × 3, float64 | 580.0 | 440.0 | 1.32× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,500.0 | 7,200.0 | 1.32× faster |
| integer operator.equal | 1,024 elements, int64 | 855.1 | 647.0 | 1.32× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,500.0 | 17,000.0 | 1.32× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,700.0 | 4,300.0 | 1.33× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 25,200.0 | 19,000.0 | 1.33× faster |
| bincount | 1,024 elements | 1,665.0 | 1,254.0 | 1.33× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 26,300.0 | 19,800.0 | 1.33× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,000.0 | 4,500.0 | 1.33× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,800.0 | 2,100.0 | 1.33× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 5,600.0 | 4,200.0 | 1.33× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,300.0 | 16,700.0 | 1.34× faster |
| integer operator.less | 1,024 elements, int64 | 1,048.5 | 784.6 | 1.34× faster |
| Output reuse: log1p | 8 × 3, float64 | 550.0 | 410.0 | 1.34× faster |
| isinf | 1,024 elements | 995.0 | 741.0 | 1.34× faster |
| Output reuse: log2 | 8 × 3, float64 | 600.0 | 445.0 | 1.35× faster |
| Output reuse: exp | 8 × 3, float64 | 500.0 | 370.0 | 1.35× faster |
| Output reuse: argmin | 512 × 3, float64 | 6,140.0 | 4,540.0 | 1.35× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,530.0 | 1,130.0 | 1.35× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,450.0 | 7,700.0 | 1.36× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,660.0 | 1,960.0 | 1.36× faster |
| round.decimals | 1,024 elements | 5,056.5 | 3,716.0 | 1.36× faster |
| Array method: reshape | 1,024 elements | 224.6 | 165.0 | 1.36× faster |
| Output reuse: arcsin | 8 × 3, float64 | 560.0 | 410.0 | 1.37× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,700.0 | 2,700.0 | 1.37× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,400.0 | 3,200.0 | 1.38× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| Output reuse: log | 8 × 3, float64 | 510.0 | 370.0 | 1.38× faster |
| fmin | 3 elements | 516.0 | 373.5 | 1.38× faster |
| integer operator.greater | 1,024 elements, int64 | 895.6 | 645.5 | 1.39× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 33,555.0 | 24,110.0 | 1.39× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 10,100.0 | 7,250.0 | 1.39× faster |
| integer operator.less equal | 1,024 elements, int64 | 986.7 | 706.1 | 1.40× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,100.0 | 7,200.0 | 1.40× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,600.0 | 4,700.0 | 1.40× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,500.0 | 7,450.0 | 1.41× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,600.0 | 6,800.0 | 1.41× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,800.0 | 4,100.0 | 1.41× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,800.0 | 4,100.0 | 1.41× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,420.0 | 1,000.0 | 1.42× faster |
| Output reuse: expm1 | 8 × 3, float64 | 540.0 | 380.0 | 1.42× faster |
| float64 | scalar 3 | 146.5 | 103.0 | 1.42× faster |
| Output reuse: isfinite | 512 × 3, float64 | 740.0 | 520.0 | 1.42× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,700.0 | 3,300.0 | 1.42× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,700.0 | 3,300.0 | 1.42× faster |
| count nonzero | 1,024 elements | 1,136.0 | 797.5 | 1.42× faster |
| Output reuse: log10 | 8 × 3, float64 | 530.0 | 370.0 | 1.43× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,600.0 | 3,900.0 | 1.44× faster |
| integer negative | 1,024 elements, int64 | 679.3 | 472.8 | 1.44× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,600.0 | 3,200.0 | 1.44× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 21,300.0 | 14,800.0 | 1.44× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 21,300.0 | 14,800.0 | 1.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,600.0 | 2,500.0 | 1.44× faster |
| Arguments: fromiter count | 512 Python integers | 8,630.0 | 5,985.0 | 1.44× faster |
| Output reuse: copysign | 512 × 3, float64 | 3,740.0 | 2,590.0 | 1.44× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 3,900.0 | 2,700.0 | 1.44× faster |
| Output reuse: arctan | 8 × 3, float64 | 520.0 | 360.0 | 1.44× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,375.0 | 4,405.0 | 1.45× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,500.0 | 3,800.0 | 1.45× faster |
| iterable | 3 elements | 121.0 | 83.5 | 1.45× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,800.0 | 4,000.0 | 1.45× faster |
| Output reuse: isinf | 512 × 3, float64 | 740.0 | 510.0 | 1.45× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 3,100.0 | 1.45× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,500.0 | 3,100.0 | 1.45× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,250.0 | 3,600.0 | 1.46× faster |
| operator.matmul | 1,024 elements | 1,106.0 | 758.0 | 1.46× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,700.0 | 3,900.0 | 1.46× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,850.0 | 4,680.0 | 1.46× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,500.0 | 3,750.0 | 1.47× faster |
| in-place floor divide | 1,024 elements | 2,200.0 | 1,500.0 | 1.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,500.0 | 1,700.0 | 1.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,500.0 | 1,700.0 | 1.47× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,650.0 | 1,800.0 | 1.47× faster |
| Output reuse: divide | 512 × 3, float64 | 1,490.0 | 1,010.0 | 1.48× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,670.0 | 1,130.0 | 1.48× faster |
| Arguments: bincount weights | 512 elements | 1,185.0 | 800.0 | 1.48× faster |
| iterable | 1,024 elements | 129.0 | 87.0 | 1.48× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,300.0 | 1,550.0 | 1.48× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,650.0 | 3,800.0 | 1.49× faster |
| vector norm: ord=2, axis=0 | 512 elements | 3,200.0 | 2,150.0 | 1.49× faster |
| pow | 3 elements | 481.1 | 323.1 | 1.49× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,100.0 | 12,150.0 | 1.49× faster |
| linspace: array endpoints, axis=1 | 512 samples | 30,200.0 | 20,240.0 | 1.49× faster |
| signbit | 1,024 elements | 918.5 | 615.0 | 1.49× faster |
| isscalar | 1,024 elements | 1,012.5 | 677.5 | 1.49× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,690.0 | 1,130.0 | 1.50× faster |
| random.randint | 1,024 elements | 12,414.5 | 8,297.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,600.0 | 2,400.0 | 1.50× faster |
| Output reuse: degrees | 8 × 3, float64 | 420.0 | 280.0 | 1.50× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,975.0 | 1,980.0 | 1.50× faster |
| integer floor divide | 1,024 elements, int64 | 8,012.7 | 5,330.7 | 1.50× faster |
| flip | 3 elements | 496.5 | 330.0 | 1.50× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 22,600.0 | 15,000.0 | 1.51× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,270.0 | 840.0 | 1.51× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,550.0 | 3,000.0 | 1.52× faster |
| Array method: reshape | 3 elements | 220.8 | 145.5 | 1.52× faster |
| fromiter | 1,024 elements | 18,259.0 | 12,028.0 | 1.52× faster |
| Output reuse: trunc | 8 × 3, float64 | 410.0 | 270.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 3,400.0 | 1.53× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 3,400.0 | 1.53× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 23,900.0 | 15,600.0 | 1.53× faster |
| power | 3 elements | 490.5 | 319.9 | 1.53× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 3,000.0 | 1.53× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 4,000.0 | 2,600.0 | 1.54× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,360.0 | 880.0 | 1.55× faster |
| random.seed | seed value | 1,469.5 | 950.5 | 1.55× faster |
| operator.floordiv | 1,024 elements | 8,211.7 | 5,310.8 | 1.55× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,300.0 | 840.0 | 1.55× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,800.0 | 3,100.0 | 1.55× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,500.0 | 2,900.0 | 1.55× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,890.0 | 1,860.0 | 1.55× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 450.0 | 1.56× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,700.0 | 4,300.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 6,000.0 | 3,850.0 | 1.56× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 3,400.0 | 1.56× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,900.0 | 2,500.0 | 1.56× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,900.0 | 2,500.0 | 1.56× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,000.0 | 3,200.0 | 1.56× faster |
| Array method: prod | 1,024 elements | 1,963.5 | 1,256.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 3,700.0 | 1.57× faster |
| integer minimum | 1,024 elements, int64 | 830.1 | 529.5 | 1.57× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,400.0 | 2,800.0 | 1.57× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,700.0 | 2,350.0 | 1.57× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,800.0 | 13,200.0 | 1.58× faster |
| integer maximum | 1,024 elements, int64 | 811.4 | 514.2 | 1.58× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,200.0 | 12,800.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 6,000.0 | 3,800.0 | 1.58× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 26,860.0 | 17,000.0 | 1.58× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,700.0 | 3,600.0 | 1.58× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 2,900.0 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,400.0 | 3,400.0 | 1.59× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,000.0 | 4,400.0 | 1.59× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 3,700.0 | 1.59× faster |
| bitwise and | 1,024 elements | 1,072.0 | 670.1 | 1.60× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 3,300.0 | 1.61× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 459.1 | 285.5 | 1.61× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,950.0 | 3,700.0 | 1.61× faster |
| remainder | 3 elements | 455.0 | 282.2 | 1.61× faster |
| Arguments: transpose axes | 512 × 3, float64 | 500.0 | 310.0 | 1.61× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,650.0 | 3,500.0 | 1.61× faster |
| Output reuse: logical not | 8 × 3, float64 | 420.0 | 260.0 | 1.62× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,800.0 | 4,200.0 | 1.62× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 28,400.0 | 17,500.0 | 1.62× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,850.0 | 3,600.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,200.0 | 3,200.0 | 1.62× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,195.0 | 3,805.0 | 1.63× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 28,600.0 | 17,550.0 | 1.63× faster |
| atleast 1d | 1,024 elements | 302.0 | 185.0 | 1.63× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,900.0 | 3,000.0 | 1.63× faster |
| Arguments: transpose axes | 8 × 3, float64 | 490.0 | 300.0 | 1.63× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 30,100.0 | 18,400.0 | 1.64× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,800.0 | 1,100.0 | 1.64× faster |
| flip | 1,024 elements | 510.0 | 311.0 | 1.64× faster |
| Arguments: empty like shape | 8 × 3, float64 | 410.0 | 250.0 | 1.64× faster |
| bitwise xor | 1,024 elements | 1,098.4 | 669.3 | 1.64× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 21,750.0 | 13,250.0 | 1.64× faster |
| mod | 3 elements | 499.5 | 304.2 | 1.64× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,250.0 | 760.0 | 1.64× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 30,450.0 | 18,500.0 | 1.65× faster |
| multiply | 3 elements | 448.8 | 272.5 | 1.65× faster |
| atleast 1d | 3 elements | 304.0 | 184.5 | 1.65× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 25,400.0 | 15,400.0 | 1.65× faster |
| arange | 1,024 elements | 818.2 | 496.0 | 1.65× faster |
| Array method: ravel | 3 elements | 153.2 | 92.8 | 1.65× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 26,250.0 | 15,900.0 | 1.65× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 3,200.0 | 1.66× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,300.0 | 3,200.0 | 1.66× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,300.0 | 3,200.0 | 1.66× faster |
| Output reuse: arccos | 8 × 3, float64 | 530.0 | 320.0 | 1.66× faster |
| subtract | 3 elements | 430.3 | 259.8 | 1.66× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,515.0 | 2,720.0 | 1.66× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,400.0 | 15,250.0 | 1.67× faster |
| in-place left shift | 1,024 elements | 1,500.0 | 900.0 | 1.67× faster |
| Output reuse: square | 512 × 3, float64 | 875.0 | 525.0 | 1.67× faster |
| Array method: ravel | 1,024 elements | 152.4 | 91.4 | 1.67× faster |
| nvarray | 3 elements | 193.7 | 116.0 | 1.67× faster |
| add | 3 elements | 426.7 | 254.8 | 1.67× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 25,300.0 | 15,100.0 | 1.68× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,700.0 | 3,400.0 | 1.68× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,200.0 | 3,100.0 | 1.68× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 2,800.0 | 1.68× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,400.0 | 12,700.0 | 1.69× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 3,200.0 | 1.69× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,700.0 | 13,450.0 | 1.69× faster |
| frombuffer.writable | 3 elements | 260.0 | 154.0 | 1.69× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,200.0 | 15,500.0 | 1.69× faster |
| Output reuse: power | 8 × 3, float64 | 1,100.0 | 650.0 | 1.69× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 560.0 | 330.0 | 1.70× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 4,100.0 | 2,400.0 | 1.71× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 20,000.0 | 11,700.0 | 1.71× faster |
| operator.xor | 1,024 elements | 1,133.1 | 659.9 | 1.72× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,500.0 | 3,200.0 | 1.72× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 22,700.0 | 13,200.0 | 1.72× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,520.2 | 2,627.5 | 1.72× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,950.0 | 3,450.0 | 1.72× faster |
| frombuffer.writable | 1,024 elements | 259.0 | 150.0 | 1.73× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 5,700.0 | 3,300.0 | 1.73× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,900.0 | 1,100.0 | 1.73× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,500.0 | 2,600.0 | 1.73× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 25,450.0 | 14,700.0 | 1.73× faster |
| subtract | 1,024 elements | 840.0 | 484.7 | 1.73× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,685.0 | 970.0 | 1.74× faster |
| frombuffer | 3 elements | 271.0 | 155.0 | 1.75× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| Output reuse: square | 8 × 3, float64 | 420.0 | 240.0 | 1.75× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,400.0 | 11,050.0 | 1.76× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,200.0 | 4,100.0 | 1.76× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,500.0 | 3,700.0 | 1.76× faster |
| Output reuse: tan | 8 × 3, float64 | 510.0 | 290.0 | 1.76× faster |
| frombuffer | 1,024 elements | 273.5 | 155.5 | 1.76× faster |
| integer operator.negative | 1,024 elements, int64 | 797.3 | 453.2 | 1.76× faster |
| unique | 1,024 elements | 13,961.0 | 7,923.0 | 1.76× faster |
| zeros | 1,024 elements | 334.5 | 189.7 | 1.76× faster |
| empty | 3 elements | 194.4 | 110.2 | 1.76× faster |
| Array protocol: pickle | 1,024 int64 elements | 8,774.8 | 4,965.7 | 1.77× faster |
| Output reuse: negative | 512 × 3, float64 | 760.0 | 430.0 | 1.77× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,600.0 | 2,600.0 | 1.77× faster |
| negative | 1,024 elements | 696.3 | 393.3 | 1.77× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,030.0 | 580.0 | 1.78× faster |
| zeros | 3 elements | 191.8 | 107.9 | 1.78× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 1,800.0 | 1.78× faster |
| where(condition): 1d | 8 elements | 480.0 | 270.0 | 1.78× faster |
| Output reuse: floor | 8 × 3, float64 | 410.0 | 230.0 | 1.78× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,650.0 | 12,700.0 | 1.78× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,730.0 | 970.0 | 1.78× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,650.0 | 11,000.0 | 1.79× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,900.0 | 3,300.0 | 1.79× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 6,800.0 | 3,800.0 | 1.79× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,750.0 | 12,700.0 | 1.79× faster |
| integer abs | 1,024 elements, int64 | 1,093.9 | 610.4 | 1.79× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,750.0 | 3,200.0 | 1.80× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 8,000.0 | 4,450.0 | 1.80× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,100.0 | 4,500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,500.0 | 2,500.0 | 1.80× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,250.0 | 1,800.0 | 1.81× faster |
| integer absolute | 1,024 elements, int64 | 1,104.3 | 611.1 | 1.81× faster |
| Arguments: empty like shape | 512 × 3, float64 | 470.0 | 260.0 | 1.81× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 30,875.0 | 17,030.0 | 1.81× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,800.0 | 3,750.0 | 1.81× faster |
| add | 1,024 elements | 806.4 | 444.5 | 1.81× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,800.0 | 5,400.0 | 1.81× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,450.0 | 1,900.0 | 1.82× faster |
| Arguments: fromiter count | 8 Python integers | 800.0 | 440.0 | 1.82× faster |
| Output reuse: rint | 8 × 3, float64 | 400.0 | 220.0 | 1.82× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,100.0 | 2,800.0 | 1.82× faster |
| integer divide | 1,024 elements, int64 | 2,633.9 | 1,445.2 | 1.82× faster |
| integer true divide | 1,024 elements, int64 | 2,637.9 | 1,447.3 | 1.82× faster |
| Output reuse: radians | 8 × 3, float64 | 430.0 | 235.0 | 1.83× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 27,090.0 | 14,775.0 | 1.83× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,150.0 | 2,800.0 | 1.84× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,600.0 | 2,500.0 | 1.84× faster |
| Output reuse: invert | 512 × 3, int64 | 1,215.0 | 660.0 | 1.84× faster |
| multiply | 1,024 elements | 840.8 | 456.6 | 1.84× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,208.5 | 656.2 | 1.84× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,900.0 | 1.84× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,900.0 | 1.84× faster |
| around.decimals | 3 elements | 2,847.0 | 1,545.5 | 1.84× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,470.0 | 1,340.0 | 1.84× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,900.0 | 3,200.0 | 1.84× faster |
| var | 1,024 elements | 13,595.0 | 7,367.5 | 1.85× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,800.0 | 2,600.0 | 1.85× faster |
| Output reuse: sin | 8 × 3, float64 | 480.0 | 260.0 | 1.85× faster |
| true divide | 3 elements | 417.7 | 225.9 | 1.85× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,700.0 | 2,000.0 | 1.85× faster |
| squeeze | 1 × 3 | 357.0 | 192.5 | 1.85× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,400.0 | 5,600.0 | 1.86× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,316.8 | 708.9 | 1.86× faster |
| Arguments: sort descending | 512 × 3, float64 | 13,620.0 | 7,320.0 | 1.86× faster |
| Output reuse: ceil | 8 × 3, float64 | 410.0 | 220.0 | 1.86× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,600.0 | 3,000.0 | 1.87× faster |
| ndim | 1,024 elements | 200.0 | 107.0 | 1.87× faster |
| trunc | 3 elements | 394.5 | 211.0 | 1.87× faster |
| Output reuse: abs | 512 × 3, float64 | 805.0 | 430.0 | 1.87× faster |
| diagonal | 32 × 32 | 682.5 | 364.5 | 1.87× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| Arguments: take clip | 8 × 3, float64 | 1,200.0 | 640.0 | 1.88× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,683.9 | 1,430.6 | 1.88× faster |
| abs | 1,024 elements | 750.3 | 399.7 | 1.88× faster |
| Output reuse: cos | 8 × 3, float64 | 470.0 | 250.0 | 1.88× faster |
| divide | 3 elements | 414.1 | 220.2 | 1.88× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 1,700.0 | 1.88× faster |
| linalg.norm | 1,024 elements | 1,658.6 | 880.3 | 1.88× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,900.0 | 2,600.0 | 1.88× faster |
| floor divide | 3 elements | 474.8 | 251.8 | 1.89× faster |
| arcsinh | 3 elements | 471.5 | 250.0 | 1.89× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,700.0 | 900.0 | 1.89× faster |
| copysign | 3 elements | 503.5 | 266.5 | 1.89× faster |
| Arguments: argsort descending | 512 × 3, float64 | 13,540.0 | 7,165.0 | 1.89× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,350.0 | 2,300.0 | 1.89× faster |
| integer pow | 1,024 elements, int64 | 2,186.9 | 1,155.2 | 1.89× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 1,950.0 | 1.90× faster |
| nvarray | 1,024 elements | 331.8 | 174.8 | 1.90× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 29,050.0 | 15,300.0 | 1.90× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,500.0 | 790.0 | 1.90× faster |
| integer power | 1,024 elements, int64 | 2,194.0 | 1,155.2 | 1.90× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 1,000.0 | 1.90× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,160.0 | 1,660.0 | 1.90× faster |
| where(condition): 2d | 8 × 2 | 800.0 | 420.0 | 1.90× faster |
| fmax | 3 elements | 517.5 | 271.5 | 1.91× faster |
| Output reuse: sign | 8 × 3, float64 | 420.0 | 220.0 | 1.91× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,350.0 | 2,800.0 | 1.91× faster |
| fabs | 3 elements | 403.5 | 210.5 | 1.92× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 480.0 | 250.0 | 1.92× faster |
| square | 3 elements | 403.0 | 209.5 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,200.0 | 2,700.0 | 1.93× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 10,500.0 | 5,450.0 | 1.93× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,400.0 | 2,800.0 | 1.93× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 810.0 | 420.0 | 1.93× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,900.0 | 1,500.0 | 1.93× faster |
| 3D vector addition | pre-existing rows | 470.3 | 243.1 | 1.93× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,550.0 | 800.0 | 1.94× faster |
| bitwise or | 1,024 elements | 1,064.7 | 548.8 | 1.94× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,150.0 | 4,200.0 | 1.94× faster |
| interp.periodic | 1,024 elements | 50,735.5 | 26,127.5 | 1.94× faster |
| isscalar | 3 elements | 700.5 | 360.5 | 1.94× faster |
| empty like | 3 elements | 326.5 | 168.0 | 1.94× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,205.0 | 620.0 | 1.94× faster |
| size | 1,024 elements | 241.0 | 124.0 | 1.94× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 29,065.0 | 14,935.0 | 1.95× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 1,900.0 | 1.95× faster |
| size | 3 elements | 240.5 | 123.5 | 1.95× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,950.0 | 1,000.0 | 1.95× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 2,000.0 | 1.95× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,150.0 | 5,200.0 | 1.95× faster |
| sin out | 8 elements | 430.0 | 220.0 | 1.95× faster |
| mod | 1,024 elements | 15,660.0 | 8,006.7 | 1.96× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,600.0 | 2,350.0 | 1.96× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,800.0 | 2,450.0 | 1.96× faster |
| concatenate | 3 elements | 783.0 | 399.5 | 1.96× faster |
| diagonal | 1 × 3 | 691.5 | 351.0 | 1.97× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 8,300.0 | 4,200.0 | 1.98× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 8,350.0 | 4,200.0 | 1.99× faster |
| fmin.different | 3 elements | 792.5 | 398.0 | 1.99× faster |
| var | 3 elements | 11,118.0 | 5,572.5 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,400.0 | 3,700.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 900.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 900.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 300.0 | 2.00× faster |
| in-place power | 1,024 elements | 1,200.0 | 600.0 | 2.00× faster |
| in-place right shift | 1,024 elements | 2,000.0 | 1,000.0 | 2.00× faster |
| Output reuse: sqrt | 8 × 3, float64 | 400.0 | 200.0 | 2.00× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 840.0 | 420.0 | 2.00× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 800.0 | 400.0 | 2.00× faster |
| Output reuse: add | 512 × 3, float64 | 1,140.0 | 570.0 | 2.00× faster |
| deg2rad | 3 elements | 415.1 | 206.9 | 2.01× faster |
| remainder | 1,024 elements | 14,959.0 | 7,454.0 | 2.01× faster |
| absolute | 1,024 elements | 801.0 | 397.5 | 2.02× faster |
| empty | 1,024 elements | 238.7 | 118.1 | 2.02× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 950.0 | 470.0 | 2.02× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,500.0 | 4,200.0 | 2.02× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,145.0 | 565.0 | 2.03× faster |
| 2D vector subtraction | pre-existing rows | 489.8 | 241.1 | 2.03× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,520.0 | 2,710.0 | 2.04× faster |
| 3D vector subtraction | pre-existing rows | 500.2 | 245.0 | 2.04× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,900.0 | 2,400.0 | 2.04× faster |
| minimum | 3 elements | 476.9 | 233.2 | 2.05× faster |
| rad2deg | 3 elements | 384.1 | 187.4 | 2.05× faster |
| Output reuse: isinf | 8 × 3, float64 | 410.0 | 200.0 | 2.05× faster |
| integer operator.power | 1,024 elements, int64 | 2,388.7 | 1,164.5 | 2.05× faster |
| 3D vector component-wise multiplication | pre-existing rows | 500.0 | 243.5 | 2.05× faster |
| degrees | 3 elements | 405.4 | 197.4 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,600.0 | 3,700.0 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,400.0 | 3,100.0 | 2.06× faster |
| exp | 3 elements | 429.5 | 208.0 | 2.06× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| array | 3 elements | 406.0 | 196.3 | 2.07× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,450.0 | 700.0 | 2.07× faster |
| sinh | 3 elements | 400.0 | 193.0 | 2.07× faster |
| arcsin | 3 elements | 440.0 | 212.0 | 2.08× faster |
| arctan | 3 elements | 381.0 | 183.5 | 2.08× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,330.0 | 640.0 | 2.08× faster |
| Output reuse: remainder | 512 × 3, float64 | 24,280.0 | 11,670.0 | 2.08× faster |
| Array method: flatten | 3 elements | 299.6 | 143.9 | 2.08× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 4,145.0 | 1,990.0 | 2.08× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,750.0 | 1,800.0 | 2.08× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,250.0 | 600.0 | 2.08× faster |
| log1p | 3 elements | 443.0 | 212.5 | 2.08× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,550.0 | 1,700.0 | 2.09× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,410.0 | 2,590.0 | 2.09× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,150.0 | 550.0 | 2.09× faster |
| expm1 | 3 elements | 436.0 | 208.5 | 2.09× faster |
| fromiter | 3 elements | 707.5 | 338.0 | 2.09× faster |
| log10 | 3 elements | 431.5 | 206.0 | 2.09× faster |
| normalize | 1,024 elements | 3,466.6 | 1,653.7 | 2.10× faster |
| 2D vector component-wise multiplication | pre-existing rows | 501.4 | 239.0 | 2.10× faster |
| Output reuse: isnan | 8 × 3, float64 | 420.0 | 200.0 | 2.10× faster |
| Output reuse: signbit | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| Array method: copy | 3 elements | 295.3 | 140.2 | 2.11× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 7,800.0 | 3,700.0 | 2.11× faster |
| rint | 3 elements | 451.5 | 214.0 | 2.11× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 900.0 | 2.11× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 900.0 | 2.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,500.0 | 2,600.0 | 2.12× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,199.2 | 566.5 | 2.12× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 21,450.0 | 10,100.0 | 2.12× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 510.0 | 240.0 | 2.12× faster |
| log2 | 3 elements | 447.5 | 210.0 | 2.13× faster |
| logical xor | 3 elements | 461.6 | 216.4 | 2.13× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 750.0 | 2.13× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 750.0 | 2.13× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,600.0 | 750.0 | 2.13× faster |
| integer remainder | 3 elements, int64 | 437.6 | 204.8 | 2.14× faster |
| Output reuse: stack | 512 × 3, float64 | 7,795.0 | 3,640.0 | 2.14× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,500.0 | 700.0 | 2.14× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 600.0 | 280.0 | 2.14× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 20,600.0 | 9,600.0 | 2.15× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,300.0 | 3,400.0 | 2.15× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,650.0 | 1,700.0 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 4,300.0 | 2,000.0 | 2.15× faster |
| bitwise not | 1,024 elements | 1,079.9 | 501.9 | 2.15× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 650.0 | 2.15× faster |
| Output reuse: isfinite | 8 × 3, float64 | 420.0 | 195.0 | 2.15× faster |
| sqrt out | 8 elements | 410.0 | 190.0 | 2.16× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 8,100.0 | 3,750.0 | 2.16× faster |
| array equiv | 1,024 elements | 2,710.0 | 1,254.5 | 2.16× faster |
| prod | 1,024 elements | 2,566.0 | 1,186.5 | 2.16× faster |
| log | 3 elements | 426.5 | 197.0 | 2.16× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 6,500.0 | 3,000.0 | 2.17× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,300.0 | 600.0 | 2.17× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,300.0 | 2,900.0 | 2.17× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,700.0 | 2.18× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,700.0 | 2.18× faster |
| integer mod | 3 elements, int64 | 439.2 | 201.6 | 2.18× faster |
| bitwise invert | 1,024 elements | 1,065.6 | 488.1 | 2.18× faster |
| Output reuse: positive | 8 × 3, float64 | 415.0 | 190.0 | 2.18× faster |
| integer floor divide | 3 elements, int64 | 443.1 | 202.3 | 2.19× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,700.0 | 2,600.0 | 2.19× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 30,500.0 | 13,900.0 | 2.19× faster |
| Output reuse: left shift | 8 × 3, int64 | 790.0 | 360.0 | 2.19× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 5,050.0 | 2,300.0 | 2.20× faster |
| ndim | 3 elements | 234.0 | 106.5 | 2.20× faster |
| integer multiply | 1,024 elements, int64 | 1,147.9 | 522.3 | 2.20× faster |
| invert | 1,024 elements | 1,048.1 | 476.5 | 2.20× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,400.0 | 2,000.0 | 2.20× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,500.0 | 8,400.0 | 2.20× faster |
| Output reuse: abs | 8 × 3, float64 | 430.0 | 195.0 | 2.21× faster |
| Output reuse: negative | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 30,650.0 | 13,850.0 | 2.21× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 28,800.0 | 13,000.0 | 2.22× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,620.0 | 730.0 | 2.22× faster |
| square | 1,024 elements | 784.5 | 353.5 | 2.22× faster |
| integer greater equal | 3 elements, int64 | 424.6 | 190.9 | 2.22× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 29,300.0 | 13,150.0 | 2.23× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 8,250.0 | 3,700.0 | 2.23× faster |
| atleast 2d | 3 elements | 610.0 | 273.5 | 2.23× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,800.0 | 2,600.0 | 2.23× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,350.0 | 1,500.0 | 2.23× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,800.0 | 1,700.0 | 2.24× faster |
| Output reuse: take | 8 × 3, float64 | 1,945.0 | 870.0 | 2.24× faster |
| atleast 2d | 1,024 elements | 613.5 | 274.0 | 2.24× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,400.0 | 625.0 | 2.24× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,300.0 | 3,700.0 | 2.24× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 26,250.0 | 11,700.0 | 2.24× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| integer pow | 3 elements, int64 | 416.9 | 184.9 | 2.25× faster |
| integer not equal | 3 elements, int64 | 423.4 | 187.4 | 2.26× faster |
| radians | 3 elements | 407.6 | 180.3 | 2.26× faster |
| Output reuse: invert | 8 × 3, int64 | 430.0 | 190.0 | 2.26× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 26,400.0 | 11,650.0 | 2.27× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 750.0 | 2.27× faster |
| arctan2 | 3 elements | 461.9 | 203.5 | 2.27× faster |
| integer power | 3 elements, int64 | 418.4 | 183.9 | 2.28× faster |
| integer less | 3 elements, int64 | 424.7 | 186.6 | 2.28× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,800.0 | 2.28× faster |
| Arguments: astype dtype | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 700.0 | 2.29× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 350.0 | 2.29× faster |
| in-place bitwise xor | 1,024 elements | 1,600.0 | 700.0 | 2.29× faster |
| integer greater | 3 elements, int64 | 426.6 | 186.6 | 2.29× faster |
| 2D vector addition | pre-existing rows | 544.4 | 237.6 | 2.29× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,500.0 | 2,400.0 | 2.29× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,700.0 | 2,050.0 | 2.29× faster |
| Arguments: stack dtype | 512 × 3, float64 | 5,230.0 | 2,280.0 | 2.29× faster |
| Array protocol: unpickle | 3 int64 elements | 4,762.4 | 2,075.1 | 2.30× faster |
| Array protocol: pickle | 3 int64 elements | 8,185.5 | 3,562.1 | 2.30× faster |
| isfinite | 3 elements | 412.5 | 179.5 | 2.30× faster |
| integer operator.invert | 1,024 elements, int64 | 1,055.3 | 459.2 | 2.30× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 28,500.0 | 12,400.0 | 2.30× faster |
| where(condition): 1d | 512 elements | 2,230.0 | 970.0 | 2.30× faster |
| integer less equal | 3 elements, int64 | 429.5 | 186.7 | 2.30× faster |
| concatenate | 1,024 elements | 1,419.5 | 616.5 | 2.30× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,000.0 | 2,600.0 | 2.31× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 30,000.0 | 13,000.0 | 2.31× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 650.0 | 2.31× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 650.0 | 2.31× faster |
| less | 3 elements | 450.2 | 194.9 | 2.31× faster |
| Output reuse: minimum | 8 × 3, float64 | 670.0 | 290.0 | 2.31× faster |
| 3D vector component-wise division | pre-existing rows | 476.2 | 206.0 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,600.0 | 1,550.0 | 2.32× faster |
| integer equal | 3 elements, int64 | 434.2 | 186.9 | 2.32× faster |
| Output reuse: right shift | 8 × 3, int64 | 790.0 | 340.0 | 2.32× faster |
| left shift | 3 elements | 422.3 | 181.1 | 2.33× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 300.0 | 2.33× faster |
| isinf | 3 elements | 422.5 | 181.0 | 2.33× faster |
| not equal | 3 elements | 446.5 | 190.9 | 2.34× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,750.0 | 2.34× faster |
| greater equal | 3 elements | 451.7 | 192.4 | 2.35× faster |
| less equal | 3 elements | 437.4 | 186.1 | 2.35× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,700.0 | 3,700.0 | 2.35× faster |
| nanmin | 1,024 elements, finite/NaN | 3,749.5 | 1,594.5 | 2.35× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,700.0 | 2.35× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,700.0 | 2.35× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,700.0 | 2.35× faster |
| bitwise xor | 3 elements | 421.9 | 178.9 | 2.36× faster |
| right shift | 3 elements | 462.3 | 195.8 | 2.36× faster |
| 2D vector component-wise division | pre-existing rows | 477.1 | 202.0 | 2.36× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 550.0 | 2.36× faster |
| Array method: astype | 3 elements | 404.4 | 170.9 | 2.37× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 7,100.0 | 3,000.0 | 2.37× faster |
| bitwise and | 3 elements | 423.4 | 178.9 | 2.37× faster |
| isnan | 3 elements | 383.5 | 162.0 | 2.37× faster |
| cumprod | 1,024 elements | 5,141.5 | 2,170.5 | 2.37× faster |
| ceil | 3 elements | 409.0 | 172.5 | 2.37× faster |
| Array method: astype | 1,024 elements | 1,180.9 | 497.8 | 2.37× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,600.0 | 2.38× faster |
| equal | 3 elements | 441.8 | 186.0 | 2.38× faster |
| integer add | 3 elements, int64 | 428.9 | 180.5 | 2.38× faster |
| signbit | 3 elements | 410.0 | 172.5 | 2.38× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 7,500.0 | 3,150.0 | 2.38× faster |
| where(condition): 2d | 512 × 2 | 7,400.0 | 3,105.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 1,550.0 | 2.39× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,300.0 | 2,200.0 | 2.41× faster |
| dot | 1,024 elements | 894.5 | 371.1 | 2.41× faster |
| matmul | 1,024 elements | 1,171.2 | 485.8 | 2.41× faster |
| Output reuse: maximum | 8 × 3, float64 | 700.0 | 290.0 | 2.41× faster |
| maximum | 3 elements | 440.5 | 182.3 | 2.42× faster |
| bitwise or | 3 elements | 433.3 | 179.0 | 2.42× faster |
| greater | 3 elements | 452.5 | 186.8 | 2.42× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 5,645.0 | 2,330.0 | 2.42× faster |
| nanmax | 1,024 elements, finite/NaN | 3,846.0 | 1,587.0 | 2.42× faster |
| integer subtract | 3 elements, int64 | 422.9 | 174.3 | 2.43× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 700.0 | 2.43× faster |
| hypot | 3 elements | 425.7 | 175.0 | 2.43× faster |
| squeeze | 1 × 16 × 64 | 356.5 | 146.5 | 2.43× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 20,200.0 | 8,300.0 | 2.43× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,900.0 | 1,600.0 | 2.44× faster |
| copy | 3 elements | 498.5 | 204.5 | 2.44× faster |
| integer multiply | 3 elements, int64 | 427.1 | 175.2 | 2.44× faster |
| integer operator.power | 3 elements, int64 | 458.8 | 187.9 | 2.44× faster |
| round.decimals | 3 elements | 2,826.0 | 1,156.5 | 2.44× faster |
| Output reuse: fabs | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| array equal | 1,024 elements | 2,651.5 | 1,083.0 | 2.45× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,236.7 | 501.9 | 2.46× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,500.0 | 2.47× faster |
| Output reuse: round | 8 × 3, float64 | 1,110.0 | 450.0 | 2.47× faster |
| column stack | 1,024 elements | 3,577.0 | 1,449.0 | 2.47× faster |
| logical or | 3 elements | 492.9 | 199.6 | 2.47× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,700.0 | 1,900.0 | 2.47× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,200.0 | 2,100.0 | 2.48× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,200.0 | 2,900.0 | 2.48× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,850.0 | 1,950.0 | 2.49× faster |
| bincount | 3 elements | 523.0 | 209.5 | 2.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,250.0 | 500.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| in-place mod | 3 elements | 1,000.0 | 400.0 | 2.50× faster |
| in-place power | 3 elements | 500.0 | 200.0 | 2.50× faster |
| in-place bitwise and | 1,024 elements | 1,500.0 | 600.0 | 2.50× faster |
| Arguments: tobytes order | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| integer operator.positive | 3 elements, int64 | 415.9 | 165.9 | 2.51× faster |
| logical and | 3 elements | 442.7 | 176.1 | 2.51× faster |
| Arguments: bincount weights | 8 elements | 680.0 | 270.0 | 2.52× faster |
| integer operator.remainder | 3 elements, int64 | 479.7 | 190.2 | 2.52× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 960.0 | 380.0 | 2.53× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,200.0 | 2,050.0 | 2.54× faster |
| Output reuse: concatenate | 8 × 3, float64 | 1,040.0 | 410.0 | 2.54× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,070.0 | 420.0 | 2.55× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,070.0 | 420.0 | 2.55× faster |
| operator.left shift | 3 elements | 485.4 | 190.3 | 2.55× faster |
| Array method: flatten | 1,024 elements | 511.7 | 200.1 | 2.56× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,100.0 | 1,600.0 | 2.56× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,000.0 | 1,950.0 | 2.56× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,200.0 | 2,800.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 700.0 | 2.57× faster |
| integer divmod | 3 elements, int64 | 1,090.1 | 423.9 | 2.57× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,550.0 | 600.0 | 2.58× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,550.0 | 600.0 | 2.58× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,550.0 | 600.0 | 2.58× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,700.0 | 2.59× faster |
| Array method: copy | 1,024 elements | 525.8 | 202.6 | 2.60× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 2,000.0 | 2.60× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,200.0 | 2,000.0 | 2.60× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| Output reuse: hypot | 8 × 3, float64 | 780.0 | 300.0 | 2.60× faster |
| arange | 3 elements | 477.9 | 183.5 | 2.60× faster |
| floor | 3 elements | 418.7 | 160.6 | 2.61× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,300.0 | 2,800.0 | 2.61× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 1,300.0 | 2.62× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,735.0 | 1,810.0 | 2.62× faster |
| operator.floordiv | 3 elements | 493.7 | 188.7 | 2.62× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 4,200.0 | 1,600.0 | 2.62× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 4,285.0 | 1,630.0 | 2.63× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 5,000.0 | 1,900.0 | 2.63× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,000.0 | 1,900.0 | 2.63× faster |
| arccos | 3 elements | 406.3 | 154.3 | 2.63× faster |
| inner | 1,024 elements | 1,230.5 | 466.5 | 2.64× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 13,200.0 | 5,000.0 | 2.64× faster |
| transpose | 1 × 3 | 397.5 | 150.5 | 2.64× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,400.0 | 2.64× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,400.0 | 2.64× faster |
| bitwise not | 3 elements | 392.4 | 148.4 | 2.64× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 4,500.0 | 1,700.0 | 2.65× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,700.0 | 2.65× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,700.0 | 2,150.0 | 2.65× faster |
| integer operator.less | 3 elements, int64 | 532.4 | 200.8 | 2.65× faster |
| tan | 3 elements | 398.0 | 150.1 | 2.65× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 470.5 | 177.0 | 2.66× faster |
| cos | 3 elements | 413.6 | 155.2 | 2.66× faster |
| integer positive | 3 elements, int64 | 392.3 | 147.2 | 2.67× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,200.0 | 450.0 | 2.67× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,200.0 | 450.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,400.0 | 900.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| in-place bitwise or | 1,024 elements | 1,600.0 | 600.0 | 2.67× faster |
| nonzero | 3 elements | 560.0 | 210.0 | 2.67× faster |
| bitwise invert | 3 elements | 395.0 | 147.8 | 2.67× faster |
| Arguments: searchsorted right | 512 elements | 1,150.0 | 430.0 | 2.67× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,700.0 | 2,500.0 | 2.68× faster |
| linspace: dtype=int64 | 512 samples | 9,960.0 | 3,715.0 | 2.68× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,900.0 | 2,200.0 | 2.68× faster |
| invert | 3 elements | 390.1 | 145.0 | 2.69× faster |
| integer operator.bitwise and | 3 elements, int64 | 483.0 | 178.9 | 2.70× faster |
| shape | 3 elements | 227.0 | 84.0 | 2.70× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 4,600.0 | 1,700.0 | 2.71× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,250.0 | 1,200.0 | 2.71× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,050.0 | 2,600.0 | 2.71× faster |
| sin | 3 elements | 390.0 | 143.8 | 2.71× faster |
| shape | 1,024 elements | 228.0 | 84.0 | 2.71× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,900.0 | 1,800.0 | 2.72× faster |
| sign | 3 elements | 393.8 | 144.6 | 2.72× faster |
| squared length | 1,024 elements | 973.9 | 357.0 | 2.73× faster |
| Array protocol: reversed | 1,024 int64 elements | 33,023.0 | 12,080.0 | 2.73× faster |
| operator.right shift | 3 elements | 480.3 | 175.2 | 2.74× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,800.0 | 1,750.0 | 2.74× faster |
| result type | 1,024 elements | 221.6 | 80.7 | 2.75× faster |
| positive | 3 elements | 394.1 | 143.5 | 2.75× faster |
| result type | 3 elements | 221.1 | 80.5 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,600.0 | 2.75× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,600.0 | 2.75× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,600.0 | 2.75× faster |
| interp.unordered | 1,024 elements | 37,994.0 | 13,807.0 | 2.75× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,130.0 | 410.0 | 2.76× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 2,100.0 | 2.76× faster |
| count nonzero | 3 elements | 335.5 | 121.0 | 2.77× faster |
| integer negative | 3 elements, int64 | 398.8 | 143.6 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,850.0 | 2,100.0 | 2.79× faster |
| transpose | 16 × 64 | 417.0 | 149.5 | 2.79× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 1,900.0 | 2.79× faster |
| Output reuse: divide | 8 × 3, float64 | 670.0 | 240.0 | 2.79× faster |
| integer minimum | 3 elements, int64 | 427.8 | 153.2 | 2.79× faster |
| unravel index | 3 elements | 998.5 | 357.5 | 2.79× faster |
| isneginf | 1,024 elements | 2,577.0 | 922.5 | 2.79× faster |
| integer absolute | 3 elements, int64 | 387.9 | 138.7 | 2.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,400.0 | 500.0 | 2.80× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,600.0 | 2,000.0 | 2.80× faster |
| operator.divmod | 3 elements | 1,294.1 | 461.4 | 2.80× faster |
| integer operator.greater equal | 3 elements, int64 | 474.8 | 169.1 | 2.81× faster |
| logical not | 3 elements | 399.1 | 142.0 | 2.81× faster |
| integer operator.equal | 3 elements, int64 | 508.7 | 180.7 | 2.82× faster |
| operator.xor | 3 elements | 473.0 | 167.9 | 2.82× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,200.0 | 2,200.0 | 2.82× faster |
| integer operator.greater | 3 elements, int64 | 471.4 | 167.2 | 2.82× faster |
| integer abs | 3 elements, int64 | 391.4 | 138.8 | 2.82× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,540.4 | 546.1 | 2.82× faster |
| integer maximum | 3 elements, int64 | 427.6 | 151.4 | 2.82× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 47,750.0 | 16,900.0 | 2.83× faster |
| integer operator.not equal | 3 elements, int64 | 471.1 | 166.7 | 2.83× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 650.0 | 230.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 600.0 | 2.83× faster |
| Arguments: interp period | 512 elements | 21,695.0 | 7,640.0 | 2.84× faster |
| Array protocol: iter | 1,024 int64 elements | 32,764.0 | 11,530.0 | 2.84× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,080.0 | 380.0 | 2.84× faster |
| reshape | 1,024 elements | 699.5 | 245.0 | 2.86× faster |
| Output reuse: ptp | 512 × 3, float64 | 32,030.0 | 11,175.0 | 2.87× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,150.0 | 400.0 | 2.88× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,600.0 | 2.88× faster |
| Output reuse: add | 8 × 3, float64 | 690.0 | 240.0 | 2.88× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 1,800.0 | 2.89× faster |
| 3D vector absolute value | pre-existing rows | 404.1 | 139.7 | 2.89× faster |
| 2D vector absolute value | pre-existing rows | 402.1 | 139.0 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 1,900.0 | 2.89× faster |
| squared distance | 1,024 elements | 2,142.5 | 739.3 | 2.90× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,800.0 | 2,000.0 | 2.90× faster |
| integer add | 1,024 elements, int64 | 1,083.2 | 371.8 | 2.91× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,750.0 | 600.0 | 2.92× faster |
| integer operator.bitwise or | 3 elements, int64 | 519.1 | 177.6 | 2.92× faster |
| integer operator.add | 3 elements, int64 | 463.5 | 158.1 | 2.93× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,200.0 | 4,500.0 | 2.93× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,200.0 | 2,100.0 | 2.95× faster |
| Array method: prod | 3 elements | 750.0 | 254.0 | 2.95× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 710.0 | 240.0 | 2.96× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,960.0 | 1,000.0 | 2.96× faster |
| nonzero | 1,024 elements | 5,010.0 | 1,689.5 | 2.97× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,450.0 | 1,500.0 | 2.97× faster |
| abs | 3 elements | 408.1 | 137.2 | 2.97× faster |
| Output reuse: amin | 512 × 3, float64 | 15,815.0 | 5,280.0 | 3.00× faster |
| absolute | 3 elements | 411.0 | 137.2 | 3.00× faster |
| variable-count repeat | 512 elements, float64, reversed | 18,300.0 | 6,100.0 | 3.00× faster |
| variable-count repeat | 512 elements, int64, reversed | 18,300.0 | 6,100.0 | 3.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,500.0 | 500.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 2,100.0 | 700.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 12,600.0 | 4,200.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| in-place floor divide | 3 elements | 1,200.0 | 400.0 | 3.00× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 720.0 | 240.0 | 3.00× faster |
| sqrt | 3 elements | 386.9 | 128.6 | 3.01× faster |
| negative | 3 elements | 404.4 | 134.1 | 3.02× faster |
| Output reuse: subtract | 8 × 3, float64 | 695.0 | 230.0 | 3.02× faster |
| integer operator.subtract | 3 elements, int64 | 489.5 | 161.9 | 3.02× faster |
| integer operator.multiply | 3 elements, int64 | 488.0 | 160.9 | 3.03× faster |
| variable-count repeat | 512 elements, float64, contiguous | 17,600.0 | 5,800.0 | 3.03× faster |
| linspace: dtype=float64 | 512 samples | 7,920.0 | 2,610.0 | 3.03× faster |
| variable-count repeat | 512 elements, int64, contiguous | 17,300.0 | 5,700.0 | 3.04× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,300.0 | 2,400.0 | 3.04× faster |
| Output reuse: clip | 8 × 3, float64 | 2,160.0 | 710.0 | 3.04× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,540.0 | 1,160.0 | 3.05× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 5,500.0 | 1,800.0 | 3.06× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 12,550.0 | 4,100.0 | 3.06× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 880.6 | 287.6 | 3.06× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 1,400.0 | 3.07× faster |
| Output reuse: multiply | 8 × 3, float64 | 710.0 | 230.0 | 3.09× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 550.0 | 3.09× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,630.0 | 850.0 | 3.09× faster |
| integer subtract | 1,024 elements, int64 | 1,151.0 | 371.9 | 3.09× faster |
| Output reuse: amax | 512 × 3, float64 | 15,725.0 | 5,075.0 | 3.10× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,650.0 | 1,500.0 | 3.10× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 15,010.0 | 4,840.0 | 3.10× faster |
| empty like | 1,024 elements | 486.0 | 156.5 | 3.11× faster |
| flatnonzero | 1,024 elements | 5,476.0 | 1,763.0 | 3.11× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 14,000.0 | 4,500.0 | 3.11× faster |
| eye | 32 × 32 | 1,638.5 | 526.0 | 3.12× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,300.0 | 1,700.0 | 3.12× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 1,600.0 | 3.12× faster |
| Output reuse: fmin | 8 × 3, float64 | 720.0 | 230.0 | 3.13× faster |
| Output reuse: copysign | 8 × 3, float64 | 720.0 | 230.0 | 3.13× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,400.0 | 3.14× faster |
| Array method: all | 1,024 elements | 3,095.9 | 984.9 | 3.14× faster |
| where | 1,024 elements | 2,171.9 | 690.5 | 3.15× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 6,000.0 | 1,900.0 | 3.16× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 14,600.0 | 4,600.0 | 3.17× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 5,400.0 | 1,700.0 | 3.18× faster |
| integer operator.absolute | 3 elements, int64 | 427.7 | 134.6 | 3.18× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,100.0 | 1,600.0 | 3.19× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,040.0 | 640.0 | 3.19× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,600.0 | 500.0 | 3.20× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,745.0 | 3,040.0 | 3.21× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,010.0 | 315.0 | 3.21× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,400.0 | 3.21× faster |
| Output reuse: fmax | 8 × 3, float64 | 740.0 | 230.0 | 3.22× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 14,000.0 | 4,350.0 | 3.22× faster |
| frombuffer.offset | 1,024 elements | 568.5 | 176.5 | 3.22× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,450.0 | 2,000.0 | 3.23× faster |
| Output reuse: positive | 512 × 3, float64 | 1,000.0 | 310.0 | 3.23× faster |
| bool | scalar 3 | 309.0 | 95.5 | 3.24× faster |
| 2D vector unary plus | pre-existing rows | 430.6 | 133.0 | 3.24× faster |
| Output reuse: not equal | 8 × 3, float64 | 680.0 | 210.0 | 3.24× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,450.0 | 2,300.0 | 3.24× faster |
| indices | 32 × 32 | 6,067.5 | 1,872.5 | 3.24× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,200.0 | 1,600.0 | 3.25× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,600.0 | 3.25× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,600.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,300.0 | 400.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,300.0 | 400.0 | 3.25× faster |
| bool | scalar 1,024 | 307.5 | 94.5 | 3.25× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 15,300.0 | 4,700.0 | 3.26× faster |
| array equiv | 3 elements | 1,968.5 | 604.5 | 3.26× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,010.0 | 310.0 | 3.26× faster |
| take | 1,024 elements | 4,881.5 | 1,497.0 | 3.26× faster |
| frombuffer.offset | 3 elements | 566.5 | 173.5 | 3.27× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 550.0 | 3.27× faster |
| 3D vector unary plus | pre-existing rows | 435.1 | 132.8 | 3.28× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 15,400.0 | 4,700.0 | 3.28× faster |
| sort | 3 elements, non-monotonic | 942.0 | 287.0 | 3.28× faster |
| Arguments: index range | 512 × 3, float64 | 29,775.0 | 9,030.0 | 3.30× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 14,850.0 | 4,500.0 | 3.30× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 16,200.0 | 4,900.0 | 3.31× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 14,550.0 | 4,400.0 | 3.31× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 16,050.0 | 4,850.0 | 3.31× faster |
| Output reuse: less | 8 × 3, float64 | 695.0 | 210.0 | 3.31× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,565.0 | 775.0 | 3.31× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,300.0 | 1,600.0 | 3.31× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,600.0 | 3.31× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,600.0 | 3.31× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,000.0 | 300.0 | 3.33× faster |
| Output reuse: less equal | 8 × 3, float64 | 700.0 | 210.0 | 3.33× faster |
| copy | 1,024 elements | 860.0 | 258.0 | 3.33× faster |
| integer operator.less equal | 3 elements, int64 | 604.0 | 181.0 | 3.34× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 374.0 | 112.0 | 3.34× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,510.0 | 750.0 | 3.35× faster |
| reshape | 3 elements | 775.0 | 230.5 | 3.36× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,690.0 | 800.0 | 3.36× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 1,600.0 | 3.38× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,350.0 | 400.0 | 3.38× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 13,200.0 | 3,900.0 | 3.38× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,220.0 | 360.0 | 3.39× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,245.0 | 660.0 | 3.40× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,800.0 | 1,700.0 | 3.41× faster |
| 3D vector negation | pre-existing rows | 461.3 | 135.1 | 3.41× faster |
| 2D vector negation | pre-existing rows | 462.1 | 135.3 | 3.42× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,500.0 | 1,900.0 | 3.42× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,350.0 | 3,900.0 | 3.42× faster |
| unique: return counts | 512 elements | 16,260.0 | 4,745.0 | 3.43× faster |
| moveaxis | 1 × 3 | 2,316.5 | 674.5 | 3.43× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,420.0 | 700.0 | 3.46× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,500.0 | 3.47× faster |
| column stack | 3 elements | 2,286.5 | 658.5 | 3.47× faster |
| vstack | 1,024 elements | 3,404.0 | 979.0 | 3.48× faster |
| random.rand | 3 elements | 681.5 | 195.5 | 3.49× faster |
| moveaxis | 16 × 64 | 2,409.0 | 691.0 | 3.49× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,100.0 | 3,750.0 | 3.49× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 16,450.0 | 4,700.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,800.0 | 800.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,750.0 | 500.0 | 3.50× faster |
| integer operator.invert | 3 elements, int64 | 441.1 | 125.5 | 3.51× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,800.0 | 1,650.0 | 3.52× faster |
| Output reuse: greater | 8 × 3, float64 | 740.0 | 210.0 | 3.52× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,700.0 | 1,900.0 | 3.53× faster |
| linspace: dtype=bool | 512 samples | 9,050.0 | 2,565.0 | 3.53× faster |
| Array method: min | 3 elements | 711.4 | 201.6 | 3.53× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 1,700.0 | 3.53× faster |
| searchsorted | 3 elements | 1,173.5 | 332.0 | 3.53× faster |
| integer operator.negative | 3 elements, int64 | 458.2 | 129.6 | 3.54× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,920.0 | 1,955.0 | 3.54× faster |
| isposinf | 1,024 elements | 3,134.0 | 884.0 | 3.55× faster |
| Output reuse: equal | 8 × 3, float64 | 710.0 | 200.0 | 3.55× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 17,050.0 | 4,800.0 | 3.55× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,050.0 | 1,700.0 | 3.56× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,850.0 | 800.0 | 3.56× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,550.0 | 3,800.0 | 3.57× faster |
| Output reuse: sum | 512 × 3, float64 | 7,400.0 | 2,075.0 | 3.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,500.0 | 700.0 | 3.57× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,500.0 | 3,500.0 | 3.57× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,150.0 | 3,400.0 | 3.57× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,800.0 | 1,900.0 | 3.58× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,600.0 | 3,800.0 | 3.58× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,790.0 | 500.0 | 3.58× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,317.0 | 367.5 | 3.58× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 16,500.0 | 4,600.0 | 3.59× faster |
| Array method: max | 3 elements | 722.7 | 201.3 | 3.59× faster |
| Array method: sum | 1,024 elements | 1,072.2 | 297.9 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| Output reuse: greater equal | 8 × 3, float64 | 720.0 | 200.0 | 3.60× faster |
| flatnonzero | 3 elements | 1,190.5 | 330.0 | 3.61× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| vstack | 3 elements | 2,485.5 | 685.0 | 3.63× faster |
| diag | 3 elements | 1,205.5 | 332.0 | 3.63× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,900.0 | 1,900.0 | 3.63× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,350.0 | 3,400.0 | 3.63× faster |
| trace | 32 × 32 | 1,272.0 | 350.0 | 3.63× faster |
| variable-count repeat | 8 elements, float64, reversed | 2,000.0 | 550.0 | 3.64× faster |
| integer operator.add | 1,024 elements, int64 | 1,307.1 | 359.4 | 3.64× faster |
| fliplr | 1,024 elements | 416.5 | 114.5 | 3.64× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 1,039.4 | 285.4 | 3.64× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,400.0 | 3.64× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 1,034.2 | 283.4 | 3.65× faster |
| fliplr | 3 elements | 430.0 | 117.5 | 3.66× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 17,400.0 | 4,750.0 | 3.66× faster |
| diag | 32 elements | 1,640.0 | 447.5 | 3.66× faster |
| 2D vector addition | indexed row, tuple as left operand | 1,036.2 | 282.5 | 3.67× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 3,265.0 | 890.0 | 3.67× faster |
| divmod | 3 elements | 1,150.6 | 313.3 | 3.67× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,049.0 | 285.0 | 3.68× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,069.9 | 290.5 | 3.68× faster |
| linspace: retstep=True | 512 samples | 7,410.0 | 2,010.0 | 3.69× faster |
| Arguments: index range | 8 × 3, float64 | 2,360.0 | 640.0 | 3.69× faster |
| 2D vector addition | indexed row, tuple as right operand | 1,050.7 | 284.7 | 3.69× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 5,170.0 | 1,400.0 | 3.69× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,084.0 | 293.2 | 3.70× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 1,023.5 | 276.8 | 3.70× faster |
| cumsum | 1,024 elements | 3,790.0 | 1,023.5 | 3.70× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,100.0 | 3,800.0 | 3.71× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,600.0 | 700.0 | 3.71× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,088.8 | 293.0 | 3.72× faster |
| int64 | scalar 1,024 | 365.0 | 98.0 | 3.72× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 1,059.8 | 284.1 | 3.73× faster |
| diff | 3 elements | 2,254.0 | 604.0 | 3.73× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,073.4 | 287.0 | 3.74× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 1,600.0 | 3.75× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,900.0 | 3,700.0 | 3.76× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 14,100.0 | 3,750.0 | 3.76× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,400.0 | 1,700.0 | 3.76× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 1,051.9 | 278.9 | 3.77× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 1,069.7 | 283.5 | 3.77× faster |
| determinant | 32 × 32 | 11,079.0 | 2,931.2 | 3.78× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,650.0 | 700.0 | 3.79× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,650.0 | 700.0 | 3.79× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 7,770.0 | 2,050.0 | 3.79× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,900.0 | 500.0 | 3.80× faster |
| diff | 1,024 elements | 2,830.5 | 744.5 | 3.80× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,380.0 | 1,150.0 | 3.81× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,050.0 | 800.0 | 3.81× faster |
| isclose | 1,024 elements | 22,908.5 | 6,008.0 | 3.81× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,104.4 | 288.6 | 3.83× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,074.8 | 280.7 | 3.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,099.6 | 286.3 | 3.84× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,600.0 | 3,800.0 | 3.84× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 14,600.0 | 3,800.0 | 3.84× faster |
| unique: return index | 512 elements | 18,340.0 | 4,770.0 | 3.84× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,810.0 | 730.0 | 3.85× faster |
| identity | 2 × 2 | 1,699.5 | 441.5 | 3.85× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 5,430.0 | 1,410.0 | 3.85× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,370.0 | 3,470.0 | 3.85× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,390.0 | 620.0 | 3.85× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,850.0 | 3,850.0 | 3.86× faster |
| eye | 2 × 2 | 1,416.0 | 367.0 | 3.86× faster |
| distance | 1,024 elements | 3,087.2 | 799.7 | 3.86× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,860.0 | 740.0 | 3.86× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,900.0 | 750.0 | 3.87× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,450.0 | 890.0 | 3.88× faster |
| int64 | scalar 3 | 704.0 | 181.5 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,600.0 | 1,700.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.0 | 1,700.0 | 3.88× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,830.0 | 470.0 | 3.89× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,720.0 | 440.0 | 3.91× faster |
| Arguments: searchsorted right | 8 elements | 1,100.0 | 280.0 | 3.93× faster |
| Array protocol: iter | 3 int64 elements | 640.1 | 162.9 | 3.93× faster |
| linspace: endpoint=False | 512 samples | 6,485.0 | 1,650.0 | 3.93× faster |
| intp | scalar 1,024 | 367.5 | 93.5 | 3.93× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,150.0 | 800.0 | 3.94× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,150.0 | 800.0 | 3.94× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 790.0 | 200.0 | 3.95× faster |
| repeat | 1,024 elements | 7,903.5 | 1,996.5 | 3.96× faster |
| identity | 32 × 32 | 2,190.5 | 553.0 | 3.96× faster |
| Output reuse: take | 512 × 3, float64 | 6,160.0 | 1,550.0 | 3.97× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 1,300.0 | 4.00× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,600.0 | 1,900.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,800.0 | 700.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 3,200.0 | 800.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,200.0 | 300.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,000.0 | 250.0 | 4.00× faster |
| positive | 1,024 elements | 850.5 | 212.3 | 4.01× faster |
| trace | 1 × 3 | 1,218.5 | 303.5 | 4.01× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,690.0 | 420.0 | 4.02× faster |
| stack | 1,024 elements | 3,377.9 | 836.6 | 4.04× faster |
| linalg.det | 32 × 32 | 11,147.0 | 2,758.9 | 4.04× faster |
| Output reuse: cumprod | 512 × 3, float64 | 7,115.0 | 1,755.0 | 4.05× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,900.0 | 1,700.0 | 4.06× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,250.0 | 800.0 | 4.06× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,500.0 | 1,600.0 | 4.06× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,250.0 | 800.0 | 4.06× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 3,250.0 | 800.0 | 4.06× faster |
| intp | scalar 3 | 383.5 | 94.0 | 4.08× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,300.0 | 3,000.0 | 4.10× faster |
| meshgrid | two 32-element vectors | 16,783.5 | 4,092.0 | 4.10× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,660.0 | 1,130.0 | 4.12× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,600.0 | 1,600.0 | 4.12× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,650.0 | 400.0 | 4.12× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 17,750.0 | 4,300.0 | 4.13× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,200.0 | 1,500.0 | 4.13× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 750.0 | 4.13× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,400.0 | 3,000.0 | 4.13× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 650.0 | 4.15× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,400.0 | 1,300.0 | 4.15× faster |
| Arguments: take clip | 512 × 3, float64 | 6,410.0 | 1,540.0 | 4.16× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,250.0 | 300.0 | 4.17× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,250.0 | 300.0 | 4.17× faster |
| broadcast arrays | 1,024 elements | 1,412.5 | 339.0 | 4.17× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,340.0 | 320.0 | 4.19× faster |
| variable-count repeat | 8 elements, int64, reversed | 2,100.0 | 500.0 | 4.20× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,250.0 | 1,250.0 | 4.20× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,750.0 | 1,600.0 | 4.22× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 854.3 | 202.2 | 4.23× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 1,300.0 | 4.23× faster |
| take | 3 elements | 1,186.0 | 280.0 | 4.24× faster |
| Output reuse: cumsum | 512 × 3, float64 | 7,120.0 | 1,680.0 | 4.24× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,360.0 | 1,500.0 | 4.24× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,505.0 | 590.0 | 4.25× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,400.0 | 800.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,400.0 | 800.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,800.0 | 1,600.0 | 4.25× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,400.0 | 800.0 | 4.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 400.0 | 4.25× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| 2D vector subtraction | existing row, tuple as right operand | 799.0 | 187.4 | 4.26× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,450.0 | 340.0 | 4.26× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,400.0 | 1,500.0 | 4.27× faster |
| ravel multi index | 3 elements | 1,066.0 | 249.5 | 4.27× faster |
| 2D vector addition | existing row, tuple as right operand | 795.2 | 185.6 | 4.28× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| cross | 1,024 × 3 | 28,553.5 | 6,658.1 | 4.29× faster |
| Output reuse: stack | 8 × 3, float64 | 3,045.0 | 710.0 | 4.29× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 787.5 | 183.5 | 4.29× faster |
| ix  | 1,024 elements | 2,272.1 | 528.2 | 4.30× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 794.3 | 184.5 | 4.31× faster |
| 2D vector subtraction | existing row, tuple as left operand | 802.1 | 186.3 | 4.31× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,600.0 | 1,300.0 | 4.31× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,450.0 | 800.0 | 4.31× faster |
| Array protocol: contains | 1,024 int64 elements | 2,603.3 | 603.3 | 4.32× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,800.0 | 880.0 | 4.32× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,970.0 | 915.0 | 4.34× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,820.0 | 880.0 | 4.34× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 802.5 | 184.7 | 4.34× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,050.0 | 700.0 | 4.36× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 25,900.0 | 5,900.0 | 4.39× faster |
| rollaxis | 16 × 64 | 763.0 | 173.5 | 4.40× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 787.4 | 179.0 | 4.40× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,100.0 | 250.0 | 4.40× faster |
| rad2deg | 1,024 elements | 2,078.4 | 471.6 | 4.41× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,650.0 | 600.0 | 4.42× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 834.3 | 188.7 | 4.42× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,200.0 | 1,400.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D vector addition | existing row, tuple as left operand | 813.4 | 183.3 | 4.44× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 839.9 | 189.1 | 4.44× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,000.0 | 5,400.0 | 4.44× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,800.0 | 1,300.0 | 4.46× faster |
| rollaxis | 1 × 3 | 781.5 | 175.0 | 4.47× faster |
| ix  | 3 elements | 2,277.3 | 509.4 | 4.47× faster |
| 3D vector subtraction | existing row, tuple as right operand | 861.8 | 192.3 | 4.48× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,725.0 | 2,170.0 | 4.48× faster |
| 3D vector addition | existing row, tuple as right operand | 839.6 | 187.1 | 4.49× faster |
| 3D vector subtraction | existing row, tuple as left operand | 853.0 | 190.0 | 4.49× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| degrees | 1,024 elements | 2,254.3 | 500.4 | 4.50× faster |
| integer positive | 1,024 elements, int64 | 935.9 | 207.6 | 4.51× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,200.0 | 1,150.0 | 4.52× faster |
| integer divide | 3 elements, int64 | 985.7 | 216.8 | 4.55× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 835.4 | 183.7 | 4.55× faster |
| integer true divide | 3 elements, int64 | 995.5 | 218.5 | 4.56× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,565.0 | 1,660.0 | 4.56× faster |
| allclose | 1,024 elements | 25,797.5 | 5,656.0 | 4.56× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| Output reuse: radians | 512 × 3, float64 | 2,675.0 | 585.0 | 4.57× faster |
| full like | 3 elements | 1,188.5 | 259.5 | 4.58× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,500.0 | 1,200.0 | 4.58× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,750.0 | 600.0 | 4.58× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,750.0 | 600.0 | 4.58× faster |
| 3D vector addition | existing row, tuple as left operand | 855.5 | 186.6 | 4.58× faster |
| Output reuse: prod | 512 × 3, float64 | 6,560.0 | 1,430.0 | 4.59× faster |
| broadcast arrays | 3 elements | 1,461.5 | 317.0 | 4.61× faster |
| Output reuse: std | 512 × 3, float64 | 29,720.0 | 6,440.0 | 4.61× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,940.0 | 420.0 | 4.62× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,900.0 | 410.0 | 4.63× faster |
| Arguments: prod dtype | 512 × 3, float64 | 8,210.0 | 1,770.0 | 4.64× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,500.0 | 1,400.0 | 4.64× faster |
| expand dims | 3 elements | 1,483.5 | 319.0 | 4.65× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| Output reuse: var | 512 × 3, float64 | 28,910.0 | 6,190.0 | 4.67× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 26,000.0 | 5,550.0 | 4.68× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,100.0 | 1,300.0 | 4.69× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,600.0 | 1,400.0 | 4.71× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,300.0 | 700.0 | 4.71× faster |
| array equal | 3 elements | 1,965.0 | 416.5 | 4.72× faster |
| Array method: mean | 3 elements | 2,748.5 | 582.0 | 4.72× faster |
| all | 1,024 elements | 3,655.9 | 773.4 | 4.73× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 1,100.0 | 4.73× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 550.0 | 4.73× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 1,100.0 | 4.73× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 10,030.0 | 2,120.0 | 4.73× faster |
| full | 3 elements | 814.0 | 172.0 | 4.73× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,180.0 | 460.0 | 4.74× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,155.0 | 6,150.0 | 4.74× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 23,250.0 | 4,900.0 | 4.74× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,235.0 | 6,365.0 | 4.75× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,200.0 | 1,300.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,700.0 | 1,400.0 | 4.79× faster |
| outer | 1,024 elements | 17,323.0 | 3,608.5 | 4.80× faster |
| vecdot | 3 elements | 936.5 | 195.0 | 4.80× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,225.0 | 670.0 | 4.81× faster |
| Arguments: var correction | 512 × 3, float64 | 28,830.0 | 5,985.0 | 4.82× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 1,100.0 | 4.82× faster |
| Arguments: std correction | 512 × 3, float64 | 29,805.0 | 6,185.0 | 4.82× faster |
| broadcast to | 3 elements | 2,476.5 | 512.5 | 4.83× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,550.0 | 320.0 | 4.84× faster |
| expand dims | 1,024 elements | 1,595.5 | 329.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| Arguments: std dtype | 512 × 3, float64 | 30,080.0 | 6,185.0 | 4.86× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,350.0 | 1,100.0 | 4.86× faster |
| broadcast to | 1,024 elements | 2,455.0 | 504.5 | 4.87× faster |
| broadcast shapes | 1,024 elements | 1,358.5 | 278.5 | 4.88× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,350.0 | 1,300.0 | 4.88× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,350.0 | 1,300.0 | 4.88× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,950.0 | 600.0 | 4.92× faster |
| full like | 1,024 elements | 1,505.5 | 306.0 | 4.92× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,400.0 | 1,300.0 | 4.92× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 650.0 | 4.92× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,530.0 | 310.0 | 4.94× faster |
| stack | 3 elements | 2,579.0 | 519.3 | 4.97× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 9,660.0 | 1,940.0 | 4.98× faster |
| sum function: out | 8 × 4 × 3, float64 | 3,140.0 | 630.0 | 4.98× faster |
| where | 3 elements | 956.5 | 191.6 | 4.99× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,500.0 | 1,300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,000.0 | 600.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place left shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,050.0 | 410.0 | 5.00× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,250.0 | 450.0 | 5.00× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,660.0 | 5,920.0 | 5.01× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,990.0 | 790.0 | 5.05× faster |
| Array protocol: repr | 1,024 int64 elements | 34,658.0 | 6,850.6 | 5.06× faster |
| matmul | 3 elements | 955.4 | 188.7 | 5.06× faster |
| hstack | 1,024 elements | 2,535.6 | 500.1 | 5.07× faster |
| interp | 3 elements | 1,072.5 | 211.0 | 5.08× faster |
| interp.unordered | 3 elements | 1,052.0 | 206.0 | 5.11× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,570.0 | 500.0 | 5.14× faster |
| broadcast shapes | 3 elements | 1,419.0 | 276.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 3,100.0 | 600.0 | 5.17× faster |
| Arguments: unique equal nan | 512 elements | 14,545.0 | 2,800.0 | 5.19× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,040.0 | 1,910.0 | 5.26× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,680.0 | 700.0 | 5.26× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,470.0 | 660.0 | 5.26× faster |
| full | 1,024 elements | 1,112.5 | 211.5 | 5.26× faster |
| std | 1,024 elements | 14,294.0 | 2,688.0 | 5.32× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,300.0 | 620.0 | 5.32× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,000.0 | 1,300.0 | 5.38× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,400.0 | 1,000.0 | 5.40× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,500.0 | 1,200.0 | 5.42× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,600.0 | 480.0 | 5.42× faster |
| fabs | 1,024 elements | 2,587.0 | 477.5 | 5.42× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,800.0 | 700.0 | 5.43× faster |
| integer operator.true divide | 3 elements, int64 | 1,065.8 | 196.1 | 5.43× faster |
| Array method: any | 3 elements | 2,151.0 | 394.0 | 5.46× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,820.0 | 880.0 | 5.48× faster |
| in-place bitwise and | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise or | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place right shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,100.0 | 200.0 | 5.50× faster |
| integer operator.matmul | 3 elements, int64 | 981.9 | 178.5 | 5.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,650.0 | 1,200.0 | 5.54× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 5,070.0 | 910.0 | 5.57× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,700.0 | 1,200.0 | 5.58× faster |
| argsort | 3 elements, non-monotonic | 1,256.0 | 224.5 | 5.59× faster |
| argmax | 3 elements | 1,077.0 | 192.0 | 5.61× faster |
| Array method: mean | 1,024 elements | 3,024.0 | 538.0 | 5.62× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,750.0 | 1,200.0 | 5.62× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,750.0 | 1,200.0 | 5.62× faster |
| repeat | 3 elements | 1,073.5 | 190.0 | 5.65× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,280.0 | 580.0 | 5.66× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,850.0 | 500.0 | 5.70× faster |
| Output reuse: mean | 512 × 3, float64 | 10,565.0 | 1,850.0 | 5.71× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 4,000.0 | 700.0 | 5.71× faster |
| argmin | 3 elements | 1,091.5 | 190.5 | 5.73× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,235.0 | 735.0 | 5.76× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,500.0 | 1,300.0 | 5.77× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,900.0 | 500.0 | 5.80× faster |
| 2D vector cross product | pre-existing rows | 507.6 | 86.8 | 5.85× faster |
| sum | 1,024 elements | 1,739.3 | 295.9 | 5.88× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,530.0 | 260.0 | 5.88× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,600.0 | 2,140.0 | 5.89× faster |
| nansum | 1,024 elements, finite/NaN | 10,428.5 | 1,770.5 | 5.89× faster |
| Output reuse: isposinf | 512 × 3, float64 | 3,140.0 | 530.0 | 5.92× faster |
| array split | 3 elements | 6,953.5 | 1,164.0 | 5.97× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,420.0 | 3,245.0 | 5.98× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.0 | 1,100.0 | 6.00× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,961.0 | 3,484.0 | 6.02× faster |
| Arguments: array split axis | 8 × 3, float64 | 6,330.0 | 1,050.0 | 6.03× faster |
| radians | 1,024 elements | 2,044.4 | 338.3 | 6.04× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,400.0 | 1,050.0 | 6.10× faster |
| Arguments: array split axis | 512 × 3, float64 | 6,665.0 | 1,090.0 | 6.11× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 72,740.0 | 11,880.0 | 6.12× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 64,895.0 | 10,460.0 | 6.20× faster |
| ravel multi index | 1,024 elements | 6,119.0 | 985.5 | 6.21× faster |
| zeros like: dtype=bool | 8 elements | 1,430.0 | 230.0 | 6.22× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,540.0 | 730.0 | 6.22× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,850.0 | 1,100.0 | 6.23× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,310.0 | 1,170.0 | 6.25× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 400.0 | 6.25× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 74,830.0 | 11,970.0 | 6.25× faster |
| meshgrid | two 3-element vectors | 15,054.5 | 2,407.0 | 6.25× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 25,335.0 | 4,021.5 | 6.30× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,310.0 | 3,060.0 | 6.31× faster |
| around | 3 elements | 1,172.0 | 184.5 | 6.35× faster |
| array | 1,024 elements | 37,072.0 | 5,829.3 | 6.36× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,560.0 | 400.0 | 6.40× faster |
| Array method: any | 1,024 elements | 2,765.0 | 431.5 | 6.41× faster |
| Array method: sum | 3 elements | 723.0 | 112.7 | 6.42× faster |
| split | 1,024 elements | 8,076.0 | 1,257.5 | 6.42× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 7,215.0 | 1,120.0 | 6.44× faster |
| zeros like: dtype=int | 8 elements | 1,420.0 | 220.0 | 6.45× faster |
| zeros like: dtype=float | 8 elements | 1,420.0 | 220.0 | 6.45× faster |
| Array method: all | 3 elements | 1,705.9 | 264.1 | 6.46× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,000.0 | 1,700.0 | 6.47× faster |
| zeros like: dtype=bool | 512 elements | 1,490.0 | 230.0 | 6.48× faster |
| integer operator.positive | 1,024 elements, int64 | 1,288.4 | 198.3 | 6.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,150.0 | 1,100.0 | 6.50× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,120.0 | 480.0 | 6.50× faster |
| deg2rad | 1,024 elements | 2,245.3 | 345.1 | 6.51× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,400.0 | 4,200.0 | 6.52× faster |
| array split | 1,024 elements | 8,686.5 | 1,326.5 | 6.55× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,160.0 | 480.0 | 6.58× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| argwhere | 1,024 elements | 7,590.6 | 1,134.1 | 6.69× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 69,745.0 | 10,400.0 | 6.71× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| zeros like: dtype=float | 512 elements | 1,665.0 | 245.0 | 6.80× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,060.0 | 300.0 | 6.87× faster |
| ones | 1,024 elements | 1,292.2 | 187.3 | 6.90× faster |
| zeros like: dtype=int | 512 elements | 1,660.0 | 240.0 | 6.92× faster |
| Output reuse: amax | 8 × 3, float64 | 2,155.0 | 310.0 | 6.95× faster |
| Output reuse: amin | 8 × 3, float64 | 2,225.0 | 320.0 | 6.95× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,505.0 | 790.0 | 6.97× faster |
| unique: return index, return counts, return inverse | 512 elements | 38,040.0 | 5,400.0 | 7.04× faster |
| Arguments: unique options | 512 elements | 33,610.0 | 4,770.0 | 7.05× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,800.0 | 2,100.0 | 7.05× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,230.0 | 880.0 | 7.08× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,410.0 | 480.0 | 7.10× faster |
| inner | 3 elements | 1,084.0 | 151.5 | 7.16× faster |
| operator.matmul | 3 elements | 1,065.5 | 148.0 | 7.20× faster |
| prod | 3 elements | 1,375.0 | 190.0 | 7.24× faster |
| unique with inverse indices | 512 elements, int64, reversed | 30,450.0 | 4,200.0 | 7.25× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 14,550.0 | 2,000.0 | 7.27× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 5,100.0 | 700.0 | 7.29× faster |
| Output reuse: prod | 8 × 3, float64 | 1,980.0 | 270.0 | 7.33× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,810.0 | 650.0 | 7.40× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,700.0 | 770.0 | 7.40× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,410.0 | 190.0 | 7.42× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,950.0 | 260.0 | 7.50× faster |
| Output reuse: sum | 8 × 3, float64 | 2,040.0 | 270.0 | 7.56× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 5,200.0 | 680.0 | 7.65× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 327,160.0 | 42,720.0 | 7.66× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,120.0 | 665.0 | 7.70× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,760.0 | 7,700.0 | 7.76× faster |
| ones like | 3 elements | 1,304.5 | 168.0 | 7.76× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,945.0 | 250.0 | 7.78× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,840.0 | 8,200.0 | 7.79× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,180.0 | 280.0 | 7.79× faster |
| mean method: out | 512 × 4 × 3, float64 | 65,310.0 | 8,385.0 | 7.79× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,775.0 | 8,180.0 | 7.80× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,400.0 | 7,870.0 | 7.80× faster |
| Output reuse: logical and | 8 × 3, float64 | 2,030.0 | 260.0 | 7.81× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 56,635.0 | 7,240.0 | 7.82× faster |
| mean function: out | 512 × 4 × 3, float64 | 61,805.0 | 7,900.0 | 7.82× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,220.0 | 410.0 | 7.85× faster |
| round | 3 elements | 1,126.5 | 143.4 | 7.86× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,305.0 | 7,740.0 | 7.92× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 61,330.0 | 7,700.0 | 7.96× faster |
| split | 3 elements | 8,233.5 | 1,030.5 | 7.99× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,800.0 | 600.0 | 8.00× faster |
| ones | 3 elements | 991.4 | 123.6 | 8.02× faster |
| Arguments: interp period | 8 elements | 11,185.0 | 1,390.0 | 8.05× faster |
| zeros like | 1,024 elements | 1,499.1 | 186.2 | 8.05× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,655.0 | 950.0 | 8.06× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 60,775.0 | 7,525.0 | 8.08× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 59,850.0 | 7,400.0 | 8.09× faster |
| cumsum | 3 elements | 1,382.5 | 170.0 | 8.13× faster |
| random.uniform | 3 elements | 2,132.5 | 262.0 | 8.14× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,900.0 | 600.0 | 8.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| isneginf | 3 elements | 1,481.5 | 179.0 | 8.28× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,230.0 | 6,955.0 | 8.37× faster |
| indices | 2 × 2 | 3,175.0 | 375.0 | 8.47× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 59,995.0 | 7,050.0 | 8.51× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 350.0 | 8.57× faster |
| ones like | 1,024 elements | 1,775.0 | 207.0 | 8.57× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,930.0 | 690.0 | 8.59× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,650.0 | 190.0 | 8.68× faster |
| any | 3 elements | 2,146.5 | 244.5 | 8.78× faster |
| mean | 1,024 elements | 3,402.5 | 387.0 | 8.79× faster |
| unique: return index | 8 elements | 6,420.0 | 720.0 | 8.92× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,970.0 | 220.0 | 8.95× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,970.0 | 220.0 | 8.95× faster |
| Output reuse: all | 8 × 3, float64 | 2,150.0 | 240.0 | 8.96× faster |
| clip | 3 elements | 2,161.4 | 241.1 | 8.96× faster |
| outer | 3 elements | 2,273.5 | 251.0 | 9.06× faster |
| linspace | 1,024 elements | 6,906.0 | 757.3 | 9.12× faster |
| mean function: out | 8 × 4 × 3, float64 | 6,125.0 | 670.0 | 9.14× faster |
| zeros like | 3 elements | 1,190.4 | 129.2 | 9.21× faster |
| sum method: out | 512 × 4 × 3, float64 | 55,515.0 | 6,015.0 | 9.23× faster |
| diagflat | 32 elements | 5,021.0 | 540.5 | 9.29× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 6,150.0 | 660.0 | 9.32× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 300.0 | 9.33× faster |
| hstack | 3 elements | 1,861.2 | 198.5 | 9.38× faster |
| 3D vector dot product | pre-existing rows | 796.0 | 84.3 | 9.44× faster |
| ptp | 3 elements | 2,449.5 | 258.0 | 9.49× faster |
| interp.periodic | 3 elements | 11,215.5 | 1,178.0 | 9.52× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,810.0 | 190.0 | 9.53× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 56,270.0 | 5,890.0 | 9.55× faster |
| Output reuse: any | 8 × 3, float64 | 2,305.0 | 240.0 | 9.60× faster |
| 2D vector dot product | pre-existing rows | 802.4 | 83.4 | 9.62× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 300.0 | 9.67× faster |
| amin | 3 elements | 1,325.8 | 136.0 | 9.75× faster |
| Output reuse: all | 512 × 3, float64 | 9,500.0 | 970.0 | 9.79× faster |
| linspace: dtype=int64 | 8 samples | 8,160.0 | 830.0 | 9.83× faster |
| dot | 3 elements | 814.3 | 82.6 | 9.86× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,820.0 | 590.0 | 9.86× faster |
| tile | 1,024 elements | 3,462.5 | 350.5 | 9.88× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 4,000.0 | 400.0 | 10.00× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 17,050.0 | 1,700.0 | 10.03× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,100.0 | 1,700.0 | 10.06× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 17,300.0 | 1,700.0 | 10.18× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,350.0 | 1,700.0 | 10.21× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 58,515.0 | 5,690.0 | 10.28× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,470.0 | 240.0 | 10.29× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 23,395.0 | 2,265.0 | 10.33× faster |
| diagflat | 3 elements | 4,565.5 | 440.0 | 10.38× faster |
| cumprod | 3 elements | 1,527.1 | 146.9 | 10.40× faster |
| sum | 3 elements | 1,394.8 | 132.7 | 10.51× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 20,720.0 | 1,960.0 | 10.57× faster |
| amax | 3 elements | 1,432.9 | 134.3 | 10.67× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,570.0 | 1,920.0 | 10.71× faster |
| nansum | 3 elements, finite/NaN | 4,340.0 | 400.0 | 10.85× faster |
| linspace: dtype=float64 | 8 samples | 6,850.0 | 630.0 | 10.87× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 28,400.0 | 2,600.0 | 10.92× faster |
| isposinf | 3 elements | 1,901.0 | 171.5 | 11.08× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 3,000.0 | 270.0 | 11.11× faster |
| unique with inverse indices | 512 elements, float64, reversed | 30,600.0 | 2,700.0 | 11.33× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,445.0 | 300.0 | 11.48× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,415.0 | 295.0 | 11.58× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 20,760.0 | 1,790.0 | 11.60× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,345.0 | 200.0 | 11.72× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,365.0 | 370.0 | 11.80× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,280.0 | 360.0 | 11.89× faster |
| 2D vector squared length | pre-existing rows | 867.0 | 71.8 | 12.08× faster |
| squared length | 3 elements | 857.4 | 70.8 | 12.11× faster |
| unique: axis=0, return counts | 512 × 2 | 270,920.0 | 22,355.0 | 12.12× faster |
| 3D vector squared length | pre-existing rows | 884.1 | 72.5 | 12.19× faster |
| unique: axis=0, return index | 512 × 2 | 255,965.0 | 20,870.0 | 12.26× faster |
| nanmax | 3 elements, finite/NaN | 3,647.0 | 290.0 | 12.58× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 15,100.0 | 1,200.0 | 12.58× faster |
| linspace: dtype=bool | 8 samples | 7,695.0 | 610.0 | 12.61× faster |
| linspace: endpoint=False | 8 samples | 5,505.0 | 430.0 | 12.80× faster |
| mean | 3 elements | 2,779.5 | 217.0 | 12.81× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 15,950.0 | 1,200.0 | 13.29× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 16,100.0 | 1,200.0 | 13.42× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,400.0 | 400.0 | 13.50× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 16,400.0 | 1,200.0 | 13.67× faster |
| linspace: retstep=True | 8 samples | 6,435.0 | 470.0 | 13.69× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 16,450.0 | 1,200.0 | 13.71× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 314,565.0 | 22,720.0 | 13.85× faster |
| all | 3 elements | 2,136.2 | 152.4 | 14.02× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 16,900.0 | 1,200.0 | 14.08× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 17,100.0 | 1,200.0 | 14.25× faster |
| random.randint | 3 elements | 5,204.5 | 362.0 | 14.38× faster |
| tile | 3 elements | 2,876.5 | 198.5 | 14.49× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,715.0 | 250.0 | 14.86× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 17,950.0 | 1,200.0 | 14.96× faster |
| linalg.det | 3 × 3 | 2,879.2 | 189.5 | 15.19× faster |
| any | 1,024 elements | 3,812.5 | 244.0 | 15.62× faster |
| determinant | 3 × 3 | 2,917.8 | 185.9 | 15.70× faster |
| 3D vector distance | pre-existing rows | 2,263.4 | 143.2 | 15.81× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,405.0 | 215.0 | 15.84× faster |
| roll | 1,024 elements | 8,824.0 | 554.5 | 15.91× faster |
| 2D vector distance | pre-existing rows | 2,281.5 | 140.5 | 16.24× faster |
| 3D vector length (norm) | pre-existing rows | 1,549.8 | 95.2 | 16.28× faster |
| argwhere | 3 elements | 2,581.9 | 158.5 | 16.29× faster |
| 2D vector length (norm) | pre-existing rows | 1,535.7 | 94.2 | 16.30× faster |
| unravel index | 1,024 elements | 16,746.5 | 1,027.0 | 16.31× faster |
| 3D vector squared distance | pre-existing rows | 1,505.1 | 91.4 | 16.47× faster |
| linalg.norm | 3 elements | 1,548.5 | 93.0 | 16.65× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,400.0 | 800.0 | 16.75× faster |
| distance | 3 elements | 2,329.8 | 138.5 | 16.82× faster |
| squared distance | 3 elements | 1,510.2 | 89.3 | 16.91× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,600.0 | 800.0 | 17.00× faster |
| linspace: array endpoints, axis=1 | 8 samples | 19,335.0 | 1,130.0 | 17.11× faster |
| 2D vector squared distance | pre-existing rows | 1,536.1 | 89.1 | 17.24× faster |
| Output reuse: mean | 8 × 3, float64 | 4,705.0 | 270.0 | 17.43× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,700.0 | 900.0 | 17.44× faster |
| Output reuse: any | 512 × 3, float64 | 8,965.0 | 510.0 | 17.58× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 4,340.0 | 240.0 | 18.08× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,500.0 | 300.0 | 18.33× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,850.0 | 800.0 | 18.56× faster |
| roll | 3 elements | 8,309.5 | 445.0 | 18.67× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,200.0 | 750.0 | 18.93× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,450.0 | 700.0 | 19.21× faster |
| Output reuse: var | 8 × 3, float64 | 11,385.0 | 590.0 | 19.30× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,600.0 | 700.0 | 19.43× faster |
| 3D vector normalization | pre-existing rows | 2,583.4 | 131.9 | 19.59× faster |
| normalize | 3 elements | 2,564.6 | 130.8 | 19.61× faster |
| unique: return counts | 8 elements | 12,225.0 | 620.0 | 19.72× faster |
| Output reuse: std | 8 × 3, float64 | 11,535.0 | 580.0 | 19.89× faster |
| 2D vector normalization | pre-existing rows | 2,643.3 | 130.5 | 20.26× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,500.0 | 700.0 | 20.71× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,950.0 | 280.0 | 21.25× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,695.0 | 220.0 | 21.34× faster |
| linspace | 3 elements | 5,462.6 | 251.1 | 21.75× faster |
| unique: return index, return counts, return inverse | 8 elements | 22,445.0 | 1,020.0 | 22.00× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 14,400.0 | 650.0 | 22.15× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 13,350.0 | 600.0 | 22.25× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 16,100.0 | 700.0 | 23.00× faster |
| unique with inverse indices | 8 elements, float64, reversed | 16,150.0 | 700.0 | 23.07× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,245.0 | 480.0 | 23.43× faster |
| Arguments: unique equal nan | 8 elements | 10,580.0 | 440.0 | 24.05× faster |
| unique with inverse indices | 8 elements, int64, reversed | 14,500.0 | 600.0 | 24.17× faster |
| Array protocol: contains | 3 int64 elements | 1,775.9 | 72.4 | 24.53× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,300.0 | 500.0 | 24.60× faster |
| Arguments: unique options | 8 elements | 19,330.0 | 780.0 | 24.78× faster |
| nanmin | 3 elements, finite/NaN | 4,584.0 | 184.5 | 24.85× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 13,700.0 | 550.0 | 24.91× faster |
| Arguments: var correction | 8 × 3, float64 | 11,020.0 | 440.0 | 25.05× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,730.0 | 465.0 | 25.23× faster |
| Arguments: var dtype | 8 × 3, float64 | 11,110.0 | 420.0 | 26.45× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 14,550.0 | 550.0 | 26.45× faster |
| Arguments: std correction | 8 × 3, float64 | 11,475.0 | 430.0 | 26.69× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,750.0 | 420.0 | 27.98× faster |
| unique | 3 elements | 8,000.0 | 263.1 | 30.41× faster |
| isclose | 3 elements | 17,589.5 | 506.0 | 34.76× faster |
| std | 3 elements | 11,932.5 | 320.5 | 37.23× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 44,945.0 | 950.0 | 47.31× faster |
| unique: axis=0, return index | 8 × 2 | 38,150.0 | 710.0 | 53.73× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 65,480.0 | 1,135.0 | 57.69× faster |
| unique: axis=0, return counts | 8 × 2 | 45,305.0 | 720.0 | 62.92× faster |
| allclose | 3 elements | 20,060.0 | 297.0 | 67.54× faster |
| cross | 3 elements | 18,615.0 | 141.9 | 131.18× faster |
| 3D vector cross product | pre-existing rows | 19,045.0 | 142.5 | 133.65× faster |
| Array protocol: repr | 3 int64 elements | 21,681.0 | 107.9 | 200.94× faster |
| coplanar | 4 points | 23,937.5 | 72.5 | 330.17× faster |
| coplanar | 1,024 points | 1,591,794.5 | 2,152.5 | 739.51× faster |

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
